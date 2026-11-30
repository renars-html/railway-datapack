# Test cycle 19: rolling reservations and station service

Cycle 18 passed. This batch removes unnecessary rear reservations from new rolling
grants and connects bound trains to compatible ordered station service.

Replace the pack, `/reload`, and run the **same command** in Creative with your
existing **20-cart train and assigned branch service**:

```mcfunction
/function railway:api/test/physical {train:TRAIN}
```

Keep the manual signal clear and configured speed at least 7.5. Leave the game
unpaused and inventories/controls alone until completion. No rebuilding or station
setup is needed. Allow **60–120 seconds**: the test now runs station service after
its protected-boundary stop and tail-clear checks.

Expect **`state:"passed"`, `checks_passed:18`, `expected_checks:18`, `suite:19`,
`reloads_verified:2`, `expected_reloads:2`**. One reload occurs at the authority
hold and one during bound station dwell. Each count requires an observed epoch
change. Original service/profile and traffic settings are restored; the train stays
held. Report the completion message.

No manual backend or visual checks are requested. Progress/cancellation use
`api/task/status {task:TASK}` and `api/task/cancel {task:TASK}`. Completion is compact;
status includes individual checks. Optional `api/test/start` has 52 checks/five
verified reloads; `api/test/authority` retains 26 checks/two verified reloads.
Neither is required for this handoff.

## Automatic coverage and cleanup

The scenario retains the nine cycle-18 checks: compilation, initial whole-consist
ownership, exact protected-boundary stopping, retained footprint ownership, reload
persistence, automatic resume, whole-tail release, rolling handover, stationary/cargo
checks. It now additionally:

- Grants the cleared rear to a logical peer while the real train remains ready.
- Builds an immutable service variant and assigns it within authority limits.
- Stops the train center exactly at a station while bound.
- Reloads during dwell and verifies retained position, order and running intent.
- Holds departure past dwell with a signal, then with a separate manual stop.
- Resumes and arrives at the next station in order, with cargo/pose checks intact.

The existing real train uses a task-owned temporary network and logical obstacle.
No carts, registrations or terrain are created. Only one active controller is
admitted; this does not test simultaneous moving trains, overlapping route
resources, physical switches or fleet capacity.

Healthy completion/cancellation holds the train, removes only its own temporary
network and restores the original service/profile. If a cart is missing or
controller origin/pose is uncertain, it retains the network and leases rather than
freeing potentially occupied track. A report with `physical_cleanup_pending:1b` /
`needs_manual:1b` requires repairing original members/origin/pose, then:

```mcfunction
/function railway:api/task/cleanup {task:TASK}
```

Do not rebuild carts as automatic recovery: original UUIDs and cargo must survive.
The retry records `cleanup_completed` without changing a failed test into a pass.
The small compiled service variant remains available like other regression copies.
See [PHYSICAL.md](PHYSICAL.md) for operator APIs and restrictions.

## Offline verification

```sh
python tools/testing/test_backend.py
python tools/testing/test_authority.py
python tools/testing/test_handover.py
python tools/testing/test_macro_guards.py
python tools/testing/test_physical.py
python tools/testing/test_profiles.py
```

The shipped-source interpreter covers 1/20/64 carts, focused/full scenarios,
36 independently checked admission/rolling envelopes, all fifteen physical-stage
cancellation checkpoints, missing members, moved origins and repair/cleanup. Service-variant tests cover
saved station snapshots despite removed registrations, geometry cache keys, unsafe
profile rejection and a blocked authority approach before a farther exact station.
Logical authority tests retain queue/ownership/replay and interleaving coverage.
The interpreter also rejects the indexed NBT syntax that caused cycle 16's stall
before any function body runs. It does not validate Minecraft parsing, riders,
rendering or filesystem crash consistency; the automated in-game gate is required.
Python and Markdown files are ignored by Minecraft.
