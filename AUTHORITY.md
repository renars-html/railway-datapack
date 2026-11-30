# Shared conflict authority backend

This module is a command-level reservation service. The opt-in
[physical adapter](PHYSICAL.md) now connects it to one real moving train on a
simple compiled loop. It computes stopping windows and whole-tail callbacks;
physical switch actuation and multiple moving controllers remain future work.
The old geometry-scoped section-stop adapter remains available for unbound trains.

A network defines one physical conflict domain. Every plan using the same piece
of track, in either direction, must refer to the **same resource ID**. Crossings,
junctions and their exits must be grouped conservatively by the future network
compiler. Registering overlapping track as separate networks would lose that
relationship; automatic rail discovery and spatial conflict compilation are not
implemented yet. Operators currently declare these mappings explicitly.

## Data and invariants

Storage `railway:authority` holds immutable sealed network definitions and mutable
client/queue/ownership records. Definitions are separate from sampled train
geometry. Plans are short shared resource lists, not copied paths or per-tick
pathfinding. Runtime resources may contain:

- `owner`: registered train ID, or zero when free.
- `occupied`: whether that owner's consist has entered and its tail has not cleared.
- `setting`: reserved junction setting (0/1), or -1 for track/free resources.

Every plan includes its complete safe authority and ends with a track holding/exit
resource. This structural check does not establish physical exit length; the
physical compiler must prove adequate stopping room for the train/profile. The
current loop compiler does this only within its declared caps.
Requests are serialized. Availability is checked for the entire list before any
resource is claimed. Denied requests acquire nothing. Junction ownership is
exclusive even when two requests ask for the same setting.

An initial `request` admits an idle client. An `extend` request keeps the current
plan and its entire held footprint while requesting the next plan. On success,
new resources are merged into the grant; omitted old resources remain reserved
until explicit tail clearance, or `release_unused` for an unentered resource
absent from the new plan. An occupied overlap is preserved, not reset. Repeating
the current plan is idempotent only when all of its resources are still owned;
a partially cleared plan is queued again to reacquire its released prefix.

There are two bounded FIFO queues: initial admissions (32) and owner handovers
(128, one pending extension per registered client). Handovers have priority so
waiting newcomers cannot prevent an owner from reserving its exit, even when the
entry queue is full. Tickets share a monotonic counter but FIFO applies within
each queue. A blocked or suspended handover head retains its place and prevents
all later grants until it can proceed. Otherwise, one entry head is considered.

This policy is conservative. Head-of-line blocking remains possible among
handovers, continuous handovers may delay new admission, and poorly designed
holding regions can still deadlock. It is not a general deadlock-free or fair
network scheduler. Geometry-aware holding areas and eventual throughput profiling
remain required before production shared-track use.

Entry requires a granted owner. Explicit tail clearance releases that resource,
including its junction setting, while remaining resources/exit stay reserved.
Releasing an entire authority requires no occupied resources and no pending
extension. Changing an already-owned junction setting is refused, even when
unoccupied; first release an omitted, unentered lock explicitly.
Suspension retains all ownership and occupancy. Missing selectors never release
anything. Public resume checks actual loaded UUID membership and controller/cache
readiness. The physical adapter additionally checks its bound geometry, origin,
profile caps and occupied footprint before allowing movement. The low-level tail-clear callback is trusted operator/runtime input,
not a player proof or a survival-facing interaction.

A `granting` journal precedes initial resource writes; an extension uses
`client.pending.state:"granting"` while retaining `client.plan` and old ownership.
During this partial-commit state, entry, tail clearance, cancellation and
suspension are refused. Replaying the head finishes the merge without resetting
occupancy or changing owned junction settings. A queue head is removed only after
the full commit. `last_extension` retains the latest grant/cancel/abort result.

Cancelling a queued extension invalidates only its ticket; the old plan and all
held resources survive. A newer request cannot be mistaken for that stale ticket.
Suspending a queued extension preserves its pending record and queue position.
Resume requires loaded train readiness and allows the same ticket to proceed.
If the last old resource clears while an extension is pending, the pending
request stays reachable; cancellation then returns the empty client to idle.
Unknown/retired clients are suspended and their pending intent is aborted while
even partially committed resource ownership remains held.

Reload preserves tickets, grants, occupancy, settings and pending handovers.
Legacy networks gain an empty handover queue lazily, without resetting their old
owners or tickets. This is command-level replay/reconciliation, not an atomic
filesystem transaction or a crash-consistency guarantee across world files.

The network profile must match current fixture geometry for new admission, entry,
tail clearance and resume. A mismatch retains ownership and prevents progress.
A stopped service does not automatically release track under its consist.

## Operator functions

All functions use the `railway:api/authority/` prefix. IDs are integers. These are
trusted backend operations, not survival permissions. The physical runtime drives
these callbacks for its own bound train; arbitrary operator callbacks remain trusted.

| Function | Arguments / behavior |
| --- | --- |
| `create` | No arguments. Returns a new draft network ID in `railway:api result.network`. |
| `add_resource` | `{network:N,resource:1,junction:0}`; resource 1–64, junction 0/1. |
| `add_plan` | `{network:N,plan:1,requirements:[{resource:1,setting:-1},{resource:2,setting:0},{resource:3,setting:-1}]}`; plan 1–32, unique resources, 1–16 requirements, ending in non-junction track. |
| `seal` | `{network:N}` freezes definitions and schedules bounded request processing. |
| `register` | `{network:N,train:T}` binds an existing non-retired registry train as a client. |
| `request` | `{network:N,train:T,plan:P}` queues an idle client; same queued/granted plan is idempotent. Result includes state and ticket. |
| `extend` | `{network:N,train:T,plan:P}` queues the next plan for a granted owner. Returns the unchanged current grant plus `pending` until the entire extension commits. Same pending plan is idempotent. |
| `cancel_extension` | `{network:N,train:T}` cancels a queued extension and retains the old authority. Committing extensions cannot be cancelled. |
| `release_unused` | `{network:N,train:T,resource:R}` releases an owned, unoccupied resource omitted from the current plan; refused while any extension is pending. |
| `cancel` | `{network:N,train:T}` cancels an ungranted queued request. Its stale ticket is safely discarded by the worker. |
| `enter` | `{network:N,train:T,resource:R}` marks a granted owner's resource occupied. |
| `tail_clear` | `{network:N,train:T,resource:R}` releases an occupied resource after the entire tail clears. Last resource release returns the client to idle only if no handover is pending. |
| `release` | `{network:N,train:T}` releases an unentered granted authority; occupied/suspended clients and pending extensions are refused. |
| `suspend` | `{network:N,train:T}` retains ownership but blocks entry/release. Cannot interrupt a committing transaction. |
| `resume` | `{network:N,train:T}` requires loaded train/controller readiness, then restores its held grant or returns to idle if it owns nothing. A suspended initial request must be requested again; a suspended handover retains its ticket and intent. |
| `status` | `{network:N}` returns/prints bounded definitions, clients, queue and resource states. |

All operations expose `railway:api result.ok` and return success/failure. Definition
changes after sealing, duplicate resources, missing exits, invalid settings,
unknown clients, conflicting owners and out-of-range/non-integer IDs are rejected.

Limits: 64 resources, 32 plans, 16 requirements per plan, 128 registered clients,
32 initial requests, 128 handovers, and 16 scheduled runtime networks. A single network is visited
per tick in round-robin order and at most one queue head is processed per visit.
Idle visits avoid resource/entity scans. Backpressure is explicit; queue capacity
is not a promised active-fleet capacity. Broader traffic throughput/fleet profiling
remains deferred.

## Automated acceptance

Cycle 17's logical gate and cycle 18's real single-train physical gate passed in Minecraft. Suite 19 keeps
`api/test/authority {train:T}` at 26 checks/two reloads and adds
`api/test/physical {train:T}` at 18 checks/two reloads. The combined
`api/test/start` has 52 checks/five reloads. Reports include `reloads_verified`,
counted only after an observed epoch change. See [TESTING.md](TESTING.md).

Logical cases use isolated clients without real registrations. The physical
scenario binds the existing real train to a task-owned network and uses a logical
obstacle to withhold one section. It checks exact boundary braking, retained
ownership across reload, automatic resume, rolling handover and whole-tail
release. The expanded gate also proves a cleared rear can be claimed by a
logical peer, then tests compatible ordered station service, dwell reload and
independent departure holds. No carts/terrain are created. Healthy cleanup deletes only the matching
test network and restores the held original service/profile. If physical identity,
membership or pose is uncertain, cleanup retains that domain and its leases;
`api/task/cleanup` retries after repair. Runtime/other tasks' networks are protected.
Public writes to test networks are refused outside a task action.

These assertions do not demonstrate simultaneous physical trains. Shared spatial
conflict mapping and physical switch actuation remain required. The command-level
service alone cannot establish that independently declared IDs describe the same
track or adequate multi-train holding regions.

`python tools/testing/test_handover.py` interrupts the actual extension after each
of its 12 persistent write/removal checkpoints and verifies replay, 2,000
interleavings and legacy migration. `test_physical.py` checks 36 admission/rolling envelope
combinations plus 1/20/64-cart motion, cancellation and uncertain-identity cleanup.
`test_profiles.py` checks immutable service variants, rejection of incompatible
bound profiles, and an authority stop before a farther station followed by exact
station arrival.
These are deterministic interpreter tests, not Minecraft parser or filesystem
crash-consistency guarantees.
