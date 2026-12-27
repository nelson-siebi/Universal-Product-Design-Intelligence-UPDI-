# Module: Brand Identity & Creative Direction

**Parent Skill**: [SKILL.md](../SKILL.md)  
**Primary Stage**: Design Strategy  
**Companion Resources**: [Aesthetic Archetypes](../resources/aesthetic-archetypes.md), [Reference Analysis Framework](../resources/reference-analysis-framework.md), [Design Review Rubric](../resources/design-review-rubric.md)

## Purpose

Prevent visual convergence across projects by forcing an intentional, domain-authentic brand identity and creative direction before any CSS, tokens, or UI components are written. This module eliminates **both** failure modes of AI-generated interfaces:

1. **AI Slop**: gratuitous purple/blue gradients, generic glowing cards, decorative badges, and unmotivated animations.
2. **Minimalist SaaS Convergence**: every product looking like the exact same neutral-gray, 1px-hairline, `Inter`-font Linear/Notion clone regardless of sector or audience.

---

## 1. Expressivity Calibration Scale (Levels 1–5)

Before choosing visual elements, calibrate the product's **Expressivity Level** from its operational reality (Stage 2: Product Modeling). Never apply Level 1 austerity to a consumer brand, nor Level 5 theatricality to an accounting ledger.

| Level | Posture | Typical Products | Visual & Motion Freedom |
| :--- | :--- | :--- | :--- |
| **1 — Pure Utility** | Maximum scan speed, zero distraction | ERPs, trading terminals, logistics ops, admin ledgers | Crisp hierarchy, tight density, functional color coding, minimal/instant transitions (`80–140ms`). |
| **2 — Precision Product** | Focused clarity with quiet craft | Developer tools, B2B SaaS, analytics workbenches, healthcare/legal tools | Distinctive surface temperature and typographic character; restrained accents; purposeful state transitions (`120–200ms`). |
| **3 — Branded Application** | Balanced usability and recognizable personality | Fintech consumer apps, productivity suites, marketplaces, EdTech | Intentional typeface pairing, memorable color signature, tactile micro-interactions (`150–260ms` with subtle spring easing). |
| **4 — Editorial & Lifestyle** | Atmosphere, storytelling, and strong visual voice | E-commerce, media/publishing, hospitality, institutional flagships, SaaS marketing | Asymmetric or editorial grids, expressive display typography, rich surface contrast, curated imagery, choreographed scroll/state reveals. |
| **5 — Flagship & Signature** | Unmistakable, art-directed identity | Creative studios, product launches, luxury brands, cultural/event sites | Bold typographic scale, unconventional composition, bespoke visual motifs, memorable tactile physics (always preserving legibility and accessibility). |

---

## 2. The Locked Creative Brief (Mandatory Pre-Token Gate)

For any new product, landing page, or major redesign, **lock a concise Creative Brief before defining design tokens or writing UI code**. Never skip straight to coding with unexamined defaults.

Define all five identity anchors explicitly:

1. **Named Aesthetic Archetype**: Select or synthesize a concrete direction from [aesthetic-archetypes.md](../resources/aesthetic-archetypes.md) (e.g., *Swiss Editorial Print*, *Warm Tactile Craft*, *Industrial Neo-Brutalist*, *Precision Telemetry*, *Atmospheric Dark Studio*). State in one sentence why this archetype fits the domain and audience.
2. **Expressivity Level (1–5)**: Declare the target level and justify it from user posture and task frequency.
3. **Typography Signature**:
   - Choose an intentional **Display / Heading** voice, **Body / UI** voice, and optional **Monospace / Technical** voice.
   - **Default Font Ban**: Never default to `Inter`, `Roboto`, `Open Sans`, `Arial`, or bare `system-ui` for brand/display headings on new sites unless explicitly mandated by an existing codebase or brand guideline.
   - Pair contrasting personalities deliberately (e.g., editorial serif + crisp grotesque, condensed display + humanist sans, geometric sans + technical monospace).
4. **Color & Surface Temperature**:
   - Reject unexamined `#FFFFFF` + `#F8FAFC` + `#3B82F6` defaults unless the brand genuinely demands clinical neutrality.
   - Choose a **surface temperature** (warm parchment/stone, cool slate/mineral, deep ink/obsidian, high-contrast paper/black, tinted architectural neutral) and an intentional **color distribution** (e.g., 60% primary canvas, 30% structural surface/ink, 10% decisive accent).
   - Define how surfaces separate (tonal depth, crisp architectural rules, paper-like borders, tactile elevation, or high-contrast blocks) so two consecutive projects do not share the same surface grammar.
5. **Structural & Interactive Signature**:
   - Define **1–2 recognizable layout or interaction motifs** unique to this product (e.g., asymmetrical split hero with live index rail, oversized tabular KPI masthead, tactile spring-loaded drawer, editorial margin annotations, full-bleed typographic bands).
   - Calibrate motion physics (crisp ease-out for Level 1–2; tactile spring curves and staggered choreography for Level 3–5; always honoring `prefers-reduced-motion`).

---

## 3. Anti-Convergence Discipline

When designing multiple products or screens, actively test against statistical LLM defaults:

- **Vary the canvas**: Do not default to pure `#FFFFFF` or generic `#0F172A` dark mode every time. Use domain-calibrated off-whites (warm bone, alabaster, newsprint), rich darks (charcoal, espresso, deep forest, midnight ink), or bold color-blocked bands where appropriate.
- **Vary the layout grammar**: Break out of the repetitive *"centered hero + 3 equal icon cards + alternating zig-zag + 3 pricing columns"* formula. Match layout rhythm to actual content hierarchy.
- **Vary surface geometry**: Radius, border weight, and elevation are identity tools—sharp `0–2px` architectural corners feel radically different from `12–20px` soft tactile surfaces or pill-accented consumer controls. Commit to one coherent geometry per product.
- **Respect existing brands first**: When working inside an established codebase with existing brand tokens, fonts, and design language, **preserve and elevate** that identity rather than replacing it.

---

## 4. The Anonymity Test (Pre-Code Identity Gate)

Before moving from **Design Strategy** to **Design System / Implementation**, run the **Anonymity Test**:

> **Question**: *If you strip out the brand logo and replace the text with placeholder copy, could this interface be mistaken for a generic SaaS template or for the last website you built?*

- **If YES**: The visual direction has converged to a default. Revise at least two of the five identity anchors (archetype, typography pairing, surface temperature, layout signature, or surface geometry) before writing code.
- **If NO**: Proceed to token architecture ([design-systems.md](./design-systems.md)) and encode the locked Creative Brief directly into semantic CSS variables/theme tokens so the identity stays consistent across every screen.
