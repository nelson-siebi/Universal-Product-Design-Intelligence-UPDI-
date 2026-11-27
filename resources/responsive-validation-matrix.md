# Resource: Responsive Validation Matrix

Use this matrix during **Validation** (see [responsive-design.md](../modules/responsive-design.md) and [visual-quality-assurance.md](../modules/visual-quality-assurance.md)) to test multi-viewport and multi-input fidelity systematically.

---

## 1. Core Viewport Matrix

| Breakpoint Profile | Typical Width | Primary Checks |
| :--- | :--- | :--- |
| **Compact Mobile** | `320px–375px` | Zero horizontal overflow, readable text without pinch-zoom, `>= 44x44px` touch targets, stacked forms, adapted tables/nav. |
| **Large Mobile / Phablet** | `412px–480px` | Balanced spacing, modal/drawer margins, sticky footer/header clearance, thumb-reachable primary actions. |
| **Tablet Portrait** | `768px–834px` | Clean intermediate grid transitions (avoid awkward stretched single columns or squished 4-column rows), collapsible sidebar/rail. |
| **Tablet Landscape / Small Laptop** | `1024px–1280px` | Multi-pane proportions hold without clipped labels, toolbar wrapping stays orderly, table headers stay legible. |
| **Desktop / Wide Screen** | `1440px–1920px+` | Intentional max-width or fluid workspace utilization (no ultra-wide 140-character prose lines or stranded controls). |

## 2. Input Modality & Stress Checks
- [ ] **Touch / Coarse pointer**: No hover-only critical controls or tooltips; sufficient spacing between adjacent buttons/links.
- [ ] **Keyboard-only**: Navigation menus, drawers, tables, and dialogs remain fully operable at both mobile and desktop breakpoints.
- [ ] **Browser zoom (`125%–200%`)**: Text scales cleanly without overlapping containers or clipped primary buttons.
- [ ] **Content stress**: Long names, emails, localized labels (+30% length), large numeric values, and zero/high item counts render without breaking layout.
- [ ] **Orientation switch**: Portrait ↔ landscape transitions preserve scroll/form context cleanly on mobile/tablet.
