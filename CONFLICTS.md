# Cross-path physical conflict maps

This creation-time backend maps two registered route geometries onto shared
physical resource IDs. It uses only stored geometry; it does not discover manual
rails, move trains or actuate switches. Current moving-train authority remains the
separate, passed same-geometry adapter in [PHYSICAL.md](PHYSICAL.md).

## Operator functions

```mcfunction
/function railway:api/conflict/compile {first:P,second:Q,tile:12}
/function railway:api/conflict/status {map:M}
/function railway:api/conflict/cancel {map:M}
/function railway:api/authority/import_conflicts {network:N,map:M}
```

`first` and `second` are distinct ready closed/simple geometry IDs from the same
registered graph and current fixture profile. Each topology path has 1–16 distinct
edges. Numeric inputs are canonicalized before macro paths. Tile sizes 8, 12, 16
and 32 blocks are supported; 12 distinguishes the current fixture's branches
without exceeding the 64-cell resource cap. A coarser tile may conservatively
merge otherwise independent track. IDs are local to the complete map/domain;
independent maps are not globally interchangeable resource catalogues.

Compilation returns `result.map`, `state`, `cached` and `created`. Sorting the
input pair gives repeat/reversed requests the same completed cache. An identical
active request returns its existing job; another uncached request receives explicit
backpressure. Status prints bounded metadata/error/cursor, not the full cell graph.
Cancel affects only the matching active map; ready definitions are immutable.

## Geometry and publication

Source edge segments use fixed-point relative coordinates (10,000 units/block).
The compiler expands each continuous segment's swept axis-aligned box by 0.8
blocks on every axis, then enumerates intersecting 3D cells. The expansion covers
the native cart body and interpolation/rounding allowance. Every occurrence of a
cell receives the same ID across both paths, regardless of edge ID or direction.
This deliberately permits false conflicts; independently named overlapping track
cannot avoid a shared cell merely through different topology names.

Segment joins and loop closure must agree within 0.001 blocks. Only integer
kernels are accepted: coordinates within ±1,600 blocks, segment length at most
200 blocks and direction components -1000..1000. Ready geometry must already come
from the supported compiler/current immutable graph; this is not validation of
arbitrary world rail edits. The map contains:

- `cells`: relative cell-coordinate keys to resource IDs.
- `resources`: ID, X/Y/Z cell coordinates and per-path membership flags.
- `paths`: each path's resource list plus edge-level resource lists.
- Provenance/version/profile, tile/padding, processed visits and tick count.

A persistent single worker performs at most 16 state-machine steps per tick,
including metadata transitions; therefore it visits at most 16 cells per tick.
At most 32 source segments per edge, 512 cells per segment box, 8,192 total cell
visits and 64 unique resources are allowed. Large or overconservative inputs fail
with a reason and cursor instead of publishing a partial definition. Arithmetic
splits endpoint multiplication to avoid scoreboard overflow.

Only complete validated drafts become `ready` and enter the shared cache. Reload
retains cursor, draft and assigned IDs; a changed fixture/source profile rejects
publication. Cancellation/failure discards only the private draft. Existing ready
maps remain unchanged. This is server-side replay/publication, not an atomic
filesystem transaction or a world-crash guarantee.

## Authority import and current boundary

Import requires a ready current map and an empty draft authority network. It
builds resource definitions privately, then copies the complete set with its
`physical_map`/cell provenance. Existing definitions cannot be overwritten.
Normal `add_plan` can then reserve shared/private IDs through the existing atomic
request, occupancy and tail-clear callbacks. Resources are track resources;
physical junction settings need the later switch/holding-area compiler.

Import intentionally creates **no movement layout**. `compile_loop` refuses a
spatial-cell network, preventing an accidental interpretation of cell IDs as the
old eight uniform progress sections. The current moving adapter cannot bind it.
The next step is compact edge-local intervals, sufficient consist/braking/exit
windows and a movement adapter that consumes these IDs before different route
variants or opposing traffic share track. Physical switch actuation follows under
its own validated locks. Independent domains/origins and fleet profiling remain
future work; do not infer general network safety or deadlock freedom from this map.

## Automated acceptance

[TESTING.md](TESTING.md) gives the one-command 12-check gate. It keeps the original
train held, automatically compiles/reuses the alternate branch geometry, verifies
reload/cache behavior, imports an isolated domain and exercises logical clients.
It preserves carts, cargo and terrain; it does not test mixed-route moving trains.
`test_conflicts.py` additionally checks an independent swept-cell oracle, every
actual movement kernel/cart envelope, opposite-edge aliasing, invalidation,
cancellation, limits and import/worker failures without ready partial outputs.
