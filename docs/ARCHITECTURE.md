# UPDI Architecture & Versioning Policy

## 1. Core Design Philosophy

UPDI separates **universal orchestration** from **deep domain guidance** using the Agent Skills progressive disclosure model:

1. **Discovery Metadata (`SKILL.md` YAML frontmatter)**: Always lightweight (`name`, `description`, `version`) so host agents decide accurately when to activate UPDI without bloating base context.
2. **Central Core (`SKILL.md`)**: Governs agent posture, the 8-stage adaptive methodology, universal vs. context-dependent UX/UI rules, technical discipline, empirical QA gates, and module triggers.
3. **Specialized Modules (`modules/*.md`)**: Ten focused specifications loaded strictly on demand when the active workflow stage requires deep guidance (including `brand-identity.md` for distinctive per-project visual direction).
4. **Operational Resources (`resources/*.md`)**: Seven reusable catalogs, checklists, templates, and severity rubrics referenced by both the core and modules.
5. **Companion Skills (`companion-skills/*/`)**: Independent, composable Agent Skills designed to pair cleanly with UPDI without bloating its core context—starting with `engineering-team-protocol` for senior software engineering team execution.
6. **Multidomain Scenarios (`scenarios/multidomain-scenarios.md`)**: Non-runtime calibration benchmarks proving UPDI adapts across contrasting industries.

---

## 2. Precedence & Conflict Resolution

When instructions interact during a task, resolve conflicts in this order (highest to lowest):

1. **Explicit user constraints & verified codebase contracts** (existing APIs, business rules, accessibility regulations, framework conventions).
2. **Core `SKILL.md` workflow and non-negotiable gates** (e.g., never invent business features, never skip live QA when available).
3. **Specialized module guidelines** (`modules/*.md`) for the active stage.
4. **Operational resources** (`resources/*.md`) as structured verification aids.

If a specialized module file is unavailable in a minimal installation, the agent falls back cleanly to the baseline rules in `SKILL.md`.

---

## 3. Single Canonical Source & Distribution Model

The repository root (`SKILL.md`, `modules/`, `resources/`) is the **single canonical source of truth**.

- Deployment targets (global Antigravity config or project `.agents/skills/` directories) receive copied runtime files via `scripts/install.ps1` along with a `.updi-manifest.json` file tracking UPDI-managed paths.
- `.agents/skills/universal-product-design-intelligence/` is gitignored inside this repository so version control never stores duplicate copies of the canonical source, while local execution of `scripts/install.ps1 -Mode Project -ProjectPath .` makes UPDI immediately active inside its own workspace.
- Documentation (`docs/`), scenarios (`scenarios/`), and scripts (`scripts/`) stay in the repository rather than cluttering installed skill payloads.

---

## 4. Semantic Versioning, Compatibility & Migrations

UPDI follows [Semantic Versioning 2.0.0](https://semver.org/):

- **MAJOR (`X.0.0`)**: Breaking changes to `SKILL.md` frontmatter schema, renamed/removed canonical module paths, or incompatible installer CLI flags.
- **MINOR (`1.X.0`)**: New optional modules, new operational resources, expanded scenarios, or non-breaking workflow enhancements.
- **PATCH (`1.0.X`)**: Clarifications, typo fixes, stricter validation checks, or installer bug fixes.

### Migration Policy
- Minor and patch updates are applied in place by re-running `scripts/install.ps1` in the same mode (`Global` or `Project`).
- `.updi-manifest.json` enables safe upgrades: UPDI overwrites only files it owns and removes deprecated UPDI-managed files from prior versions while **never modifying or deleting user-created files** in the target directory.
- Major version upgrades will include explicit migration notes in [CHANGELOG.md](../CHANGELOG.md).
