# Installation Guide

UPDI distributes its canonical runtime payload (`SKILL.md`, `modules/`, `resources/`) via `scripts/install.ps1` for Windows PowerShell 5.1+ and PowerShell 7+.

---

## Target Locations (Antigravity IDE)

| Mode | Target Directory | Scope |
| :--- | :--- | :--- |
| **Global** | `%USERPROFILE%\.gemini\config\skills\universal-product-design-intelligence\` | Available across all workspaces on your machine. |
| **Project** | `<PROJECT_ROOT>\.agents\skills\universal-product-design-intelligence\` | Available only inside the specified project workspace. |

> **Note**: UPDI never installs itself into other projects or global user directories automatically. Always invoke the installer explicitly for the target you authorize.

---

## 1. Project Installation (Recommended for Specific Repositories)

From the root of the UPDI repository:

```powershell
.\scripts\install.ps1 -Mode Project -ProjectPath "C:\path\to\target-project"
```

To make UPDI active inside the UPDI repository's own workspace:

```powershell
.\scripts\install.ps1 -Mode Project -ProjectPath .
```

---

## 2. Global Installation (All Local Workspaces)

```powershell
.\scripts\install.ps1 -Mode Global
```

---

## 3. Preview Before Installing (`-DryRun`)

Inspect every path and file operation without writing anything to disk:

```powershell
.\scripts\install.ps1 -Mode Project -ProjectPath "C:\path\to\target-project" -DryRun
```

---

## 4. Safe Updates & User Data Protection

When re-running `scripts/install.ps1` on an existing installation:
1. The installer reads `.updi-manifest.json` in the target directory (if present).
2. Only UPDI-managed files (`SKILL.md`, `modules/*`, `resources/*`, `.updi-manifest.json`) are copied or updated.
3. Any custom files you placed inside the target skill directory (e.g., local notes or project-specific overrides) are **preserved untouched**.
4. Stale UPDI-managed `.md` files strictly inside `modules/` or `resources/` from previous versions that no longer exist in the canonical source are cleaned up automatically. All manifest paths are strictly validated against traversal, reparse points, and out-of-scope targets so files outside `modules/` and `resources/` or outside the UPDI installation folder can never be deleted.

---

## 5. Verification

After installation, confirm the target directory contains:
- `SKILL.md`
- `modules/` (9 `.md` files)
- `resources/` (6 `.md` files)
- `.updi-manifest.json`

To verify the repository integrity and run automated sandboxed installer tests:

```powershell
.\scripts\validate.ps1
```

---

## 6. Troubleshooting

- **ExecutionPolicy error on Windows**: Run PowerShell with `-ExecutionPolicy Bypass`:
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -Mode Project -ProjectPath .
  ```
- **Invalid `-ProjectPath`**: The installer verifies that `-ProjectPath` exists and is a directory before writing anything, returning a clear error message if missing.
- **Skill not appearing in Antigravity IDE**: Ensure the installed folder is named `universal-product-design-intelligence` directly under `.agents\skills\` (project) or `%USERPROFILE%\.gemini\config\skills\` (global) and contains `SKILL.md` at its root, then start a new conversation or reload the workspace.
