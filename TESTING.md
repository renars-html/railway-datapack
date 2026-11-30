# Test cycle 16: automatic authority handover

Cycle 15 passed. Update the pack, `/reload`, and use the same focused command in
Creative with your existing **20-cart train and assigned branch service**:

```mcfunction
/function railway:api/test/authority {train:TRAIN}
```

Keep the manual signal clear, speed at least 7.5, and leave inventories/controls
alone until completion. No rebuilding or station setup is needed. Expect
**`state:"passed"`, `checks_passed:26`, `expected_checks:26`, `suite:16`**.
There are **two automatic reloads**, normally finishing in about 10–20 seconds
plus any initial braking/reload delay. The original service/profile and traffic
setting are restored; the train stays held. Report the completion message.

No manual backend or visual tests are requested. Progress/cancellation still use
`api/task/status {task:TASK}` and `api/task/cancel {task:TASK}`. Completion is compact;
status includes individual checks and the failing authority case when relevant.
The full `api/test/start {train:TRAIN}` integration suite remains available with
34 checks and three reloads; it is not required for this handoff.

## New automatic coverage

The focused suite retains all prior reservation checks and adds:

- Handover admission when all 32 ordinary queue slots are full.
- Repeated-plan refill after tail-cleared resources, without phantom new tickets
  for an already complete grant.
- Refusing an owned junction setting change and unsafe unused-resource release.
- Retaining the old plan/occupied rear when the next grant is blocked or cancelled.
- Rejecting stale cancelled tickets after a newer extension is queued.
- Replaying a partial extension while preserving its occupied overlap; callbacks
  cannot move/release resources during the partial-commit state.
- Preserving a suspended handover's ticket and occupied footprint across reload,
  then completing the same request after readiness returns.
- Releasing old locks only when appropriate, allowing waiting admissions to proceed.

Clients are logical actors in a task-owned isolated network. The real train is
held and its membership/cargo protected. No train/cart spawning, registration
changes or terrain edits occur. Physical interval mapping, stopping envelopes,
multiple moving controllers and actual switch actuation remain subsequent work;
this is not a physical multi-train safety or fleet-capacity test.

Cancellation/failure holds the train and deletes only its temporary network.
Unknown/retired clients never free their held resources automatically. Suspending
a pending handover retains its queue head and can block later admissions until
resume/repair; complex reservation cycles are not automatically resolved.

## Offline verification

```sh
python tools/testing/test_backend.py
python tools/testing/test_authority.py
python tools/testing/test_handover.py
```

The shipped-source interpreter covers 1/20/64 carts, focused/full scenarios,
cleanup, queue/ownership invariants, migration, 1,600 baseline and 2,000 handover
interleavings. Handover replay is tested after every one of its 12 persistent
write/removal checkpoints. These tests are not a Minecraft parser, physics engine
or filesystem crash-consistency guarantee. The automated in-game scenario remains
the acceptance gate. Python and Markdown files are ignored by Minecraft.
