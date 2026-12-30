# Module: Design Systems

**Parent Skill**: [SKILL.md](../SKILL.md)  
**Primary Stages**: Design System, Evolution  
**Companion Resource**: [UX/UI Audit Checklist](../resources/ux-ui-audit-checklist.md)

## Purpose

Architect, extend, and maintain coherent design tokens, semantic color layers, typography scales, spacing systems, breakpoints, reusable component APIs, themes, documentation, and visual debt controls.

---

## 1. Token Architecture (Primitive → Semantic → Component)

Structure visual decisions as layered tokens so themes and evolutions remain maintainable:

1. **Primitive tokens**: Raw scale values (e.g., neutral steps, brand hues, spacing units, font families, radii). Never bind business screens directly to raw primitives when semantic tokens exist.
2. **Semantic tokens**: Intent-based aliases mapped to primitives:
   - Surfaces: `bg-canvas`, `bg-surface`, `bg-surface-subtle`, `bg-surface-elevated`
   - Text: `text-primary`, `text-secondary`, `text-muted`, `text-inverse`
   - Borders: `border-subtle`, `border-default`, `border-strong`, `border-focus`
   - Interactive & status: `accent-primary`, `accent-hover`, `status-success`, `status-warning`, `status-danger`, `status-info` (each with foreground/background/border pairings).
3. **Component tokens** *(only when justified)*: Scoped overrides for complex primitives (e.g., table header height, input border radius).

In existing codebases, **inspect and adopt existing token systems** (CSS custom properties, Tailwind config/theme, MUI/Chakra/Ant/SwiftUI/Compose themes) before introducing new variables.

---

## 2. Core System Scales

- **Typography role contract**: Define one primary proportional family and fallback by default; optional second proportional family only for a separate semantic role with justification. Functional code/log monospace is not decorative heading typography. Keep heading descendants on the same typography/color role unless a documented semantic or brand exception requires otherwise.\n- **Typography scale**: Define explicit semantic roles (`display`, `heading-lg`, `heading-md`, `heading-sm`, `body`, `body-sm`, `label`, `caption`, `code`) bundling font size, line height, weight, and letter spacing.
- **Spacing scale**: Enforce a predictable modular base (e.g., 4px / 0.25rem progression: 4, 8, 12, 16, 20, 24, 32, 40, 48, 64) for padding, gaps, and layout margins—eliminate arbitrary magic numbers (`13px`, `27px`).
- **Breakpoints & containers**: Standardize responsive breakpoints and max content widths across the entire application so views align consistently.
- **Radii & elevation**: Restrict border radii and shadow/elevation levels to a small, purposeful set (e.g., sharp/compact for dense enterprise tools vs. softer radii for consumer apps).

---

## 3. Component Specification, Variants & States

Design reusable primitives with narrow, composable APIs rather than bloated one-off props:
- **Clear variant taxonomy**: Express intent (`primary`, `secondary`, `ghost`, `danger`) and density/size (`sm`, `md`, `lg`) consistently across buttons, inputs, badges, and controls.
- **Mandatory state completeness**: Every interactive component must define and style:
  - `default`, `hover`, `active/pressed`, `focus-visible`, `disabled`, `loading`, `selected/checked`, and `invalid/error` (where applicable).
- **Slot/composition over prop explosion**: Prefer composable sub-elements (header, body, footer, leading/trailing slots) over dozens of boolean flags.

---

## 4. Theming & Cross-Screen Consistency

- Support light/dark or multi-brand themes through **semantic token remapping**, never via scattered hardcoded conditional color overrides in components.
- Verify contrast ratios independently in every supported theme (dark mode is not a mechanical inversion of light mode—surfaces use stepped luminance rather than heavy shadows).
- Maintain uniform terminology, icon semantics, button ordering (e.g., consistent Cancel/Confirm placement), and date/number formatting across all screens.

---

## 5. Documentation, Evolution & Visual Debt Control

- **Document only what prevents drift**: Token roles, component usage guidelines ("when to use X vs. Y"), do/don't boundaries, and accessibility requirements.
- **Prevent visual debt**:
  - Audit for duplicate components solving the same problem before creating new ones.
  - Deprecate legacy styles systematically rather than layering ad-hoc overrides (`!important`, inline one-off hacks).
  - Refactor repeated ad-hoc utility combinations into shared primitives once a pattern recurs across multiple screens.
