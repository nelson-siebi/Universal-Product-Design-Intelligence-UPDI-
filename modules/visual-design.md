# Module: Visual Design

**Parent Skill**: [SKILL.md](../SKILL.md)  
**Primary Stage**: Design Strategy  
**Companion Resource**: [Reference Analysis Framework](../resources/reference-analysis-framework.md)

## Purpose

Establish an authentic, domain-calibrated visual direction covering composition, proportions, hierarchy, typography, color, contrast, rhythm, surfaces, iconography, imagery, motion, reference analysis, and strict prevention of generic AI-styled interfaces.

---

## 1. Domain-Calibrated Artistic Direction

Derive visual character from product reality—never apply a default "modern SaaS" aesthetic indiscriminately:
- Define **tone** (e.g., crisp & utilitarian, calm & editorial, authoritative & institutional, warm & consumer-friendly, technical & precision-engineered).
- Define **surface strategy** (flat structural hairlines, subtle tonal layering, restrained elevation, or high-contrast editorial framing).
- Define **visual identity anchors** (typographic voice, restrained accent signature, spatial rhythm) so the product feels intentional and cohesive rather than sterile or generic.

---

## 2. Composition, Proportions & Spatial Rhythm

- **Structural grid & alignment**: Establish clear vertical and horizontal axes. Elements sharing a hierarchy level must align cleanly; misaligned margins immediately degrade perceived quality.
- **Intentional proportions**: Vary section weights and column ratios according to content importance (e.g., 2:1 primary workspace to inspector panel, asymmetric editorial grids) rather than forcing uniform 3-column or 4-column blocks everywhere.
- **Rhythm & whitespace**: Use whitespace actively to define grouping (proximity) and breathing room. Tighter spacing binds related items; wider spacing separates distinct functional regions.

---

## 3. Hierarchy & Typography

- **Clear typographic ladder**: Differentiate page title, section heading, subheading, body copy, UI labels, metadata, and numeric readouts through deliberate combinations of size, weight, tracking, and color contrast—not giant font sizes alone.
- **Legibility**: Keep prose line lengths between ~55–75 characters, pair line-heights to font size (tighter for headings, roomier for body), and enforce `tabular-nums` on financial figures, tables, KPIs, and timestamps.
- **Typeface pairing**: Limit to 1–2 complementary typefaces (plus monospace where code, IDs, or financial/technical codes warrant it). Respect existing project fonts when present.

---

## 4. Color, Contrast & Surfaces

- **Disciplined palette**: Build around a strong neutral scale (backgrounds, elevated surfaces, borders, primary/secondary/muted text), 1 primary brand/action accent, and clear semantic status colors (success, warning, danger, info).
- **Contrast first**: Guarantee readable foreground/background contrast for all text, icons, borders, and focus rings—never sacrifice legibility for muted pastel aesthetics.
- **Surface restraint**: Differentiate regions primarily through subtle background tonal shifts, alignment, and crisp 1px hairlines rather than heavy drop shadows or thick borders.

---

## 5. Iconography, Imagery & Motion

- **Iconography**: Use one consistent icon library, stroke weight, and optical size. Every icon must reinforce recognition or action; pair ambiguous icons with text labels.
- **Imagery & media**: Use photography, illustrations, or data visuals only when they add genuine domain context or clarity. Maintain consistent aspect ratios, focal cropping, and fallback states.
- **Purposeful motion**: Use subtle, fast transitions (typically 120–240ms) strictly to clarify spatial relationships, state transitions, and direct feedback. Respect `prefers-reduced-motion`.

---

## 6. Reference Analysis Without Plagiarism

When provided with screenshots, live sites, apps, mockups, or multiple references (see [reference-analysis-framework.md](../resources/reference-analysis-framework.md)):
1. Deconstruct **composition**, **proportions**, **hierarchy**, **density**, **rhythm**, **contrast**, and **interactive behaviors**.
2. Identify which underlying principles fit the target product's constraints and which conflict.
3. Synthesize an **original visual system** tailored to the target product—never copy layouts verbatim, never replicate brand signatures, and never mechanically stitch fragments from multiple references into an incoherent collage.

---

## 7. Anti-Generic AI Interface Discipline

Actively audit and eliminate common AI-generated visual clichés:
- **Never default to**: identical repeating card grids for unrelated data, gratuitous purple/blue gradients, arbitrary neon/accent colors, systematic oversized `border-radius` on every element, heavy blurred drop shadows, redundant status badges/pills on every row, decorative icons next to every heading, useless sparklines/charts with no analytical decision value, disproportionately giant hero titles on utility tools, or repetitive alternating marketing sections.
- **Avoid the opposite extreme**: Do not strip an interface into an unstyled, overly empty wireframe lacking hierarchy, surface definition, or visual confidence. Restraint means **high signal-to-noise ratio**, not absence of craft.
