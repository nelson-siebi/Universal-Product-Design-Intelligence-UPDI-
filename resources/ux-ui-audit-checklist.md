# Resource: UX/UI Audit Checklist

Use this checklist during **Discovery** (auditing an existing interface) or **Validation** (final quality review). Mark each item `Pass`, `Fail`, or `N/A`.

---

## 1. Information Architecture & Usability
- [ ] Each screen communicates a single unmistakable primary purpose within 3 seconds.
- [ ] Navigation labels match domain vocabulary and clearly show current location.
- [ ] High-frequency user tasks require minimal clicks, scrolling, and memory recall.
- [ ] Complex/secondary controls use progressive disclosure without hiding required inputs.

## 2. Visual Hierarchy, Typography & Color
- [ ] Primary, secondary, and tertiary tiers are clearly separated by size, weight, contrast, and spacing.
- [ ] Line lengths, line heights, and numeric alignment (`tabular-nums`) support effortless scanning.
- [ ] Colors follow semantic roles with sufficient contrast (`>= 4.5:1` body text, `>= 3:1` large text & UI controls).
- [ ] Status communication never relies on color alone.

## 3. Layout, Proportions & Visual Restraint
- [ ] Vertical and horizontal axes align cleanly across headers, grids, forms, and tables.
- [ ] Spacing uses a consistent modular scale with no arbitrary magic-number drift.
- [ ] Zero decorative clutter, redundant badges, nested cards, or non-actionable filler widgets remain.

## 4. Interaction, States & Consistency
- [ ] All interactive states exist: default, hover, focus-visible, active, disabled, loading, selected, error.
- [ ] Empty, loading, partial, error, and permission-denied states provide clear recovery actions.
- [ ] Forms validate cleanly without wiping valid user input; destructive actions have proportional safeguards.
- [ ] Terminology, button placement, and component variants are consistent across screens.

## 5. Accessibility & Technical Integrity
- [ ] Full keyboard navigation works with logical tab order and visible focus indicators.
- [ ] Semantic HTML/native primitives, labels, `alt` text, and ARIA attributes are valid.
- [ ] Existing design tokens, component libraries, API contracts, and business logic remain intact.
