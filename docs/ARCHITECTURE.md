# Spatial Unreal Architecture v0.1

## Purpose

This repository is the Unreal implementation of DASP plus optional Dream Awake spatial-installation features. It must also remain useful to ordinary games and XR applications.

## Dependency direction

```text
DASP specification / language-neutral contract
                │
                ▼
        DreamAwakeRuntime
                │
        ┌───────┼──────────────┐
        ▼       ▼              ▼
DreamAwakeSpatial   optional GameplayFramework   optional PCG/media
                    adapter                    adapters
```

No arrow points from DASP or `DreamAwakeRuntime` toward a game-specific framework, private story engine, media-authoring tool, projector stack, or robot SDK.

## DreamAwakeRuntime

Generic runtime responsibilities:

- DASP transport/session lifecycle;
- protocol validation/serialization adapter;
- entity registry;
- capability registry;
- action request validation, idempotency, execution state, cancellation, result emission;
- event publication;
- state/snapshot hooks;
- Narrative Runtime Profile representation once ratified;
- persona/utterance routing independent of presentation implementation;
- Blueprint-friendly facades where useful.

It must **not** assume:

- a physical room;
- nDisplay/projectors;
- GameplayFramework;
- PCG;
- a particular story/narrative provider;
- a particular XR platform;
- a particular TTS/animation provider.

A Meta Quest title or conventional game should be able to consume this module without `DreamAwakeSpatial`.

## Identity model

`DreamAwakeRuntime` keeps these identities separate:

```text
nodeId          one connected Unreal runtime instance
sessionId       DASP experience-instance scope
participantId   human/player/agent inside that experience
personaId       narrative identity
embodimentId    concrete in-world/visual/audio/robot body
```

Do not collapse them into one Unreal object or connection identity.

A single Unreal runtime/session may host multiple participants. A DASP session may map to one or more private provider-native sessions through an external adapter. That mapping is invisible to this plugin.

Participant-scoped facts published by Unreal should carry explicit participant attribution rather than relying on node/session identity.

## DreamAwakeSpatial

Installation/spatial responsibilities:

- tracked participants/visitors;
- semantic spaces/zones;
- sensor identities and observations;
- projection/display surfaces;
- room transforms and calibration;
- media cue routing;
- later nDisplay primary-node integration;
- optional links to PCG environment state.

Only the Unreal/nDisplay authority node should participate in DASP as the authoritative Unreal node. nDisplay secondary render nodes render replicated consequences rather than connecting independently to narrative systems.

## GameplayFramework adapter

GameplayFramework is an external project/organization dependency. It is **not** part of the Dream Awake core dependency chain.

If/when implemented, a separate optional adapter maps:

- GameplayTags ↔ local semantic mappings;
- GAS abilities ↔ DASP capability executors;
- successful interactions ↔ `event.observed`;
- NPC identity/dialog state ↔ narrative-profile presentation;
- quest-related local facts ↔ DASP events.

`DreamAwakeRuntime` must not depend on GameplayFramework.

## PCG

PCG is the procedural environment compiler, not the semantic brain or frame-rate response loop. Narrative/world state may request a high-level environment change; Unreal validates it and maps it to controlled PCG state/graphs. Fast hand/motion reactions stay in Niagara/materials/tracking systems.

Keep PCG as an optional module/plugin dependency so a simple XR/game consumer is not forced to enable it.

## Audio

MetaSounds is appropriate for sample-accurate/local procedural/spatial audio. Long-form music direction can be implemented by another DASP node. Do not put a particular music implementation into DASP semantics.

Narrative speech metadata should bind portable `personaId` + `utteranceId` to whatever audio/viseme side channel is active. Rig-specific expansion remains local to the runtime/embodiment adapter.

## Narrative provider boundary

Unreal never imports a private story-engine SDK/domain model. The external provider adapter translates:

```text
DASP <-> provider-native runtime seam
```

Different story/narrative providers can conform to the same DASP Narrative Runtime Profile without changing Unreal gameplay code.

## XR portability

The generic runtime must avoid physical-installation assumptions so the same DASP concepts can be consumed by:

- Unreal on Meta Quest / Android XR where supported;
- other Unreal XR targets;
- a Unity DASP adapter;
- a native RealityKit/visionOS DASP adapter;
- simulators and non-XR games.

Unreal-specific values may appear only in explicitly namespaced local/extension data and may never be required to interpret canonical DASP semantics.

## Initial proof

1. Connect to simulator.
2. Receive a fake `character.emote` or `visual.playCue` action.
3. Validate capability/target locally.
4. Execute a deterministic local placeholder.
5. Emit accepted + completed results.
6. Publish a local `object.interacted` event with explicit participant attribution when applicable.
7. Pass the protocol repository's shared fixture corpus.

Only after this works should a real narrative provider, robot/media integration, PCG, or installation-specific media be added.
