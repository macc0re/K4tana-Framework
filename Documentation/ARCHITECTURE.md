# K4tana Framework — Conceptual Architecture

## Purpose and status

This document defines a proposed organization for K4tana's research records and compatibility work. It describes a documentation and evaluation framework, not a functioning exploit orchestrator.

**Implementation status:** conceptual. No combined DarkSword–Terminus execution path or automated backend coordination is verified by K4tana.

The architecture deliberately keeps DarkSword and Terminus as independent subjects of evaluation. A shared project structure must not imply that the components can or should be chained together.

## Design principles

1. **Independent evaluation:** record each component's identity, requirements, and results separately.
2. **Evidence before claims:** distinguish maintainer-published support, user-reported observations, screenshot evidence, and independently reproduced results.
3. **Explicit environment identity:** include device model, SoC family, exact iOS version, and build where available.
4. **No inferred equivalence:** similarly named forks or application variants are not assumed to contain identical implementations.
5. **Fail closed in the record:** unknown or conflicting information remains unknown; it is not converted into a compatibility claim.
6. **Reproducibility and safety:** preserve non-sensitive evidence and document limitations without publishing exploit execution or platform-protection bypass procedures.

## Logical components

| Component | Responsibility | Current status |
| --- | --- | --- |
| **Framework Core** | Maintains project metadata, document conventions, and research record organization. | Conceptual |
| **Component Registry** | Identifies DarkSword, Terminus, and separately named downstream variants by source and revision. | Documentation-based |
| **DarkSword Profile** | Holds public project scope and DarkSword-specific compatibility observations. | Documentation available |
| **Terminus Profile** | Holds public project scope and Terminus-specific compatibility observations. | Documentation available |
| **Environment Profile** | Describes the device and software environment associated with each observation. | Manual records |
| **Compatibility Matrix** | Compares reported requirements and outcomes without merging unlike evidence. | Manual records |
| **Evidence Ledger** | Stores references to logs, screenshots, dates, source revisions, and evidence confidence. | Manual records |
| **Results & Stability** | Tracks outcomes, limitations, and whether observations have been repeated. | Manual records |

## Component identity model

Every tested application or component should have an explicit identity record:

- Project or application name.
- Variant or fork name.
- Repository or distribution source.
- Release, version, branch, or commit when known.
- Claimed underlying component.
- Whether that attribution comes from public source documentation, an application label, or user identification.

This prevents a result from one fork from being incorrectly attributed to another. In particular, a Cyanide build described by its source as DarkSword-based must be kept distinct from a separately identified Cyanide variant reported by the user to use Terminus.

## Environment profile

Each compatibility observation should capture:

| Field | Example / rule |
| --- | --- |
| Device model | iPhone 13 Pro |
| Hardware identifier | iPhone14,2 |
| SoC | Record when confirmed |
| iOS version | 17.7 |
| Build number | 21H16 |
| Application variant | Exact variant name, not just family name |
| Application version | Record if available |
| Test date | Local date of test |
| Evidence | Log excerpt, screenshot, or user report |
| Limitations | Missing metadata or uncertainty |

An observation applies only to the recorded environment. It must not be generalized to other devices or builds without additional evidence.

## Evidence classification

K4tana should label evidence using these categories:

- **Maintainer-stated:** information published in a project's own documentation.
- **User-reported:** an outcome described by the tester but not independently reproduced.
- **Screenshot-supported:** visible application state or UI result captured in an image.
- **Log-supported:** non-sensitive diagnostic output that identifies a reported state or component.
- **Independently reproduced:** repeated by another test process with matching environment details.

These categories describe the source of evidence, not a guarantee that an exploit or feature is safe, reliable, or universally compatible.

## Compatibility outcome vocabulary

Use consistent outcomes:

- **Not Tested:** no observation has been made.
- **Application Rejected:** the app declined the environment, for example during a version check; component execution is not established.
- **Initialization Reported:** the application displayed a completed initialization state.
- **Experimental Positive:** the user observed the intended high-level result in the recorded environment.
- **Runtime Failure Reported:** the application or component reported a failure after initialization was attempted.
- **Verified:** reserved for sufficiently documented, repeatable results with exact environment and component identity.
- **Unknown:** available evidence is insufficient or contradictory.

Do not label a preflight version rejection as a component runtime failure. Do not label a UI checkmark as independent proof of internal execution.

## Research workflow

1. Identify the exact application and component variant.
2. Record public source documentation and version claims.
3. Create an environment profile for the device and OS build.
4. Record the high-level observation and evidence type.
5. Separate app-level validation from component initialization and user-visible results.
6. Compare observations only when component identity and environment details are sufficiently similar.
7. Update the relevant component and compatibility documents when evidence changes.

This workflow is for organizing and evaluating research evidence. It does not specify how to execute, chain, or modify exploit components.

## Relationship between DarkSword and Terminus

K4tana is investigating whether the two independently developed research components have complementary, overlapping, or incompatible characteristics. The architecture does not assume that combining them improves capability or reliability.

Possible research conclusions:

- **Complementary:** documented roles differ and there is evidence of a useful, safe coordination boundary.
- **Overlapping:** the components provide substantially similar functions in the evaluated context.
- **Incompatible:** requirements or observed behavior conflict.
- **Undetermined:** evidence is insufficient to make a comparison.

Any future coordination proposal requires separate evidence and review. The existence of separate profiles in K4tana is not evidence that simultaneous execution or chaining is possible.

## Current reference records

- [Terminus](TERMINUS.md)
- [DarkSword](DARKSWORD.md)
- [Lara](LARA.md)
- [Cyanide](CYANIDE.md)
- [Compatibility](COMPATIBILITY.md)

## Current limitations

- The current records rely partly on user-reported observations.
- Exact source revisions for some tested application variants are not yet recorded.
- The public Cyanide repository identity must be distinguished from any separate Terminus-labelled Cyanide build.
- No independent K4tana reproduction or combined DarkSword–Terminus integration is established.

---

*This architecture is a conceptual research and documentation model. It is not an exploit chain, jailbreak design, or implementation guide.*
