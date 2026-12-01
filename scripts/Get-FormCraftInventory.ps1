<#
.SYNOPSIS
Inventory of FormCraft 365 forms (config.json files) across SharePoint Online sites. READ ONLY.

.DESCRIPTION
Uses PnP.PowerShell. Scans SiteAssets/FormCustomizer/<listId>/config.json (and the legacy
SiteAssets/FormCustomizer/<listId>.json) of each web and reports one row per config.
The script NEVER modifies anything in the tenant (no writes, no permission changes) and stores no credentials.
You connect with your own app registration (-ClientId) or interactive login (-Interactive).
Requires PnP.PowerShell 2.x or newer. Needed permissions: SharePoint administrator, or site collection
administrator on every scanned site (with -AllSites the tenant admin URL is required).

Output columns: WebUrl, ListId, ListTitle, Orphaned, Source, Revision, ModifiedAt, ModifiedBy, Tabs, Sections,
Fields, Rules, Variables, CustomButtons, HasScripts, Activated, Locked, Error.

.PARAMETER SiteUrl
One or more site (web) URLs to scan.
.PARAMETER AllSites
Enumerate all site collections with Get-PnPTenantSite (requires -AdminUrl).
.PARAMETER AdminUrl
Tenant admin URL (https://<tenant>-admin.sharepoint.com), required with -AllSites.
.PARAMETER IncludeSubwebs
Also scan subwebs of every scanned site.
.PARAMETER OutputPath
File to write; .csv or .json (by extension). Without it the rows go to the pipeline.
.PARAMETER ClientId
Entra ID app registration id used for the connection.
.PARAMETER Interactive
Interactive sign-in (default when no -ClientId is given).
.PARAMETER ThrottleDelayMs
Pause between sites in milliseconds (default 200).
.PARAMETER SelfTest
Runs only the counting logic on sample-config.json next to the script (no connection) and exits.

.EXAMPLE
.\Get-FormCraftInventory.ps1 -SiteUrl https://contoso.sharepoint.com/sites/hr -Interactive -OutputPath inventory.csv
.EXAMPLE
.\Get-FormCraftInventory.ps1 -AllSites -AdminUrl https://contoso-admin.sharepoint.com -ClientId <guid> -IncludeSubwebs -OutputPath inventory.json
.EXAMPLE
.\Get-FormCraftInventory.ps1 -SelfTest
#>
[CmdletBinding()]
param(
  [string[]]$SiteUrl,
  [switch]$AllSites,
  [string]$AdminUrl,
  [switch]$IncludeSubwebs,
  [string]$OutputPath,
  [string]$ClientId,
  [switch]$Interactive,
  [int]$ThrottleDelayMs = 200,
  [switch]$SelfTest
)

$ErrorActionPreference = 'Stop'
$FormCustomizerComponentId = '910d1ea6-1bac-43f1-8f31-01aeba0c3605'
$ConfigRoot = 'SiteAssets/FormCustomizer'

function Get-ArrayCount($value) {
  if ($null -eq $value) { return 0 }
  return @($value).Count
}

# Cista logika: spocita prvky v naparsovane konfiguraci (objekt z ConvertFrom-Json).
function Measure-FormConfig($config) {
  $sections = 0
  $fields = 0
  foreach ($tab in @($config.tabs)) {
    foreach ($sec in @($tab.sections)) {
      $sections++
      $fields += (Get-ArrayCount $sec.fields)
    }
  }
  $s = $config.scripts
  $hasScripts = $false
  if ($s) {
    if ($s.onFormLoad -and "$($s.onFormLoad)".Trim()) { $hasScripts = $true }
    elseif ($s.onBeforeSave -and "$($s.onBeforeSave)".Trim()) { $hasScripts = $true }
    elseif (@($s.functions | Where-Object { $_.code -and "$($_.code)".Trim() }).Count -gt 0) { $hasScripts = $true }
  }
  [pscustomobject]@{
    Revision      = $config.meta.revision
    ModifiedAt    = $config.meta.modifiedAt
    ModifiedBy    = $config.meta.modifiedBy
    Tabs          = (Get-ArrayCount $config.tabs)
    Sections      = $sections
    Fields        = $fields
    Rules         = (Get-ArrayCount $config.rules)
    Variables     = (Get-ArrayCount $config.variables)
    CustomButtons = (Get-ArrayCount $config.customButtons)
    HasScripts    = $hasScripts
  }
}

if ($SelfTest) {
  $sample = Join-Path $PSScriptRoot 'sample-config.json'
  $m = Measure-FormConfig (Get-Content -Raw -Path $sample | ConvertFrom-Json)
  $m | Format-List
  if ($m.Tabs -lt 1 -or $m.Fields -lt 1) { throw 'SelfTest failed: no tabs or fields counted.' }
  Write-Host 'SelfTest OK'
  return
}

if (-not $AllSites -and -not $SiteUrl) { throw 'Specify -SiteUrl or -AllSites.' }
if ($AllSites -and -not $AdminUrl) { throw '-AllSites requires -AdminUrl (tenant admin URL).' }
if (-not (Get-Module -ListAvailable -Name PnP.PowerShell)) { throw 'PnP.PowerShell module is not installed.' }

function Connect-Web([string]$Url) {
  $p = @{ Url = $Url }
  if ($ClientId) { $p.ClientId = $ClientId }
  if ($Interactive -or -not $ClientId) { $p.Interactive = $true }
  Connect-PnPOnline @p
}

function New-Row([string]$web) {
  [ordered]@{
    WebUrl = $web; ListId = $null; ListTitle = $null; Orphaned = $null; Source = $null
    Revision = $null; ModifiedAt = $null; ModifiedBy = $null; Tabs = $null; Sections = $null; Fields = $null
    Rules = $null; Variables = $null; CustomButtons = $null; HasScripts = $null; Activated = $null
    Locked = $null; Error = $null
  }
}

function Test-FolderLocked([string]$folderUrl) {
  $f = Get-PnPFolder -Url $folderUrl -Includes ListItemAllFields.HasUniqueRoleAssignments
  return [bool]$f.ListItemAllFields.HasUniqueRoleAssignments
}

function Get-WebInventory([string]$web) {
  $rows = @()
  try {
    Connect-Web $web
    $w = Get-PnPWeb
    $root = ($w.ServerRelativeUrl.TrimEnd('/')) + '/' + $ConfigRoot
    $rootLocked = $false
    try { $rootLocked = Test-FolderLocked $root } catch { $rootLocked = $false }
    $folder = Get-PnPFolder -Url $root -Includes Folders, Files -ErrorAction SilentlyContinue
    if (-not $folder) { return $rows }   # web bez FormCustomizer
    $entries = @()
    foreach ($d in $folder.Folders) {
      if ($d.Name -ne 'history') {
        $entries += @{ Id = $d.Name; Path = "$root/$($d.Name)/config.json"; Source = 'config.json'; Dir = "$root/$($d.Name)" }
      }
    }
    foreach ($fl in $folder.Files) {
      if ($fl.Name -match '^([0-9a-fA-F-]{36})\.json$') {
        $entries += @{ Id = $Matches[1]; Path = "$root/$($fl.Name)"; Source = 'legacy'; Dir = $null }
      }
    }
    foreach ($e in $entries) {
      $r = New-Row $web
      $r.ListId = $e.Id
      $r.Source = $e.Source
      try {
        $list = Get-PnPList -Identity $e.Id -ErrorAction SilentlyContinue
        if ($list) {
          $r.ListTitle = $list.Title
          $r.Orphaned = $false
          $act = $false
          foreach ($ct in (Get-PnPContentType -List $list)) {
            foreach ($prop in 'NewFormClientSideComponentId', 'EditFormClientSideComponentId', 'DisplayFormClientSideComponentId') {
              if ("$($ct.$prop)".Trim('{', '}').ToLower() -eq $FormCustomizerComponentId) { $act = $true }
            }
          }
          $r.Activated = $act
        } else {
          $r.Orphaned = $true
          $r.Activated = $false
        }
        $r.Locked = $rootLocked
        if ($e.Dir) {
          try { $r.Locked = (Test-FolderLocked $e.Dir) -or $rootLocked } catch { $r.Locked = $rootLocked }
        }
        $text = Get-PnPFile -Url $e.Path -AsString
        $m = Measure-FormConfig ($text | ConvertFrom-Json)
        foreach ($p in $m.PSObject.Properties) { $r[$p.Name] = $p.Value }
      } catch { $r.Error = $_.Exception.Message }
      $rows += [pscustomobject]$r
    }
    if ($IncludeSubwebs) {
      foreach ($sw in (Get-PnPSubWeb -Recurse)) { $rows += Get-WebInventory $sw.Url }
    }
  } catch {
    $r = New-Row $web
    $r.Error = $_.Exception.Message
    $rows += [pscustomobject]$r
  }
  return $rows
}

$sites = @($SiteUrl)
if ($AllSites) {
  Connect-Web $AdminUrl
  $sites = @(Get-PnPTenantSite | ForEach-Object { $_.Url })
}

$result = @()
foreach ($s in $sites) {
  $result += Get-WebInventory $s
  if ($ThrottleDelayMs -gt 0) { Start-Sleep -Milliseconds $ThrottleDelayMs }
}

if ($OutputPath) {
  if ($OutputPath -match '\.json$') { $result | ConvertTo-Json -Depth 4 | Set-Content -Path $OutputPath -Encoding UTF8 }
  elseif ($OutputPath -match '\.csv$') { $result | Export-Csv -Path $OutputPath -NoTypeInformation -Encoding UTF8 }
  else { throw '-OutputPath must end with .csv or .json.' }
  Write-Host "Written $(@($result).Count) rows to $OutputPath"
} else { $result }
