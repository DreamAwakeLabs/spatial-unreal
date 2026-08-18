# Common Fable Implementation Contract

## Ground truth

Fresh agents orient from repository files and git/PR state, not remembered conversation state. Verify load-bearing premises before changing code.

## Boundary discipline

Do not solve a cross-repo problem with a private shortcut dependency that bypasses DASP.

Shared DASP concepts never expose Unreal, Unity, RealityKit, OpenXR, Seer, TouchDesigner, or robotics implementation types. Platform concepts terminate at adapters.

## Runtime safety

AI/LLM systems may express semantic intent, but timing-critical, hardware-critical, and safety-critical operations are executed by deterministic local code. Every side effect passes through a declared capability executor and produces observable status/results.

Never let a model invoke arbitrary engine object paths, C++/Blueprint function names, shell/code fragments, or raw hardware commands through the shared protocol.

## Delivery discipline

- Small independently verifiable PR-sized units.
- Unit/conformance tests with implementation.
- Fake backends/simulators first where possible.
- Preserve idempotency and explicit error behavior across reconnects/retries.
- Avoid speculative framework layers.
- Document decisions that constrain another repository.
