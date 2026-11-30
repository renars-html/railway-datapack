# Railway development rules

- Implement the backend before survival controls. Preserve cargo and UUID identity;
  never spawn replacement inventory-bearing carts during automatic recovery.
- Use automated **in-Minecraft scenarios for all backend and command acceptance**.
  Extend the persistent regression runner with deterministic assertions, progress,
  pass/fail reports, cancellation and cleanup. Reuse the existing fixture and
  commands whenever possible. Prefer a focused automatic scenario for the changed
  module; retain the full regression for integration checks. Do not hand off manual
  command-by-command backend
  checklists. Offline tests supplement the actual Minecraft scenario; they do
  not validate Minecraft command parsing or real reload timing.
- Manual tests are for survival UI and other final player interactions, including
  rider/client-visible behavior that server assertions cannot assess.
- Develop substantial batches between Minecraft handoffs. Default acceptance uses
  20 carts; exercise up to 64 offline where relevant. Fleet profiling is deferred.
- Update ROADMAP.md and TESTING.md with each new acceptance scenario. Keep a passed
  gate recorded and clearly distinguish an isolated logical-client test from
  simultaneous moving trains.
- Push completed changes to GitHub before handing testing back to the user. Any
  branch is acceptable; currently use `dev/movement-fixture`.
- Minecraft must ignore development artifacts: use Markdown/Python outside data
  for documentation/tools. Only actual runtime resources belong under data.

- Movement/deployment regressions must model native numeric macro formatting and
  integer X/Z centering. Cover nonzero/negative/fractional origins and distinct
  base/selected path lengths; matching origin-zero fixtures alone are insufficient.
