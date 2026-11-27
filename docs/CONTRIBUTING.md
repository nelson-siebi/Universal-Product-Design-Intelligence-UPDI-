# Contributing to UPDI

## 1. Canonical Source Rules

- Always edit files in the repository root (`SKILL.md`, `modules/`, `resources/`, `scenarios/`, `docs/`, `scripts/`).
- Never commit generated `.agents/skills/` copies—keep a single canonical source of truth.

## 2. Authoring Standards

Every change to `SKILL.md`, modules, or resources must follow these rules:
- **Actionable & normative**: Write clear, imperative operational rules executable by an AI software engineering agent.
- **Domain-agnostic core**: Keep universal quality invariants strictly separate from context-dependent design choices. Never hardcode a single visual aesthetic or CSS framework into UPDI.
- **No duplication**: Each rule belongs in one authoritative section or module; link across files instead of copy-pasting paragraphs.
- **No marketing fluff**: Avoid buzzwords, vague adjectives, or unverifiable claims.
- **Windows compatibility**: Any PowerShell scripts under `scripts/` must remain compatible with Windows PowerShell 5.1+ and PowerShell 7+ without external dependencies.

## 3. Adding or Updating Modules

1. Place new modules under `modules/<kebab-case-name>.md`.
2. Register the module and its trigger condition in `SKILL.md` Section 8.
3. Update `README.md` and `CHANGELOG.md` accordingly.

## 4. Validation Before Committing

Run the validation suite from the repository root and confirm every check passes:

```powershell
.\scripts\validate.ps1
```

Review `git status` and `git diff` to verify no secrets, temporary files, or unintended edits are staged.
