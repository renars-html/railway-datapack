# Test cycle 22: shared physical conflict maps

Cycle 21 passed. This batch identifies shared track across different route
geometries and imports those IDs into the reservation backend. It is the next
creation-time step before mixed-route movement and locked switch control.

Replace the pack, `/reload`, then run in Creative with your existing **20-cart
train and assigned ready branch service** at speed at least 7.5, signal clear and
no other compiler:

```mcfunction
/function railway:api/test/conflicts {train:TRAIN}
```

Use your existing train ID (9 in the last reported run). No rebuilding, manual
station setup or cleanup is needed. Leave the game unpaused and controls/inventories
alone. Allow **15–30 seconds** initially; repeat runs reuse the geometry/map cache
and normally finish in **5–10 seconds**, including reload delay.

Expect **`state:"passed"`, `checks_passed:12`, `expected_checks:12`, `suite:22`,
`reloads_verified:1`, `expected_reloads:1`**. The report names `map`, `alternate_path`
and `map_cells`. First compilation should report `reload_mode:"compiling"`; cached
repeat runs use `"ready_cache"`. Report the completion message.

Your train stays held throughout, with its service restored held at completion.
The existing parked peer is untouched. No carts are created, rebuilt or moved to
another path, and no rail blocks/switches change. These assertions use logical
reservation clients over a map derived from the two real cached geometries;
this is not a mixed-route moving-train or physical-switch test.

## Automatic coverage

The twelve checks cover alternate geometry readiness, accepted compilation,
reload-safe progress, bounded ready publication, shared/private physical cells,
canonical cache reuse, guarded authority import, refusing the old movement layout,
independent private-region admission, shared-region exclusion without partial
claims, transfer after the explicit tail-clear callback, and original held
UUID/server-pose/cargo preservation.

Compilation has a fixed per-tick quota and publishes only validated complete
maps. The current fixture normally creates 40 conservative cells at tile size 12.
Cancellation holds/restores the train, cancels only a map job newly created by
that task and removes only its isolated authority network. Read-only topology/
geometry assets already queued may finish in their normal bounded workers; ready
shared caches remain available for reuse. No unknown physical ownership is freed.

Status/cancellation remain `api/task/status {task:TASK}` and
`api/task/cancel {task:TASK}`. A failure report includes the map and its compile
error/cursor where applicable; `api/conflict/status {map:MAP}` gives a bounded
summary. No manual visual/backend checks are requested.

Previous commands/counts are unchanged: fleet 12 checks/one reload,
physical/service 18/two, logical authority 26/two, combined 52/five. They now use
suite 22 and do not include the new conflict-map gate. The suite-20 repair command
remains available for historical retained failures; it is unnecessary after your
successful recovery.

## Offline verification

```sh
python tools/testing/test_conflicts.py
python tools/testing/test_backend.py
python tools/testing/test_positions.py
python tools/testing/test_macro_guards.py
python tools/testing/test_authority.py
python tools/testing/test_handover.py
```

The new suite independently computes swept cells and checks all 3,410 actual
movement kernels plus native cart envelopes, shared/private IDs and reverse-edge
aliasing. It drops transient compiler scores across reload, tests cancellation,
profile/source changes, discontinuity, malformed vectors, resource limits,
rejected helpers and atomic import. It also executes all task assertions, cache
repeat mode, cancellation at every new phase, and 1/20/64-cart held scenarios at
negative/fractional origins. Existing movement, repair and authority regressions
remain required. The interpreter is not a Minecraft parser, physics engine or
filesystem crash-consistency guarantee. Markdown/Python are ignored by Minecraft.
