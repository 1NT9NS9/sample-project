[CmdletBinding()]
param(
    [switch]$Strict
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = Split-Path -Parent $scriptRoot

Push-Location $repoRoot
try {
    $requiredFiles = @(
        "AGENTS.md",
        "ARCHITECTURE.md",
        "README.md",
        "REPOSITORY_STRUCTURE.txt",
        ".gitignore",
        ".codex/README.md",
        ".codex/config.example.toml",
        ".agents/skills/README.md",
        ".github/copilot-instructions.md",
        ".github/workflows/ci.yml",
        "docs/README.md",
        "docs/product/requirements.md",
        "docs/architecture/boundaries.md",
        "docs/architecture/decisions/0001-agent-first-repository-harness.md",
        "docs/engineering/code-review.md",
        "docs/engineering/quality.md",
        "docs/engineering/security.md",
        "docs/engineering/testing.md",
        "docs/plans/README.md",
        "docs/references/README.md",
        "scripts/verify-repo.ps1",
        "src/README.md",
        "tests/README.md"
    )

    $requiredDirs = @(
        ".codex",
        ".agents/skills",
        ".github/workflows",
        "docs/product",
        "docs/architecture/decisions",
        "docs/engineering",
        "docs/plans/active",
        "docs/plans/completed",
        "docs/references",
        "scripts",
        "src",
        "tests"
    )

    $missing = New-Object System.Collections.Generic.List[string]
    foreach ($path in $requiredFiles) {
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
            $missing.Add("file: $path")
        }
    }

    foreach ($path in $requiredDirs) {
        if (-not (Test-Path -LiteralPath $path -PathType Container)) {
            $missing.Add("dir: $path")
        }
    }

    if ($missing.Count -gt 0) {
        Write-Error ("Missing required repository harness entries:`n" + ($missing -join "`n"))
    }

    $warnings = New-Object System.Collections.Generic.List[string]

    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        $warnings.Add("git is not available in PATH. Install Git before initializing or committing the repository.")
    }

    $agents = Get-Content -Raw -LiteralPath "AGENTS.md"
    if ($agents.Length -gt 12000) {
        $warnings.Add("AGENTS.md is larger than expected. Keep it as a short routing file and move details to docs/.")
    }

    $requiredAgentText = @(
        "Definition of Done",
        "docs/engineering/quality.md",
        "scripts/verify-repo.ps1"
    )

    foreach ($text in $requiredAgentText) {
        if ($agents -notmatch [regex]::Escape($text)) {
            $warnings.Add("AGENTS.md should reference '$text'.")
        }
    }

    $claudePaths = @("CLAUDE.md", ".claude")
    foreach ($path in $claudePaths) {
        if (Test-Path -LiteralPath $path) {
            $warnings.Add("Claude-specific path '$path' exists, but this repository is Codex-focused.")
        }
    }

    if ($warnings.Count -gt 0) {
        foreach ($warning in $warnings) {
            Write-Warning $warning
        }

        if ($Strict) {
            Write-Error "Strict mode failed because repository harness warnings were found."
        }
    }

    Write-Host "Repository harness check passed."
}
finally {
    Pop-Location
}
