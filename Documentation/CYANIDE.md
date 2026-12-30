# Cyanide — Downstream Integration Reference

## Purpose

This document describes the public Cyanide project maintained in the `kolbicz/Cyanide` repository and records the user's device-specific observations. Cyanide is treated as a downstream iOS customization and tweak-running application, not as a new exploit.

A key distinction is required: the current public README for `kolbicz/Cyanide` describes Cyanide as built on the DarkSword kernel read/write primitive. It does not describe the current repository as a Terminus-based implementation. Any separately distributed or modified Cyanide build identified as using Terminus must therefore be recorded as a distinct variant until its source and revision are established.

## Public project identity and scope

Repository: https://github.com/kolbicz/Cyanide

The repository identifies the current project as a fork of the earlier `zeroxjf/cyanide` project, maintained by Kolbicz. Its archived project description identifies the earlier Cyanide as an iOS tweak runner built on the DarkSword kernel read/write primitive.

The current README states that supported iOS/iPadOS versions are:

| Version range | Publicly stated status |
| --- | --- |
| iOS/iPadOS 17.0–18.7.1 | Supported |
| iOS/iPadOS 26.0–26.0.1 | Supported |
| iOS 16.x and earlier | Out of scope |
| iOS/iPadOS 18.7.2–25.x | Not supported |
| iOS/iPadOS 26.1 and later | Not supported |

The README also identifies exclusions for iPhone 17-family devices (A19/A19 Pro) and M5 hardware. These are maintainer-published claims and can change; they are not independent K4tana validation.

The README explains that Cyanide does not establish a persistent jailbreak state. It describes most tweaks as being applied in memory for the current boot, with some explicitly listed changes persisting until disabled or restored.

## Publicly documented features

The current README groups features into several areas:

- **Installer and tweaks:** Home Screen, SpringBoard, status-bar, theming, and system customization packages.
- **Settings → Lara:** tools and concepts ported from the separate Lara project, including a Performance HUD, Debug Overlay, JIT Enabler, 3-App Limit, App Decrypt, and SpringBoard tools.
- **Settings → System:** process viewer, file browser, daemon manager, system information, and cache cleaner.
- **Other controls:** respring, reboot, and selected Control Center or Shortcuts integrations.

Feature availability, persistence, and reliability differ. The README explicitly marks some features as beta or unstable. The presence of a feature in the README is not proof that it works on every supported OS build.

## K4tana observations — iPhone 13 Pro, iOS 17.7

The user reports testing two Cyanide builds/variants on an iPhone 13 Pro running iOS 17.7:

| User-identified variant | Reported component | User-reported result | Evidence status |
| --- | --- | --- | --- |
| Cyanide DarkSword variant | DarkSword | Worked | User-reported |
| Cyanide Terminus variant | Terminus | Worked | User-reported; exact source/revision not yet identified |

The user has repeated the tests and reconfirmed that both variants worked. This is relevant experimental evidence for K4tana.

### Important source distinction

The public `kolbicz/Cyanide` README currently describes a DarkSword-based project. Therefore, the user's Terminus-labelled Cyanide result must not automatically be attributed to the current `kolbicz/Cyanide` source tree. It may refer to another Cyanide fork, build, branch, or modified variant. The exact repository URL, release/version, or source revision is needed to resolve that identity.

Until the build identity is known, K4tana records the Terminus result as a user-reported observation for a separate Cyanide variant, not as a confirmed property of the public Kolbicz repository.

## Comparison with Lara

Cyanide and Lara are separate downstream applications that publicly identify DarkSword in their technical basis. Cyanide's current README also says that selected tools and ideas from Lara were ported with permission. That does not make the applications identical: their feature sets, UI, integration choices, version checks, and release histories can differ.

The user reports successful DarkSword-variant use with both Cyanide and Lara on iOS 17.7. This is a device-specific observation, not a universal compatibility claim.

The user's report that a Cyanide Terminus-labelled variant worked while Lara F2's Terminus-labelled variant rejected iOS 17.7 is recorded separately in `COMPATIBILITY.md`. A preflight version rejection in Lara F2 should not be interpreted as a confirmed runtime failure of Terminus.

## Evidence and limitations

Current K4tana evidence consists of user-reported repeat tests and screenshots previously supplied for the Lara DarkSword variant. No Cyanide-specific log excerpts or screenshots identifying the backend and build revision have yet been archived in this document.

To strengthen the record, capture non-sensitive metadata:

- Exact Cyanide variant name and version.
- Repository URL, release tag, or commit for that build, if available.
- Exact device model and iOS version/build.
- High-level application result and whether the app's status screen identifies the component.
- Relevant non-sensitive log summary.

Do not conflate a project name, a displayed backend label, a successful UI action, and independently verified component execution.

## Relevance to K4tana

Cyanide is a useful downstream reference for comparing how an application built around DarkSword presents system customization and how separately identified variants may differ. K4tana should keep each Cyanide build's identity and backend attribution explicit.

No DarkSword–Terminus combined execution or integration is established by these observations.

## References

- Cyanide repository: https://github.com/kolbicz/Cyanide
- Upstream Lara: https://github.com/rooootdev/lara
- Lara F2: https://github.com/Ping-2o/lara-f2
- K4tana DarkSword record: [DARKSWORD.md](DARKSWORD.md)
- K4tana compatibility record: [COMPATIBILITY.md](COMPATIBILITY.md)

---

*This document summarizes public project descriptions and user-reported observations. It is not an exploit deployment or kernel-modification guide.*
