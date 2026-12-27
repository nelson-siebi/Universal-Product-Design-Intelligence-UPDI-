# Module: Brand Identity & Creative Direction

**Parent Skill**: [SKILL.md](../SKILL.md)  
**Primary Stage**: Design Strategy  
**Companion Resources**: [Aesthetic Archetypes](../resources/aesthetic-archetypes.md), [Reference Analysis Framework](../resources/reference-analysis-framework.md), [Design Review Rubric](../resources/design-review-rubric.md)

## Purpose

Prevent visual convergence across projects by forcing an intentional, domain-authentic brand identity and creative direction before any CSS, tokens, or UI components are written. This module eliminates **all four** recognized failure modes of AI-generated interfaces:

1. **2022 Purple/Glass Slop**: gratuitous lavender/purple gradients, frosted glassmorphism cards, glowing halos, and neon-on-dark defaults.
2. **Editorial "Claude" Slop**: reflex cream/beige paper background paired with an **italic serif accent word** inside a hero headline, uppercase micro-eyebrow labels above every heading, and soft rounded cards inside cards.
3. **Sticker "GPT" Slop**: thick colored left-border cards, hard offset shadows on every box, emoji nav icons, and identical 3-column icon-tile grids.
4. **Minimalist SaaS Convergence**: every product looking like the exact same neutral-gray, 1px-hairline, `Inter`-font `shadcn`/Linear clone regardless of sector or audience.

---

## 1. Expressivity Calibration Scale (Levels 1–5)

Before choosing visual elements, calibrate the product's **Expressivity Level** from its operational reality (Stage 2: Product Modeling). Never apply Level 1 austerity to a consumer brand, nor Level 5 theatricality to an accounting ledger.

| Level | Posture | Typical Products | Visual & Motion Freedom |
| :--- | :--- | :--- | :--- |
| **1 — Pure Utility** | Maximum scan speed, zero distraction | ERPs, trading terminals, logistics ops, admin ledgers | Crisp hierarchy, tight density, functional color coding, minimal/instant transitions (`80–140ms`). |
| **2 — Precision Product** | Focused clarity with quiet craft | Developer tools, B2B SaaS, analytics workbenches, healthcare/legal tools | Distinctive surface temperature and typographic character; restrained accents; purposeful state transitions (`120–200ms`). |
| **3 — Branded Application** | Balanced usability and recognizable personality | Fintech consumer apps, productivity suites, marketplaces, EdTech | Intentional typeface system, memorable color signature, tactile micro-interactions (`150–260ms`). |
| **4 — Editorial & Lifestyle** | Atmosphere, storytelling, and strong visual voice | E-commerce, media/publishing, hospitality, institutional flagships, SaaS marketing | Architectural or editorial grids without card-clutter, disciplined typography, strong imagery/composition, choreographed reveals. |
| **5 — Flagship & Signature** | Unmistakable, art-directed identity | Creative studios, product launches, luxury brands, cultural/event sites | Bold typographic scale, unconventional composition, bespoke visual motifs, memorable tactile physics (always preserving legibility and accessibility). |

---

## 2. The Locked Creative Brief (Mandatory Pre-Token Gate)

For any new product, landing page, or major redesign, **lock a concise Creative Brief before defining design tokens or writing UI code**. Never skip straight to coding with unexamined defaults.

Define all five identity anchors explicitly:

1. **Named Aesthetic Archetype**: Select or synthesize a concrete direction from [aesthetic-archetypes.md](../resources/aesthetic-archetypes.md). State in one sentence why this archetype fits the domain and audience.
2. **Expressivity Level (1–5)**: Declare the target level and justify it from user posture and task frequency.
3. **Typography Cohesion (Zero Franken-Fonts)**:
   - **Prefer ONE strong, versatile typeface family** across the hero and UI (using weight, size, tracking, and contrast for hierarchy) OR at most **two** deliberately paired families with strict boundaries. **Never mix 3 font families inside a hero or component.**
   - **Ban AI-cliché font habits**: Never use `Inter`, `Roboto`, `Open Sans`, `Arial`, or overused AI combos (`Space Grotesk` + `Instrument Serif`) by reflex on greenfield sites—and **never use the "single italic serif accent word" gimmick** inside a headline.
   - **Environment-aware font safety**: In sandboxed/offline/CSP-restricted environments where external web fonts cannot load, commit to a **single cohesive native typography stack** rather than mixing mismatched system serif (`Georgia`) and system sans (`Segoe UI`) in the same block.
4. **Color & Surface Temperature**:
   - Reject unexamined `#FFFFFF` + `#F8FAFC` + `#3B82F6` defaults, lavender-purple accents (`#8B5CF6`), AND reflex cream/beige palettes.
   - Choose a **surface polarity and temperature** grounded in the real domain, with an intentional **color distribution** (e.g., 60% primary canvas, 30% structural surface/ink, 10% decisive accent).
5. **Single Layout Primitive & Card-Free Discipline**:
   - **Commit to ONE strong layout primitive** (e.g., architectural hairline grid, full-bleed typographic bands, open split-screen workspace, interactive ledger/index) and repeat it consistently instead of mixing random card grids, stat banners, and step boxes.
   - **Default to card-free composition**: Separate content using whitespace, alignment, typography, and structural dividers—never wrap content in **cards inside cards** (nested cards) or rounded boxes when open layout works better.
   - **Original step & workflow patterns**: Never default to generic `01 / 02 / 03` numbered cards. Use domain-native progressive flows (expandable architectural ledger, live split configurator, interactive timeline rail, or command palette).

---

## 3. Anti-Convergence & Copy Discipline

- **Vary the canvas & layout grammar**: Break out of the repetitive *"eyebrow badge + centered H1 + 3 equal cards + alternating zig-zag"* formula.
- **Human copy, zero AI phrasing**: Ban em-dash overuse (`—`), forced contrast clichés (*"Not a tool. A platform."*), and buzzword filler (*"Supercharge"*, *"Next-generation"*, *"World-class"*).
- **Respect existing brands first**: In established codebases with existing brand tokens and fonts, **preserve and elevate** that identity rather than replacing it.

---

## 4. The Anonymity & Anti-Slop Test (Pre-Code Identity Gate)

Before moving from **Design Strategy** to **Design System / Implementation**, run both checks:

1. **Anonymity Test**: *If you strip out the logo and copy, could this interface be mistaken for a generic SaaS template or for the last site you built?* If YES → revise at least two identity anchors.
2. **Slop Tell Count**: Verify **zero** triggered tells from the deterministic anti-slop list in [visual-design.md](./visual-design.md) (no eyebrow badge above H1, no italic-serif hero word, no nested cards, no 3-font hero soup, no pulsing status dots, no `01/02/03` step cards).
