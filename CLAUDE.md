# CLAUDE.md — Dream Awake Spatial for Unreal

Canonical agent guide for `DreamAwakeLabs/spatial-unreal`.

Read in order:

1. `docs/ARCHITECTURE.md`
2. `docs/COMMON-FABLE-CONTRACT.md`
3. `roadmap/STATE.md`
4. the pinned DASP specification/release used by this branch
5. current git/PR reality

## Mission

Implement Unreal as a DASP runtime/executor without coupling the shared protocol to Unreal or coupling Unreal directly to a particular story/narrative provider.

## Binding rules

### Unreal is a consumer, not the protocol model

Do not upstream Unreal concepts such as Actors, UObjects, GameplayTags, Gameplay Abilities, StateTrees, PCG graphs, Niagara systems, MetaSounds, `FVector`, Blueprint identities, or replication rules into DASP. Map neutral DASP concepts to those mechanisms locally.

### Narrative provider independence

Do not import a private story-engine/provider API into `DreamAwakeRuntime`. Unreal speaks DASP. Provider↔DASP adapters live outside this repository. A future narrative provider must be swappable without rewriting Unreal gameplay code.

### Identity separation

Treat these as independent identities:

- Unreal/DASP node identity;
- DASP experience `sessionId`;
- `participantId`;
- `personaId`;
- `embodimentId`.

Do not assume one participant per Unreal world, one participant per node, one participant per DASP session, or one provider-native session per DASP session.

### Module boundary

`DreamAwakeRuntime` is generic and must remain usable by a normal game/XR experience.

`DreamAwakeSpatial` may depend on `DreamAwakeRuntime` and may contain installation-specific visitors, zones, sensors, projection surfaces, calibration, and later nDisplay/media integrations.

Future optional adapters such as GameplayFramework or PCG must depend inward on `DreamAwakeRuntime`; the generic runtime must not depend on them.

### Runtime authority

Unreal is authoritative for local facts it actually executes/simulates: collision, object interaction, transforms, gameplay ability success/failure, inventory ownership, local world state, participant presence, and actual action completion.

Narrative/LLM systems may request semantic capabilities but do not call arbitrary Unreal methods.

Every external action passes through local validation/capability execution and produces `action.result`.

## Development process

- Work one roadmap row/PR-sized unit at a time.
- Verify the module skeleton against a real UE 5.8.1 checkout before building on it.
- Develop against the DASP simulator/fake narrative provider before requiring any private story engine or hardware.
- Keep transport, protocol models, execution policy, and Blueprint presentation separable.
- Prefer Automation Tests/conformance fixtures for protocol behavior.
- If DASP cannot express a needed semantic concept, propose a protocol change rather than inventing a private provider/Unreal wire message.
- Public docs/code must not disclose private narrative-provider names, private endpoints, or private wire models.

## First vertical slice

Simulator → DASP `action.request` → Unreal capability executor → local effect → DASP `action.result`, plus Unreal interaction → DASP `event.observed`.

No narrative provider is required for this slice.
