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
- [ ] The interface avoids the opposite failure mode: it has clear visual identity, hierarchy, and surface definition rather than looking like an unstyled wireframe.

## 4. Universal Standards & Technical Fit
- [ ] Typography scale, semantic color contrast, spacing rhythm, and keyboard/screen-reader accessibility are accounted for.
- [ ] Existing codebase tokens, component primitives, and framework conventions are reused rather than duplicated.
- [ ] Responsive behavior for tables, navigation, and dense controls is defined before coding.
