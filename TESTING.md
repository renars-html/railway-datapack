# Test cycle 14: one-command regression

All cycle 13 tests passed. This batch adds a persistent automated regression task,
reusable route copies, and the first conditional following-section stops. **Reuse
it with the existing branch fixture, compiled path and assigned two-stop service;
no rebuilding or station placement is needed.** Fleet profiling remains deferred.

Replace the pack and `/reload`. Use Creative mode and your existing **20-cart**
train. Keep its compiled-path service assigned, with speed at least 7.5 blocks/s,
a clear manual signal, and no emergency override or compiler running. Starting
from a normally moving or stopped train is supported. Leave chest cargo as-is,
and avoid accessing inventories during the test.

Run just:

```mcfunction
/function railway:api/test/start {train:TRAIN}
```

The response prints a **task ID**. Leave the game unpaused for roughly 2–4 minutes
(depending on the route/stations). The runner stops the train, creates a temporary
copy of its service with a 10-second dwell, and automatically checks:

- Two consecutive, correctly ordered, exact train-center station stops.
- A real `/reload` during dwell, preserved position/cursor/dwell and automatic departure.
- Braking before an externally occupied following section and resuming when it clears.
- Signal hold, manual hold after signal clearing, and emergency start/stop.
- Persistent membership, unchanged chest inventory and server cart positions.

**Expect one automatic completion message with `state:"passed"` and eight checks.**
The original service/profile and traffic enable setting are restored. The train
is left stopped, with its original service ready for a fresh departure. Position
is not rewound; the restored service starts again at its first listed station.
The copied service gets its own ID but reuses the original braking cache.

While it runs, optionally ride one lap and check for visible spacing/jitter or
an unexpected dismount. Rendering and rider comfort still need a human eye;
server-coordinate assertions cannot assess those. No quit/reopen repetition or
performance measurements are requested this cycle.

If you want progress or to cancel:

```mcfunction
/function railway:api/task/status {task:TASK}
/function railway:api/task/cancel {task:TASK}
```

Status includes state, phase, numeric stage, ticks and completed checks. Results
remain queryable after completion. Cancellation holds the train and restores the
original service where safe. Manual stop/emergency stop applies immediately and
cancels the test; other train edits cancel it and must be retried after cleanup.
Ticket unloading also cancels first and must then be retried. Do not use internal
functions or replace the fixture during a test.

Report **the final report** (or phase/error if it fails), and whether the short
ride looked normal. If start is refused, chat now prints the prerequisites;
`/data get storage railway:api result` also exposes the structured result.

## Failure handling

A timeout or failed assertion ends the task and holds the train. Nothing respawns
carts or reconstructs inventory. If membership is incomplete, `needs_manual:1b`
means service restoration/traffic cleanup could not safely finish. Existing owned
sections remain reserved. A temporarily unavailable controller suspends the task;
restore it, then cancel for cleanup. The journal survives reload and quit/reopen,
but this scenario intentionally tests one reload only.

Do not deliberately destroy cargo for this acceptance run. Offline tests exercise
missing carts, changed inventories, failed teleports, cancellation at multiple
stages and protected occupancy ownership.

## Backend scope

This is still **one bound runtime train**, with static switches. Eight logical
sections are compiled once per geometry circuit and occupancy is retained until
the full train tail clears. The test injects a synthetic occupied section; it is
not a second moving train. Sections are geometry-scoped: shared physical conflicts
between different routes, atomic movement authority, runtime switch locks and
simultaneous trains are the next traffic milestone. This is not a fleet-capacity
claim. The runner is a Creative/operator diagnostic adapter, not survival UI.

For later backend experiments, `api/traffic/enable {train:T}` opts a compiled-path
train into this prototype, `api/traffic/disable {train:T}` requires it held/stopped,
and `api/traffic/set_occupied {path:P,block:0,occupied:1}` controls a section
(index 0–7; occupied 0/1). An already owned section cannot be newly marked occupied;
clear your external flag with occupied:0. Operator writes cannot clear a running
task's synthetic occupancy. Introducing an obstacle inside the braking envelope
causes a hard fault/hold rather than permitting an overshoot. Emergency override
explicitly bypasses these operating holds.

## Offline checks

```sh
python tools/testing/test_backend.py
```

This stdlib-only command executes the shipped functions in a limited deterministic
command interpreter: actual geometry/profile compilation, complete task runs with
1/20/64 carts, reload-state transitions, all seven maximum-speed braking profiles,
and failure/cleanup cases. It does **not**
validate Minecraft command parsing, physics, passengers, rendering or real server
reload timing. Python and these Markdown documents are ignored by Minecraft.
