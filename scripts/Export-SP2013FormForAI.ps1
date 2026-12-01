<#
.SYNOPSIS
  Exports a SharePoint list's column schema, views, and legacy form scripts (zero item data)
  into a clean Markdown file ready to paste into the FormCraft 365 AI Assistant.

.DESCRIPTION
  Connects to a SharePoint site via PnP.PowerShell, reads ONLY metadata (list fields, types,
  choice values, lookup targets, and optional local/SiteAssets JS files) — NEVER reads or exports
  list items — and writes a structured Markdown prompt bundle.

.EXAMPLE
  .\Export-SP2013FormForAI.ps1 `
    -SiteUrl "https://contoso.sharepoint.com/sites/finance" `
    -ListTitle "Invoices" `
    -LegacyScriptPaths @(".\legacy\invoice-form.js") `
    -OutputPath ".\invoices-schema-for-ai.md"

.NOTES
  Requires: PnP.PowerShell (Install-Module PnP.PowerShell -Scope CurrentUser)
  More info: https://formcraft365.com/infopath-alternative
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory = $true)]
  [string]$SiteUrl,

  [Parameter(Mandatory = $true)]
  [string]$ListTitle,

  [string]$ClientId,

  [string[]]$LegacyScriptPaths = @(),

  [string]$OutputPath = ".\form-schema-for-ai.md"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

if (-not (Get-Module -ListAvailable -Name PnP.PowerShell)) {
  throw "PnP.PowerShell module is required. Run: Install-Module PnP.PowerShell -Scope CurrentUser"
}

Write-Host "Connecting to $SiteUrl..." -ForegroundColor Cyan
if ($ClientId) {
  Connect-PnPOnline -Url $SiteUrl -Interactive -ClientId $ClientId
} else {
  Connect-PnPOnline -Url $SiteUrl -Interactive
}

$list = Get-PnPList -Identity $ListTitle -Includes BaseTemplate, Description
if (-not $list) {
  throw "List '$ListTitle' not found at $SiteUrl."
}

$fields = Get-PnPField -List $ListTitle | Where-Object {
  -not $_.Hidden -and -not $_.ReadOnlyField -and $_.InternalName -notin @(
    "ContentType", "Attachments", "_UIVersionString", "Edit", "LinkTitleNoMenu", "LinkTitle", "DocIcon", "ItemChildCount", "FolderChildCount"
  )
} | Sort-Object Title

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("# SharePoint List Schema Export (Zero Item Data)")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("- **List Title:** $($list.Title)")
[void]$sb.AppendLine("- **BaseTemplate:** $($list.BaseTemplate)")
[void]$sb.AppendLine("- **Exported:** $(Get-Date -Format 'yyyy-MM-dd HH:mm')")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("## Columns")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("| Display Name | Internal Name | Type | Required | Details |")
[void]$sb.AppendLine("|---|---|---|---|---|")

foreach ($f in $fields) {
  $details = @()
  if ($f.TypeAsString -in @("Choice", "MultiChoice") -and $f.Choices) {
    $details += "Choices: " + (($f.Choices) -join ", ")
  }
  if ($f.TypeAsString -like "*Lookup*" -and $f.LookupList) {
    $details += "LookupField: $($f.LookupField)"
  }
  if ($f.DefaultValue) {
    $details += "Default: $($f.DefaultValue)"
  }
  $req = if ($f.Required) { "Yes" } else { "No" }
  $detailStr = ($details -join "; ") -replace "\|", "/"
  $titleSafe = ($f.Title -replace "\|", "/")
  [void]$sb.AppendLine("| $titleSafe | ``$($f.InternalName)`` | $($f.TypeAsString) | $req | $detailStr |")
}

if ($LegacyScriptPaths.Count -gt 0) {
  [void]$sb.AppendLine("")
  [void]$sb.AppendLine("## Legacy JavaScript / jQuery Logic")
  [void]$sb.AppendLine("")
  foreach ($sp in $LegacyScriptPaths) {
    if (Test-Path $sp) {
      $name = Split-Path -Leaf $sp
      $code = Get-Content -Path $sp -Raw
      [void]$sb.AppendLine("### $name")
      [void]$sb.AppendLine('```javascript')
      [void]$sb.AppendLine($code.Trim())
      [void]$sb.AppendLine('```')
      [void]$sb.AppendLine("")
    } else {
      Write-Warning "Legacy script not found: $sp"
    }
  }
}

[void]$sb.AppendLine("## Suggested Prompt for FormCraft 365 AI Assistant")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("Design a modern FormCraft 365 configuration for the list above. Replace all legacy jQuery show/hide, required-if, calculated value, and save-validation logic with native WHEN/THEN rules and Form Variables (zero custom JavaScript).")

Set-Content -Path $OutputPath -Value $sb.ToString() -Encoding UTF8
Write-Host "Exported schema (0 list items read) -> $OutputPath" -ForegroundColor Green
