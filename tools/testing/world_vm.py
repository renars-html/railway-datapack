"""Deterministic command-subset world; no claim of Minecraft parser/physics emulation."""
import copy,math,re
from command_vm import VM,Return,match,snbt

class WorldVM(VM):
 def __init__(self):
  super().__init__();self.entities=[];self.current=None;self.origin=[0.,0.,0.];self.reloads=0;self.messages=[]
 def switch(self,entity):
  if self.current is not None:self.current['_scores']={k[1]:v for k,v in self.score.items() if k[0]=='@s'}
  self.score={k:v for k,v in self.score.items() if k[0]!='@s'}
  self.current=entity
  if entity is None:self.data.pop('ENTITY',None)
  else:
   self.data['ENTITY']=entity
   self.score.update({('@s',k):v for k,v in entity.get('_scores',{}).items()})
 def selected(self,selector):
  candidates=[self.current] if selector.startswith('@s') else self.entities
  found=[]
  for e in candidates:
   if e is None:continue
   if selector.startswith('@a') and e.get('id')!='minecraft:player':continue
   typ=re.search(r'type=([^,\]]+)',selector)
   if typ and e.get('id')!=typ[1]:continue
   if any(tag not in e.get('Tags',[]) for tag in re.findall(r'tag=([^,\]]+)',selector)):continue
   mode=re.search(r'gamemode=([^,\]]+)',selector)
   if mode and e.get('gamemode')!=mode[1]:continue
   dist=re.search(r'distance=([^,\]]+)',selector)
   if dist and not self.in_range(math.dist(e.get('Pos',[0,0,0]),self.origin),dist[1]):continue
   scores=re.search(r'scores=\{([^}]+)\}',selector)
   vals={k[1]:v for k,v in self.score.items() if k[0]=='@s'} if e is self.current else e.get('_scores',{})
   if scores and any(not self.in_range(vals.get(k),rg) for k,rg in (x.split('=') for x in scores[1].split(','))):continue
   found.append(e)
  lim=re.search(r'limit=(\d+)',selector)
  return found[:int(lim[1])] if lim else found
 def selector_count(self,selector):return len(self.selected(selector))
 @staticmethod
 def in_range(value,rg):
  if value is None:return False
  if '..' not in rg:return value==float(rg)
  lo,hi=rg.split('..');return (not lo or value>=float(lo)) and (not hi or value<=float(hi))
 @staticmethod
 def coordinates(coords,origin):
  return [origin[i]+float(t[1:] or 0) if t.startswith('~') else float(t)+(0.5 if i!=1 and re.fullmatch(r'-?\d+',t) else 0) for i,t in enumerate(coords)]
 def cmd(self,line):
  if line=='reload':
   self.reloads+=1
   # Model successful datapack reload: loaded journals/scores survive; epoch changes.
   self.score['#epoch','rw.sys']=self.score.get(('#epoch','rw.sys'),0)+1
   self.score['#tick','rw.sys']=0
   self.score['#task_action','rw.sys']=0;self.score['#api_silent','rw.sys']=0
   return 1,True
  if line.startswith('tellraw '):self.messages.append(line);return 1,True
  if line.startswith('teleport @s ~'):
   ts=line.split();self.current['Pos']=[self.origin[i]+float(t[1:] or 0) for i,t in enumerate(ts[2:5])];return 1,True
  if line.startswith('teleport @s ') and not line.split()[2].startswith('@'):
   coords=line.split()[2:5];self.current['Pos']=self.coordinates(coords,self.origin);return 1,True
  if line.startswith('tag @s '):
   _,_,op,tag=line.split();tags=self.current.setdefault('Tags',[])
   if op=='add' and tag not in tags:tags.append(tag)
   if op=='remove' and tag in tags:tags.remove(tag)
   return 1,True
  if line.startswith('execute '):
   prefix,run=line[8:].split(' run ',1)
   return self.execute(prefix.split(),run)
  if line.startswith('scoreboard players '):
   ts=line.split()
   if ts[3].startswith('@') and not ts[3]=='@s':
    result=(0,False);old=self.current
    try:
     for e in self.selected(ts[3]):
      self.switch(e);call=ts.copy();call[3]='@s';result=super().cmd(' '.join(call))
    finally:self.switch(old)
    return result
  return super().cmd(line)
 def execute(self,ts,run):
  stores=[];i=0;result=(0,False)
  while i<len(ts):
   op=ts[i];i+=1
   if op=='in':i+=1
   elif op=='as':
    old=self.current;chosen=self.selected(ts[i]);i+=1
    try:
     for entity in chosen:
      self.switch(entity);result=self.execute(ts[i:],run)
    finally:self.switch(old)
    return self.store(stores,result)
   elif op=='summon':
    typ=ts[i];i+=1;self.spawn_serial=getattr(self,'spawn_serial',0)+1
    while any(e.get('UUID')==[90000,self.spawn_serial,0,1] for e in self.entities):self.spawn_serial+=1
    e={'id':typ,'UUID':[90000,self.spawn_serial,0,1],'Pos':self.origin.copy(),'Tags':[],'_scores':{}};self.entities.append(e);old=self.current
    try:self.switch(e);result=self.execute(ts[i:],run)
    finally:self.switch(old)
    return self.store(stores,result)
   elif op=='on':
    assert ts[i]=='passengers';i+=1;old=self.current
    try:
     for e in old.get('Passengers',[]):self.switch(e);result=self.execute(ts[i:],run)
    finally:self.switch(old)
    return self.store(stores,result)
   elif op=='at':
    chosen=self.selected(ts[i]);i+=1;old=self.origin.copy()
    try:
     for e in chosen:self.origin=e.get('Pos',[0,0,0]).copy();result=self.execute(ts[i:],run)
    finally:self.origin=old
    return self.store(stores,result)
   elif op=='positioned':
    coords=ts[i:i+3];i+=3;old=self.origin.copy()
    self.origin=self.coordinates(coords,old)
    try:result=self.execute(ts[i:],run)
    finally:self.origin=old
    return self.store(stores,result)
   elif op=='store':
    kind,dest=ts[i:i+2];i+=2
    if dest=='score':stores.append((kind,'score',ts[i],ts[i+1]));i+=2
    elif dest=='storage':stores.append((kind,'storage',ts[i],ts[i+1],float(ts[i+3]),ts[i+2]));i+=4
    else:raise ValueError(ts)
   elif op in ('if','unless'):
    typ=ts[i];i+=1
    if typ=='dimension':ok=ts[i]=='minecraft:overworld';i+=1
    elif typ=='entity':ok=bool(self.selected(ts[i]));i+=1
    elif typ=='data':
     kind,source,path=ts[i:i+3];i+=3;ok=bool(self.get(source if kind=='storage' else 'ENTITY',path))
    elif typ=='score':
     key,obj,comp=ts[i:i+3];i+=3;v=self.score.get((key,obj))
     if comp=='matches':ok=self.in_range(v,ts[i]);i+=1
     else:
      other,ob=ts[i:i+2];i+=2;w=self.score.get((other,ob))
      ok=v is not None and w is not None and {'=':lambda:v==w,'<':lambda:v<w,'>':lambda:v>w,'<=':lambda:v<=w,'>=':lambda:v>=w}[comp]()
    else:raise ValueError(ts)
    if ok != (op=='if'):return self.store(stores,(0,False))
   else:raise ValueError((op,ts))
  return self.store(stores,self.cmd(run))
 def store(self,stores,result):
  for s in stores:
   val=int(result[1]) if s[0]=='success' else result[0]
   if s[1]=='score':
    if s[2].startswith('@') and s[2]!='@s':
     old=self.current
     try:
      for e in self.selected(s[2]):self.switch(e);self.score['@s',s[3]]=val
     finally:self.switch(old)
    else:self.score[s[2],s[3]]=val
   else:self.write(s[2],s[3],val*s[4] if s[5] in ('double','float') else math.floor(val*s[4]))
  return result
