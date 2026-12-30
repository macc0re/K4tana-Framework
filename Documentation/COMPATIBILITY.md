# Compatibility Test Record

## Record: iPhone 13 Pro — iOS 17.7

**Record date:** 2026-12-29  
**Device:** iPhone 13 Pro  
**iOS version:** 17.7  
**Exact build number:** Not recorded  
**Evidence type:** User-reported repeat test; original log excerpts have not yet been archived  
**Record status:** Experimental / awaiting log review

### Observed results

| Application variant | Reported component | Reported result |
| --- | --- | --- |
| Cyanide variant A | Terminus | User reports that access succeeded. |
| Cyanide variant B | DarkSword | User reports that access succeeded. |
| Lara F2 DarkSword variant | DarkSword | User reports that access succeeded. |
| Lara F2 Terminus variant | Terminus | Access was rejected after the application detected the device's iOS version as too low. |

### Interpretation

The Cyanide result is a positive user-reported observation for a Terminus-labelled variant on iOS 17.7. It is relevant evidence and means Terminus should not be marked categorically incompatible with iOS 17.7 on the basis of the Lara F2 result alone.

The Lara F2 result is not a confirmed negative execution test of the Terminus component. Based on the user's description, the application rejected the environment during a version check. Unless logs show that the component actually started and failed, this should be classified as an application-level compatibility gate rather than a demonstrated Terminus runtime failure.

The successful Cyanide result does not yet establish that its Terminus implementation is identical to the upstream Terminus project or that the same behavior is reproducible outside that application. The exact Cyanide variant identifiers, component revisions, iOS build number, and relevant log excerpts still need to be recorded.

### Current conclusion

- **Terminus on iOS 17.7 via Cyanide:** Positive user-reported result; experimental, not independently verified.
- **Terminus on iOS 17.7 via Lara F2:** Application rejected the device during version detection; component execution is unconfirmed.
- **DarkSword on iOS 17.7:** Positive user-reported results in Cyanide and Lara F2.
- **General compatibility claim:** Not established. Results apply only to the reported app variants and test environment.

### Evidence needed to improve confidence

1. Exact application names, variants, and versions for both Cyanide builds and both Lara F2 builds.
2. Exact iOS build number from the test device.
3. Relevant log lines showing component identification, initialization state, and final application-reported outcome.
4. A repeat test using the same recorded versions and environment.

Do not infer backend execution solely from a successful UI action or an application's displayed component label. Keep application-level validation, component initialization, and confirmed runtime results as separate evidence categories.

---

*This record documents reported observations only. It does not provide exploit instructions or establish universal device compatibility.*
