#!/usr/bin/env bash
set -euo pipefail

# Cross-platform Linux/macOS validation suite for UPDI v2.0+ and companion skills

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

PASSED=0
FAILED=0

assert_check() {
  local name="$1"
  local ok="$2"
  local detail="${3:-}"
  if [[ "${ok}" == "1" ]]; then
    PASSED=$((PASSED + 1))
    echo "  [PASS] ${name}"
  else
    FAILED=$((FAILED + 1))
    if [[ -n "${detail}" ]]; then
      echo "  [FAIL] ${name} -- ${detail}"
    else
      echo "  [FAIL] ${name}"
    fi
  fi
}

echo "=== UPDI Cross-Platform Validation Suite ==="
echo "Repository: ${REPO_ROOT}"
echo ""

python3 - "${REPO_ROOT}" <<'PY'
import os
import re
import sys
import tempfile
import subprocess

repo = sys.argv[1]
passed = 0
failed = 0
failures = []

def check(name, cond, detail=""):
    global passed, failed
    if cond:
        passed += 1
        print(f"  [PASS] {name}")
    else:
        failed += 1
        msg = f"{name} -- {detail}" if detail else name
        failures.append(msg)
        print(f"  [FAIL] {msg}")

print("1. Repository structure & required files")
required = [
    "SKILL.md", "README.md", "CHANGELOG.md", "LICENSE", ".gitignore",
    "modules/product-intelligence.md", "modules/ux-research.md",
    "modules/brand-identity.md", "modules/visual-design.md",
    "modules/design-systems.md", "modules/interaction-design.md",
    "modules/frontend-engineering.md", "modules/responsive-design.md",
    "modules/accessibility.md", "modules/visual-quality-assurance.md",
    "resources/product-context-template.md", "resources/aesthetic-archetypes.md",
    "resources/reference-analysis-framework.md", "resources/design-review-rubric.md",
    "resources/ux-ui-audit-checklist.md", "resources/responsive-validation-matrix.md",
    "resources/defect-severity-classification.md",
    "companion-skills/engineering-team-protocol/SKILL.md",
    "companion-skills/engineering-team-protocol/resources/architecture-spec-template.md",
    "companion-skills/engineering-team-protocol/resources/code-review-checklist.md",
    "scenarios/multidomain-scenarios.md",
    "docs/ARCHITECTURE.md", "docs/INSTALLATION.md", "docs/USAGE.md", "docs/CONTRIBUTING.md",
    "scripts/install.ps1", "scripts/validate.ps1", "scripts/install.sh", "scripts/validate.sh",
]
missing = [p for p in required if not os.path.isfile(os.path.join(repo, p))]
empty = [p for p in required if os.path.isfile(os.path.join(repo, p)) and os.path.getsize(os.path.join(repo, p)) == 0]
check(f"All {len(required)} required files exist", len(missing) == 0, f"Missing: {missing}")
check("All required files are non-empty", len(empty) == 0, f"Empty: {empty}")

print("\n2. SKILL.md YAML frontmatter & version consistency")
skill_raw = open(os.path.join(repo, "SKILL.md"), encoding="utf-8").read()
fm_match = re.match(r"\A---\r?\n(.*?)\r?\n---\r?\n", skill_raw, re.S)
check("UPDI SKILL.md has valid YAML frontmatter", fm_match is not None)
fm = fm_match.group(1) if fm_match else ""
check("UPDI frontmatter defines canonical skill name", re.search(r"^name:\s*universal-product-design-intelligence\s*$", fm, re.M) is not None)
ver_match = re.search(r"^version:\s*([0-9]+\.[0-9]+\.[0-9]+)\s*$", fm, re.M)
ver = ver_match.group(1) if ver_match else ""
check(f"UPDI frontmatter defines valid SemVer ({ver})", ver_match is not None)

readme_raw = open(os.path.join(repo, "README.md"), encoding="utf-8").read()
changelog_raw = open(os.path.join(repo, "CHANGELOG.md"), encoding="utf-8").read()
check(f"README.md references version {ver}", ver in readme_raw)
check(f"CHANGELOG.md documents version [{ver}]", f"[{ver}]" in changelog_raw)

etp_raw = open(os.path.join(repo, "companion-skills/engineering-team-protocol/SKILL.md"), encoding="utf-8").read()
etp_fm = re.match(r"\A---\r?\n(.*?)\r?\n---\r?\n", etp_raw, re.S)
check("ETP companion SKILL.md has valid YAML frontmatter", etp_fm is not None and "name: engineering-team-protocol" in etp_fm.group(1))

print("\n3. Core-to-module & core-to-resource coverage")
mods = sorted(f for f in os.listdir(os.path.join(repo, "modules")) if f.endswith(".md"))
unlinked_mods = [m for m in mods if f"modules/{m}" not in skill_raw]
check("All 10 modules exist and are registered in SKILL.md", len(mods) == 10 and not unlinked_mods, f"count={len(mods)}, unlinked={unlinked_mods}")

res = sorted(f for f in os.listdir(os.path.join(repo, "resources")) if f.endswith(".md"))
unlinked_res = [r for r in res if f"resources/{r}" not in skill_raw]
check("All 7 resources exist and are registered in SKILL.md", len(res) == 7 and not unlinked_res, f"count={len(res)}, unlinked={unlinked_res}")

print("\n4. Markdown relative link integrity")
broken = []
md_count = 0
link_re = re.compile(r"\[[^\]]+\]\(([^)]+)\)")
for root, dirs, files in os.walk(repo):
    dirs[:] = [d for d in dirs if d not in (".git", ".agents")]
    for f in files:
        if not f.endswith(".md"):
            continue
        md_count += 1
        full = os.path.join(root, f)
        content = open(full, encoding="utf-8").read()
        for target in link_re.findall(content):
            target = target.strip()
            if re.match(r"^(https?://|mailto:|#)", target):
                continue
            clean = target.split("#")[0]
            if not clean:
                continue
            resolved = os.path.normpath(os.path.join(root, clean))
            if not os.path.exists(resolved):
                broken.append(f"{os.path.relpath(full, repo)} -> {target}")
check(f"Zero broken internal Markdown links across {md_count} files", len(broken) == 0, "; ".join(broken))

print("\n5. Sandboxed install.sh test (DryRun + UPDI + ETP)")
with tempfile.TemporaryDirectory(prefix="updi-sh-test-") as tmp:
    install_sh = os.path.join(repo, "scripts", "install.sh")
    r_dry = subprocess.run(["bash", install_sh, "--mode", "project", "--project-path", tmp, "--include-engineering-team", "--dry-run"], capture_output=True, text=True)
    check("install.sh --dry-run exits 0 and writes no files", r_dry.returncode == 0 and not os.path.exists(os.path.join(tmp, ".agents")), r_dry.stderr)

    r_ins = subprocess.run(["bash", install_sh, "--mode", "project", "--project-path", tmp, "--include-engineering-team"], capture_output=True, text=True)
    updi_dir = os.path.join(tmp, ".agents", "skills", "universal-product-design-intelligence")
    etp_dir = os.path.join(tmp, ".agents", "skills", "engineering-team-protocol")
    installed_mods = len([f for f in os.listdir(os.path.join(updi_dir, "modules")) if f.endswith(".md")]) if os.path.isdir(os.path.join(updi_dir, "modules")) else 0
    installed_res = len([f for f in os.listdir(os.path.join(updi_dir, "resources")) if f.endswith(".md")]) if os.path.isdir(os.path.join(updi_dir, "resources")) else 0
    check(
        "install.sh populates UPDI (10 modules, 7 resources) + ETP companion skill",
        r_ins.returncode == 0 and os.path.isfile(os.path.join(updi_dir, "SKILL.md")) and installed_mods == 10 and installed_res == 7 and os.path.isfile(os.path.join(etp_dir, "SKILL.md")),
        f"rc={r_ins.returncode}, mods={installed_mods}, res={installed_res}, stderr={r_ins.stderr}"
    )

print(f"\n=== Validation Summary ===\nPassed: {passed} | Failed: {failed}")
if failed > 0:
    sys.exit(1)
print("All UPDI v2.0 validation checks passed.")
PY
