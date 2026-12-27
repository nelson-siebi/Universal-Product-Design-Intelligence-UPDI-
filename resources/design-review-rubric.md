# Resource: Design Review Rubric

Use this rubric before writing implementation code (between **Design Strategy** and **Implementation**) to validate architectural and UX/UI decisions.

---

## 1. Comparative Architecture Check
- [ ] At least 2–3 candidate interface architectures were considered for non-trivial views/flows.
- [ ] The chosen topology minimizes task steps, context switching, and cognitive load for the primary user posture.
- [ ] The rationale for rejecting alternative layouts is concise and grounded in domain constraints.

## 2. Product & Workflow Alignment
- [ ] Layout density and navigation match the product archetype (not a generic default template).
- [ ] Zero invented business features, fake metrics, or unauthorized workflow steps appear in the design.
- [ ] Role/permission differences and critical edge states (empty, loading, error, unauthorized) are explicitly designed.

## 3. Anti-Generic & Anti-Clutter Audit
- [ ] Every component, card, badge, divider, icon, and chart has a clear functional justification.
- [ ] Zero gratuitous gradients, nested boxes, redundant status pills, oversized utility titles, or repetitive filler sections exist.
- [ ] The interface avoids both AI slop and sterile, personality-free wireframes.

## 4. Brand Identity & Anti-Slop Check (The Anonymity & 16-Tell Test)
- [ ] A **Locked Creative Brief** is defined before writing tokens/CSS (Expressivity Level 1–5, named Aesthetic Archetype, Color/Surface temperature, Single Layout Primitive).
- [ ] **Font Cohesion**: Max 1–2 deliberate font families (never 3 mismatched fonts in a hero, never the "italic serif single accent word" cliché, never unexamined `Inter`/`Roboto` defaults, and single cohesive stack when web fonts are unavailable).
- [ ] **Card-Free & Single Primitive**: Zero nested cards (cards inside cards), zero eyebrow badges above `H1`, zero colored left-border cards, zero generic `01 / 02 / 03` step boxes, zero pulsing status dots.
- [ ] **Anonymity Test passed**: Even with logo and copy removed, this interface has a distinct identity and triggers zero AI slop tells (2022 Purple, Claude Beige/Italic, GPT Sticker, or Minimalist shadcn clone).

## 5. Automatic Responsive & Technical Fit
- [ ] **Intrinsic Responsive**: Uses fluid `clamp()` typography/spacing, CSS `@container` queries on major sections/heroes, `auto-fit`/`minmax(min(100%, ...), 1fr)` grids, `text-wrap: balance/pretty`, and zero fixed-width bars/controls.
- [ ] Typography scale, semantic color contrast (WCAG AA+), spacing rhythm, and keyboard/screen-reader accessibility are accounted for.
- [ ] Existing codebase tokens, component primitives, and framework conventions are reused rather than duplicated.
