# Test cycle 18: real movement under authority

Cycle 17 passed. This batch connects real train movement to compiled authority
windows: exact braking before occupied track, automatic resumption, rolling grants
and whole-tail clearance. The report now counts automatic reloads explicitly.

Replace the pack, `/reload`, and run this in Creative with your existing
**20-cart train and assigned branch service**:

```mcfunction
/function railway:api/test/physical {train:TRAIN}
```

Keep the manual signal clear and configured speed at least 7.5. Leave the game
unpaused and inventories/controls alone until completion. No rebuilding or station
setup is needed. The train will move, wait at a protected boundary through a reload,
then resume until its last cart clears the section. Allow about **30–60 seconds**,
including initial braking/reload delays.

Expect **`state:"passed"`, `checks_passed:9`, `expected_checks:9`, `suite:18`,
`reloads_verified:1`, `expected_reloads:1`**. The reload count increments only after
an actual changed load epoch is observed. The original service/profile and traffic
setting are restored; the train stays held. Report the completion message.

No manual backend or visual checks are requested. Progress/cancellation use
`api/task/status {task:TASK}` and `api/task/cancel {task:TASK}`. Completion is compact;
status includes individual checks. The optional combined `api/test/start` has
43 checks/four verified reloads; the older focused `api/test/authority` retains
26 checks/two verified reloads. Neither is required for this handoff.

## Automatic coverage and cleanup

The nine assertions cover compilation, initial whole-consist ownership, exact
protected-boundary stopping, retained footprint ownership, reload persistence,
automatic resume, whole-tail release, rolling handover, and stationary/cargo checks.
The existing real train uses a task-owned temporary authority network; a logical
peer occupies one upcoming section. No carts, registrations or terrain are created.
The runner requires one active controller; this does not test simultaneous moving
trains, shared track across different routes, physical switches or fleet capacity.

Healthy completion/cancellation holds the train, removes only its own temporary
network and restores the original service. If a cart is missing or controller
origin/pose is uncertain, it retains the network and leases rather than freeing
potentially occupied track. A report with `physical_cleanup_pending:1b` /
`needs_manual:1b` requires repairing the original members/origin/pose, then:

```mcfunction
/function railway:api/task/cleanup {task:TASK}
```

Do not rebuild carts as automatic recovery: original UUIDs and cargo must survive.
The retry records `cleanup_completed` without changing a failed test into a pass.
See [PHYSICAL.md](PHYSICAL.md) for the operator API and restrictions.

## Offline verification

```sh
python tools/testing/test_backend.py
python tools/testing/test_authority.py
python tools/testing/test_handover.py
python tools/testing/test_macro_guards.py
python tools/testing/test_physical.py
```

The shipped-source interpreter covers 1/20/64 carts, focused/full scenarios,
36 independently checked braking/consist envelopes, all seven physical-stage
cancellation checkpoints, missing members, moved origins and repair/cleanup.
Logical authority tests retain queue/ownership/replay and interleaving coverage.
The interpreter also rejects the indexed NBT syntax that caused cycle 16's stall
before any function body runs. It does not validate Minecraft parsing, riders,
rendering or filesystem crash consistency; the automated in-game gate is required.
Python and Markdown files are ignored by Minecraft.
