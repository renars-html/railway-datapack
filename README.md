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
`api/traffic/` for prototype section controls, `api/authority/` for shared
resource reservations, `dev/` for fixtures, and `internal/`
for implementation. These remain
operator APIs; ownership enforcement and survival interactions are future work.

The track geometry is generated/stored; physical rail edits do not reroute trains.
The small/large/branch builders are destructive test fixtures (documented in prior
tests). The branch fixture uses a 76×36×6 volume; old terrain cannot be restored.
The current movement harness permits one active controller and sets fixture
switches only while stopped/unoccupied. The shared reservation service now has an
opt-in physical adapter: compile eight reusable authority windows for a simple
closed path, bind a stopped train, then stop before unowned track, resume on a
grant and release resources after the whole tail clears. Initial admission covers
the whole consist; rolling grants cover the head/forward braking area and retain
the already-owned occupied rear. Compatible ordered station service now works
while bound. See
[PHYSICAL.md](PHYSICAL.md). Multiple moving controllers, cross-route resource
mapping and physical switch actuation remain subsequent work.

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
The current focused command is `api/test/physical {train:T}`: 18 checks and two
verified automatic reloads while the real train moves. `api/test/authority` retains
26 logical reservation checks and two reloads; `api/test/start` runs the combined
52 checks and five reloads. Suite 19 reports `reloads_verified` alongside
`expected_reloads`, incrementing only after the runner observes a changed load
epoch. Follow [TESTING.md](TESTING.md) for the short acceptance gate.

See [AUTHORITY.md](AUTHORITY.md) for the reservation API. `extend` retains the
current plan and occupied rear until the whole next grant is available; handovers
have priority over new admissions. These checks do not demonstrate simultaneous
physical trains or fleet capacity. Developers can also run
`tools/testing/test_authority.py`, `test_handover.py`, `test_macro_guards.py`,
`test_physical.py` and `test_profiles.py` with Python. These cover compiled
envelopes, service profiles, motion/reload/cleanup with 1/20/64 carts, cancellation
at every physical stage and retaining ownership when membership/origin is uncertain.

`api/route/reprofile {route:R,speed:7.5,accel:2.5,decel:2.5,dwell:60}` creates a new
immutable service variant, preserving the original station snapshots and geometry.
It compiles/reuses shared profile caches in bounded jobs. It does not reread
possibly moved/deleted station registrations or alter trains using the source.
A bound train may assign the ready variant while stopped if speed/braking/geometry
fit its compiled authority limits; clearing service retains its track ownership.
