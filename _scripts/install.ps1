[CmdletBinding()]
param(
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
$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)

function Write-Utf8File {
    param(
        [string]$Path,
        [string]$Content
    )
    $parent = Split-Path -Path $Path -Parent
    if ($parent -and -not (Test-Path -Path $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    [System.IO.File]::WriteAllText($Path, $Content, $Utf8NoBom)
}

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path

if (-not (Test-Path -Path $Target)) {
    New-Item -ItemType Directory -Path $Target -Force | Out-Null
}
$TargetRoot = (Resolve-Path -Path $Target).Path

$PackMap = @{
    "A"          = "A-uxui"
    "A-UXUI"     = "A-uxui"
    "UXUI"       = "A-uxui"
    "B"          = "B-backend"
    "B-BACKEND"  = "B-backend"
    "BACKEND"    = "B-backend"
    "C"          = "C-database"
    "C-DATABASE" = "C-database"
    "DATABASE"   = "C-database"
    "D"          = "D-security"
    "D-SECURITY" = "D-security"
    "SECURITY"   = "D-security"
    "E"          = "E-deploy"
    "E-DEPLOY"   = "E-deploy"
    "DEPLOY"     = "E-deploy"
}

$SelectedPacks = New-Object System.Collections.Generic.List[string]
foreach ($item in $Packs) {
    foreach ($token in ($item -split ",")) {
        $clean = $token.Trim().ToUpperInvariant()
        if ([string]::IsNullOrWhiteSpace($clean)) { continue }
        if (-not $PackMap.ContainsKey($clean)) {
            throw "Goi khong hop le: '$token'. Chi chap nhan: A, B, C, D, E."
        }
        $mapped = $PackMap[$clean]
        if (-not $SelectedPacks.Contains($mapped)) {
            $SelectedPacks.Add($mapped)
        }
    }
}

if ($SelectedPacks.Count -eq 0) {
    throw "Can chon it nhat 1 goi trong -Packs (A,B,C,D,E)."
}

# 1. Tao cau truc thu muc dich
$AgentsDir = Join-Path $TargetRoot ".agents"
$RulesDest = Join-Path $AgentsDir "rules"
$AgentsDest = Join-Path $AgentsDir "agents"
$SkillsDest = Join-Path $AgentsDir "skills"
$BangiaoDest = Join-Path $TargetRoot ".bangiao"
$HandoverTemplatesDest = Join-Path $TargetRoot "docs\handover\templates"

foreach ($dir in @($RulesDest, $AgentsDest, $SkillsDest, $BangiaoDest, $HandoverTemplatesDest)) {
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
}

# 2. Copy Stack Profile thanh 00-stack-profile.md
$StackSource = Join-Path $RepoRoot "_templates\stacks\$Stack.md"
if (-not (Test-Path -Path $StackSource)) {
    throw "Khong tim thay stack template: $StackSource"
}
Copy-Item -Path $StackSource -Destination (Join-Path $RulesDest "00-stack-profile.md") -Force

# 3. Copy rules, agents, skills, commands va handover templates cho tung goi
foreach ($packDirName in $SelectedPacks) {
    $packRoot = Join-Path $RepoRoot $packDirName
    if (-not (Test-Path -Path $packRoot)) {
        throw "Khong tim thay thu muc goi: $packRoot"
    }
    $packSlug = $packDirName.ToLowerInvariant()

    # Rules
    $packRules = Join-Path $packRoot "rules"
    if (Test-Path -Path $packRules) {
        Get-ChildItem -Path $packRules -Filter "*.md" -File | ForEach-Object {
            Copy-Item -Path $_.FullName -Destination (Join-Path $RulesDest $_.Name) -Force
        }
    }

    # Agents (<goi>-<role>/agent.md va cap nhat name: trong YAML frontmatter)
    $packAgents = Join-Path $packRoot "agents"
    if (Test-Path -Path $packAgents) {
        Get-ChildItem -Path $packAgents -Directory | ForEach-Object {
            $roleName = $_.Name.ToLowerInvariant()
            $srcAgentFile = Join-Path $_.FullName "agent.md"
            if (Test-Path -Path $srcAgentFile) {
                $targetAgentName = "$packSlug-$roleName"
                $destAgentFile = Join-Path $AgentsDest "$targetAgentName\agent.md"
                $agentContent = [System.IO.File]::ReadAllText($srcAgentFile, $Utf8NoBom)
                if ($agentContent -match "(?ms)\A---\r?\n.*?\r?\n---") {
                    if ($agentContent -match "(?m)^name:\s*.*$") {
                        $agentContent = [regex]::Replace($agentContent, "(?m)^name:\s*.*$", "name: $targetAgentName", 1)
                    } else {
                        $agentContent = $agentContent -replace "(?m)\A---\r?\n", "---`nname: $targetAgentName`n"
                    }
                } else {
                    $agentContent = "---`nname: $targetAgentName`ndescription: Agent $targetAgentName thuoc quy trinh ELVO-TECH.`n---`n`n" + $agentContent
                }
                Write-Utf8File -Path $destAgentFile -Content $agentContent
            }
        }
    }

    # Skills
    $packSkills = Join-Path $packRoot "skills"
    if (Test-Path -Path $packSkills) {
        Get-ChildItem -Path $packSkills -Directory | ForEach-Object {
            $destSkillDir = Join-Path $SkillsDest $_.Name
            New-Item -ItemType Directory -Path $destSkillDir -Force | Out-Null
            Copy-Item -Path (Join-Path $_.FullName "*") -Destination $destSkillDir -Recurse -Force
        }
    }

    # Commands -> .agents/skills/<cmd>/SKILL.md
    $packCommands = Join-Path $packRoot "commands"
    if (Test-Path -Path $packCommands) {
        Get-ChildItem -Path $packCommands -Filter "*.md" -File | ForEach-Object {
            $cmdName = [System.IO.Path]::GetFileNameWithoutExtension($_.Name).ToLowerInvariant()
            $destCmdSkill = Join-Path $SkillsDest "$cmdName\SKILL.md"
            $cmdContent = [System.IO.File]::ReadAllText($_.FullName, $Utf8NoBom)
            if ($cmdContent -notmatch "(?ms)\A---\r?\n.*?\r?\n---") {
                $cmdContent = "---`nname: $cmdName`ndescription: Quy trinh /${cmdName} 4 agent noi ca cua ELVO-TECH.`n---`n`n" + $cmdContent
            } elseif ($cmdContent -match "(?m)^name:\s*.*$") {
                $cmdContent = [regex]::Replace($cmdContent, "(?m)^name:\s*.*$", "name: $cmdName", 1)
            }
            Write-Utf8File -Path $destCmdSkill -Content $cmdContent
        }
    }

    # Handover templates (tach theo thu muc goi de khong ghi de nhau)
    $packHandover = Join-Path $packRoot "handover"
    if (Test-Path -Path $packHandover) {
        $packHandoverDest = Join-Path $HandoverTemplatesDest $packSlug
        New-Item -ItemType Directory -Path $packHandoverDest -Force | Out-Null
        Get-ChildItem -Path $packHandover -Filter "*.md" -File | ForEach-Object {
            Copy-Item -Path $_.FullName -Destination (Join-Path $packHandoverDest $_.Name) -Force
        }
    }
}

# 4. Sinh AGENTS.md neu chua co
$TargetAgentsMd = Join-Path $TargetRoot "AGENTS.md"
if (-not (Test-Path -Path $TargetAgentsMd)) {
    $TemplateAgentsMd = Join-Path $RepoRoot "_templates\AGENTS.md"
    $agentsMdContent = [System.IO.File]::ReadAllText($TemplateAgentsMd, $Utf8NoBom)
    $agentsMdContent = $agentsMdContent.Replace("{{STACK_PROFILE}}", $Stack)
    $agentsMdContent = $agentsMdContent.Replace("{{PROJECT_TYPE}}", $ProjectType)
    $agentsMdContent = $agentsMdContent.Replace("{{ACTIVE_PACKS}}", ($SelectedPacks -join ", "))
    $agentsMdContent = $agentsMdContent.Replace("{{MCP_PRESET}}", $McpPreset)
    Write-Utf8File -Path $TargetAgentsMd -Content $agentsMdContent
}

# Copy DESIGN.md mau neu chon goi A va target chua co DESIGN.md
$TargetDesignMd = Join-Path $TargetRoot "DESIGN.md"
if ($SelectedPacks.Contains("A-uxui") -and -not (Test-Path -Path $TargetDesignMd)) {
    Copy-Item -Path (Join-Path $RepoRoot "_templates\DESIGN.md") -Destination $TargetDesignMd -Force
}

# 5. Gop MCP theo -McpPreset ra .agents/mcp_config.json
$CoreJsonPath = Join-Path $RepoRoot "_templates\mcp\mcp_core.json"
$OptionalJsonPath = Join-Path $RepoRoot "_templates\mcp\mcp_optional.json"
$CoreObj = ([System.IO.File]::ReadAllText($CoreJsonPath, $Utf8NoBom)) | ConvertFrom-Json
$OptionalObj = ([System.IO.File]::ReadAllText($OptionalJsonPath, $Utf8NoBom)) | ConvertFrom-Json

$PresetMap = @{
    "core"      = @()
    "frontend"  = @("shadcn", "21st", "figma", "chrome-devtools")
    "fullstack" = @("shadcn", "21st", "chrome-devtools", "supabase", "github")
    "all"       = @("shadcn", "21st", "figma", "chrome-devtools", "supabase", "github")
}

$TargetMcpPath = Join-Path $AgentsDir "mcp_config.json"
$MergedConfig = [ordered]@{ mcpServers = [ordered]@{} }
if (Test-Path -Path $TargetMcpPath) {
    $existingRaw = [System.IO.File]::ReadAllText($TargetMcpPath, $Utf8NoBom)
    if (-not [string]::IsNullOrWhiteSpace($existingRaw)) {
        $parsed = $existingRaw | ConvertFrom-Json
        if ($parsed.mcpServers) {
            foreach ($prop in $parsed.mcpServers.PSObject.Properties) {
                $MergedConfig["mcpServers"][$prop.Name] = $prop.Value
            }
        }
    }
}

foreach ($prop in $CoreObj.mcpServers.PSObject.Properties) {
    $MergedConfig["mcpServers"][$prop.Name] = $prop.Value
}
foreach ($optKey in $PresetMap[$McpPreset]) {
    $optVal = $OptionalObj.mcpServers.PSObject.Properties[$optKey]
    if ($optVal) {
        $MergedConfig["mcpServers"][$optKey] = $optVal.Value
    }
}

$McpOut = ($MergedConfig | ConvertTo-Json -Depth 10) + "`n"
Write-Utf8File -Path $TargetMcpPath -Content $McpOut

Write-Output "ELVO-TECH installed successfully into: $TargetRoot"
Write-Output "  Stack: $Stack | ProjectType: $ProjectType | McpPreset: $McpPreset"
Write-Output "  Packs: $($SelectedPacks -join ', ')"
Write-Output "  MCP Servers: $($MergedConfig['mcpServers'].Keys -join ', ')"
