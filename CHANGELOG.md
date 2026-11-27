# Changelog

All notable changes to **Universal Product Design Intelligence (UPDI)** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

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
