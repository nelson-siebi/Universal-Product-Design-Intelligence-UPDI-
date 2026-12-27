<#
.SYNOPSIS
    Installs or safely updates Universal Product Design Intelligence (UPDI) for Antigravity IDE.

.DESCRIPTION
    Copies the canonical UPDI runtime payload (SKILL.md, modules/, resources/) from the
    repository root into either:
      - Global mode:  %USERPROFILE%\.gemini\config\skills\universal-product-design-intelligence\
      - Project mode: <PROJECT_ROOT>\.agents\skills\universal-product-design-intelligence\

    Updates are non-destructive to user data: a .updi-manifest.json tracks UPDI-managed files
    so user-created files inside the target directory are never overwritten or deleted.

.PARAMETER Mode
    Installation scope: 'Global' or 'Project'.

.PARAMETER ProjectPath
    Target project root directory (required when -Mode Project is used).

.PARAMETER DryRun
    Previews all planned file operations without modifying disk.

.EXAMPLE
    .\scripts\install.ps1 -Mode Project -ProjectPath .

.EXAMPLE
    .\scripts\install.ps1 -Mode Project -ProjectPath "C:\path\to\project" -DryRun

.EXAMPLE
    .\scripts\install.ps1 -Mode Global
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Global', 'Project')]
    [string]$Mode,

    [Parameter(Mandatory = $false)]
    [string]$ProjectPath,

    [switch]$IncludeEngineeringTeam,

    [switch]$DryRun
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$SkillSlug = 'universal-product-design-intelligence'
$ManifestName = '.updi-manifest.json'

function Fail {
    param([string]$Message)
    [Console]::Error.WriteLine("UPDI Install Error: $Message")
    exit 1
}

# 1. Resolve canonical repository root
$RepoRoot = Split-Path -Parent $PSScriptRoot
$SkillFile = Join-Path $RepoRoot 'SKILL.md'
$ModulesDir = Join-Path $RepoRoot 'modules'
$ResourcesDir = Join-Path $RepoRoot 'resources'

if (-not (Test-Path -Path $SkillFile -PathType Leaf)) {
    Fail "Canonical SKILL.md not found at '$SkillFile'. Run this script from the UPDI repository."
}
if (-not (Test-Path -Path $ModulesDir -PathType Container)) {
    Fail "Canonical modules directory not found at '$ModulesDir'."
}
if (-not (Test-Path -Path $ResourcesDir -PathType Container)) {
    Fail "Canonical resources directory not found at '$ResourcesDir'."
}

# 2. Extract version from SKILL.md frontmatter
$SkillText = Get-Content -Path $SkillFile -Raw -Encoding UTF8
$Version = '1.0.0'
if ($SkillText -match '(?m)^version:\s*([0-9]+\.[0-9]+\.[0-9]+)\s*$') {
    $Version = $Matches[1]
}

# 3. Resolve target directory with explicit validation
if ($Mode -eq 'Global') {
    if ([string]::IsNullOrWhiteSpace($env:USERPROFILE) -or -not (Test-Path -Path $env:USERPROFILE -PathType Container)) {
        Fail "Unable to resolve a valid USERPROFILE directory."
    }
    $GeminiRoot = Join-Path $env:USERPROFILE '.gemini'
    $ConfigRoot = Join-Path $GeminiRoot 'config'
    $SkillsRoot = Join-Path $ConfigRoot 'skills'
    $TargetDir = Join-Path $SkillsRoot $SkillSlug
}
else {
    if ([string]::IsNullOrWhiteSpace($ProjectPath)) {
        Fail "Parameter -ProjectPath is required when -Mode is 'Project'."
    }
    if (-not (Test-Path -Path $ProjectPath -PathType Container)) {
        Fail "Target project path does not exist or is not a directory: '$ProjectPath'."
    }
    $ResolvedProject = (Resolve-Path -Path $ProjectPath).Path
    $AgentsRoot = Join-Path $ResolvedProject '.agents'
    $SkillsRoot = Join-Path $AgentsRoot 'skills'
    $TargetDir = Join-Path $SkillsRoot $SkillSlug
}

# 4. Collect canonical runtime files (relative paths using forward slashes for portability)
$CanonicalFiles = New-Object System.Collections.Generic.List[string]
$CanonicalFiles.Add('SKILL.md')

Get-ChildItem -Path $ModulesDir -Filter '*.md' -File | Sort-Object Name | ForEach-Object {
    $CanonicalFiles.Add("modules/$($_.Name)")
}
Get-ChildItem -Path $ResourcesDir -Filter '*.md' -File | Sort-Object Name | ForEach-Object {
    $CanonicalFiles.Add("resources/$($_.Name)")
}

# 5. Read prior manifest if updating an existing installation
$ManifestPath = Join-Path $TargetDir $ManifestName
$PreviousManaged = @()
$IsUpdate = Test-Path -Path $TargetDir -PathType Container

if ($IsUpdate -and (Test-Path -Path $ManifestPath -PathType Leaf)) {
    try {
        $PrevJson = Get-Content -Path $ManifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($null -ne $PrevJson.managedFiles) {
            $PreviousManaged = @($PrevJson.managedFiles)
        }
    }
    catch {
        Write-Warning "Existing manifest at '$ManifestPath' could not be parsed; continuing safely without deleting unknown files."
    }
}

function Test-SafeStaleManagedPath {
    param(
        [string]$RelativePath,
        [string]$TargetRoot
    )

    if ([string]::IsNullOrWhiteSpace($RelativePath)) { return $false }

    # Reject any drive-qualified, UNC, absolute, or parent-traversal syntax
    if ($RelativePath -match '(:|\.\.|^[/\\])') { return $false }

    $NormalizedRel = ($RelativePath.Trim()) -replace '\\', '/'

    # Strictly allow deletion ONLY for .md files directly inside modules/ or resources/
    if ($NormalizedRel -notmatch '^(modules|resources)/[A-Za-z0-9][A-Za-z0-9._-]*\.md$') {
        return $false
    }

    $NormalizedRoot = [System.IO.Path]::GetFullPath($TargetRoot).TrimEnd('\') + '\'
    $CandidateFull = [System.IO.Path]::GetFullPath((Join-Path $TargetRoot ($NormalizedRel -replace '/', '\')))

    # Enforce containment strictly inside the UPDI installation directory
    if (-not $CandidateFull.StartsWith($NormalizedRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
        return $false
    }

    # Enforce containment strictly inside modules\ or resources\
    $AllowedModules = $NormalizedRoot + 'modules\'
    $AllowedResources = $NormalizedRoot + 'resources\'
    $InAllowedSubdir = $CandidateFull.StartsWith($AllowedModules, [System.StringComparison]::OrdinalIgnoreCase) -or
                       $CandidateFull.StartsWith($AllowedResources, [System.StringComparison]::OrdinalIgnoreCase)
    if (-not $InAllowedSubdir) {
        return $false
    }

    # Refuse to delete symbolic links / reparse points
    if (Test-Path -Path $CandidateFull -PathType Leaf) {
        $Item = Get-Item -Path $CandidateFull -Force
        if (($Item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0) {
            return $false
        }
        $ParentItem = Get-Item -Path (Split-Path -Parent $CandidateFull) -Force
        if (($ParentItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0) {
            return $false
        }
    }

    return $true
}

$StaleFiles = @()
foreach ($PrevRel in $PreviousManaged) {
    $PrevStr = [string]$PrevRel
    $NormalizedPrev = ($PrevStr.Trim()) -replace '\\', '/'
    if ($CanonicalFiles.Contains($NormalizedPrev)) {
        continue
    }
    if (-not (Test-SafeStaleManagedPath -RelativePath $PrevStr -TargetRoot $TargetDir)) {
        Write-Warning "Skipping unsafe or out-of-scope manifest entry: '$PrevStr'"
        continue
    }
    $StaleFiles += $NormalizedPrev
}

# 6. Execute or preview installation
Write-Host "UPDI Installer v$Version"
Write-Host "  Mode   : $Mode"
Write-Host "  Source : $RepoRoot"
Write-Host "  Target : $TargetDir"
if ($DryRun) {
    Write-Host "  Action : DRY-RUN (no files will be modified)"
}
elseif ($IsUpdate) {
    Write-Host "  Action : Safe update (user files preserved)"
}
else {
    Write-Host "  Action : Fresh install"
}

if (-not (Test-Path -Path $TargetDir -PathType Container)) {
    if ($DryRun) {
        Write-Host "  [DRY-RUN] Create directory: $TargetDir"
    }
    else {
        New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
    }
}

foreach ($RelPath in $CanonicalFiles) {
    $WinRel = $RelPath -replace '/', '\'
    $SrcPath = Join-Path $RepoRoot $WinRel
    $DstPath = Join-Path $TargetDir $WinRel
    $DstParent = Split-Path -Parent $DstPath

    if ($DryRun) {
        Write-Host "  [DRY-RUN] Copy: $RelPath"
    }
    else {
        if (-not (Test-Path -Path $DstParent -PathType Container)) {
            New-Item -ItemType Directory -Path $DstParent -Force | Out-Null
        }
        Copy-Item -Path $SrcPath -Destination $DstPath -Force
    }
}

foreach ($StaleRel in $StaleFiles) {
    $WinStale = $StaleRel -replace '/', '\'
    $StalePath = Join-Path $TargetDir $WinStale
    if (Test-Path -Path $StalePath -PathType Leaf) {
        if ($DryRun) {
            Write-Host "  [DRY-RUN] Remove stale UPDI-managed file: $StaleRel"
        }
        else {
            Remove-Item -Path $StalePath -Force
            Write-Host "  Removed stale managed file: $StaleRel"
        }
    }
}

$ManifestObject = [ordered]@{
    skillName    = $SkillSlug
    version      = $Version
    mode         = $Mode
    installedAt  = (Get-Date).ToString('yyyy-MM-ddTHH:mm:ssK')
    sourceRoot   = $RepoRoot
    managedFiles = @($CanonicalFiles)
}

if ($DryRun) {
    Write-Host "  [DRY-RUN] Write manifest: $ManifestName ($($CanonicalFiles.Count) managed files)"
}
else {
    $JsonContent = $ManifestObject | ConvertTo-Json -Depth 4
    [System.IO.File]::WriteAllText($ManifestPath, $JsonContent, (New-Object System.Text.UTF8Encoding($false)))
    Write-Host "Installed $($CanonicalFiles.Count) UPDI files successfully into '$TargetDir'."
}

if ($IncludeEngineeringTeam) {
    $EtpSource = Join-Path (Join-Path $RepoRoot 'companion-skills') 'engineering-team-protocol'
    $EtpSkillFile = Join-Path $EtpSource 'SKILL.md'
    if (-not (Test-Path -Path $EtpSkillFile -PathType Leaf)) {
        Fail "Companion skill 'engineering-team-protocol' not found at '$EtpSource'."
    }
    $EtpTarget = Join-Path $SkillsRoot 'engineering-team-protocol'
    $EtpResDir = Join-Path $EtpSource 'resources'
    Write-Host "Installing companion skill: engineering-team-protocol -> $EtpTarget"
    if ($DryRun) {
        Write-Host "  [DRY-RUN] Copy: engineering-team-protocol/SKILL.md"
        if (Test-Path -Path $EtpResDir -PathType Container) {
            Get-ChildItem -Path $EtpResDir -Filter '*.md' -File | Sort-Object Name | ForEach-Object {
                Write-Host "  [DRY-RUN] Copy: engineering-team-protocol/resources/$($_.Name)"
            }
        }
    }
    else {
        if (-not (Test-Path -Path $EtpTarget -PathType Container)) {
            New-Item -ItemType Directory -Path $EtpTarget -Force | Out-Null
        }
        Copy-Item -Path $EtpSkillFile -Destination (Join-Path $EtpTarget 'SKILL.md') -Force
        if (Test-Path -Path $EtpResDir -PathType Container) {
            $EtpTargetRes = Join-Path $EtpTarget 'resources'
            if (-not (Test-Path -Path $EtpTargetRes -PathType Container)) {
                New-Item -ItemType Directory -Path $EtpTargetRes -Force | Out-Null
            }
            Get-ChildItem -Path $EtpResDir -Filter '*.md' -File | Sort-Object Name | ForEach-Object {
                Copy-Item -Path $_.FullName -Destination (Join-Path $EtpTargetRes $_.Name) -Force
            }
        }
        Write-Host "Installed companion skill 'engineering-team-protocol' successfully into '$EtpTarget'."
    }
}

if ($DryRun) {
    Write-Host "Dry-run completed successfully."
}

exit 0
