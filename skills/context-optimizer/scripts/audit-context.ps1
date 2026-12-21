param(
  [string]$WorkspacePath = (Get-Location).Path,
  [switch]$CleanAgentDuplicates
)

$ErrorActionPreference = "Stop"
$pluginRoot = Join-Path $HOME ".gemini\config\plugins\mi-estandar-dev"
$agentSkillsDir = Join-Path $HOME ".agents\skills"
$looseSkillsDir = Join-Path $HOME ".gemini\config\skills"

Write-Host "=== AUDITORIA DE CONTEXTO Y TOKENS (mi-estandar-dev v1.4.0) ==="

# 1. Duplicados fuera del plugin (~/.agents/skills y Junctions en ~/.gemini/config/skills)
$agentDups = if (Test-Path $agentSkillsDir) { @(Get-ChildItem $agentSkillsDir -Force) } else { @() }
$looseDups = if (Test-Path $looseSkillsDir) { @(Get-ChildItem $looseSkillsDir -Force) } else { @() }

if ($CleanAgentDuplicates) {
  if ($looseDups.Count -gt 0) {
    foreach ($item in $looseDups) {
      if ($item.LinkType -eq "Junction" -or (Test-Path (Join-Path $pluginRoot "skills\$($item.Name)"))) {
        cmd /c rmdir "$($item.FullName)" 2>$null
        if (Test-Path $item.FullName) { Remove-Item -Recurse -Force $item.FullName }
      }
    }
    Write-Host "[LIMPIEZA] Se limpiaron enlaces/duplicados en $looseSkillsDir"
    $looseDups = if (Test-Path $looseSkillsDir) { @(Get-ChildItem $looseSkillsDir -Force) } else { @() }
  }
  if ($agentDups.Count -gt 0) {
    Remove-Item -Recurse -Force (Join-Path $agentSkillsDir "*")
    Write-Host "[LIMPIEZA] Se eliminaron $($agentDups.Count) copias duplicadas en $agentSkillsDir"
    $agentDups = @()
  }
}

Write-Host "1. Duplicados en ~/.agents/skills:        $($agentDups.Count) $(if ($agentDups.Count -eq 0) { '(OK - 0 tokens extra)' } else { '(ALERTA: usar -CleanAgentDuplicates)' })"
Write-Host "2. Skills sueltas en ~/.gemini/config:    $($looseDups.Count) $(if ($looseDups.Count -eq 0) { '(OK)' } else { '(ALERTA: revisar enlaces sueltos)' })"

# 2. Reglas siempre activas (Always-On Rules)
$globalRulePath = Join-Path $pluginRoot "rules\AGENTS.md"
$globalRuleBytes = if (Test-Path $globalRulePath) { (Get-Item $globalRulePath).Length } else { 0 }
$globalRuleTokens = [math]::Round($globalRuleBytes / 4)

$localRuleTokens = 0
foreach ($name in @("GEMINI.md", "AGENTS.md")) {
  $candidate = Join-Path $WorkspacePath $name
  if (Test-Path $candidate) {
    $b = (Get-Item $candidate).Length
    $t = [math]::Round($b / 4)
    $localRuleTokens += $t
    $rawLocal = [System.IO.File]::ReadAllText($candidate, [System.Text.Encoding]::UTF8)
    $volatileWarn = if ($rawLocal -match '\bHEAD\s+[`'']?[0-9a-f]{7}\b') { " [OJO: contiene hash HEAD fijo que puede quedar desactualizado; mover estado diario a .practice/HANDOFF.md]" } else { "" }
    Write-Host "   [AVISO] Regla local detectada ($candidate): $b bytes (~$t tokens)$volatileWarn"
  }
}
Write-Host "3. Regla global (rules/AGENTS.md):        $globalRuleBytes bytes (~$globalRuleTokens tokens/turno)"

# 3. Descripciones YAML siempre activas
$totalDescChars = 0
$verboseSkills = @()
$skillDirs = Get-ChildItem (Join-Path $pluginRoot "skills") -Directory

foreach ($d in $skillDirs) {
  $raw = [System.IO.File]::ReadAllText((Join-Path $d.FullName "SKILL.md"), [System.Text.Encoding]::UTF8)
  $desc = ""
  if ($raw -match '(?s)^---\r?\n(.*?)\r?\n---') {
    $fmLines = $Matches[1] -split "\r?\n"
    $capturing = $false
    $collected = @()
    foreach ($line in $fmLines) {
      if (-not $capturing) {
        if ($line -match '^description:\s*(.*)$') {
          $val = $Matches[1].Trim()
          if ($val -eq ">-" -or $val -eq ">" -or $val -eq "|" -or $val -eq "|-") {
            $capturing = $true
          } else {
            $desc = $val.Trim("'", '"')
            break
          }
        }
      } else {
        if ($line -match '^\s+(.+)$') {
          $collected += $Matches[1].Trim()
        } else {
          break
        }
      }
    }
    if ($capturing) { $desc = ($collected -join " ").Trim() }
  }
  $totalDescChars += $desc.Length
  if ($desc.Length -gt 260) {
    $verboseSkills += "$($d.Name) ($($desc.Length) chars)"
  }
}

$descTokens = [math]::Round($totalDescChars / 4)
$totalFixedTokens = $globalRuleTokens + $localRuleTokens + $descTokens

Write-Host "4. Encabezados de $($skillDirs.Count) skills activas:     $totalDescChars chars (~$descTokens tokens/turno)"
if ($verboseSkills.Count -gt 0) {
  Write-Host "   [AVISO] Descripciones > 260 chars: $($verboseSkills -join ', ')"
} else {
  Write-Host "   (OK - Todas las descripciones son concisas <= 260 chars)"
}
Write-Host "---------------------------------------------------------"
Write-Host "COSTO FIJO TOTAL ESTIMADO POR TURNO:      ~$totalFixedTokens tokens"
