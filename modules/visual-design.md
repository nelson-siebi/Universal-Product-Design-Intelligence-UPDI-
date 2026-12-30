# Module: Visual Design

**Parent Skill**: [SKILL.md](../SKILL.md)  
**Primary Stage**: Design Strategy  
**Companion Module**: [Brand Identity & Creative Direction](./brand-identity.md)  
**Companion Resources**: [Aesthetic Archetypes](../resources/aesthetic-archetypes.md), [Reference Analysis Framework](../resources/reference-analysis-framework.md)

## Purpose

Translate a locked brand identity into an authentic, domain-calibrated visual system covering composition, proportions, hierarchy, typography, color, contrast, rhythm, surfaces, iconography, imagery, motion, reference analysis, and strict prevention of both AI slop and minimalist SaaS convergence.

---

## 1. Domain-Calibrated Artistic Direction

Derive visual character from the **Locked Creative Brief** ([brand-identity.md](./brand-identity.md))—never apply a default "modern SaaS" aesthetic indiscriminately:
- Anchor every decision in the product's **Expressivity Level (1–5)** and **Aesthetic Archetype** ([aesthetic-archetypes.md](../resources/aesthetic-archetypes.md)).
- Define **tone** (e.g., crisp & utilitarian, warm & tactile, editorial & architectural, authoritative & institutional, bold & neo-brutalist, atmospheric & studio-dark).
- Define **surface strategy** suited to the archetype (architectural rules, warm tonal layering, tactile elevation, high-contrast color blocks, or crisp 1px instrument panels)—never reuse the same surface grammar by habit across unrelated projects.
- Define **visual identity anchors** (typographic voice, color temperature, layout motif, surface geometry) so the product is recognizable even without its logo.

---

## 2. Composition, Proportions & Spatial Rhythm

- **Structural grid & alignment**: Establish clear vertical and horizontal axes. Elements sharing a hierarchy level must align cleanly; misaligned margins immediately degrade perceived quality.
- **Intentional proportions**: Vary section weights and column ratios according to content importance (e.g., 2:1 primary workspace to inspector panel, asymmetric editorial grids, split mastheads) rather than forcing uniform 3-column or 4-column card grids everywhere.
- **Rhythm & whitespace**: Use whitespace actively to define grouping (proximity) and pacing. Tighter spacing binds related items; wider spacing separates distinct functional regions.

---

## 3. Hierarchy & Typography

- **Clear typographic ladder**: Differentiate page title, section heading, subheading, body copy, UI labels, metadata, and numeric readouts through deliberate combinations of size, weight, tracking, and color contrast—not giant font sizes alone.
- **Legibility**: Keep prose line lengths between ~55–75 characters, pair line-heights to font size (tighter for headings, roomier for body), and enforce `tabular-nums` on financial figures, tables, KPIs, and timestamps.
- **Intentional typeface pairing**: Limit to 1–2 complementary typefaces (plus monospace where code, IDs, or financial/technical codes warrant it). **Ban unexamined LLM defaults** (`Inter`, `Roboto`, `Open Sans`, `Arial`, bare `system-ui`) for display/brand headings on greenfield sites unless mandated by an existing codebase or brand system.

---

## 4. Color, Contrast & Surfaces

- **Temperature-calibrated palette**: Build around an intentional surface temperature (warm stone/paper, cool mineral, deep charcoal/obsidian, crisp architectural ink) with clear semantic roles (canvas, elevated surfaces, borders, primary/secondary/muted text, decisive brand accent, and semantic status colors). Do not fall back on `#FFFFFF` + `#F8FAFC` + `#3B82F6` by default.
- **Contrast first**: Guarantee readable foreground/background contrast (WCAG AA minimum, AAA for dense/institutional text) for all text, icons, borders, and focus rings—never sacrifice legibility for muted aesthetics.
- **Archetype-matched surface separation**: Separate regions using the method that fits the product's archetype and expressivity level—subtle tonal shifts, crisp structural borders, bold editorial rules, or tactile elevation—while avoiding heavy blurred drop-shadow clutter.

---

## 5. Iconography, Imagery & Motion

- **Iconography**: Use one consistent icon library, stroke weight, and optical size. Every icon must reinforce recognition or action; pair ambiguous icons with text labels.
- **Imagery & media**: Use photography, illustrations, or data visuals when they deepen brand storytelling or domain clarity. Maintain consistent aspect ratios, focal cropping, and fallback states.
- **Expressivity-calibrated motion**:
  - **Levels 1–2 (Utility / Precision)**: Crisp, fast functional transitions (`80–200ms`) focused on state feedback and spatial clarity.
  - **Levels 3–5 (Branded / Editorial / Flagship)**: Purposeful micro-interactions, tactile spring physics, and restrained staggered reveals that reinforce brand character without blocking input.
  - Always respect `prefers-reduced-motion`.

---

## 6. Reference Analysis Without Plagiarism

When provided with screenshots, live sites, apps, mockups, or multiple references (see [reference-analysis-framework.md](../resources/reference-analysis-framework.md)):
1. Deconstruct **composition**, **proportions**, **hierarchy**, **density**, **rhythm**, **contrast**, and **interactive behaviors**.
2. Identify which underlying principles fit the target product's constraints and which conflict.
3. Synthesize an **original visual system** tailored to the target product—never copy layouts verbatim, never replicate brand signatures, and never mechanically stitch fragments from multiple references into an incoherent collage.

---

## 7. Anti-Slop & Anti-Convergence Discipline (Deterministic Checklist)

Actively eliminate **all four** AI visual failure modes (2022 Purple/Glass Slop, Editorial "Claude" Slop, Sticker "GPT" Slop, and Minimalist SaaS Convergence). Before shipping any interface, verify **zero** of these deterministic AI tells leak through:

- **Typography tells (BANNED)**:
  - Mixing 2–3 unrelated fonts inside a hero or card (especially mismatched fallback `Georgia` + `Segoe UI` + `monospace` soup).
  - The **"italic serif single accent word"** cliché inside a display headline.
  - Reflex `Inter`, `Roboto`, `Space Grotesk + Instrument Serif` combos on greenfield sites.
  - All-caps micro-eyebrow labels or pill badges stacked above the main `H1` headline.
  - Unbalanced headlines with orphan stub words (always apply `text-wrap: balance` on headings and `text-wrap: pretty` on paragraphs).
- **Card & Layout tells (BANNED)**:
  - **Nested cards** (cards inside cards inside cards). Prefer open, card-free composition separated by whitespace, alignment, and crisp structural rules.
  - Identical 3-column icon-topped feature cards or `01 / 02 / 03` numbered step boxes.
  - Thick colored left-border accent cards (`border-left: 3px solid ...`).
  - Decorative hero KPI stat banners (`10M+`, `99.9%`) unrelated to live user tasks.
- **Surface, Motion & Copy tells (BANNED)**:
  - Gratuitous purple/lavender gradients, ambient radial glows, frosted glassmorphism, or pulsing green status dots.
  - Bounce/elastic spring overshoot on dialogs (use crisp `ease-out` / damped motion, animate only `transform` and `opacity`).
  - AI copywriting clichés: em-dash overuse (`—`), *"Not X. Y."* forced contrasts, and empty hype (*"Supercharge"*, *"Next-gen"*).


---

## 8. Route Composition and Distinctive First Views (Blocking for Major Design)

Before coding, inventory routes and their primary task, dominant content, first meaningful action and information density. Compare three different structures rather than three color variants. Include a no-hero option. Choose one route-specific composition, with one functional visual focal point.

- Operational console: begin with real workspace/task state, a live table, editor or domain-specific work surface; no marketing hero.
- Content/catalog: lead with relevant content, search/filter controls, or curated media.
- Product introduction: use an informative visual, product workflow preview, editorial narrative, or another defensible composition; a hero is optional, not a required component.
- Detail/settings flows: foreground the subject and controls without repeating the homepage introduction.
- Adjacent sections must vary composition when their content requires it (timeline, table, editorial band, interactive configurator); do not alternate layouts merely for novelty or repeat card-grid fillers.

Record a first-viewport fingerprint for every primary route: navigation location, focal content, alignment, dominant geometry, and main action. Compare fingerprints on desktop and mobile; common app shell is fine, cloned content structure across different tasks is not. Preserve the shared visual system.

## 9. Meaningful Motion and Visual Assets

Write a motion plan tied to actions (open inspector, sort, save, state transition, live data update); state trigger, purpose, duration and reduced-motion fallback. Do not animate every element on scroll, make navigation depend on animation, or use animations that move focus or obscure incident status. Prefer transform/opacity, and test keyboard/touch and reduced motion. Media must serve the task or story and be licensed; do not substitute unrelated stock photos for operational data or fabricate dashboards. No animation requirement for a screen whose best UX is static.
