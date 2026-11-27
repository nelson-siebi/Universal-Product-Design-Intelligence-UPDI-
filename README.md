# Universal Product Design Intelligence (UPDI)

**Version**: `1.0.0`  
**License**: [MIT](./LICENSE)

**Universal Product Design Intelligence (UPDI)** is a modular, reusable Agent Skill for AI software development agents. It equips coding agents to understand digital products before designing their interfaces—delivering coherent UX/UI architecture, disciplined frontend engineering, and empirical visual quality assurance across any sector, platform, complexity level, or technology stack.

UPDI is **not** a dashboard generator, a CSS framework, or a template library. It enforces domain-driven design reasoning, comparative architecture selection, strict anti-generic discipline, and verified live rendering across enterprise, financial, consumer, educational, institutional, operational, marketplace, developer, and emerging digital products.

---

## Repository Structure

```text
Universal-Product-Design-Intelligence-UPDI-/
├── SKILL.md                           # Core orchestrator (Agent Skills frontmatter + 8-stage workflow)
├── modules/                           # 9 specialized domain modules loaded via progressive disclosure
│   ├── product-intelligence.md
│   ├── ux-research.md
│   ├── visual-design.md
│   ├── design-systems.md
│   ├── interaction-design.md
│   ├── frontend-engineering.md
│   ├── responsive-design.md
│   ├── accessibility.md
│   └── visual-quality-assurance.md
├── resources/                         # Operational templates, checklists, and triage rubrics
│   ├── product-context-template.md
│   ├── reference-analysis-framework.md
│   ├── design-review-rubric.md
│   ├── ux-ui-audit-checklist.md
│   ├── responsive-validation-matrix.md
│   └── defect-severity-classification.md
├── scenarios/
│   └── multidomain-scenarios.md       # Adaptation proof across 8 distinct product domains
├── docs/
│   ├── ARCHITECTURE.md                # System design, precedence rules, and SemVer migration policy
│   ├── INSTALLATION.md                # Global and per-project installation for Antigravity IDE
│   ├── USAGE.md                       # Activation, adaptive methodology scaling, and prompt patterns
│   └── CONTRIBUTING.md                # Contribution rules and validation workflow
├── scripts/
│   ├── install.ps1                    # Safe Windows PowerShell installer (Global & Project modes)
│   └── validate.ps1                   # Zero-dependency Windows validation suite
├── CHANGELOG.md
└── LICENSE
```

---

## Quick Start (Windows / Antigravity IDE)

Install UPDI for a single project (recommended for team repositories):

```powershell
.\scripts\install.ps1 -Mode Project -ProjectPath "C:\path\to\your-project"
```

Install UPDI globally for your user profile:

```powershell
.\scripts\install.ps1 -Mode Global
```

Run the validation suite:

```powershell
.\scripts\validate.ps1
```

See [docs/INSTALLATION.md](./docs/INSTALLATION.md) for safe update behavior, `-DryRun` previews, and verification steps.

---

## Documentation

- **System Architecture & Versioning**: [docs/ARCHITECTURE.md](./docs/ARCHITECTURE.md)
- **Installation & Updates**: [docs/INSTALLATION.md](./docs/INSTALLATION.md)
- **Usage & Adaptive Workflow**: [docs/USAGE.md](./docs/USAGE.md)
- **Multidomain Adaptation Scenarios**: [scenarios/multidomain-scenarios.md](./scenarios/multidomain-scenarios.md)
- **Contributing**: [docs/CONTRIBUTING.md](./docs/CONTRIBUTING.md)
- **Release History**: [CHANGELOG.md](./CHANGELOG.md)
