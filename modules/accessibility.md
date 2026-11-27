# Module: Accessibility

**Parent Skill**: [SKILL.md](../SKILL.md)  
**Primary Stages**: UX Architecture, Design System, Implementation, Validation  
**Companion Resource**: [UX/UI Audit Checklist](../resources/ux-ui-audit-checklist.md)

## Purpose

Enforce WCAG 2.1/2.2 AA compliance (and AAA where institutional or regulatory context requires) across semantics, keyboard operability, focus management, screen readers, contrast, forms, motion, and complex interactive components.

---

## 1. Semantic Structure & Landmarks

- Use native semantic elements (`<header>`, `<nav>`, `<main>`, `<section>`, `<aside>`, `<footer>`, `<button>`, `<a>`, `<table>`, `<form>`) before reaching for `<div>`/`<span>` + ARIA.
- Maintain a single logical heading hierarchy (`<h1>` → `<h2>` → `<h3>`) without skipping levels purely for styling; control visual size via CSS/tokens.
- Distinguish actions (`<button>`) from navigation (`<a href>`). Never attach click handlers to non-interactive `<div>` elements without full keyboard/role semantics—use native controls instead.

---

## 2. Keyboard Operability & Focus Management

- **100% keyboard reachable**: Every interactive control, menu, filter, tab, and modal must be operable without a mouse.
- **Logical tab order**: Follow visual reading order; avoid positive `tabindex` values (`tabindex="1+"`).
- **Visible focus indicators**: Never remove focus outlines (`outline: none`) without providing a clear, high-contrast `:focus-visible` ring (`>= 3:1` contrast against adjacent surfaces).
- **Skip links & focus traps**: Provide a "Skip to main content" link on multi-link pages. Trap focus cleanly inside open modal dialogs and restore focus to the invoking trigger on close.

---

## 3. Color Contrast & Non-Color Cues

- **Text contrast**: Minimum `4.5:1` for normal text, `3:1` for large text (`>= 18pt` / `24px` regular or `>= 14pt` / `18.66px` bold).
- **UI components & graphics**: Minimum `3:1` contrast for input borders, focus rings, active toggles, icons conveying meaning, and chart segments.
- **Never rely on color alone**: Pair status colors (error, warning, success, trend direction) with text labels, icons, patterns, or explicit symbols so color-blind users receive identical meaning.

---

## 4. Screen Readers, Labels & Live Regions

- **Accessible names**: Every form control needs a programmatically associated `<label>` (or `aria-label`/`aria-labelledby` when visual label is intentionally absent). Every icon-only button requires a clear accessible name.
- **Images & icons**: Provide concise descriptive `alt` text for informative images; mark purely decorative images/icons with `alt=""` or `aria-hidden="true"`.
- **Dynamic announcements**: Use `aria-live="polite"` for non-urgent status updates (filter counts, saved state) and `role="alert"` / `aria-live="assertive"` sparingly for urgent errors or session warnings.

---

## 5. Accessible Forms & Error Handling

- Bind helper text and error messages to inputs with `aria-describedby` and set `aria-invalid="true"` on invalid fields.
- Never use placeholder text as a substitute for a visible label (placeholders disappear on input and frequently fail contrast checks).
- On form submission error, provide clear remediation instructions and move focus to the error summary or first invalid field.

---

## 6. Motion & Complex Widgets

- **Reduced motion**: Honor `prefers-reduced-motion: reduce` by disabling non-essential parallax, auto-playing animations, and large spatial transitions while keeping instant/subtle opacity state feedback.
- **Complex widgets**: Follow WAI-ARIA Authoring Practices for tabs (`role="tablist"`, `aria-selected`, arrow keys), comboboxes, accordions (`aria-expanded`, `aria-controls`), menus, and dialogs (`role="dialog"`, `aria-modal="true"`).
