# Resource: Defect Severity Classification

Use this classification during **Validation** (see [visual-quality-assurance.md](../modules/visual-quality-assurance.md)) to triage defects objectively and enforce release gates.

---

## Severity Levels

| Level | Label | Definition & Examples | Release Gate |
| :--- | :--- | :--- | :--- |
| **P0** | **Critical / Blocker** | Core workflow broken, functional regression, primary action unreachable or obscured, severe layout collapse, unhandled crash/console error breaking UI, complete keyboard trap. | **Blocks release. Must fix and re-inspect immediately.** |
| **P1** | **Major** | Unintended page horizontal overflow, clipped text or controls, broken responsive breakpoint, WCAG AA contrast or focus-indicator failure, missing error/empty/loading state, misleading status cue. | **Blocks release. Must fix and re-inspect before sign-off.** |
| **P2** | **Minor** | Subtle alignment offset (2–4px), inconsistent spacing token, awkward line wrapping on edge strings, minor visual clutter or redundant styling. | **Fix in current iteration when within scope.** |
| **P3** | **Advisory** | Non-urgent design-system consolidation opportunity, optional motion polish, or future scalability improvement. | **Log for Evolution stage; does not block release.** |

---

## Defect Log Format (When Reporting Findings)

```text
[Severity] <Component / Route> @ <Viewport / State>
- Observed: <Exact visual, ergonomic, or functional defect>
- Root Cause: <Token, CSS layout, component state, or markup cause>
- Fix & Re-Inspection: <Change applied and verification result>
```
