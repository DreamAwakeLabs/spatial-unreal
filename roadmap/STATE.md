# Spatial Unreal implementation state

Repository-grounded implementation queue. Do not mark a row done merely because a skeleton exists.

| ID | Status | Deliverable | Depends on |
|---|---|---|---|
| UNREAL-00 | ✅ done | Repository/docs/plugin module skeleton | — |
| UNREAL-01 | ⬜ pending | Compile/load plugin in UE 5.8.1; Automation smoke test | UNREAL-00 |
| UNREAL-02 | ⬜ pending | Pin DASP alpha + JSON model/validation seam | UNREAL-01, DASP PROTO-10 |
| UNREAL-03 | ⬜ pending | `UWorldSubsystem` connection lifecycle plus distinct node/session/participant identity against simulator | UNREAL-02 |
| UNREAL-04 | ⬜ pending | Entity registry + stable semantic IDs, including participant/persona/embodiment distinctions | UNREAL-02 |
| UNREAL-05 | ⬜ pending | Capability registry + idempotent action/result lifecycle | UNREAL-03, UNREAL-04 |
| UNREAL-06 | ⬜ pending | Unreal event publisher; explicit participant attribution + interaction/event simulator test | UNREAL-03, UNREAL-04 |
| UNREAL-07 | ⬜ pending | End-to-end simulator vertical slice, reconnect/TTL/duplicate tests | UNREAL-05, UNREAL-06 |
| UNREAL-08 | ⬜ pending | Narrative Runtime Profile consumer after profile ratification | UNREAL-07, DASP NARR-01 |
| UNREAL-09 | ⬜ pending | Optional GameplayFramework adapter design/implementation | UNREAL-07 |
| SPATIAL-01 | ⬜ pending | Participant/zone/sensor/surface abstractions in `DreamAwakeSpatial` | UNREAL-07 |
| SPATIAL-02 | ⬜ pending | Optional PCG state adapter | SPATIAL-01 |
| SPATIAL-03 | ⬜ pending | Projection/nDisplay authority integration | SPATIAL-01 |

## Immediate next row

`UNREAL-01`

The checked-in C++ is intentionally only a module skeleton and must be compiler-verified before downstream implementation assumes it is correct.

The `DreamAwake.*` Automation smoke tests and `scripts/Verify-Unreal.ps1` are
ready for a UE 5.8 Windows run. Do not mark `UNREAL-01` done until BuildPlugin,
module loading, and both tests pass in that environment.

Public code and docs remain provider-neutral: real story/narrative engines are integrated externally through DASP adapters rather than named or imported here.
