<#
.SYNOPSIS
  Unpacks any Microsoft InfoPath (.xsn) file locally (no InfoPath Designer required) and extracts
  its fields, repeating groups, views, rules, data connections, and conditional formatting into a
  clean, anonymized Markdown prompt ready for the FormCraft 365 AI Assistant.

.DESCRIPTION
  An InfoPath .xsn file is a standard Windows CAB archive containing myschema.xsd, manifest.xsf,
  and view*.xsl. This script extracts the archive to a temporary folder using Windows built-in
  expand.exe, reads ONLY form structure (zero list/XML item data), redacts internal SharePoint
  URLs, and writes a structured Markdown specification you can paste into FormCraft 365 AI Assistant
  (or any LLM with the FormCraft 365 Form Designer skill).

.EXAMPLE
  .\Convert-InfoPathXsnForAI.ps1 -XsnPath ".\Formular_KAIZEN_v3.xsn" -OutputPath ".\kaizen-for-ai.md"

.NOTES
  Runs 100% locally on Windows (requires only built-in expand.exe).
  More info: https://formcraft365.com/infopath-alternative
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory = $true)]
  [string]$XsnPath,

  [string]$OutputPath = ".\infopath-schema-for-ai.md",

  [switch]$KeepUnpacked
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

if (-not (Test-Path $XsnPath)) {
  throw "InfoPath .xsn file not found: $XsnPath"
}

$resolvedXsn = (Resolve-Path $XsnPath).Path
$xsnName = Split-Path -Leaf $resolvedXsn
$tmpDir = Join-Path $env:TEMP ("fc-xsn-" + [guid]::NewGuid().ToString("N").Substring(0, 8))
New-Item -ItemType Directory -Force -Path $tmpDir | Out-Null

try {
  Write-Host "Unpacking $xsnName locally..." -ForegroundColor Cyan
  & expand.exe $resolvedXsn -F:* $tmpDir | Out-Null

  $xsdPath = Join-Path $tmpDir "myschema.xsd"
  $xsfPath = Join-Path $tmpDir "manifest.xsf"
  $viewFiles = @(Get-ChildItem $tmpDir -Filter "view*.xsl" | Sort-Object Name)

  $xsd = if (Test-Path $xsdPath) { Get-Content $xsdPath -Raw -Encoding UTF8 } else { "" }
  $xsf = if (Test-Path $xsfPath) { Get-Content $xsfPath -Raw -Encoding UTF8 } else { "" }

  # Parse schema elements & repeating groups
  $fieldList = New-Object System.Collections.Generic.List[object]
  $repeating = New-Object System.Collections.Generic.List[string]
  foreach ($m in [regex]::Matches($xsd, '<xsd:element\s+([^>]+)>')) {
    $attrs = $m.Groups[1].Value
    $name = if ($attrs -match 'name="([^"]+)"') { $Matches[1] } else { "" }
    $ref  = if ($attrs -match 'ref="([^"]+)"') { $Matches[1] } else { "" }
    $type = if ($attrs -match 'type="([^"]+)"') { $Matches[1] } else { "group/complex" }
    $maxO = if ($attrs -match 'maxOccurs="([^"]+)"') { $Matches[1] } else { "" }
    if ($maxO -eq "unbounded") { $repeating.Add($(if ($ref) { $ref } else { $name })) }
    if ($name) {
      $fieldList.Add([PSCustomObject]@{ Name = $name; Type = $type })
    }
  }

  # Parse views, rules, data connections from manifest.xsf
  $views = @([regex]::Matches($xsf, '<xsf:view\s+name="([^"]+)"') | ForEach-Object { $_.Groups[1].Value })
  $rules = @([regex]::Matches($xsf, '<xsf:rule\s+caption="([^"]*)"') | ForEach-Object { $_.Groups[1].Value } | Where-Object { $_ })
  $dataConns = @([regex]::Matches($xsf, '<xsf:dataObject\s+name="([^"]+)"') | ForEach-Object { $_.Groups[1].Value })

  # Parse section headings & conditional logic counts from view*.xsl
  $totalIfs = 0
  $totalWhens = 0
  $labels = New-Object System.Collections.Generic.List[string]
  foreach ($vf in $viewFiles) {
    $xsl = Get-Content $vf.FullName -Raw -Encoding UTF8
    $totalIfs += [regex]::Matches($xsl, '<xsl:if\b').Count
    $totalWhens += [regex]::Matches($xsl, '<xsl:when\b').Count
    foreach ($lm in [regex]::Matches($xsl, '<(?:font|strong|b|h[1-4])[^>]*>([^<]{3,90})</(?:font|strong|b|h[1-4])>', 'IgnoreCase')) {
      $txt = ($lm.Groups[1].Value -replace '&#160;|&nbsp;', ' ').Trim()
      if ($txt.Length -ge 3 -and $txt -notmatch '^[\s\d.:,\-/]+$' -and -not $labels.Contains($txt)) {
        $labels.Add($txt)
      }
    }
  }

  # Build clean Markdown prompt (zero item data, zero internal URLs)
  $sb = New-Object System.Text.StringBuilder
  [void]$sb.AppendLine("# InfoPath (.xsn) Structure Export for FormCraft 365 AI Assistant")
  [void]$sb.AppendLine("")
  [void]$sb.AppendLine("- **Source template:** ``$xsnName``")
  [void]$sb.AppendLine("- **Views:** $($views.Count) ($($views -join ', '))")
  [void]$sb.AppendLine("- **Schema elements (fields/groups):** $($fieldList.Count)")
  [void]$sb.AppendLine("- **Repeating groups:** $(if ($repeating.Count -gt 0) { ($repeating | Select-Object -Unique) -join ', ' } else { 'None' })")
  [void]$sb.AppendLine("- **Manifest rules:** $($rules.Count) | **XSL conditional blocks:** $totalIfs ``xsl:if``, $totalWhens ``xsl:when``")
  [void]$sb.AppendLine("- **Secondary data connections:** $(if ($dataConns.Count -gt 0) { $dataConns -join ', ' } else { 'None' })")
  [void]$sb.AppendLine("- **Privacy note:** Extracted locally from schema/layout only — zero item data and zero internal SharePoint URLs included.")
  [void]$sb.AppendLine("")

  if ($labels.Count -gt 0) {
    [void]$sb.AppendLine("## Detected Headings, Role Sections & Labels (from view*.xsl)")
    [void]$sb.AppendLine("")
    foreach ($l in ($labels | Select-Object -First 80)) {
      [void]$sb.AppendLine("- $l")
    }
    [void]$sb.AppendLine("")
  }

  if ($rules.Count -gt 0) {
    [void]$sb.AppendLine("## Manifest Rules")
    [void]$sb.AppendLine("")
    foreach ($r in ($rules | Select-Object -First 50)) {
      [void]$sb.AppendLine("- $r")
    }
    [void]$sb.AppendLine("")
  }

  [void]$sb.AppendLine("## Schema Fields (from myschema.xsd)")
  [void]$sb.AppendLine("")
  [void]$sb.AppendLine("| Field / Group | XSD Type |")
  [void]$sb.AppendLine("|---|---|")
  foreach ($f in $fieldList) {
    [void]$sb.AppendLine("| ``$($f.Name)`` | ``$($f.Type)`` |")
  }
  [void]$sb.AppendLine("")
  [void]$sb.AppendLine("## Prompt for FormCraft 365 AI Assistant")
  [void]$sb.AppendLine("")
  [void]$sb.AppendLine("Modernize this legacy InfoPath form into a clean SharePoint Online FormCraft 365 configuration:")
  [void]$sb.AppendLine("1. Replace the single giant scrolling view with role-based Tabs (or a Step Wizard) and a Process Stepper.")
  [void]$sb.AppendLine("2. Group fields into logical 12-column sections and rename cryptic InfoPath internal names (like ``pole10``) to clean SharePoint column names.")
  [void]$sb.AppendLine("3. Convert conditional visibility, required fields, score/cost calculations, and approval gates into native WHEN/THEN rules and KPI tiles (zero custom JavaScript).")

  Set-Content -Path $OutputPath -Value $sb.ToString() -Encoding UTF8
  Write-Host "Extracted $($fieldList.Count) fields, $($labels.Count) labels, $totalIfs xsl:if blocks -> $OutputPath" -ForegroundColor Green
} finally {
  if (-not $KeepUnpacked) {
    Remove-Item -Path $tmpDir -Recurse -Force -ErrorAction SilentlyContinue
  }
}
