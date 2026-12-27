<#
.SYNOPSIS
    Validates the UPDI repository structure, frontmatter, links, scenarios, and installer.

.DESCRIPTION
    Zero-dependency Windows PowerShell 5.1+ validation suite verifying:
      1. Required repository files and structure
      2. Agent Skills YAML frontmatter in SKILL.md and version consistency
      3. Core-to-module and core-to-resource link integrity
      4. Internal Markdown relative links across all documentation
      5. Multidomain scenarios completeness (8 domains)
      6. PowerShell script syntax parsing
      7. Sandboxed functional tests of scripts/install.ps1 (DryRun, fresh install, safe non-overwrite update, invalid path handling)
      8. Basic secret pattern hygiene check

.EXAMPLE
    .\scripts\validate.ps1
#>

[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$RepoRoot = Split-Path -Parent $PSScriptRoot
$Passed = 0
$Failed = 0
$Failures = New-Object System.Collections.Generic.List[string]

function Assert-Check {
    param(
        [string]$Name,
        [bool]$Condition,
        [string]$Detail = ''
    )
    if ($Condition) {
        $script:Passed++
        Write-Host "  [PASS] $Name" -ForegroundColor Green
    }
    else {
        $script:Failed++
        $Msg = if ([string]::IsNullOrWhiteSpace($Detail)) { $Name } else { "$Name -- $Detail" }
        $script:Failures.Add($Msg)
        Write-Host "  [FAIL] $Msg" -ForegroundColor Red
    }
}

Write-Host "=== UPDI Validation Suite ==="
Write-Host "Repository: $RepoRoot"
Write-Host ""

# ---------------------------------------------------------------------------
# 1. Structure & Required Files
# ---------------------------------------------------------------------------
Write-Host "1. Repository structure & required files"

$RequiredFiles = @(
    'SKILL.md',
    'README.md',
    'CHANGELOG.md',
    'LICENSE',
    '.gitignore',
    'modules/product-intelligence.md',
    'modules/ux-research.md',
    'modules/brand-identity.md',
    'modules/visual-design.md',
    'modules/design-systems.md',
    'modules/interaction-design.md',
    'modules/frontend-engineering.md',
    'modules/responsive-design.md',
    'modules/accessibility.md',
    'modules/visual-quality-assurance.md',
    'resources/product-context-template.md',
    'resources/aesthetic-archetypes.md',
    'resources/reference-analysis-framework.md',
    'resources/design-review-rubric.md',
    'resources/ux-ui-audit-checklist.md',
    'resources/responsive-validation-matrix.md',
    'resources/defect-severity-classification.md',
    'companion-skills/engineering-team-protocol/SKILL.md',
    'companion-skills/engineering-team-protocol/resources/architecture-spec-template.md',
    'companion-skills/engineering-team-protocol/resources/code-review-checklist.md',
    'scenarios/multidomain-scenarios.md',
    'docs/ARCHITECTURE.md',
    'docs/INSTALLATION.md',
    'docs/USAGE.md',
    'docs/CONTRIBUTING.md',
    'scripts/install.ps1',
    'scripts/validate.ps1',
    'scripts/install.sh',
    'scripts/validate.sh'
)

$MissingFiles = @()
$EmptyFiles = @()
foreach ($Rel in $RequiredFiles) {
    $FullPath = Join-Path $RepoRoot ($Rel -replace '/', '\')
    if (-not (Test-Path -Path $FullPath -PathType Leaf)) {
        $MissingFiles += $Rel
    }
    elseif ((Get-Item -Path $FullPath).Length -eq 0) {
        $EmptyFiles += $Rel
    }
}

Assert-Check "All $($RequiredFiles.Count) required files exist" ($MissingFiles.Count -eq 0) ("Missing: $($MissingFiles -join ', ')")
Assert-Check "All required files are non-empty" ($EmptyFiles.Count -eq 0) ("Empty: $($EmptyFiles -join ', ')")

# ---------------------------------------------------------------------------
# 2. SKILL.md YAML Frontmatter & Version Consistency
# ---------------------------------------------------------------------------
Write-Host "`n2. SKILL.md YAML frontmatter & version consistency"

$SkillPath = Join-Path $RepoRoot 'SKILL.md'
$SkillRaw = Get-Content -Path $SkillPath -Raw -Encoding UTF8

$HasFrontmatter = $SkillRaw -match '(?s)\A---\r?\n(.*?)\r?\n---\r?\n'
Assert-Check "SKILL.md starts with valid YAML frontmatter delimiters" $HasFrontmatter

$Frontmatter = if ($HasFrontmatter) { $Matches[1] } else { '' }
$HasName = $Frontmatter -match '(?m)^name:\s*universal-product-design-intelligence\s*$'
$HasDesc = $Frontmatter -match '(?m)^description:\s*\S+'
$HasVersion = $Frontmatter -match '(?m)^version:\s*([0-9]+\.[0-9]+\.[0-9]+)\s*$'
$SkillVersion = if ($HasVersion) { $Matches[1] } else { '' }

Assert-Check "Frontmatter defines canonical skill name" $HasName
Assert-Check "Frontmatter defines non-empty description" $HasDesc
Assert-Check "Frontmatter defines valid SemVer version ($SkillVersion)" $HasVersion

$ReadmeRaw = Get-Content -Path (Join-Path $RepoRoot 'README.md') -Raw -Encoding UTF8
$ChangelogRaw = Get-Content -Path (Join-Path $RepoRoot 'CHANGELOG.md') -Raw -Encoding UTF8
Assert-Check "README.md references version $SkillVersion" ($ReadmeRaw -match [regex]::Escape($SkillVersion))
Assert-Check "CHANGELOG.md documents version [$SkillVersion]" ($ChangelogRaw -match [regex]::Escape("[$SkillVersion]"))

# ---------------------------------------------------------------------------
# 3. Core-to-Module & Core-to-Resource Link Integrity
# ---------------------------------------------------------------------------
Write-Host "`n3. Core-to-module & core-to-resource coverage"

$ModuleFiles = Get-ChildItem -Path (Join-Path $RepoRoot 'modules') -Filter '*.md' -File
$UnlinkedModules = @()
foreach ($Mod in $ModuleFiles) {
    if ($SkillRaw -notmatch [regex]::Escape("modules/$($Mod.Name)")) {
        $UnlinkedModules += $Mod.Name
    }
}
Assert-Check "All 10 modules exist and are registered in SKILL.md" ($ModuleFiles.Count -eq 10 -and $UnlinkedModules.Count -eq 0) ("Count=$($ModuleFiles.Count); Unlinked=$($UnlinkedModules -join ', ')")

$ResourceFiles = Get-ChildItem -Path (Join-Path $RepoRoot 'resources') -Filter '*.md' -File
$UnlinkedResources = @()
foreach ($Res in $ResourceFiles) {
    if ($SkillRaw -notmatch [regex]::Escape("resources/$($Res.Name)")) {
        $UnlinkedResources += $Res.Name
    }
}
Assert-Check "All 7 resources exist and are registered in SKILL.md" ($ResourceFiles.Count -eq 7 -and $UnlinkedResources.Count -eq 0) ("Count=$($ResourceFiles.Count); Unlinked=$($UnlinkedResources -join ', ')")

# ---------------------------------------------------------------------------
# 4. Internal Markdown Relative Link Integrity
# ---------------------------------------------------------------------------
Write-Host "`n4. Markdown relative link integrity"

$MdFiles = Get-ChildItem -Path $RepoRoot -Filter '*.md' -Recurse -File | Where-Object {
    $_.FullName -notlike '*\.agents\*' -and $_.FullName -notlike '*\.git\*'
}

$BrokenLinks = New-Object System.Collections.Generic.List[string]
$LinkRegex = [regex]'\[[^\]]+\]\(([^)]+)\)'

foreach ($Md in $MdFiles) {
    $Content = Get-Content -Path $Md.FullName -Raw -Encoding UTF8
    $MatchesList = $LinkRegex.Matches($Content)
    foreach ($M in $MatchesList) {
        $Target = $M.Groups[1].Value.Trim()
        if ($Target -match '^(https?://|mailto:|#)') { continue }
        $CleanTarget = ($Target -split '#')[0]
        if ([string]::IsNullOrWhiteSpace($CleanTarget)) { continue }
        $Resolved = Join-Path $Md.DirectoryName ($CleanTarget -replace '/', '\')
        if (-not (Test-Path -Path $Resolved)) {
            $RelSource = $Md.FullName.Substring($RepoRoot.Length + 1)
            $BrokenLinks.Add("$RelSource -> $Target")
        }
    }
}

Assert-Check "Zero broken internal Markdown links across $($MdFiles.Count) files" ($BrokenLinks.Count -eq 0) ($BrokenLinks -join '; ')

# ---------------------------------------------------------------------------
# 5. Multidomain Scenarios Completeness
# ---------------------------------------------------------------------------
Write-Host "`n5. Multidomain scenarios validation"

$ScenarioRaw = Get-Content -Path (Join-Path $RepoRoot 'scenarios\multidomain-scenarios.md') -Raw -Encoding UTF8
$DomainPatterns = @(
    'Payment & Financial',
    'Enterprise Resource Planning \(ERP',
    'Consumer Mobile Application',
    'Educational Platform',
    'Institutional Portal',
    'Logistics & Operational Tool',
    'Marketplace',
    'Developer Tool'
)
$MissingDomains = @()
foreach ($Pat in $DomainPatterns) {
    if ($ScenarioRaw -notmatch $Pat) {
        $MissingDomains += $Pat
    }
}
Assert-Check "All 8 required multidomain scenarios are documented" ($MissingDomains.Count -eq 0) ("Missing: $($MissingDomains -join ', ')")

$DecisionCount = ([regex]::Matches($ScenarioRaw, '\*\*Expected UPDI Decisions\*\*')).Count
$ErrorCount = ([regex]::Matches($ScenarioRaw, '\*\*Errors to Avoid\*\*')).Count
Assert-Check "All 8 scenarios include Expected UPDI Decisions and Errors to Avoid" ($DecisionCount -eq 8 -and $ErrorCount -eq 8) ("Decisions=$DecisionCount, Errors=$ErrorCount")

# ---------------------------------------------------------------------------
# 6. PowerShell Script Syntax Parsing
# ---------------------------------------------------------------------------
Write-Host "`n6. PowerShell script syntax parsing"

foreach ($ScriptRel in @('scripts\install.ps1', 'scripts\validate.ps1')) {
    $ScriptFull = Join-Path $RepoRoot $ScriptRel
    $Tokens = $null
    $ParseErrors = $null
    [void][System.Management.Automation.Language.Parser]::ParseFile($ScriptFull, [ref]$Tokens, [ref]$ParseErrors)
    Assert-Check "PowerShell syntax valid: $ScriptRel" ($ParseErrors.Count -eq 0) (($ParseErrors | ForEach-Object { $_.Message }) -join '; ')
}

# ---------------------------------------------------------------------------
# 7. Sandboxed Functional Tests of scripts/install.ps1
# ---------------------------------------------------------------------------
Write-Host "`n7. Sandboxed installer tests (DryRun, fresh install, non-overwrite update, error handling)"

$InstallScript = Join-Path $RepoRoot 'scripts\install.ps1'
$SandboxRoot = Join-Path $env:TEMP ("updi-validate-" + [Guid]::NewGuid().ToString('N').Substring(0, 8))

try {
    New-Item -ItemType Directory -Path $SandboxRoot -Force | Out-Null
    $ExpectedTarget = Join-Path (Join-Path (Join-Path $SandboxRoot '.agents') 'skills') 'universal-product-design-intelligence'

    # 7a. DryRun must not create target directory
    $DryOut = & powershell -NoProfile -ExecutionPolicy Bypass -File $InstallScript -Mode Project -ProjectPath $SandboxRoot -DryRun 2>&1
    $DryExit = $LASTEXITCODE
    Assert-Check "DryRun exits 0 and writes no files" ($DryExit -eq 0 -and -not (Test-Path -Path $ExpectedTarget)) ("Exit=$DryExit; Output=$($DryOut -join ' ')")

    # 7b. Fresh project install
    $FreshOut = & powershell -NoProfile -ExecutionPolicy Bypass -File $InstallScript -Mode Project -ProjectPath $SandboxRoot 2>&1
    $FreshExit = $LASTEXITCODE
    $InstalledSkill = Join-Path $ExpectedTarget 'SKILL.md'
    $InstalledManifest = Join-Path $ExpectedTarget '.updi-manifest.json'
    $InstalledMods = @(Get-ChildItem -Path (Join-Path $ExpectedTarget 'modules') -Filter '*.md' -File -ErrorAction SilentlyContinue)
    $InstalledRes = @(Get-ChildItem -Path (Join-Path $ExpectedTarget 'resources') -Filter '*.md' -File -ErrorAction SilentlyContinue)
    Assert-Check "Fresh install populates SKILL.md, 10 modules, 7 resources, and manifest" (
        $FreshExit -eq 0 -and
        (Test-Path $InstalledSkill) -and
        (Test-Path $InstalledManifest) -and
        $InstalledMods.Count -eq 10 -and
        $InstalledRes.Count -eq 7
    ) ("Exit=$FreshExit; Mods=$($InstalledMods.Count); Res=$($InstalledRes.Count)")

    # 7c. Safe update preserves user-created files, blocks traversal/out-of-scope manifest entries, and removes valid stale managed files
    $UserFile = Join-Path $ExpectedTarget 'user-local-notes.md'
    $Sentinel = 'USER-OWNED-CONTENT-DO-NOT-OVERWRITE'
    [System.IO.File]::WriteAllText($UserFile, $Sentinel, (New-Object System.Text.UTF8Encoding($false)))

    $OutsideFile = Join-Path $SandboxRoot 'outside-protected.txt'
    $OutsideSentinel = 'OUTSIDE-FILE-MUST-NEVER-BE-DELETED'
    [System.IO.File]::WriteAllText($OutsideFile, $OutsideSentinel, (New-Object System.Text.UTF8Encoding($false)))

    $StaleFile = Join-Path $ExpectedTarget 'modules\deprecated-module.md'
    [System.IO.File]::WriteAllText($StaleFile, 'stale', (New-Object System.Text.UTF8Encoding($false)))
    $ManifestObj = Get-Content -Path $InstalledManifest -Raw -Encoding UTF8 | ConvertFrom-Json
    $UpdatedManaged = @($ManifestObj.managedFiles) + @(
        'modules/deprecated-module.md',
        'user-local-notes.md',
        '../../../outside-protected.txt',
        'modules/../../../../outside-protected.txt'
    )
    $ManifestObj.managedFiles = $UpdatedManaged
    [System.IO.File]::WriteAllText($InstalledManifest, ($ManifestObj | ConvertTo-Json -Depth 4), (New-Object System.Text.UTF8Encoding($false)))

    $UpdOut = & powershell -NoProfile -ExecutionPolicy Bypass -File $InstallScript -Mode Project -ProjectPath $SandboxRoot 2>&1
    $UpdExit = $LASTEXITCODE
    $UserPreserved = (Test-Path $UserFile) -and ((Get-Content -Path $UserFile -Raw -Encoding UTF8) -eq $Sentinel)
    $OutsidePreserved = (Test-Path $OutsideFile) -and ((Get-Content -Path $OutsideFile -Raw -Encoding UTF8) -eq $OutsideSentinel)
    $StaleRemoved = -not (Test-Path $StaleFile)
    Assert-Check "Update preserves user & external files, blocks traversal, and cleans valid stale files" (
        $UpdExit -eq 0 -and $UserPreserved -and $OutsidePreserved -and $StaleRemoved
    ) ("Exit=$UpdExit; UserPreserved=$UserPreserved; OutsidePreserved=$OutsidePreserved; StaleRemoved=$StaleRemoved")

    # 7d. Invalid project path returns non-zero exit code
    $BadPath = Join-Path $SandboxRoot 'non-existent-directory-xyz'
    $PrevEAP = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    $BadOut = & powershell -NoProfile -ExecutionPolicy Bypass -File $InstallScript -Mode Project -ProjectPath $BadPath 2>&1
    $BadExit = $LASTEXITCODE
    $ErrorActionPreference = $PrevEAP
    Assert-Check "Invalid -ProjectPath fails cleanly with readable error" ($BadExit -ne 0 -and (($BadOut -join ' ') -match 'does not exist')) ("Exit=$BadExit; Out=$($BadOut -join ' ')")
}
finally {
    if (Test-Path -Path $SandboxRoot) {
        Remove-Item -Path $SandboxRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
}

# ---------------------------------------------------------------------------
# 8. Secret & Credential Hygiene Scan
# ---------------------------------------------------------------------------
Write-Host "`n8. Secret & credential hygiene scan"

$TextFiles = Get-ChildItem -Path $RepoRoot -Recurse -File | Where-Object {
    $_.FullName -notlike '*\.git\*' -and $_.FullName -notlike '*\.agents\*' -and $_.Name -ne 'validate.ps1'
}
$SecretPattern = '(ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----)'
$SecretHits = @()
foreach ($Tf in $TextFiles) {
    $Raw = Get-Content -Path $Tf.FullName -Raw -Encoding UTF8
    if ($Raw -match $SecretPattern) {
        $SecretHits += $Tf.FullName.Substring($RepoRoot.Length + 1)
    }
}
Assert-Check "No accidental secrets or private keys detected" ($SecretHits.Count -eq 0) ("Hits: $($SecretHits -join ', ')")

# ---------------------------------------------------------------------------
# Summary
# ---------------------------------------------------------------------------
Write-Host "`n=== Validation Summary ==="
Write-Host "Passed: $Passed | Failed: $Failed"

if ($Failed -gt 0) {
    Write-Host "Failures:" -ForegroundColor Red
    foreach ($F in $Failures) {
        Write-Host "  - $F" -ForegroundColor Red
    }
    exit 1
}

Write-Host "All UPDI validation checks passed." -ForegroundColor Green
exit 0
