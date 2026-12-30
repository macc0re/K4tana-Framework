# DarkSword — Research Overview

## Purpose

This document records the public project scope and the K4tana team's current compatibility observations for DarkSword. It is a descriptive research note, not an implementation guide.

DarkSword is referenced here as an existing iOS kernel-research component. K4tana does not claim ownership of DarkSword, introduce a new vulnerability, or provide a new exploit implementation.

## Public project references

The following downstream projects publicly identify DarkSword as part of their technical basis:

- **Cyanide (Kolbicz):** its repository describes the application as an iOS tweak runner built on the DarkSword kernel primitive. Its current README lists supported iOS/iPadOS ranges of 17.0–18.7.1 and 26.0–26.0.1, with explicit exclusions for later builds and certain newer hardware. These are the maintainer's published claims, not independent K4tana validation.
- **Lara (rooootdev):** its repository describes Lara as an iOS toolbox using DarkSword and publishes a stated target range of iOS 17.0–18.7.1 and iOS 26.0.x, subject to listed hardware exclusions. This is also upstream project documentation, not a guarantee for every device/build.
- **lara-f2 (Ping-2o):** this is a separate port described by its repository as using an ANE kernel read/write backend. It should not be treated as evidence for DarkSword compatibility simply because it is derived from the Lara customization toolbox.

## K4tana compatibility observation

### iPhone 13 Pro — iOS 17.7

| Field | Observation |
| --- | --- |
| Device | iPhone 13 Pro |
| iOS version | 17.7 |
| Exact build | Not yet recorded |
| Application variants | Cyanide DarkSword-labelled variant; Lara F2 DarkSword variant (as identified by the user) |
| Reported result | User reports successful access/use with both variants |
| Evidence status | User-reported; original diagnostic excerpts not yet archived |
| K4tana classification | Experimental positive observation |

This is a useful device-specific observation. It must not be generalized to other iPhone models, SoCs, or iOS builds. The word “successful” in this record describes the user's observed application result; it does not independently verify every internal stage or establish a universal compatibility guarantee.

## What this does and does not establish

**Established in this record:**

- Public downstream projects identify DarkSword as a component in their research/tooling.
- The user reports successful results with DarkSword-labelled Cyanide and Lara variants on an iPhone 13 Pro running iOS 17.7.
- The observation is consistent with the broad iOS 17 support ranges published by the referenced projects.

**Not established:**

- Compatibility across all devices or all builds within a published version range.
- Identical internal implementations across Cyanide and Lara.
- A stable or persistent jailbreak state.
- A verified DarkSword–Terminus combined workflow.
- Independent reproduction by K4tana maintainers.

## Research record requirements

For future compatibility entries, record:

- Exact device identifier and SoC family.
- Exact iOS version and build number.
- Application name, variant, and version.
- Public source/revision where available.
- High-level outcome and whether the application rejected the environment before component initialization.
- Date and non-sensitive diagnostic evidence.

Keep application-level version checks, component initialization, and observed application behavior as separate fields. A version-check rejection must not be recorded as a confirmed component execution failure.

## Relationship to K4tana

DarkSword and Terminus remain separate research components in K4tana. Their compatibility records should be evaluated independently before any claim is made about coordination or combined behavior. This document does not describe exploit execution, kernel-memory operations, offsets, or bypass procedures.

## References

- Cyanide: https://github.com/kolbicz/Cyanide
- Lara: https://github.com/rooootdev/lara
- lara-f2: https://github.com/Ping-2o/lara-f2

---

*This document summarizes public project descriptions and user-reported compatibility observations. It is not an exploit deployment guide.*

## Additional user-provided evidence — Lara on iOS 17.7

The user supplied two additional screenshots from the Lara application, associated by the user with the DarkSword variant. The earlier device information screenshot identifies the test environment as an iPhone 13 Pro (`iPhone14,2`) running iOS 17.7 (`21H16`).

### Visible application states

- The Lara status screen displays checkmarks beside **Run Exploit**, **Initialize System**, and **Initialize RemoteCall**.
- The same screen displays a warning that RemoteCall may be relatively unstable.
- A separate screenshot shows Lara's file browser open at `/var`, listing system directories including `audit`, `containers`, `datamigrator`, `db`, and `hardware`.

### Evidence classification

These screenshots support the claim that the application displayed completed states for the listed stages and showed a file-browser view of `/var`. They do not independently reveal the internal backend identity or prove the exact implementation path. The DarkSword attribution is based on the user's identification of the installed Lara variant.

The user also reports successful use of **EU Enabler** and **3 App Limit Bypass** in this test environment. Those feature results are user-reported; the supplied screenshots do not show their individual controls or result screens.

This evidence supplements, but does not replace, the original compatibility record. It remains a device- and build-specific observation, not a general compatibility guarantee.

