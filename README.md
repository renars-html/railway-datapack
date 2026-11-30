# Railway datapack

Minecraft Java **26.3**, data pack format **121.0**. Operator-driven backend in
active development. See [ROADMAP.md](ROADMAP.md) and the current automatic test in
[TESTING.md](TESTING.md). No Python, build step or dependencies are needed to run.

## Installation

Replace the pack folder in your world's datapacks directory, with pack.mcmeta at
its root. Run `/reload` and `/datapack list enabled`. Replacing instead of merging
removes obsolete functions. A ZIP with pack.mcmeta/data at its root also works.

## Backend

Persistent train/member/controller UUIDs, explicit membership, 1–64 normal/chest
cart compositions, fractional movement, physical speed/rates, manual/signal holds,
service/emergency control, saved train-center stations, immutable graphs and
waypoint-aware Dijkstra, shared geometry compilation, automatic ordered service,
profile caches, persistent fixture loading, revalidated automatic recovery,
conditional section stops, shared conflict reservation APIs and a persistent
one-command regression runner.

Function namespaces: `api/train/` for train operations, `api/route/` for service
routes, `api/graph/` and `api/path/` for topology/geometry, `api/network/` for fixture
loading, `api/task/` for task status/cancellation, `api/test/` for Creative regression,
`api/traffic/` for prototype section controls, `api/conflict/` for shared spatial
maps, `api/authority/` for shared
resource reservations, `dev/` for fixtures, and `internal/`
for implementation. These remain
operator APIs; ownership enforcement and survival interactions are future work.

The track geometry is generated/stored; physical rail edits do not reroute trains.
The small/large/branch builders are destructive test fixtures (documented in prior
tests). The branch fixture uses a 76×36×6 volume; old terrain cannot be restored.
The original fixture/section-stop adapter remains single-controller. Version-2
physical authority now permits **two same-direction controllers on the same loop,
network and origin**, subject to disjoint admission capacity. It brakes before
unowned track, retains occupied rear resources through forward handovers and frees
them after the final cart clears. Compatible ordered station service works while
bound. `api/train/deploy` reserves a complete admission window before placing an
existing unassigned consist on track. See [PHYSICAL.md](PHYSICAL.md). Different
paths/directions/networks, physical switch actuation and broader fleet limits
remain future work.

## Current controls

- `configure_motion {train:T,speed:7.5,accel:2.5,decel:2.5}` uses blocks/s and
  blocks/s². Default speed 7.5, max ~20; rates round to .5 and clamp to 2–5.
- `start`, `stop`, `emergency_start`, `emergency_stop`, `set_signal` and `inspect`
  control/query the train. Override jumps to max and bypasses operational holds;
  normal start/stop restores normal rules. There is no separate emergency release.
- `spawn` / `rebuild` create grouped normal/chest compositions. Rebuild retires the
  old ID, preserves/parks loaded survivors and cargo, and returns a new train ID.
- `assign_path` / `clear_path` select shared compiled closed geometry. `clear_route`
  is required before changing a service route's geometry.

Graph paths and service-route IDs are different resources. After path creation,
compile_geometry creates shared movement frames. Register centers using
`dev/path_station_here {path:P,station:S}`; `api/route/create_path` snapshots those
stations and the selected path/profile. `assign_route` starts ordered service on
an already matching path. The legacy `dev/station_here` / `api/route/create`
continue to support the default loop. TESTING.md contains complete commands.

Reload/quit now automatically restores eligible normal running intent after
readiness checks; manual stops and emergency states stay held. Dwell time freezes
during recovery/manual pause. Missing/invalid readiness eventually faults without
spawning replacements. Native fixture loading tickets persist and are released
only when pack-owned; see [PERFORMANCE.md](PERFORMANCE.md). Server/disconnect and
crash consistency are not yet validated. Fleet profiling is deferred.

All human documentation uses .md and development tools use .py, which Minecraft
ignores. Only actual runtime resources use .mcfunction, resource .json and
pack.mcmeta; resource directories use singular names such as function.

## Faster regression tests

With the existing branch fixture, compiled path and two-stop service still
assigned, use Creative mode and run `railway:api/test/start {train:T}`. It drives
the station/reload/traffic/control checks and reports pass/fail automatically;
follow [TESTING.md](TESTING.md) for the short acceptance gate. Reports survive
reload and are available through `api/task/status {task:I}`; `api/task/cancel`
holds and restores the original service. Existing cargo is compared, never reset.

`api/route/copy {route:R,dwell:200}` makes a ready immutable service copy with a
new ID and dwell, reusing the existing geometry and braking cache. This is also
used by the test adapter. Generic task status and guarded actions are groundwork
for later survival menus; the regression API remains Creative/operator-only.

Developers can run `python tools/testing/test_backend.py` without dependencies.
It executes actual function sources in a limited command interpreter, including
1/20/64-cart task scenarios. Minecraft command parsing, rendering and riders still
require the in-game gate. Diagnostic assertions add work only while a task runs.

Backend/command acceptance uses automated in-Minecraft scenarios for every batch;
manual checks are reserved for survival UI and final player interactions.
The passed fleet command is `api/test/fleet {train:T}`: 12 checks and one
verified reload with two real trains. It creates one reusable empty 20-cart peer,
then parks it after healthy cleanup; original cargo/membership are preserved.
`api/test/physical` retains 18 movement/service checks and two reloads;
`api/test/authority` retains 26 logical reservation checks/two reloads;
`api/test/start` retains the combined 52 checks/five reloads. Suite 22 reports
`reloads_verified` only after observed load epoch changes. Follow
[TESTING.md](TESTING.md) for the short acceptance gate.

See [AUTHORITY.md](AUTHORITY.md) for reservations. Handovers retain the occupied
rear and have priority over new admissions. The new scenario tests two real
controllers on one declared simple loop; opposing traffic, cross-route mapping,
physical switches and fleet capacity remain unvalidated. Developers can run
`tools/testing/test_fleet.py`, `test_deploy.py` plus the existing backend/authority/handover/macro/
physical/profile suites. Offline checks cover repeated peer reuse, stage-by-stage
cancellation and retaining ownership through missing carts or uncertain origins.

`api/route/reprofile {route:R,speed:7.5,accel:2.5,decel:2.5,dwell:60}` creates a new
immutable service variant, preserving the original station snapshots and geometry.
It compiles/reuses shared profile caches in bounded jobs. It does not reread
possibly moved/deleted station registrations or alter trains using the source.
A bound train may assign the ready variant while stopped if speed/braking/geometry
fit its compiled authority limits; clearing service retains its track ownership.

Cycle 21 fixes the suite-20 initial placement failure: native integer-coordinate
centering shifted the peer origin and fault holding shifted the carts. Deployment,
freeze and parking now use relative offsets from an explicit decimal origin and
preserve stored coordinate fractions. Selected geometry is loaded before progress
normalization. For the reported retained run, update/reload and use
`api/test/retry {task:8}`; it verifies owned destinations and original UUIDs,
realigns existing members and automatically reruns the fleet test. See
[TESTING.md](TESTING.md). `test_positions.py` reproduces and repairs the actual IDs;
no replacement carts or inventory snapshots are written during recovery.

The current gate is `api/test/conflicts {train:T}`: 12 checks/one verified reload,
with the train held. A bounded compiler creates reusable shared spatial conflict
IDs across two path geometries, including different directed edges occupying the
same space. Ready maps cache by canonical path pair and import into empty authority
domains. No mixed-route movement or switch actuation is enabled yet. See
[CONFLICTS.md](CONFLICTS.md) and [TESTING.md](TESTING.md). The cycle-21 recovery and
two-real-train gate passed in Minecraft; `test_conflicts.py` covers the new backend.
