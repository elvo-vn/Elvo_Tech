[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$RepoUrl,
    [string]$Target = ".",
    [string[]]$Packs = @("A", "B", "C", "D", "E"),
    [ValidateSet("nextjs-supabase", "static-html", "wordpress-php", "python-api")]
    [string]$Stack = "nextjs-supabase",
    [ValidateSet("website", "saas", "management")]
    [string]$ProjectType = "saas",
    [ValidateSet("core", "frontend", "fullstack", "all")]
    [string]$McpPreset = "core"
)

$ErrorActionPreference = "Stop"
$TempDir = Join-Path $env:TEMP "elvo-tech-bootstrap"

if (Test-Path -Path $TempDir) {
    Remove-Item -Path $TempDir -Recurse -Force
}

try {
    Write-Output "Cloning ELVO-TECH from $RepoUrl..."
    git clone --depth 1 $RepoUrl $TempDir
    if ($LASTEXITCODE -ne 0) {
        throw "git clone that bai voi ma loi $LASTEXITCODE"
    }

    $InstallScript = Join-Path $TempDir "_scripts\install.ps1"
    if (-not (Test-Path -Path $InstallScript)) {
        throw "Khong tim thay _scripts\install.ps1 trong repo da clone."
    }

    & $InstallScript `
        -Target $Target `
        -Packs $Packs `
        -Stack $Stack `
        -ProjectType $ProjectType `
        -McpPreset $McpPreset
}
finally {
    if (Test-Path -Path $TempDir) {
        Remove-Item -Path $TempDir -Recurse -Force -ErrorAction SilentlyContinue
        Write-Output "Cleaned up temporary folder: $TempDir"
    }
}
