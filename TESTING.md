# Test cycle 21: recover and retry the placement failure

The suite-20 failure is reproduced: after two checks, an integer-coordinate macro
shifted the peer by half a block. The same issue in fault holding displaced both
trains. This patch fixes deployment, freeze and parking coordinates, selects the
correct geometry before normalizing progress, suppresses repeated fault messages
and adds guarded recovery for your retained task.

Replace the pack and `/reload`. **Keep both existing trains**; do not rebuild,
destroy or manually reposition them. In Creative, with their chunks loaded, run:

```mcfunction
/function railway:api/test/retry {task:8}
```

This uses the task number in your screenshot. It validates the original UUIDs,
saved origin, deployment journal and already-owned destinations, realigns the
existing carts, cleans up the old domain and automatically starts the fleet test
again using train 9 and its existing peer 10. It does not spawn replacements or
write inventory contents. Keep the game unpaused and leave controls/inventories
alone for about **60–90 seconds**. No separate cleanup or setup commands are needed.

Expect the **new** completion report to show **`state:"passed"`, `checks_passed:12`,
`expected_checks:12`, `suite:21`, `reloads_verified:1`, `expected_reloads:1`**.
The original service is restored held afterward; the same peer is parked 20 blocks
above the shared origin for reuse. Report the completion message. Task 8 stays a
historical failure and separately records `placement_repaired`, `repair_suite:21`
and `cleanup_completed`; the retry has a new task ID.

If a prerequisite is missing, retry prints `Retry held` with its recovery stage,
keeps reservations, and does not invent missing members. Report that message rather
than rebuilding carts. If testing from a clean world with no retained task, the
normal entry remains `api/test/fleet {train:TRAIN}` with the existing 20-cart train
on its ready branch service. Previous scopes/counts are unchanged; all use suite 21.

## Automatic coverage

The fleet scenario retains all 12 assertions: shared layout, original binding,
reserved peer placement, exact following stop, disjoint occupied footprints, held
leader tail, both reload intents, automatic following restart, real whole-tail
transfer, both trains completing a circuit, independent holds and original
UUID/server-pose/cargo preservation. Cancellation/status still use
`api/task/cancel {task:TASK}` and `api/task/status {task:TASK}`.

Only known suite-20 initial-placement failures receive automatic position repair.
Both complete destination footprints must already belong to their original train,
and the saved origin must still match the fixture. The generic
`api/task/cleanup {task:TASK}` remains available after repairing other failures.
Unknown ownership, missing members, changed fixtures and unexpected peer riders
retain leases. No terrain changes or replacement-member spawning occur.

This gate covers two same-direction trains on one declared loop. Opposing traffic,
cross-route conflict mapping, physical switches, independent domains, general
holding/deadlock proof and fleet capacity remain future gates. Paired 64-cart
admission is too large for this short fixture; single-train 64-cart support remains.

## Offline verification

```sh
python tools/testing/test_positions.py
python tools/testing/test_fleet.py
python tools/testing/test_fleet_guards.py
python tools/testing/test_deploy.py
python tools/testing/test_backend.py
python tools/testing/test_physical.py
python tools/testing/test_profiles.py
python tools/testing/test_macro_guards.py
```

The position regression models native numeric macro formatting and integer vector
centering, uses different base/selected loop lengths, and verifies all eight
placement sections at negative/integer/fractional origins. It recreates the exact
reported IDs and two-check failure, then repairs/retries it through all 12 checks
and a reload with identical UUIDs and cargo. Unsafe recovery inputs cannot move
entities, release leases or spawn replacements. Existing suites retain cancellation,
partial/unavailable members, rejected helpers, 1/20/64-cart single-train operation
and reservation invariants. The interpreter remains a limited command model,
not a Minecraft parser, native physics engine or crash-consistency guarantee.
Markdown and Python development artifacts are ignored by Minecraft.
