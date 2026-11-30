"""Small command-subset executor for the graph functions, not a Minecraft physics test."""
from pathlib import Path
import json,re,math,copy,random,heapq
FN=Path(__file__).resolve().parents[2]/'data/railway/function'
def snbt(s):
 s=re.sub(r'([{,])\s*([A-Za-z_][A-Za-z0-9_]*):',r'\1"\2":',s)
 s=re.sub(r'(-?\d+)[bBsSlLfFdD](?=[,}\]]|$)',r'\1',s)
 return json.loads(s)
def macro_string(value):
 # Minecraft formats standalone numeric macro arguments without trailing .0.
 if isinstance(value,float):
  return format(value,'.15f').rstrip('0').rstrip('.') if value else '0'
 if isinstance(value,(dict,list)):return json.dumps(value,separators=(',',':'))
 return str(value)

def match(a,b):
 if isinstance(b,dict):return isinstance(a,dict) and all(k in a and match(a[k],v) for k,v in b.items())
 return type(a)==type(b) and a==b
def tokens(path):return re.findall(r'[A-Za-z0-9_\-]+|\[\d*\]|\{[^}]*\}',path)
class Return(Exception):
 def __init__(self,n):self.n=n
class VM:
 def __init__(self):self.data={};self.score={};self.calls=0
 def selector_count(self,selector):
  entity=self.data.get('ENTITY',{})
  typ=re.search(r'type=([^,\]]+)',selector)
  if typ and entity.get('id')!=typ[1]:return 0
  tag=re.search(r'tag=([^,\]]+)',selector)
  if tag and tag[1] not in entity.get('Tags',[]):return 0
  scores=re.search(r'scores=\{([^}]+)\}',selector)
  if scores:
   for field in scores[1].split(','):
    objective,rg=field.split('=');value=self.score.get(('@s',objective))
    if value is None:return 0
    if '..' in rg:
     lo,hi=rg.split('..')
     if (lo and value<int(lo)) or (hi and value>int(hi)):return 0
    elif value!=int(rg):return 0
  return getattr(self,'model_entities',1)
 def get(self,store,path):
  values=[self.data.get(store,{})]
  for t in tokens(path):
   out=[]
   for v in values:
    if t.startswith('{'):
     if match(v,snbt(t)):out.append(v)
    elif t=='[]':
     if isinstance(v,list):out.extend(v)
    elif t.startswith('['):
     i=int(t[1:-1])
     if isinstance(v,list) and i<len(v):out.append(v[i])
    elif isinstance(v,dict) and t in v:out.append(v[t])
   values=out
  return values
 def parent(self,store,path):
  ts=tokens(path);v=self.data.setdefault(store,{})
  for i,t in enumerate(ts[:-1]):
   if t.startswith('['):v=v[int(t[1:-1])]
   else:v=v.setdefault(t,[] if ts[i+1].startswith('[') else {})
  last=ts[-1];return v,int(last[1:-1]) if last.startswith('[') else last
 def write(self,store,path,value,mode='set'):
  parent,key=self.parent(store,path)
  if mode=='remove':
   if isinstance(parent,dict):return parent.pop(key,None) is not None
   if key<len(parent):parent.pop(key);return True
   return False
  if mode=='set':
   old=parent.get(key) if isinstance(parent,dict) else parent[key]
   if old==value:return False
   parent[key]=copy.deepcopy(value);return True
  target=parent.setdefault(key,[]) if isinstance(parent,dict) else parent[key]
  if not isinstance(target,list) or not value:return False
  if mode=='prepend':target[0:0]=copy.deepcopy(value)
  else:target.extend(copy.deepcopy(value))
  return True
 def fn(self,name,args=None):
  self.calls+=1
  if not hasattr(self,'programs'):self.programs={}
  if name not in self.programs:self.programs[name]=(FN/(name+'.mcfunction')).read_text().splitlines()
  program=[]
  # Minecraft expands the complete macro function before executing any commands.
  for line in self.programs[name]:
   if not line or line.startswith('#'):continue
   if line.startswith('$'):
    assert '$(' in line, f'{name}: macro command without a variable'
    line=re.sub(r'\$\((\w+)\)',lambda m:macro_string(args[m[1]]),line[1:])
    line=re.sub(r'(g|n|e|p|j)"(\d+)"',r'\1\2',line)
   if re.search(r'\][{]',line):
    if not hasattr(self,'parse_errors'):self.parse_errors=[]
    self.parse_errors.append({'function':name,'line':line,'error':'Compound filter after indexed NBT node'})
    return 0,False
   program.append(line)
  for line in program:
   try:self.cmd(line)
   except Return as r:return r.n,bool(r.n)
  return 0,False

 def cmd(self,line):
  if line.startswith('return run '):raise Return(self.cmd(line[11:])[0])
  if line.startswith('return '):raise Return(int(line[7:]))
  if line.startswith('function '):
   m=re.fullmatch(r'function railway:([^ ]+)(?: with (storage|entity) ([^ ]+)(?: (.+))?)?',line)
   if not m:raise ValueError(line)
   args=None
   if m[2]:
    source=m[3] if m[2]=='storage' else 'ENTITY'
    found=self.get(source,m[4]) if m[4] else [self.data.get(source,{})]
    if not found:return 0,False
    args=found[0]
   return self.fn(m[1],copy.deepcopy(args))
  if line.startswith('tellraw '):return 1,True
  if line.startswith('teleport @s ~'):
   ts=line.split();self.last_pos=[float(t[1:]) for t in ts[2:5]];return 1,True
  if line.startswith('data merge entity '):return 1,True
  if line.startswith('data get entity @s '):line=line.replace('data get entity @s ', 'data get storage ENTITY ',1)
  if line.startswith('data modify entity @s '):line=line.replace('data modify entity @s ', 'data modify storage ENTITY ',1)
  if line.startswith('execute '):
   prefix,run=line[8:].split(' run ',1);ts=prefix.split();stores=[];i=0;good=True;forks=1
   while i<len(ts):
    op=ts[i];i+=1
    if op=='as':
     selector=ts[i];i+=1;forks=self.selector_count(selector)
     if forks==0:good=False;break
    elif op=='store':
     kind=ts[i];dest=ts[i+1];i+=2
     if dest=='score':stores.append((kind,'score',ts[i],ts[i+1]));i+=2
     elif dest=='storage':stores.append((kind,'storage',ts[i],ts[i+1],float(ts[i+3]),ts[i+2]));i+=4
     else:raise ValueError(prefix)
    elif op in ('if','unless'):
     typ=ts[i];i+=1
     if typ=='entity':
      selector=ts[i];i+=1;ok=self.selector_count(selector)>0
     elif typ=='data':
      assert ts[i]=='storage';store,path=ts[i+1:i+3];i+=3;ok=bool(self.get(store,path))
     elif typ=='score':
      key,obj,comp=ts[i:i+3];i+=3;v=self.score.get((key,obj))
      if comp=='matches':
       rg=ts[i];i+=1
       if '..' in rg:
        lo,hi=rg.split('..');ok=v is not None and (not lo or v>=int(lo)) and (not hi or v<=int(hi))
       else:ok=v==int(rg)
      else:
       other,ob=ts[i:i+2];i+=2;w=self.score.get((other,ob));ok=v is not None and w is not None and {'=':lambda:v==w,'<':lambda:v<w,'>':lambda:v>w,'<=':lambda:v<=w,'>=':lambda:v>=w}[comp]()
     else:raise ValueError(prefix)
     if (ok if op=='if' else not ok)==False:good=False;break
    else:raise ValueError(prefix)
   result,success=(0,False)
   if good:
    for _ in range(forks):result,success=self.cmd(run)
   for store in stores:
    value=int(success) if store[0]=='success' else result
    if store[1]=='score':self.score[(store[2],store[3])]=value
    else:self.write(store[2],store[3],value*store[4] if store[5] in ('double','float') else math.floor(value*store[4]))
   return result,success
  if line.startswith('scoreboard objectives '):return 1,True
  if line.startswith('scoreboard players '):
   ts=line.split();op,key,obj=ts[2:5];k=(key,obj)
   if op=='set':self.score[k]=int(ts[5])
   elif op=='add':self.score[k]=self.score.get(k,0)+int(ts[5])
   elif op=='remove':self.score[k]=self.score.get(k,0)-int(ts[5])
   elif op=='get':return self.score.get(k,0),k in self.score
   elif op=='operation':
    oper,src,so=ts[5:8];a=self.score.get(k,0);b=self.score.get((src,so),0)
    self.score[k]={'=':lambda:b,'+=':lambda:a+b,'-=':lambda:a-b,'*=':lambda:a*b,'/=':lambda:a//b,'%=':lambda:a%b}[oper]()
   else:raise ValueError(line)
   return self.score[k],True
  if line.startswith('data get storage '):
   ts=line.split();found=self.get(ts[3],ts[4])
   if not found:return 0,False
   v=found[0];scale=float(ts[5]) if len(ts)>5 else 1
   return math.floor(v*scale) if isinstance(v,(int,float)) else len(v),True
  if line.startswith('data remove storage '):
   ts=line.split();ok=self.write(ts[3],ts[4],None,'remove');return int(ok),ok
  if line.startswith('data modify storage '):
   m=re.match(r'data modify storage (\S+) (\S+) (set|append|prepend) (value|from) (.*)',line)
   if not m:raise ValueError(line)
   store,path,mode,source,tail=m.groups()
   if source=='value':values=[snbt(tail)]
   else:
    kind,ss,pp=tail.split(' ',2)
    values=self.get(ss if kind=='storage' else 'ENTITY',pp)
   if not values:return 0,False
   ok=self.write(store,path,values[0] if mode=='set' else values,mode)
   return int(ok),ok
  raise ValueError(line)
 def find(self,graph,source,target,via,interrupt=False):
  n,ok=self.fn('api/path/create',{'graph':graph,'from':source,'to':target,'via':via});assert ok
  pid=self.score[('#pf_id','rw.sys')]
  for tick in range(3000):
   if 'active_job' not in self.data['railway:graph']:break
   self.fn('internal/path/worker')
   if interrupt and tick%7==0:self.data=copy.deepcopy(self.data);self.score=copy.deepcopy(self.score)
  else:raise AssertionError('compiler did not finish')
  return self.data['railway:graph']['paths']['p'+str(pid)]
