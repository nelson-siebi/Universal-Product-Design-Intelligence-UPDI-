# Universal Product Design Intelligence (UPDI)

**Version**: `2.3.0`  
**License**: [MIT](./LICENSE)

**Universal Product Design Intelligence (UPDI)** is a modular, reusable Agent Skill for AI software development agents. It equips coding agents to understand digital products before designing their interfaces—delivering distinctive per-project brand identity, coherent UX/UI architecture, disciplined frontend engineering, and empirical visual quality assurance across any sector, platform, complexity level, or technology stack.

UPDI is **not** a dashboard generator, a CSS framework, or a template library. In `v2.0.0`, UPDI eliminates **both** AI slop and minimalist SaaS convergence through Expressivity Calibration (`1–5`), a Locked Creative Brief, 10 contrasting Aesthetic Archetypes, and the **Anonymity Test**. It also ships with the companion skill **Engineering Team Protocol (ETP)** so AI agents code with the full discipline of a senior engineering team (Architecture Specs, strict TDD, sub-agent isolation, two-stage independent code review, root-cause debugging, and Git hygiene).

---

## Repository Structure

```text
Universal-Product-Design-Intelligence-UPDI-/
├── SKILL.md                           # Core orchestrator (Agent Skills frontmatter + 8-stage workflow)
├── modules/                           # 10 specialized domain modules loaded via progressive disclosure
│   ├── product-intelligence.md
│   ├── ux-research.md
│   ├── brand-identity.md              # NEW v2.0: Expressivity (1–5), Locked Creative Brief, Anonymity Test
│   ├── visual-design.md
│   ├── design-systems.md
│   ├── interaction-design.md
│   ├── frontend-engineering.md
│   ├── responsive-design.md
│   ├── accessibility.md
│   └── visual-quality-assurance.md
├── resources/                         # 7 operational templates, catalogs, checklists, and rubrics
│   ├── product-context-template.md
│   ├── aesthetic-archetypes.md        # NEW v2.0: 10 contrasting aesthetic directions + Creative Brief template
│   ├── reference-analysis-framework.md
│   ├── design-review-rubric.md
│   ├── ux-ui-audit-checklist.md
│   ├── responsive-validation-matrix.md
│   └── defect-severity-classification.md
├── companion-skills/
│   └── engineering-team-protocol/     # NEW v2.0: Companion skill (Architect, TDD, Two-Stage Review, Debugger, Git)
│       ├── SKILL.md
│       └── resources/
│           ├── architecture-spec-template.md
│           └── code-review-checklist.md
├── scenarios/
│   └── multidomain-scenarios.md       # Adaptation proof across 8 distinct product domains
├── docs/
│   ├── ARCHITECTURE.md                # System design, precedence rules, and SemVer migration policy
│   ├── INSTALLATION.md                # Global and per-project installation for Antigravity IDE
│   ├── USAGE.md                       # Activation, adaptive methodology scaling, and prompt patterns
│   └── CONTRIBUTING.md                # Contribution rules and validation workflow
├── scripts/
│   ├── install.ps1                    # Safe Windows PowerShell installer (UPDI + optional ETP)
│   ├── validate.ps1                   # Zero-dependency Windows validation suite
│   ├── install.sh                     # Cross-platform Linux/macOS Bash installer
│   └── validate.sh                    # Cross-platform Linux/macOS Bash validation suite
├── CHANGELOG.md
└── LICENSE
```

---

## Quick Start

### Windows (PowerShell)

Install UPDI + Engineering Team Protocol for a single project (recommended for team repositories):

```powershell
.\scripts\install.ps1 -Mode Project -ProjectPath "C:\path\to\your-project" -IncludeEngineeringTeam
```

Install globally for your user profile:

```powershell
.\scripts\install.ps1 -Mode Global -IncludeEngineeringTeam
```

Run the Windows validation suite:

```powershell
.\scripts\validate.ps1
```

### Linux / macOS (Bash)

```bash
./scripts/install.sh --mode project --project-path "/path/to/your-project" --include-engineering-team
./scripts/install.sh --mode global --include-engineering-team
./scripts/validate.sh
```

See [docs/INSTALLATION.md](./docs/INSTALLATION.md) for safe update behavior, `-DryRun` / `--dry-run` previews, and verification steps.

---

## Documentation

- **System Architecture & Versioning**: [docs/ARCHITECTURE.md](./docs/ARCHITECTURE.md)
- **Installation & Updates**: [docs/INSTALLATION.md](./docs/INSTALLATION.md)
- **Usage & Adaptive Workflow**: [docs/USAGE.md](./docs/USAGE.md)
- **Multidomain Adaptation Scenarios**: [scenarios/multidomain-scenarios.md](./scenarios/multidomain-scenarios.md)
- **Engineering Team Protocol (Companion Skill)**: [companion-skills/engineering-team-protocol/SKILL.md](./companion-skills/engineering-team-protocol/SKILL.md)
- **Contributing**: [docs/CONTRIBUTING.md](./docs/CONTRIBUTING.md)
- **Release History**: [CHANGELOG.md](./CHANGELOG.md)
