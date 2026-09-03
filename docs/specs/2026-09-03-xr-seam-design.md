# XR seam design: the `DreamAwakeXR` module and provider plugins

Status: proposed · 2026-09-03
Decided context: engine pinned to **UE 5.8.2 source**, latest vendor XR SDKs, vendor plugins forward-ported as needed.

## Evidence this design rests on

Compile spike, 2026-09-03, UE 5.8.2 source build (Windows 11, spike project `ue-xr-spike`):

- **Android XR vendor plugin v1.0.0 (all 22 plugins) compiles clean on 5.8.2** — Win64 editor target: zero errors, deprecation warnings only (`TStringBuilderBase`, `USkeletalMesh::ResetLODInfo`). Android target: zero errors, APK packaged with `libandroidxr_openxr_loader.so` and the `android.software.xr.api.SPATIAL` manifest features. The declared "UE 5.6" support is conservative; no source patches were needed.
- **This plugin's skeleton (`DreamAwakeRuntime`, `DreamAwakeSpatial`) compiles and links clean on 5.8.2** — the machine-verifiable half of UNREAL-01, which should now target 5.8.2, not 5.8.1.
- Meta XR v205 (targets UE 5.7.4) is not yet spiked — the download is login-gated. Its forward-port cost is unknown; treat as open risk R1.
- Packaging gotchas confirmed: without explicit config the APK ships engine defaults (minSdk 26 / target 36) and no immersive intent filter (`bPackageForOpenXRImmersive` is off by default and set in no engine ini).

Verification vocabulary below (🔷 machine-verified / ✅ device-verified, verify codes) follows the ue-xr `verifying-xr-builds` skill.

## Goals

- One platform-neutral XR seam any consuming Unreal project can write gameplay against: surfaces, anchors, shared-space origin, capability queries.
- Buildable and testable **now**, independent of the DASP protocol chain (UNREAL-02+) and of any gameplay framework.
- A reusable starting point for new XR-device-targeted Unreal spatial projects.

## Non-goals

- Wrapping every vendor capability. The seam models what projects need from the room, not what SDKs offer.
- GAS/GameplayFramework integration (stays in consuming projects; revisit at UNREAL-09).
- Story/narrative integration — external via DASP adapters, per the provider-neutrality contract.

## Design

### D1 — Third module `DreamAwakeXR` in this plugin

Runtime module, `Default` loading phase. Dependencies: `Core`, `CoreUObject`, `Engine`, plus engine XR modules only (`XRBase`/`HeadMountedDisplay`). **No vendor SDK dependency and no `DreamAwakeRuntime` dependency** — the module builds with the stock engine and knows nothing of DASP. That keeps the XR track parallel to the protocol track: neither blocks the other.

### D2 — The seam surface

Small by intent; grows only when a consuming project needs it on two or more platforms.

- `IXRSurfaceProvider` — `SupportsSurfaceDetection()`, `TryGetFloorTransform()`, `SaveAnchor()` returning an **opaque string handle**, `TryLoadAnchor()`.
- `UXRPlatformSubsystem` (`UGameInstanceSubsystem`) — providers register at module startup; selection happens once; gameplay asks the subsystem, never a vendor API.
- `AXRSharedSpaceOrigin` — replicates the opaque anchor **handle**, never its transform; each client resolves the handle through its local provider. This is the colocation primitive the installation work will need.
- A **null/desktop provider in-module** — no surfaces, identity floor, in-memory anchors — so desktop and CI runs exercise the seam without hardware.

### D3 — Vendor providers live outside this repo

One provider plugin per vendor (`…ProviderAndroidXR`, `…ProviderMetaXR`, `…ProviderVisionOS`), each depending on its vendor SDK, living in the consuming project (extractable to sibling repos if reuse demands). This repo stays buildable on a stock engine forever; a vendor's engine-version lag never blocks it.

### D4 — Relationship to `DreamAwakeSpatial`

The installation module consumes the seam like any other client: mapping anchors and surfaces into DASP `frame:installation` happens **in `DreamAwakeSpatial`** (SPATIAL-01 territory), not in `DreamAwakeXR`.

### D5 — Enforcement

Structural, not disciplinary: `DreamAwakeXR`'s Build.cs lists no vendor modules, and CI greps the module (and consuming projects' gameplay modules) for vendor tokens (`Oculus|MetaXR|AndroidXR|ARKit|OXRVisionOS`) — a match fails the build.

### D6 — `spatial-unreal-template` starter project

A new repo: minimal C++ project already carrying the decisions that are expensive to change later — forward shading, MSAA 4x, Mobile HDR off, multi-view, Vulkan-only, Min/Target SDK 34, per-target packaging flags (`bPackageForOpenXRImmersive` / `bPackageForMetaQuest`), this plugin via submodule or `AdditionalPluginDirectories`, provider plugin stubs, the seam-check script, and artifact-verification scripts. New XR spatial projects start by cloning it instead of rediscovering the configuration.

## Roadmap additions

New rows, parallel to the UNREAL-01+ chain (only XR-01 shares its prerequisite):

| ID | Deliverable | Depends on | Verify |
|---|---|---|---|
| XR-01 | `DreamAwakeXR` module skeleton compiles in the plugin | UNREAL-00 | compile |
| XR-02 | Null provider + `UXRPlatformSubsystem` selection; desktop smoke test | XR-01 | desktop |
| XR-03 | Android XR provider plugin (surfaces + anchors) in the template project | XR-02 | compile → aura |
| XR-04 | Meta provider plugin (needs Meta XR v205 forward-port spike first) | XR-02, R1 | compile → quest |
| XR-05 | `AXRSharedSpaceOrigin` + two-client PIE smoke test | XR-02 | tests |
| XR-06 | `DreamAwakeSpatial` consumes the seam for installation surfaces | XR-02, SPATIAL-01 | desktop |
| TMPL-01 | `spatial-unreal-template` repo with config, seam check, verify scripts | XR-02 | compile |

Also: retarget UNREAL-01 to **5.8.2** (compile half already verified by this spike; the Automation smoke test remains).

## Alternatives considered

- **XR module inside the GameplayFramework GAS plugin** — rejected: couples the seam to a combat/RPG framework that not every spatial project uses, and to a repo with different ownership.
- **A separate `spatial-xr` repo** — rejected for now: one more repo to version against this one, and the module has no dependencies that force separation. Extract later if a non-DASP consumer appears.
- **Pinning the engine to a vendor-supported version** — rejected by the 2026-09-03 engine-pin decision; the spike shows the forward-port cost for Android XR is currently zero.

## Risks

- **R1 — Meta XR v205 forward-port cost unknown** (5.7.4 → 5.8.2, and Meta ships far more engine-touching code than Google). Spike before scheduling XR-04.
- **R2 — Vendor plugin drops overwrite local patches.** Mitigation: patches (when they become necessary) live as a rebasable series or fork branch.
- **R3 — Seam too small for a real project's needs.** Accepted: growing an interface is cheap; shrinking a vendor-shaped one is not.
