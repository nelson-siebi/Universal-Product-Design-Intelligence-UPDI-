# Usage Guide

## 1. How UPDI Activates in Antigravity IDE

Once installed globally or inside a project workspace (see [INSTALLATION.md](./INSTALLATION.md)), Antigravity discovers `SKILL.md` automatically via its YAML frontmatter.

- **Automatic activation**: Prompts involving UI/UX design, new screens, redesigns, design systems, frontend architecture, responsive fixes, accessibility audits, or visual QA trigger UPDI automatically.
- **Explicit activation**: Reference UPDI directly in your prompt (e.g., *"Use the universal-product-design-intelligence skill to design and implement the invoice approval workflow"*).

---

## 2. Scaling the 8-Stage Methodology to Task Size

UPDI adapts its rigor so minor changes stay fast while complex initiatives get full product and architectural depth:

| Scenario | Recommended Stages & Modules |
| :--- | :--- |
| **Small visual/CSS fix** | Local Discovery → Implementation → Visual QA (`visual-quality-assurance.md`). |
| **Adding a form, table, or modal** | Discovery → UX/Interaction (`interaction-design.md`, `accessibility.md`) → Design System reuse → Implementation → Validation. |
| **Designing a new screen or flow** | Discovery → Product Modeling (`product-intelligence.md`) → Comparative UX Architecture (`ux-research.md`) → Visual Direction (`visual-design.md`) → Implementation (`frontend-engineering.md`, `responsive-design.md`) → Validation. |
| **New product or full redesign** | Full 8-stage lifecycle across all relevant modules plus `resources/product-context-template.md` and `resources/design-review-rubric.md`. |

---

## 3. Working With Visual References

When sharing screenshots, live URLs, or mockups with an agent using UPDI:
- State **why** each reference is provided (e.g., *"study the information density and table hierarchy of Ref A, and the typographic restraint of Ref B"*).
- UPDI applies [resources/reference-analysis-framework.md](../resources/reference-analysis-framework.md) to extract proportions, rhythm, hierarchy, density, contrast, and behaviors—producing an original interface rather than a copy or collage.

---

## 4. Prompting Patterns for Best Results

- **Brownfield feature**: *"Inspect our existing React/Tailwind components first. Using UPDI, design and implement the supplier return detail drawer without inventing new backend fields, then verify desktop and mobile rendering."*
- **UX/UI audit**: *"Run a UPDI UX/UI and accessibility audit on `/checkout` using `ux-ui-audit-checklist.md` and classify findings with `defect-severity-classification.md` before changing any code."*
- **Architecture comparison**: *"Before coding the dispatch console, compare 2–3 interface architectures using UPDI Product Intelligence and UX Research, justify the best fit, and wait for approval."*
