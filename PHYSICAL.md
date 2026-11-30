# Physical authority adapter

The adapter connects the shared authority service to one real moving consist.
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
All eight resources must already exist; no layout may exist and the eight plan
slots beginning at `first_plan` (1–25) must be free. Validation/building precede
publication. One layout per network is supported.

The compiler divides loop progress into eight intervals. Each shared plan covers
the rear of the longest allowed consist, the head interval, and enough forward
intervals for discrete braking plus one movement tick and a one-block margin.
`count` is 1–64; `speed` .05–20 blocks/s; `decel` 2–5 blocks/s² rounded to .5.
Body length plus margins must fit the loop. Conservative windows can reserve the
entire loop at high speeds/long consists; this limits throughput and must be
refined before simultaneous controllers. There is no per-tick pathfinding.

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
section-stop adapter. While bound, route/geometry/profile/composition changes and
registry attachment are refused; automatic ordered service integration follows in
a later batch. Manual normal start/stop and signal holds remain available.

Before movement, the adapter computes the continuous body footprint and requires
ownership throughout it. It limits the next speed so the train can stop one block
before unowned track. Run intent survives this wait, so a later grant resumes
normal acceleration. It extends to the next shared plan and releases a resource
only after the complete tail leaves it. Old unentered locks omitted from the new
plan are released only with no pending transaction. A blocked request never
clears the old occupied rear. Authority worker scheduling remains bounded.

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

[TESTING.md](TESTING.md) describes the one-command nine-check real movement
scenario, including reload and cleanup. Uncertain test cleanup retains the domain;
`api/task/cleanup {task:I}` retries after original identity/pose are repaired.

Next: tighter windows and holding-area proof, multiple independent controllers,
shared physical IDs across route/direction variants, switch actuation under locks,
ordered service integration, network loading reference counts and server recovery.
Survival/manual track discovery follows backend validation. Fleet profiling remains
deferred; this batch makes no high-double-digit capacity claim.
