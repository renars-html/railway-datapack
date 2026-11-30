# Physical authority adapter

The adapter connects the shared authority service to one real moving consist and
its compatible ordered station service.
It is an operator/backend prototype, not a survival interface. Only **one active
movement controller** is admitted. One compiled simple loop, one origin and eight
coarse physical intervals form a domain; resource sharing between different paths
and actual switch actuation are not implemented.

## Creation-time compilation

Create a draft authority network and add eight unique non-junction resources.
Then call:

```mcfunction
/function railway:api/authority/compile_loop {network:N,path:P,resources:[1,2,3,4,5,6,7,8],first_plan:1,count:64,speed:20,decel:2.5}
/function railway:api/authority/seal {network:N}
```

`path` is a ready compiled closed geometry ID in the current profile. Its topology
must be ready with 1–16 non-repeated edges. This rejects repeated laps; it does not
detect spatial overlaps within/across independently declared edges. Operators must
use a simple non-overlapping circuit such as the branch fixture's outer loop.
All eight resources must already exist; no layout may exist and the sixteen plan
slots beginning at `first_plan` (1–17) must be free. Validation/building precede
publication. One layout per network is supported.

The compiler divides loop progress into eight intervals. Version-2 layouts contain
two sets of eight shared plans: initial admission
covers the rear of the longest allowed consist, the head interval and forward
braking room; rolling grants cover only the head and forward room. Each interval
records `plan` (admission) and `rolling_plan` (handover). Braking room includes
discrete deceleration, one movement tick and a one-block margin. Admission does
not claim a partially overlapping footprint; it requires the complete grant.
`count` is 1–64; `speed` .05–20 blocks/s; `decel` 2–5 blocks/s² rounded to .5.
Body length plus margins must fit the loop. Conservative windows can reserve the
entire loop at high speeds/long consists; this limits throughput and must be
measured/refined with simultaneous controllers. Persisted version-1 layouts
remain readable and retain their conservative plans; definitions are never
rewritten during reload. There is no per-tick pathfinding.

## Binding and operation

Clear automatic service and stop fully before binding an existing healthy train:

```mcfunction
/function railway:api/train/bind_authority {train:T,network:N}
/function railway:api/train/start {train:T}
```

The train must use the exact compiled geometry, matching profile, at most the
compiled count/speed and at least the compiled deceleration. UUIDs, slots, exact
server pose, cache/loading readiness and controller identity must validate.
The first bind records the domain's world origin. Its subsequent origin must match.
A denied initial grant leaves the train held. Binding disables the older external
section-stop adapter. Geometry/composition changes, manual profile configuration
and registry attachment remain refused. A stopped healthy bound train can now
assign a ready station service on the same geometry/profile, with speed no higher
than the compiled cap and deceleration no lower than its minimum. Rejection occurs
before controller/service mutation. `clear_route` removes service while retaining
binding and occupied track. Normal start/stop and signal holds remain available.

Before movement, the adapter computes the continuous body footprint and requires
ownership throughout it. It limits the next speed so the train can stop one block
before unowned track. Run intent survives this wait, so a later grant resumes
normal acceleration. It extends to the next forward-only shared plan, retains its occupied rear and
releases a resource only after the complete tail leaves it. Old unentered locks
omitted from the committed
plan are released only with no pending transaction, before queueing the next
request. The runtime does not reacquire cleared rear sections for train spacing.
A blocked request never clears the old occupied rear. Authority worker scheduling remains bounded.

```mcfunction
/function railway:api/train/suspend_authority {train:T}
/function railway:api/train/resume_authority {train:T}
```

Suspension stops and retains binding/leases; resume revalidates the same members
and footprint and leaves the train stopped until normal start. Missing members,
changed origin/geometry or other uncertainty freezes healthy loaded members at
the last commanded phase and retains ownership. Repair must preserve UUIDs/cargo.
There is deliberately no public detach that frees track under a bound consist.

Emergency start remains an immediate maximum-speed manual override and bypasses
authority/signal limits. It never steals/releases other owners' resources.
Returning to normal operation requires a successful footprint ownership check;
normal start attempts rejoining unless explicitly suspended. Override is recovery
control, not a way to establish shared-track safety.

## Acceptance and remaining backend work

[TESTING.md](TESTING.md) describes the one-command 18-check real movement/service
scenario, including reload and cleanup. Uncertain test cleanup retains the domain;
`api/task/cleanup {task:I}` retries after original identity/pose are repaired.

Next: tighter windows and holding-area proof, multiple independent controllers,
shared physical IDs across route/direction variants, switch actuation under locks,
network loading reference counts and server recovery.
Survival/manual track discovery follows backend validation. Fleet profiling remains
deferred; this batch makes no high-double-digit capacity claim.

## Immutable service variants

```mcfunction
/function railway:api/route/reprofile {route:R,speed:7.5,accel:2.5,decel:2.5,dwell:60}
```

This returns a new compiling route ID, preserving the ready current source's
geometry, station IDs and saved positions. It does not reread station registrations.
The normal bounded profile compiler recomputes braking points and reuses an
identical shared cache where available; source routes and their users do not
change. Wait for ready status, then use `api/train/assign_route` on a fully stopped
compatible bound train. Creation does not grant authority or bypass profile caps.
Signal/manual holds independently block departure; reload validates both service
cache and physical ownership before resuming saved intent.
