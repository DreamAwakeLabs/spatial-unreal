# Common Fable Implementation Contract

## Ground truth

Fresh agents orient from repository files and git/PR state, not remembered conversation state. Verify load-bearing premises before changing code.

## Boundary discipline

Do not solve a cross-repo problem with a private shortcut dependency that bypasses DASP.

Shared DASP concepts never expose Unreal, Unity, RealityKit, OpenXR, private story-engine/provider, media-tool, or robotics implementation types. Platform/provider concepts terminate at adapters.

Public docs/code must not disclose private narrative-provider names, private endpoints, or private wire models. Use neutral terms such as `story engine`, `narrative provider`, and `provider-native API`.

## Identity discipline

Node, experience-session, participant, persona, and embodiment identity are distinct. Do not infer one from another. Shared designs must allow multiple participants and provider-session mappings per DASP session.

## Runtime safety

AI/LLM systems may express semantic intent, but timing-critical, hardware-critical, and safety-critical operations are executed by deterministic local code. Every side effect passes through a declared capability executor and produces observable status/results.

Never let a model invoke arbitrary engine object paths, C++/Blueprint function names, shell/code fragments, or raw hardware commands through the shared protocol.

## Delivery discipline

- Small independently verifiable PR-sized units.
- Unit/conformance tests with implementation.
- Fake backends/simulators first where possible.
- Preserve idempotency and explicit error behavior across reconnects/retries.
- Preserve stable DASP event `messageId` and action `actionId` across retries of the same logical operation.
- Avoid speculative framework layers.
- Document decisions that constrain another repository.
