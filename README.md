# K4tana Framework

**K4tana** is an experimental research framework exploring the compatibility and potential coordination of existing iOS research components, with an initial focus on **DarkSword** and **Terminus**.

The project does not claim to introduce a new exploit, jailbreak, or vulnerability. Its purpose is to evaluate whether these independently developed components offer complementary capabilities, overlap, or present compatibility constraints when studied in a common research environment.

> **Status: Early implementation.** The research core and initial KT4 SwiftUI source scaffold are present. No working DarkSword–Terminus integration is verified by this project.

## Documentation

| Document | Status | Description |
| --- | --- | --- |
| [Terminus](Documentation/TERMINUS.md) | Available | High-level overview, upstream scope, and downstream reference notes. |
| [DarkSword](Documentation/DARKSWORD.md) | Available | Research overview, public project scope, and reported iOS 17.7 compatibility. |
| [Lara](Documentation/LARA.md) | Available | Upstream DarkSword-based toolbox, Lara F2 distinction, and reported iOS 17.7 observations. |
| [Cyanide](Documentation/CYANIDE.md) | Available | Public project scope, DarkSword relationship, and separately identified user-tested variants. |
| [Compatibility](Documentation/COMPATIBILITY.md) | Available | Device- and build-specific evidence records, including reported iOS 17.7 observations. |
| [Architecture](Documentation/ARCHITECTURE.md) | Available | Conceptual modules, evidence model, and compatibility research workflow. |

New documentation must be added to this index in the same change that publishes the document. Statuses describe documentation availability, not exploit functionality or device compatibility.

## Initial Implementation

- `K4tanaCore/` — Swift package with research models and a component registry.
- `KT4/` — initial SwiftUI test-app source scaffold with Overview, Components, Compatibility, and Logs tabs.
- `project.yml` — XcodeGen project configuration.
- `.github/workflows/build-kt4.yml` — GitHub Actions build and unsigned IPA artifact workflow.
- `scripts/package-unsigned-ipa.sh` — reusable unsigned IPA packaging helper.

The current app scaffold is a metadata and evidence interface only. It does not execute exploits or modify iOS. The repository now includes an XcodeGen project specification and a GitHub Actions workflow that builds an unsigned IPA; the first CI run is still required to validate the build.

## Goals

- Establish a clear, device- and OS-specific compatibility record.
- Study the documented capabilities and prerequisites of each component.
- Identify potential overlap, incompatibilities, and stability concerns.
- Compare individual component results with any future coordinated research results.
- Keep findings reproducible, clearly sourced, and separated from assumptions.

## Conceptual Architecture

| Component | Responsibility |
| --- | --- |
| **Framework Core** | Project structure, configuration, and coordination of research modules. |
| **DarkSword Module** | Records and evaluates DarkSword-related compatibility as a separate component. |
| **Terminus Module** | Records and evaluates Terminus-related compatibility as a separate component. |
| **Compatibility Layer** | Organizes comparison of component requirements and supported environments. |
| **Environment Profile** | Records device model, SoC, iOS version, and build information. |
| **Stability & Results** | Tracks test outcomes, reliability observations, and known limitations. |

This is a proposed architecture, not a description of implemented functionality. Components will remain independently evaluated unless evidence supports a safe and reliable form of coordination.

## Research Approach

K4tana will distinguish between three possible outcomes:

1. **Complementary:** the components have distinct capabilities that may provide additional research value together.
2. **Overlapping:** the components provide similar capabilities, so combining them may offer little benefit.
3. **Incompatible:** their requirements or behavior conflict, making coordination impractical or unreliable.

A combined result will not be considered successful merely because both component names appear in the same project. Any conclusion must be supported by repeatable evidence and an explicit test environment.

## Compatibility Records

Results should identify, at minimum:

- Device model and SoC
- Exact iOS version and build
- Component and version being evaluated
- Test environment and relevant prerequisites
- Outcome: **Not Tested**, **Experimental**, **Verified**, or **Unsupported**
- Evidence, date, and known limitations

Compatibility on one device or OS build must not be assumed to apply to other configurations.

## Current Scope

- **Platform focus:** iOS research
- **Initial components:** DarkSword and Terminus
- **Reference environment:** to be documented per test; no universal compatibility is claimed
- **Implementation status:** not yet verified

## Roadmap

- [x] Define the initial project structure and research record models.
- [x] Add XcodeGen configuration and GitHub Actions unsigned IPA workflow.
- [ ] Validate the first CI build and fix any compiler or packaging issues.
- [ ] Document the known prerequisites and compatibility boundaries of each component.
- [ ] Establish separate baseline records for DarkSword and Terminus.
- [ ] Compare their requirements and documented capabilities.
- [ ] Evaluate whether a coordinated architecture is technically justified.
- [ ] Publish reproducible findings and update compatibility records.

Roadmap items describe research intentions, not promised capabilities.

## Safety and Scope

This repository is intended for responsible platform research, documentation, and controlled compatibility evaluation on devices the researcher is authorized to test. It is not a guide to bypassing platform protections, deploying exploit chains, or modifying devices through unverified procedures. Preserve device data and use appropriate backups before any device research.

## Disclaimer

K4tana is an independent experimental project and is not affiliated with or endorsed by Apple, the developers of DarkSword, or the developers of Terminus. Names are used only to identify the research components being discussed. All trademarks belong to their respective owners.

---

**K4tana Framework** — *Exploring compatibility. Measuring results. Separating evidence from assumptions.*
