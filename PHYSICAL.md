# Physical authority adapter

The operator/backend adapter connects real consists and compatible station
service to shared authority. Version-2 layouts allow **at most two active
controllers**, all on the same simple compiled loop, network and world origin.
Version-1 layouts retain the single-controller restriction. Cross-route/direction
resource mapping, independent physical networks and switch actuation are future
work. This remains an operator prototype, not a survival interface.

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
refined before raising the two-controller limit or claiming wider capacity. Persisted version-1 layouts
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

## Second-controller deployment

```mcfunction
/function railway:api/train/deploy {train:T,network:N,section:4}
```

This Creative Overworld API uses an existing healthy unassigned train, or the
validated parked regression peer. It requires exactly one current controller on
the same recorded domain, a ready version-2 layout and at most four sections in
each full admission window. `section` is 0–7; the head is placed at that interval's
midpoint. Choosing the opposite section is useful for disjoint initial windows.
The complete admission request must succeed before **any entity relocation**.
A busy/denied request cancels its queued admission and leaves the candidate in place.
It does not resolve overlapping layouts or invent missing carts.

UUIDs, canonical arguments, counts/caps, controller identity, geometry/profile,
shared origin and absence of candidate passengers are checked first. Cargo and
member order are preserved. Deployment uses the layout's origin/path and chooses
up to default 7.5 b/s with compatible braking; it starts held. Placement is journaled
before relocation. Origin components are copied directly; absolute numeric macro
vectors are avoided because Minecraft centers integers on X/Z. Geometry globals
are selected before progress normalization, and requested progress must survive
unchanged. A failure after granting retains the authority for manual repair;
it does not roll back uncertain occupancy or spawn replacements. Normal start can
then operate each deployed controller independently. Every tick refuses mismatched
active domains/geometries/origins or excess controller count.

The current branch loop accommodates the standard two 20-cart gate at 7.5 b/s;
coarse conservative windows reject paired 64-cart or high-speed profiles that need
more than half the loop for admission. Single-train 64-cart support is unchanged.
This capacity check is not general deadlock/holding-area proof.

## Acceptance and remaining backend work

[TESTING.md](TESTING.md) describes the new one-command 12-check two-train scenario.
The original physical/service command retains 18 checks/two reloads. A fleet test
creates exactly one empty 20-normal-cart peer on its first run and reuses its UUIDs
later. After proving both consists' identity/pose and an empty, unoccupied peer,
cleanup parks that peer in a grid **20 blocks above the shared origin**, outside
the track, then restores the original service held. The parked peer has no movement
controller ticking; its loaded vanilla entities remain a diagnostic fixture.
No terrain is changed, no original carts are rebuilt, and inventory contents are
never restored from snapshots. Do not alter the peer while a test runs.

If members, origin/pose or peer riders are uncertain, the network/leases remain
held; `api/task/cleanup {task:I}` retries after repairing the original UUID members
and dismounting riders. The report includes the peer train and network IDs.
Missing pooled members are never replaced automatically. The task lease protects
both the primary and peer from concurrent public control edits.

Next: shared physical IDs across overlapping paths/directions, holding/exit proof,
switch actuation under locks, granular capacity profiles, independent networks,
loading reference counts and server recovery. Survival/manual track discovery
follows backend validation. Fleet profiling remains deferred; no high-double-digit
capacity claim is made.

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

## Retained suite-20 placement recovery

```mcfunction
/function railway:api/test/retry {task:8}
```

For a finished failed fleet task this first attempts normal validated cleanup.
The known suite-20 stage-32/two-check defect may then receive guarded position
repair. The task/domain/pool/journal must match, every original member/controller
UUID must be loaded and unique, the current fixture origin/profile/geometry must
match, and both complete intended footprints must already be owned. The primary
uses its saved safe progress; the peer uses the section in its placement journal.
Both are held throughout; proof precedes all relocation. Healthy server poses are
required before cleanup releases the domain. The original service is restored and
a fresh fleet test starts using the existing peer. The failed historical report
records repair separately and never changes into a pass.

Missing members, changed fixtures, unknown authority or unexpected riders refuse
repair and retain leases. This is a narrow operator test-recovery path, not a way
to bypass normal admission or repair arbitrary physical malfunctions. Fault holding
uses the same corrected coordinate rules and reports an unchanged authority fault
once until readiness returns. Deployment failures include substage/progress/origin
diagnostics in task status.

## Cross-path mapping boundary

The cycle-21 recovery and two-real-train gate passed in Minecraft. Cycle 22 adds
[physical conflict maps](CONFLICTS.md) across different path geometries, but the
moving adapter's same-domain/same-geometry limit remains unchanged. Imported
spatial-cell networks have no movement layout, and `compile_loop` refuses them.
The new acceptance scenario holds the original train and validates map/reload/cache
and logical exclusion; it does not move trains through differently set junctions.
