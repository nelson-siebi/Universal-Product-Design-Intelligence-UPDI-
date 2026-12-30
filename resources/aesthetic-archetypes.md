# Resource: Aesthetic Archetypes & Creative Brief Template

Use this catalog during **Design Strategy** (with [brand-identity.md](../modules/brand-identity.md)) to select or synthesize a distinct visual identity for each project instead of falling back on generic defaults.

---

## 1. Contrasting Aesthetic Archetypes

Never reuse the same archetype across unrelated projects without strong domain justification. Adapt each archetype to the product's actual content, brand constraints, and WCAG contrast requirements.

| Archetype | Expressivity | Best-Fit Domains | Surface & Color Mood | Typography Direction | Structural & Surface Signature |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **1. Swiss Editorial & Print** | 3–5 | Publishing, media, cultural orgs, portfolios, high-trust B2B | Warm newsprint/off-white (`#F6F4EF`), deep ink black, 1 bold vermilion or cobalt accent | Editorial serif or sharp neo-grotesque display + clean humanist body + mono captions | Visible grid lines, oversized typographic hierarchy, asymmetric columns, `0–2px` sharp corners |
| **2. Warm Tactile Craft** | 3–5 | Food, hospitality, artisan e-commerce, wellness, lifestyle apps | Sand, linen, terracotta, olive, espresso ink; warm low-glare canvas | Expressive humanist serif display + warm geometric sans body | Soft organic radii (`12–20px`), subtle paper/surface warmth, generous breathing room, gentle tactile springs |
| **3. Industrial Neo-Brutalist** | 4–5 | Developer tools, creative agencies, music/events, bold startups | Concrete/chalk canvas or stark high-contrast yellow/acid/orange accents with crisp black rules | Heavy grotesque or condensed display + crisp technical mono | Bold `1.5–2px` structural borders, hard offset shadows or flat blocks, high-energy modular sections |
| **4. High-Contrast Luxury Monograph** | 4–5 | Fashion, architecture, real estate, private banking, flagship products | Pure obsidian or warm alabaster, champagne/bronze or monochrome restraint | High-contrast modern serif or ultra-tracked light display + refined sans | Dramatic negative space, full-bleed photography with strict aspect ratios, slow deliberate transitions |
| **5. Precision Telemetry** | 1–3 | DevOps, observability, aerospace/IoT, cybersecurity, hardware companions | Deep graphite/carbon surfaces (never muddy navy), crisp phosphor/amber/emerald status signals | Condensed geometric or technical sans + prominent `tabular-nums` monospace | Hairline instrument panels, live status indicators, dense keyboard-first layouts, ultra-fast state feedback |
| **6. Civic & Institutional Authority** | 2–3 | Public sector, universities, healthcare portals, legal/compliance | High-contrast ivory/white canvas, authoritative navy/forest/burgundy, strict AAA legibility | Classical readable serif or humanist sans + highly legible body scale | Clear breadcrumbs, predictable landmark navigation, calm structured content bands, zero gimmicks |
| **7. Playful Kinetic Consumer** | 3–5 | Consumer mobile apps, EdTech, social/community, booking, gamified tools | Bright clean canvas with energetic multi-tone semantic accents and high-contrast ink | Friendly rounded or expressive geometric display + clean readable sans | Tactile pill/card affordances, spring-physics micro-interactions, clear progressive disclosure |
| **8. Atmospheric Dark Studio** | 3–5 | AI creative tools, audio/video apps, gaming platforms, design studios | Layered charcoal/obsidian surfaces with subtle luminance stepping and 1 luminous focal accent | Sharp modern sans or wide display + crisp neutral UI sans | Focused darkroom framing around user content, subtle specular borders, zero neon rainbow clutter |
| **9. Dense Financial Ledger** | 1–2 | Banking, accounting, treasury, trading, multi-module ERP | Calm neutral paper/cool-gray canvas, high-contrast ink, unambiguous semantic green/red/amber | Clean Neo-Grotesque + strict `tabular-nums` monospace for all figures | Compact row density, sticky headers, pinned summary rails, zero decorative chrome, explicit confirmations |
| **10. Structured Modular Workbench** | 2–3 | Productivity suites, CRMs, collaborative workspaces, project ops | Stepped warm-gray or cool-stone surfaces with crisp structural separation and 1 calm brand accent | Crisp contemporary sans + subtle mono metadata | Multi-pane master-detail or collapsible rail, command palette, refined hover/focus states |

---

## 2. Locked Creative Brief Template

Fill this out concisely before defining tokens or writing UI code for any new product, screen family, or redesign:

```markdown
### Locked Creative Brief
- **Product & Audience**: [What the product is, who uses it, and in what context]
- **Expressivity Level**: [1–5] — [1-sentence rationale]
- **Aesthetic Archetype**: [Archetype name or hybrid synthesis]
- **Typography Signature**: Primary = `[family and fallback]` | Heading/body weights = `[roles]` | Optional second proportional family = `[N/A or isolated role and rationale]` | Functional code/log mono = `[N/A or family]` | Heading exceptions = `[none or documented]`
- **Color & Surface Temperature**: Canvas `[mood/role]`, Elevated `[mood/role]`, Ink `[mood/role]`, Accent `[mood/role]`
- **Surface Geometry & Motion**: Radii `[sharp / balanced / soft]`, Separation `[borders / tonal / elevation]`, Motion `[instant / crisp / tactile spring]`
- **First-view options**: [Three distinct compositions including no hero; chosen option and why]\n- **Route composition map**: [Main routes, focal content and primary action; shared grammar rather than repeated structure]\n- **Signature Layout Motif**: [1–2 concrete structural choices that make this product unmistakable]
- **Anonymity Test**: [Why this will NOT look like a generic SaaS template even without the logo]
```
