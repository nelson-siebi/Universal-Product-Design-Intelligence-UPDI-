# Changelog

All notable changes to **Universal Product Design Intelligence (UPDI)** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.3.0] - 2026-12-30

### Added
- Mandatory route-specific composition decisions including a no-hero alternative; task-first operational screens and cross-route fingerprint checks.
- Coherent heading typography contract and rendered DOM audit, font loading/fallback checks and documented exceptions.
- Motion evidence with reduced-motion, keyboard and touch checks; screenshot-based pass/fail/unverified record.
- Shared visual grammar replaces repeated layout primitives; design rules now require observable evidence before sign-off.

## [2.2.0] - 2026-12-27

### Added & Refined
- **Calibrated Border-Radius & Living Motion (`modules/brand-identity.md`)**: Prevents over-correcting into sharp `0px` corners across every project; requires domain-calibrated surface geometry (`0–2px` editorial/telemetry, `8–14px` streaming/product, `14–20px` warm consumer) and purposeful living micro-interactions (media hover zoom, quick-action reveals, tactile press, smooth modal/view transitions).
- **Proactive UX Optimization & Rich Visual Media (`modules/brand-identity.md`)**: Instructs agents to proactively elevate the user's brief with high-value UX touches and deliver rich visual media (generated assets, curated placeholder photography, or richly illustrated domain visuals) instead of bare geometric placeholders.
- **Strict Responsive Navigation Hygiene (`modules/responsive-design.md`)**: Bans jagged multi-row wrapping headers; enforces single-row desktop nav with expandable search and compact mobile headers with smooth navigation drawers.

## [2.1.0] - 2026-12-27

### Added & Hardened
- **Deterministic Anti-AI-Slop Rules (`modules/brand-identity.md`, `modules/visual-design.md`, `resources/design-review-rubric.md`)**: Grounded in empirical 2026 AI slop audits (Impeccable 69 tells & Krebs 16 patterns), UPDI now explicitly bans all four AI visual failure modes—including **Editorial "Claude" Slop** (reflex cream/beige + italic serif single accent word + uppercase eyebrow badge above `H1`), **Nested Cards**, **3-font hero soup**, colored left-border cards, pulsing status dots, and generic `01 / 02 / 03` step boxes.
- **Typography Cohesion & Card-Free Composition**: Enforces max 1–2 cohesive font families (single native stack in CSP/offline sandboxes), single repeating layout primitive, and open architectural composition without boxes-inside-boxes.
- **Automatic & Intrinsic Responsive Engineering (`modules/responsive-design.md`)**: Mandates fluid `clamp()` typography & spacing, CSS `@container` queries on major heroes/panels, intrinsic `repeat(auto-fit, minmax(min(100%, ...), 1fr))` grids, `text-wrap: balance/pretty`, `svh`/`dvh`, and zero fixed pixel widths.

## [2.0.0] - 2026-12-27

### Added
- **Brand Identity & Creative Direction (`modules/brand-identity.md`)**: New 10th specialized module introducing the 5-level **Expressivity Calibration Scale**, the mandatory **Locked Creative Brief** pre-token gate, default LLM font bans (`Inter`, `Roboto`, `Open Sans`, `Arial` for greenfield display headings), anti-convergence discipline, and the **Anonymity Test**.
- **Aesthetic Archetypes Catalog (`resources/aesthetic-archetypes.md`)**: New 7th operational resource providing 10 contrasting aesthetic archetypes (Swiss Editorial, Warm Tactile Craft, Industrial Neo-Brutalist, High-Contrast Luxury Monograph, Precision Telemetry, Civic Authority, Playful Kinetic Consumer, Atmospheric Dark Studio, Dense Financial Ledger, Structured Modular Workbench) plus a ready-to-fill Locked Creative Brief template.
- **Companion Skill — Engineering Team Protocol (`companion-skills/engineering-team-protocol/`)**: Standalone Agent Skill (`SKILL.md` + `architecture-spec-template.md` + `code-review-checklist.md`) encoding senior engineering team roles: Staff Architect specs, surgical minimal diffs, strict TDD (Red-Green-Refactor), sub-agent task isolation, Two-Stage Independent Code Review, Systematic Root-Cause Debugging, and Git hygiene.
- **Cross-Platform Tooling (`scripts/install.sh`, `scripts/validate.sh`)**: Zero-dependency Bash installer and validation suite for Linux/macOS alongside updated PowerShell scripts (`-IncludeEngineeringTeam` support).

### Changed
- **Core Orchestrator (`SKILL.md`)**: Upgraded to `2.0.0`; integrated Stage 4 *Design Strategy & Brand Identity*, Locked Creative Brief, Expressivity Calibration, Anonymity Test, anti-slop + anti-convergence policy, and updated module/resource registries (10 modules, 7 resources).
- **Visual Design (`modules/visual-design.md`)**: Removed accidental minimalist SaaS convergence bias; aligned surface separation, color temperature, typography, and motion physics with the product's Expressivity Level (1–5) and Aesthetic Archetype.
- **Design Review Rubric (`resources/design-review-rubric.md`)**: Added Section 4 (*Brand Identity & Anti-Convergence Check / Anonymity Test*).

## [1.0.1] - 2026-11-27

### Security & Fixes
- Hardened `scripts/install.ps1` stale-file cleanup with strict manifest path validation (`Test-SafeStaleManagedPath`): blocks path traversal (`..`), drive/UNC paths, symlinks/reparse points, and any deletion outside the UPDI target directory; restricts automatic stale removal strictly to previously managed `.md` files inside `modules/` and `resources/`, protecting personal files.
- Expanded `scripts/validate.ps1` sandboxed installer tests to verify that traversal entries and root-level personal files injected into `.updi-manifest.json` are refused and preserved untouched.
- Updated `docs/INSTALLATION.md` to document the manifest deletion boundaries.

## [1.0.0] - 2026-11-27

### Added
- **Core Orchestrator (`SKILL.md`)**: Agent Skills-compliant frontmatter (`name`, `description`, `version`), behavioral decision protocol, 8-stage adaptive methodology with task-proportional scaling, product intelligence & professional context calibration, comparative architecture selection, principled visual reference analysis, strict anti-clutter/anti-generic policy, universal vs. context-dependent UX/UI standards, technical discipline, empirical QA with pre-validation evaluation grid, and progressive module/resource registries.
- **Nine Specialized Modules (`modules/`)**:
  - `product-intelligence.md`
  - `ux-research.md`
  - `visual-design.md`
  - `design-systems.md`
  - `interaction-design.md`
  - `frontend-engineering.md`
  - `responsive-design.md`
  - `accessibility.md`
  - `visual-quality-assurance.md`
- **Six Operational Resources (`resources/`)**: `product-context-template.md`, `reference-analysis-framework.md`, `design-review-rubric.md`, `ux-ui-audit-checklist.md`, `responsive-validation-matrix.md`, and `defect-severity-classification.md`.
- **Multidomain Adaptation Scenarios (`scenarios/multidomain-scenarios.md`)**: Verification across 8 contrasting domains (payment/finance, ERP, consumer mobile, education, institutional portal, logistics/operations, marketplace, developer tool).
- **Documentation & Licensing**: `README.md`, `docs/ARCHITECTURE.md`, `docs/INSTALLATION.md`, `docs/USAGE.md`, `docs/CONTRIBUTING.md`, and MIT `LICENSE`.
- **Installation & Validation Tooling (`scripts/`)**:
  - `scripts/install.ps1`: Windows PowerShell 5.1+ installer supporting `-Mode Global`, `-Mode Project`, `-DryRun`, and manifest-backed non-destructive updates preserving user files.
  - `scripts/validate.ps1`: Zero-dependency Windows validation suite checking structure, YAML frontmatter, internal links, multidomain scenarios, and sandboxed installer behavior.
