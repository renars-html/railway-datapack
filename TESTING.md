# Test cycle 20: two real trains on shared authority

Cycle 19 passed. This batch adds two independent controllers on the same simple
loop and a reservation-before-placement API. The gate uses your existing train
and creates one reusable empty normal-cart test peer automatically.

Replace the pack, `/reload`, and run in Creative with your existing **20-cart train
and assigned branch service**, with no other active train or compiler:

```mcfunction
/function railway:api/test/fleet {train:TRAIN}
```

Keep the manual signal clear and configured service speed at least 7.5. Leave the
game unpaused and inventories/controls alone for about **60–90 seconds**. No train,
route or station setup is required. The peer is placed under a complete grant;
your train follows it, stops behind it, survives a reload, then restarts
automatically when the leader moves. Both complete a shared lap before stopping.

Expect **`state:"passed"`, `checks_passed:12`, `expected_checks:12`, `suite:20`,
`reloads_verified:1`, `expected_reloads:1`**. The report also names the peer and
network. Original service/profile/traffic are restored and your train stays held.
The empty test peer is parked in a grid 20 blocks above the shared origin and
reused with the same UUIDs on future runs. Report the completion message.

No manual backend or visual checks are requested. Progress/cancellation use
`api/task/status {task:TASK}` and `api/task/cancel {task:TASK}`. Editing either train
through public controls preempts the same task lease. Previous scopes remain
optional: physical/service 18 checks/two reloads, authority 26/two, combined 52/five.
They do not include the new fleet gate. All report `suite:20`.

## Automatic coverage and cleanup

The 12 checks cover shared layout creation, original binding, peer placement under
reservation, an exact following boundary stop, disjoint occupied footprints, held
leader tail resources, both reload intents, automatic following restart, real
whole-tail resource transfer, both trains completing a circuit, independent normal
holds, and original UUID/server-pose/cargo preservation.

Runtime assertions validate both UUID lists, current body ownership and occupied
flags; sparse server-position/cargo assertions run only during the task. Healthy
cleanup proves both consists before moving the empty peer off track, releases only
its matching temporary network and restores original service held. It creates no
replacement members and makes no terrain changes. Repeated runs reuse the existing
peer rather than accumulating trains.

Missing carts/controllers, changed origins/poses or unexpected peer riders retain
ownership instead of freeing potentially occupied track. Repair the original UUID
members/origin/pose, dismount any peer rider, then retry:

```mcfunction
/function railway:api/task/cleanup {task:TASK}
```

`physical_cleanup_pending:1b` / `needs_manual:1b` indicates this retained state.
The retry records `cleanup_completed` without changing a failed test to a pass.
Do not rebuild/destroy carts as automatic recovery. Missing pooled members also
require repair, not replacement spawning. See [PHYSICAL.md](PHYSICAL.md).

This gate tests two same-direction trains on one declared simple loop. It does not
prove opposing/cross-route conflict mapping, switch actuation, independent domains,
general deadlock freedom or fleet capacity. The current short fixture rejects two
64-cart admission envelopes before peer creation; prior single-train 64-cart support
is retained.

## Offline verification

```sh
python tools/testing/test_fleet.py
python tools/testing/test_deploy.py
python tools/testing/test_fleet_guards.py
python tools/testing/test_backend.py
python tools/testing/test_physical.py
python tools/testing/test_profiles.py
python tools/testing/test_macro_guards.py
```

The limited shipped-source interpreter covers two 20-cart controllers, repeated
peer UUID reuse, cancellation at every fleet stage, missing members, changed origin,
unexpected riders and explicit cleanup after repair. It also exercises 1+20 cart
counts and insufficient 64-cart paired-loop capacity. Deployment tests additionally verify preserved chest inventories, refusal of a
third controller, unchanged positions on denial and retained grants after a
non-executing placement helper. Rejected preparation/parking/safety helpers must
fail promptly or retain leases; they cannot free a peer still on track. Existing suites retain
1/20/64-cart single-train coverage, immutable profiles, braking envelopes, parsing
regressions and authority interleavings. These do not replace actual Minecraft
parsing, native riders/physics/rendering or filesystem crash tests. Markdown and
Python files are ignored by Minecraft.
