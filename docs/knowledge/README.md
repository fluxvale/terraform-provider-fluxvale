# Subsystem knowledge

One short note per subsystem, named after it: the current invariants,
sharp edges and surprising behavior that will matter again. Update a
note when the code it describes changes, replacing stale advice in
place. Link to the code and tests. Keep tutorials elsewhere.

This repo's subsystems so far: the API client
([internal/client/](../../internal/client/)), the provider surface
([internal/provider/](../../internal/provider/)), the examples
([examples/](../../examples/)), the release lane
([.github/workflows/release.yml](../../.github/workflows/release.yml)),
the CI and acceptance lanes
([ci](../../.github/workflows/ci.yml),
[acceptance](../../.github/workflows/acceptance.yml)), and the local
gates ([Justfile](../../Justfile), [scripts/](../../scripts/)). No
notes yet — write the first one when a subsystem's invariants are next
needed.
