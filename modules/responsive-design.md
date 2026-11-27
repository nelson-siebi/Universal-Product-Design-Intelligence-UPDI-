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

## 2. Navigation Adaptation

Transform navigation topology cleanly across breakpoints:
- **Desktop sidebar** → collapsible rail on tablet → slide-over drawer or bottom navigation bar on mobile.
- **Top horizontal nav** → concise primary links + accessible menu drawer on narrow screens.
- **Contextual toolbars & filters** → collapse secondary actions into an overflow menu or filter sheet on mobile while keeping search and primary action reachable.

---

## 3. Data Tables & Complex Content on Small Screens

Never let wide tables trigger unintended page-level horizontal scrolling. Choose the adaptation that preserves task comprehension:
1. **Priority columns + expandable row detail** (best for operational/ERP lists where scanning key identifiers matters).
2. **Structured stacked list / summary rows** (best for consumer/order/invoice lists with 3–5 key attributes).
3. **Scoped horizontal scroll container** with sticky first column and visible scroll cue (best for financial ledgers or comparison matrices where column alignment is mandatory).

---

## 4. Overflow, Wrapping & Fluid Layout

- **Zero accidental horizontal overflow** at any supported viewport width (`320px`/`375px` up to `1920px+`).
- Handle long strings defensively: user names, emails, URLs, localized labels (German/French strings often run 20–35% longer than English), and large currency amounts (`overflow-wrap: anywhere`, `min-width: 0` on flex/grid children, deliberate truncation with accessible full text).
- Use fluid grids (`minmax()`, `clamp()`, container queries where supported) to prevent awkward intermediate breakpoints (e.g., 768px–1024px tablets).

---

## 5. Input Modalities: Touch, Mouse & Hybrid Devices

- **Touch targets**: Minimum `44x44px` interactive hit area on touch viewports with adequate spacing between adjacent targets to prevent mis-taps.
- **No hover-only functionality**: Every action or critical tooltip revealed on `:hover` must remain accessible via tap, click, or keyboard focus on touch and hybrid devices (tablets with keyboards, touch laptops).
- **Adaptive density**: Tighten spacing on pointer-fine desktop environments for data-heavy tools; increase target size and vertical breathing room on coarse-pointer touch devices (`@media (pointer: coarse)` when appropriate).

---

## 6. Multi-Viewport Verification

Validate every modified screen across the breakpoints defined in [responsive-validation-matrix.md](../resources/responsive-validation-matrix.md)—especially narrow mobile (`375px`), tablet (`768px`), standard laptop (`1280px`), and wide desktop (`1440px+`)—checking both portrait/landscape orientation and browser zoom (`125%–200%`).
