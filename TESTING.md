# Test cycle 15: automatic shared-conflict authority checks

Cycle 14 passed. Automated scenarios are now the standard for **all backend and
command testing**. No manual backend checklist is needed for this batch.

Update the pack and `/reload`, then run the focused scenario in Creative:

```mcfunction
/function railway:api/test/authority {train:TRAIN}
```

Reuse your existing **20-cart train, compiled branch path and assigned two-stop
service**, speed at least 7.5, with a clear signal and no emergency override.
No fixture rebuild or station setup is needed. Leave the game unpaused and avoid
changing inventories or controls until it finishes (usually 5–15 seconds; it
first brakes if the train is moving).

Expect **`state:"passed"`, `checks_passed:17`, `expected_checks:17`, `scope:"authority"`, `suite:15`**.
The focused runner performs **one reload** automatically. The original service/profile
and traffic setting are restored, and the train stays held. Report the completion
message; on failure it includes the phase/error and authority case if applicable.
No additional riding/visual test is requested because this batch changes backend
reservation logic, not final player interactions.

Progress and cancellation remain:

```mcfunction
/function railway:api/task/status {task:TASK}
/function railway:api/task/cancel {task:TASK}
```

Completion now prints a compact report; status retains the full list of checks.
Manual stop/emergency stop takes priority and cancels. Other edits cancel and must
be retried after cleanup. Missing members never cause replacement carts or cargo
reconstruction. Unavailable controllers suspend the journal until restored.

## What is automated

For full integration testing, `api/test/start {train:TRAIN}` still runs all 25
checks and two reloads (roughly 2–4 minutes). It is not required for this handoff.

The eight prior full-suite checks cover ordered exact station centers, reload during dwell,
automatic departure, occupied-section braking/resume, signal/manual holds,
emergency control and unchanged membership/cargo/server positions.

The focused scenario runs the seventeen new checks in an isolated, task-owned reservation network with
**logical opposing clients**. They cover:

- Shared physical resource IDs, opposing plans and immutable definitions.
- Complete authority including an exit, with no partial claims on denial.
- Strict FIFO admission, idempotent requests, cancellation and ticket identity.
- Occupancy, tail clearance and junction setting lock lifetime.
- Retained suspended ownership and queued tickets across its real reload.
- Replaying an interrupted grant and bounded queue backpressure.
- Removing only the task-owned temporary fixture on completion/cancellation.

The logical clients do not spawn trains/carts or alter real train registrations.
The new authority service does not yet control physical motion or switches; this
is not a simultaneous-moving-train or capacity test. Physical interval mapping,
stopping-envelope admission and multiple active controllers are next. See
[AUTHORITY.md](AUTHORITY.md) for the backend interfaces and precise limits.

## Offline checks

```sh
python tools/testing/test_backend.py
python tools/testing/test_authority.py
```

The stdlib-only interpreter executes shipped function sources: full scenarios
with 1/20/64 carts; seven maximum-speed braking profiles; cancellation/failure
cleanup; strict API input, FIFO, ownership, replay and scheduler invariants; and
1,600 interleaved reservation operations. It uses structural equality for NBT
writes and subset matching only for predicates. It is deliberately not a complete
Minecraft emulator. Command parsing, actual reload timing and eventual final
player interactions still require Minecraft validation. Python and Markdown
artifacts are ignored by Minecraft.
