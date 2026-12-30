# Module: Visual Quality Assurance

**Parent Skill**: [SKILL.md](../SKILL.md)  
**Primary Stage**: Validation  
**Companion Resources**: [Defect Severity Classification](../resources/defect-severity-classification.md), [Responsive Validation Matrix](../resources/responsive-validation-matrix.md)

## Purpose

Verify rendered interfaces empirically in a real browser or target runtime, detect visual, ergonomic, responsive, and functional defects, classify their severity, fix root causes, and re-inspect until clean.

---

## 1. Live Inspection Protocol

Never sign off on UI changes solely from source code inspection when live execution is possible:
1. **Launch and render** the actual application or preview in a real browser (or mobile simulator/preview for native targets).
2. **Verify console & network health**: Check for runtime errors, failed asset/font loads, broken image URLs, and hydration or layout warnings.
3. **Inspect rendered geometry**: Examine actual computed layout, alignment, spacing, wrapping, contrast, and overflow across all affected routes and components.

---

## 2. Multi-Dimensional Visual Audit

Inspect each rendered view against these concrete dimensions:
- **Proportions & alignment**: Grid axes align cleanly, margins/padding follow the spacing scale, no lopsided whitespace or cramped containers.
- **Density & clutter**: Information density matches product context (Section 3 of `SKILL.md`), zero superfluous decorative cards, badges, dividers, or filler widgets remain.
- **Typography & legibility**: Clear hierarchy between levels, clean line wrapping, no clipped headings or colliding labels, tabular alignment on numeric columns.
- **Color & contrast**: Cohesive palette, readable text and border contrast in all supported themes (light/dark), clear distinction between primary and secondary actions.
- **Interactive & edge states**: Exercise hover, focus-visible, active, disabled, loading, empty, error, and long-text/boundary data states.
- **Responsive fidelity**: Test across target viewports (mobile, tablet, laptop, wide desktop) and zoom levels with zero unintended horizontal scroll or clipped controls.
- **Functional regressions**: Confirm existing navigation, forms, filters, buttons, and data bindings remain fully intact.

---

## 3. Defect Classification & Release Gate

Classify every detected issue using [defect-severity-classification.md](../resources/defect-severity-classification.md):
- **P0 — Critical / Blocker**: Broken core workflow, unreadable/obscured primary content, inaccessible critical control, severe layout collapse, or functional regression. **Blocks release.**
- **P1 — Major**: Significant overflow, clipped text/buttons, broken responsive breakpoint, WCAG AA contrast/keyboard failure, or missing error/empty state. **Blocks release.**
- **P2 — Minor**: Subtle alignment drift, inconsistent spacing token, minor wrapping awkwardness, or non-critical visual polish issue. **Fix before release when scoped.**
- **P3 — Advisory**: Optional long-term refinement or design-system consolidation note. **Log for evolution.**

---

## 4. Fix & Re-Inspection Loop

1. Fix the **root cause** in tokens, layout structure, or component code (avoid fragile pixel band-aids).
2. **Re-render and re-inspect** every affected viewport and state—fixing one breakpoint frequently introduces regressions in another.
3. Repeat until **zero P0 and zero P1** defects remain and the pre-validation grid in `SKILL.md` Section 7 passes completely.

---

## 5. Honest Reporting Under Environment Limits

If a live browser, dev server, or simulator cannot be run in the current environment:
- Execute thorough static checks (layout flow, responsive classes/media queries, token contrast, semantic HTML, ARIA attributes, build/type checks).
- Explicitly report what was **verified statically** and what remains **unverified visually**—never claim visual perfection without live inspection.


---

## Release Gate: Rendered Typography, Composition and Motion

For a new screen or major redesign, collect the following evidence against actual rendered output, not just screenshots of source code:

1. **Typography contract**: record intended family/role, fallback stack, weight/style, and target language. Wait for fonts to settle (e.g. `document.fonts.ready` on web), inspect network/actual rendered fonts when devtools supports it, and verify fallback in a blocked-font test. Inspect computed `fontFamily`, `fontStyle`, `fontWeight`, and `color` on every visible heading and every text-bearing descendant. Divergence from its heading role is a FAIL unless an explicit exception is documented. Computed font-family lists alone do not prove which font rendered. Native platforms use equivalent runtime inspection.
2. **Composition matrix**: capture primary routes at mobile, desktop and relevant intermediate widths (including signed-in/empty/error). List each route's focal content, primary action and first-view layout. Compare against the locked alternatives, including the no-hero option. A repeated promotional hero or generic card stack on operational routes is a FAIL; a shared navigation shell is not.
3. **Motion**: exercise important transitions via pointer, keyboard and touch; enable reduced motion and verify all content/actions remain usable without movement. Check no clipping, focus loss, interaction-blocking animation or layout shifts. Static screens can pass if motion adds no value.
4. **Evidence record**: route, viewport, state, screenshot location, observed defect, fix and retest outcome. Mark unavailable tests UNVERIFIED. Do not claim success solely from an automated screenshot or a CSS lint pass.

Illustrative web audit (adapt selector to actual headings; output is a candidate list to review, not a font-rendering proof):
```js
await document.fonts.ready;
const roles = ['fontFamily','fontStyle','fontWeight','color'];
const anomalies = [...document.querySelectorAll('h1,h2,h3,h4,[role="heading"]')]
  .filter(h => h.getClientRects().length)
  .flatMap(h => [...h.querySelectorAll('*')]
    .filter(n => n.getClientRects().length &&
      [...n.childNodes].some(t => t.nodeType === 3 && t.textContent.trim()))
    .map(n => ({heading: h.textContent.trim().slice(0,100),
      fragment: n.textContent.trim().slice(0,80),
      differences: roles.filter(k => getComputedStyle(n)[k] !== getComputedStyle(h)[k])}))
    .filter(x => x.differences.length));
console.table(anomalies);
```
