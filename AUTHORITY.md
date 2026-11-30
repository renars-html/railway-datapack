# Shared conflict authority backend

This module is a command-level reservation service. It does not yet drive moving
trains or actuate physical switches. The existing moving-train section-stop
prototype remains separate until the next integration milestone.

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
future geometry compiler must prove adequate stopping room for the train/profile.
Requests are serialized. Availability is checked for the entire list before any
resource is claimed. Denied requests acquire nothing. Junction ownership is
exclusive even when two requests ask for the same setting.

A client currently requests a new plan only from idle. Extending/handover while
its tail still occupies the old authority is not implemented. Moving integration
must carry that retained footprint into the next atomic envelope; it must never
release occupied exit track just to make another request possible.

Queued requests use monotonically increasing tickets and strict FIFO ordering.
A blocked head prevents overtaking, including disjoint requests. This deliberately
conservative initial policy gives deterministic order; it can reduce throughput.
Existing occupied/reserved regions may still deadlock if plans/holding regions
are designed badly. There is no general deadlock-freedom claim.

Entry requires a granted owner. Explicit tail clearance releases that resource,
including its junction setting, while remaining resources/exit stay reserved.
Releasing an entire authority is permitted only before any resource is occupied.
Suspension retains all ownership and occupancy. Missing selectors never release
anything. Public resume checks actual loaded UUID membership and controller/cache
readiness; later movement integration must also validate the physical stopping
envelope. The low-level tail-clear callback is trusted operator/runtime input,
not a player proof or a survival-facing interaction.

A `granting` journal state precedes resource writes. The FIFO head is removed only
after the full commit. A replay may reclaim the same client's unoccupied partial
commit; ordinary queued clients cannot reclaim unexplained stale ownership.
Reload preserves tickets, grants, occupancy and settings. This is command-level
replay/reconciliation, not an atomic filesystem transaction or a crash-consistency
guarantee across independent world files.

The network profile must match current fixture geometry for new admission, entry,
tail clearance and resume. A mismatch retains ownership and prevents progress.
A stopped service does not automatically release track under its consist.

## Operator functions

All functions use the `railway:api/authority/` prefix. IDs are integers. These are
trusted backend operations, not survival permissions or automatic movement.

| Function | Arguments / behavior |
| --- | --- |
| `create` | No arguments. Returns a new draft network ID in `railway:api result.network`. |
| `add_resource` | `{network:N,resource:1,junction:0}`; resource 1–64, junction 0/1. |
| `add_plan` | `{network:N,plan:1,requirements:[{resource:1,setting:-1},{resource:2,setting:0},{resource:3,setting:-1}]}`; plan 1–32, unique resources, 1–16 requirements, ending in non-junction track. |
| `seal` | `{network:N}` freezes definitions and schedules bounded request processing. |
| `register` | `{network:N,train:T}` binds an existing non-retired registry train as a client. |
| `request` | `{network:N,train:T,plan:P}` queues an idle client; same queued/granted plan is idempotent. Result includes state and ticket. |
| `cancel` | `{network:N,train:T}` cancels an ungranted queued request. Its stale ticket is safely discarded by the worker. |
| `enter` | `{network:N,train:T,resource:R}` marks a granted owner's resource occupied. |
| `tail_clear` | `{network:N,train:T,resource:R}` releases an occupied resource after the entire tail clears. Last resource release returns the client to idle. |
| `release` | `{network:N,train:T}` releases an unentered granted authority; occupied/suspended clients are refused. |
| `suspend` | `{network:N,train:T}` retains ownership but blocks entry/release. Cannot interrupt a committing transaction. |
| `resume` | `{network:N,train:T}` requires loaded train/controller readiness, then restores its held grant or returns to idle if it owns nothing. A suspended queued request must be requested again. |
| `status` | `{network:N}` returns/prints bounded definitions, clients, queue and resource states. |

All operations expose `railway:api result.ok` and return success/failure. Definition
changes after sealing, duplicate resources, missing exits, invalid settings,
unknown clients, conflicting owners and out-of-range/non-integer IDs are rejected.

Limits: 64 resources, 32 plans, 16 requirements per plan, 128 registered clients,
32 queued requests, and 16 scheduled runtime networks. A single network is visited
per tick in round-robin order and at most one queue head is processed per visit.
Idle visits avoid resource/entity scans. Backpressure is explicit; queue capacity
is not a promised active-fleet capacity. Broader traffic throughput/fleet profiling
remains deferred.

## Automated acceptance

`api/test/authority {train:T}` runs a focused 17-check scenario with one reload,
automatically holding/restoring the existing train. The full `api/test/start`
regression also includes this isolated scenario alongside the movement checks
(25 total checks, two reloads). Both use logical opposing clients. It tests shared conflicts, complete acquisition,
FIFO order, entry/tail release, junction lock lifetime, retained suspended
ownership, a real second reload, idempotence, cancellation, interrupted-commit
replay and queue limits. Test clients live only in a task-owned temporary network;
they do not create trains, carts or inventory. Cleanup deletes only that network
when its kind and owning task match. Runtime networks are never deleted by this
adapter. Public writes to a task-owned test network are refused outside a task
action, so operator edits cannot race its assertions. These assertions do not claim two physically moving trains are supported.
