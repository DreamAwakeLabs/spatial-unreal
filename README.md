# Dream Awake Spatial for Unreal

Open-source Unreal Engine integration for the Dream Awake Spatial Protocol (DASP).

**Target:** Unreal Engine 5.8.x  
**Status:** v0.1 pre-alpha  
**License:** Apache-2.0

This repository deliberately separates a **generic realtime runtime** from **physical-installation features**.

```text
DreamAwakeRuntime
    generic DASP client/executor
    entity/capability/action/result lifecycle
    narrative runtime profile support
    usable by ordinary games and XR

DreamAwakeSpatial
    physical/spatial installation layer
    visitors, zones, sensors, projection surfaces, calibration
    later nDisplay/media integrations
```

That split lets a conventional Unreal game, Meta Quest / Android XR application, or another realtime experience consume the same narrative/runtime plumbing without inheriting projector or installation assumptions.

Unreal is a **consumer and executor of DASP, never the source of DASP semantics**. Unreal-specific concepts terminate inside this plugin.

## Current repository state

The repository contains the module skeleton and architecture/roadmap. The skeleton has not yet been compiler-verified against a UE 5.8.1 checkout, so `UNREAL-01` is the next gate.

See `docs/ARCHITECTURE.md`, `CLAUDE.md`, and `roadmap/STATE.md`.
