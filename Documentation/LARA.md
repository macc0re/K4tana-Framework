# Lara — Downstream Implementation Reference

## Purpose

This document describes Lara as a downstream iOS customization toolbox that publicly identifies DarkSword as its underlying kernel-exploit component. It also distinguishes the separate `lara-f2` port, because the two projects do not share the same backend or supported-version claims.

This is a high-level project and compatibility reference. It does not document exploit execution procedures or kernel-memory techniques.

## Upstream Lara

Repository: https://github.com/rooootdev/lara

The upstream Lara README describes the project as a customization toolbox that utilizes DarkSword.

### Maintainer-published support

The upstream README currently lists:

| iOS version | Published status |
| --- | --- |
| iOS 16.x | Possible, not generally confirmed |
| iOS 16.7.2 | Tested on A12 (iPhone XS Max); more testing requested |
| iOS 17.0–18.7.1 | Supported |
| iOS 18.7.2 and later (before iOS 26) | Not supported |
| iOS 26.0–26.0.1 | Supported |
| iOS 26.1 and later | Not supported |

The README also lists hardware exclusions for M5 and A19-family devices. These are the upstream maintainer's published claims and may change; they are not universal guarantees or independent K4tana verification.

### Publicly listed features

The upstream README lists customization and utility features including:

- File Manager (described by the project as full-disk read/write).
- MobileGestalt editor.
- Font, card, and custom overwrite options.
- Three-app bypass.
- Status-bar and SpringBoard customization options.
- JIT enabler, with the project's stated app entitlement limitation.
- OTA update and Screen Time controls.
- App decryption.

Feature availability and reliability may vary by release and environment. The upstream README also lists known issues, including RemoteCall instability and other feature-specific limitations.

## Lara F2 is a separate port

Repository: https://github.com/Ping-2o/lara-f2

`lara-f2` describes itself as a fork/port of upstream Lara that replaces its original exploit path with a distinct ANE F2 plane-ID kernel read/write backend. Its current README states a target range of iOS 27.0–27.2.1.

Its README also credits Terminus-derived compiler-clone transport code. This does **not** mean that Lara F2 is simply the upstream Terminus project, nor does it establish that its complete backend is identical to Terminus. K4tana should treat it as a separate downstream implementation and record its own version requirements.

The upstream Lara and Lara F2 compatibility statements must never be merged into one support range.

## K4tana device observation

### iPhone 13 Pro — iOS 17.7 (21H16)

The user reports testing the DarkSword-labelled upstream Lara variant on an iPhone 13 Pro (`iPhone14,2`) running iOS 17.7 (21H16).

The supplied screenshots show:

- Lara's status screen with completed indicators for **Run Exploit**, **Initialize System**, and **Initialize RemoteCall**.
- A warning in the app that RemoteCall may be relatively unstable.
- Lara's file browser displaying the `/var` directory and entries such as `audit`, `containers`, `datamigrator`, `db`, and `hardware`.

The user additionally reports successful use of **EU Enabler** and **3 App Limit Bypass**. Those individual feature outcomes are user-reported; the supplied screenshots do not show their separate result screens.

### Evidence boundaries

The screenshots support what Lara displayed and the file-browser location shown. They do not independently prove the internal exploit implementation or establish a general compatibility guarantee. The DarkSword attribution is based on the user's identification of the tested Lara variant and is consistent with the upstream project's public description.

The reported Lara F2 Terminus-variant rejection on iOS 17.7 is recorded separately in `COMPATIBILITY.md`. It must not be attributed to upstream Lara or treated as proof that Terminus itself failed to execute.

## Relevance to K4tana

Lara is useful as a downstream reference for how a DarkSword-based customization toolbox presents its stages and user-facing features. It should be compared with Cyanide at the application level, while keeping the underlying component claims separate.

K4tana currently has a positive user-reported Lara/DarkSword observation on one device and build. This is not enough to claim support for every iOS 17.7 device or to infer compatibility outside the tested configuration.

## References

- Upstream Lara: https://github.com/rooootdev/lara
- Lara F2: https://github.com/Ping-2o/lara-f2
- K4tana DarkSword record: [DARKSWORD.md](DARKSWORD.md)
- K4tana compatibility record: [COMPATIBILITY.md](COMPATIBILITY.md)

---

*This document summarizes public project descriptions and user-provided observations. It is not an exploit deployment or kernel-modification guide.*
