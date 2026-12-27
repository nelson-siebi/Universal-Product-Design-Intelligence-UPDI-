# Module: Responsive Design

**Parent Skill**: [SKILL.md](../SKILL.md)  
**Primary Stages**: UX Architecture, Implementation, Validation  
**Companion Resource**: [Responsive Validation Matrix](../resources/responsive-validation-matrix.md)

## Purpose

Ensure interfaces adapt structurally and ergonomically across mobile, tablet, desktop, wide screens, and mouse/touch/hybrid input modalities—calibrated to each product's primary usage context rather than applying blind "mobile-first" or desktop-shrinking formulas.

---

## 1. Context-Driven Viewport Strategy

Choose the primary design anchor based on actual user posture (Section 3 of `SKILL.md`):
- **Mobile-first**: Consumer apps, field/logistics tools, on-the-go approvals, public services with high mobile traffic.
- **Desktop-first with graceful mobile adaptation**: High-density ERP/CRM workbenches, trading/financial consoles, developer tools, multi-pane analytics.
- **Truly multi-device parity**: E-commerce, marketplaces, SaaS dashboards, educational platforms.

Never degrade desktop productivity with oversized mobile padding, and never make mobile unusable by cramming unadapted desktop columns onto a 375px screen.

---

## 2. Navigation Adaptation & Strict Nav Hygiene

Never let 6+ navigation links and a search input awkwardly wrap into jagged multi-row headers on tablet or mobile. Enforce disciplined navigation topology across container widths:

- **Desktop single-row discipline (`>= 860px`)**: Keep primary brand left, concise top-level navigation links centered or left-aligned on **one clean horizontal line**, and utility controls (expandable search toggle/bar, saved items/notifications, profile avatar) cleanly grouped on the right.
- **Compact mobile & narrow-container header (`< 860px`)**: Show **only** Brand + Search toggle + Menu button (hamburger/drawer trigger) in the top bar. Move secondary links into a **smooth slide-down or slide-over navigation drawer** (and optional clean single-row scrollable category pill strip below the header when browsing catalogs).
- **Desktop sidebar** → collapsible rail on tablet → slide-over drawer or bottom navigation bar on mobile.
- **Contextual toolbars & filters** → collapse secondary actions into an overflow menu or filter sheet on mobile while keeping search and primary action reachable.

---

## 3. Data Tables & Complex Content on Small Screens

Never let wide tables trigger unintended page-level horizontal scrolling. Choose the adaptation that preserves task comprehension:
1. **Priority columns + expandable row detail** (best for operational/ERP lists where scanning key identifiers matters).
2. **Structured stacked list / summary rows** (best for consumer/order/invoice lists with 3–5 key attributes).
3. **Scoped horizontal scroll container** with sticky first column and visible scroll cue (best for financial ledgers or comparison matrices where column alignment is mandatory).

---

## 4. Automatic & Intrinsic Responsive Engineering

Never rely on brittle breakpoint cliffs (`text-4xl sm:text-5xl`, rigid `lg:grid-cols-12`, or fixed pixel widths like `w-36`) that break at intermediate widths, side-panes, or split screens. Build layouts that adapt **automatically**:

- **Fluid typography & spacing with `clamp()`**: Scale display headings, section padding, and gaps continuously between `360px` and `1440px` (e.g., `font-size: clamp(1.85rem, 1rem + 3.2vw, 3.75rem);`, `padding-inline: clamp(1rem, 4vw, 3.5rem);`) so heroes never explode on mobile or look tiny on wide monitors.
- **Container Queries (`@container`) over viewport-only guesses**: Mark major sections, heroes, and panels with `container-type: inline-size` so layouts reflow cleanly based on their **actual parent container width** (essential for drawers, split views, embeds, and side-panes), not just `window.innerWidth`.
- **Intrinsic CSS Grids**: Prefer `grid-template-columns: repeat(auto-fit, minmax(min(100%, 18rem), 1fr))` and fluid asymmetric splits over hardcoded column spans that crush content between `640px` and `1024px`.
- **Optical wrapping & zero overflow**:
  - Apply `text-wrap: balance` to headings and `text-wrap: pretty` to body paragraphs to prevent ugly orphan lines.
  - Enforce `min-width: 0` on flex/grid children, `max-width: 100%` on media, and **zero fixed pixel widths** on progress bars, meters, or interactive controls.
  - Use dynamic viewport units (`svh`/`dvh`) rather than brittle `100vh` on mobile, and guarantee **zero accidental horizontal overflow** from `320px` to `1920px+`.
  - Handle long strings defensively (French/German labels often run 20–35% longer than English).

---

## 5. Input Modalities: Touch, Mouse & Hybrid Devices

- **Touch targets**: Minimum `44x44px` interactive hit area on touch viewports with adequate spacing between adjacent targets to prevent mis-taps.
- **No hover-only functionality**: Every action or critical tooltip revealed on `:hover` must remain accessible via tap, click, or keyboard focus on touch and hybrid devices (tablets with keyboards, touch laptops).
- **Adaptive density**: Tighten spacing on pointer-fine desktop environments for data-heavy tools; increase target size and vertical breathing room on coarse-pointer touch devices (`@media (pointer: coarse)` when appropriate).

---

## 6. Multi-Viewport Verification

Validate every modified screen across the breakpoints defined in [responsive-validation-matrix.md](../resources/responsive-validation-matrix.md)—especially narrow mobile (`375px`), tablet (`768px`), standard laptop (`1280px`), and wide desktop (`1440px+`)—checking both portrait/landscape orientation and browser zoom (`125%–200%`).
