# Terminus

## Overview

**Terminus** is an experimental iOS research project published by [Revealer-team](https://github.com/Revealer-team/Terminus). Its upstream documentation describes an Apple Neural Engine (ANE)-related research result and a demonstration involving SpringBoard.

This document records Terminus at a high level for the K4tana research project. It intentionally does not reproduce exploit internals, operational procedures, kernel-access implementation details, or instructions for bypassing platform protections.

## Upstream project

- **Repository:** [Revealer-team/Terminus](https://github.com/Revealer-team/Terminus)
- **License:** GNU General Public License v3.0, subject to the upstream repository's stated exceptions.
- **Project type:** Experimental iOS research proof of concept.
- **Upstream scope:** The upstream README identifies iOS 27.0 through 27.2.1 as the affected version range for the reported issue.
- **Not in scope:** The upstream README states that iOS 26.x and iOS 18.x are not affected by the described issue.

The version range above is a summary of the upstream project's published claims, not an independent K4tana verification. It must not be generalized to other devices, builds, or components.

## Relationship to K4tana

K4tana treats Terminus as an independently researched component. The existence of Terminus does not establish that it can be combined with DarkSword, nor that the two projects share compatible prerequisites or target environments.

Before any integration hypothesis is accepted, K4tana must distinguish:

- each project's documented platform and version scope;
- whether their supported environments overlap;
- whether their goals and observable outcomes are actually complementary;
- whether an integration would add measurable research value.

A shared project name, platform, or broad category is not evidence of technical compatibility.

## Downstream reference: Samae

[Samae](https://github.com/Mikasa-san/Samae) is a separate customization application whose public README describes a Terminus-based access route on selected iOS 27 builds, alongside other independent fallback routes.

Samae is useful as an example of a downstream project that references and integrates Terminus. It is **not** the Terminus upstream project, and its additional features or fallback components must not be attributed to Terminus itself.

K4tana will use downstream projects only as integration references. Their behavior and compatibility claims remain separate from upstream Terminus claims.

## Compatibility status

| Item | K4tana status |
| --- | --- |
| Upstream repository identified | Available |
| Upstream platform scope recorded | Available |
| Independent K4tana validation | Not tested |
| DarkSword compatibility | Not established |
| Combined DarkSword–Terminus result | Not tested |

No compatibility claim should be marked **Verified** without a clearly documented device model, hardware generation, exact OS version/build, component version, test date, and supporting evidence.

## Research limitations

- Terminus's published target range does not establish compatibility with older iOS releases.
- A downstream app integrating Terminus does not prove that Terminus can be combined with a different research component.
- Results from one device/build must not be assumed to apply to another.
- K4tana documentation is descriptive and comparative; it does not provide exploit deployment or platform-protection bypass instructions.

## References

- [Terminus — upstream repository](https://github.com/Revealer-team/Terminus)
- [Samae — downstream integration reference](https://github.com/Mikasa-san/Samae)

---

**Document status:** Available  
**K4tana status:** Early research; no DarkSword–Terminus integration verified.
