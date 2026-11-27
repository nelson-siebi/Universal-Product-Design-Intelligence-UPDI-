# Module: Interaction Design

**Parent Skill**: [SKILL.md](../SKILL.md)  
**Primary Stages**: UX Architecture, Implementation  
**Companion Resource**: [Design Review Rubric](../resources/design-review-rubric.md)

## Purpose

Govern the behavior, ergonomics, state transitions, and error prevention of interactive components—forms, validation, feedback, overlays, tables, filters, search, keyboard flows, and micro-interactions.

---

## 1. Forms & Validation

- **Structure**: Group fields logically, order inputs naturally, keep single-column layouts for most forms (multi-column only for tightly coupled short fields like City/Postal Code or dense power-user forms), and mark optional vs. required fields clearly.
- **Input precision**: Match control type to data semantics (radio buttons for 2–5 mutually exclusive options, select/combobox for longer lists, date pickers with manual typing support, masked/formatted numeric inputs where helpful).
- **Validation timing**:
  - Validate on blur or submit—never show aggressive red errors before the user finishes typing a field.
  - Clear errors immediately once the user corrects the invalid input.
  - Display field-level error messages directly adjacent to the affected input and summarize form-level or server errors clearly with focus guidance.
- **Preservation**: Never wipe valid form values on submission failure or accidental navigation.

---

## 2. Feedback, Latency & System States

Every user action must produce clear, proportional feedback:
- **Immediate response (<100ms)**: Visual pressed/selected state or optimistic UI update (with clean rollback on error).
- **Short latency (100ms–1s)**: Inline button spinner or disabled pending state preventing duplicate submissions.
- **Extended latency (>1s)**: Skeleton loaders matching final layout geometry (avoid layout jump) or progress indicators with cancelation where appropriate.
- **Feedback channels**:
  - *Inline feedback*: Field errors, local save indicators, contextual alerts.
  - *Toasts/snackbars*: Non-blocking confirmation of background or transient actions (never hide critical errors that require reading/action in auto-dismissing toasts).
  - *Banners*: Persistent system-wide or view-wide conditions (offline mode, maintenance, billing/permission blocks).
- **Empty & error states**: Always explain *why* a view is empty or failed and provide the concrete next action (create, clear filters, retry, contact support).

---

## 3. Overlays: Modals, Drawers, Popovers & Menus

Select the lightest overlay that preserves user context:
- **Modal dialog**: Interruptive decisions, destructive confirmations, focused short tasks. Must trap focus, support `Esc` to close (unless mid-critical transaction), and restore focus to the trigger on close.
- **Side drawer / sheet**: Inspecting or editing record details while keeping the underlying list/workspace visible.
- **Popover / dropdown menu**: Contextual actions, compact pickers, secondary options. Keep menus scannable, group destructive actions separately at the bottom, and ensure viewport collision handling.
- **Avoid modal stacking**: Never open a modal on top of another modal; redesign the flow into a stepped view or dedicated page.

---

## 4. Data Tables, Filtering & Search

For data-heavy interfaces:
- **Table ergonomics**: Right-align numeric/currency columns, left-align text, keep sticky headers on long scrolls, provide clear sort direction indicators, and offer column truncation with accessible full-value inspection.
- **Filtering**: Surface active filters explicitly (removable filter chips + "Clear all"), show live result counts, and preserve filter/sort/pagination state in the URL or workspace state so reloads and sharing work predictably.
- **Search**: Support debounced live filtering or explicit submit depending on backend cost, highlight or clearly state zero-match queries, and offer instant reset.
- **Bulk actions**: Reveal a contextual action bar only when rows are selected, clearly displaying the selection count and scope (page vs. all matching records).

---

## 5. Keyboard Ergonomics & Error Prevention

- **Keyboard flows**: Full Tab/Shift+Tab traversal, Enter/Space activation, Escape dismissal, arrow-key navigation inside menus/tabs/listboxes, and optional power-user shortcuts (`Ctrl/Cmd+K`, `/` for search) that never hijack native browser shortcuts.
- **Error prevention**:
  - Prefer **Undo** over blocking confirmation dialogs for reversible actions.
  - For irreversible destructive actions (deleting records, transferring funds, revoking access), state the exact consequence clearly and require explicit confirmation proportional to risk.
  - Prevent double-clicks/duplicate mutations during in-flight requests.

---

## 6. Micro-Interactions & Transitions

- Use motion strictly to show causality (where an item came from, where it went, what changed).
- Keep UI transitions brisk and non-blocking; never force users to wait for decorative animations before interacting.
