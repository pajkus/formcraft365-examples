<#
.SYNOPSIS
    Enables, disables or checks the FormCraft 365 (SPFx Form Customizer) forms on a SharePoint Online list.

.DESCRIPTION
    Configures the SPFx Form Customizer on the content types of a list (folders, 0x0120, are skipped)
    through the NewFormClientSideComponentId, EditFormClientSideComponentId and
    DisplayFormClientSideComponentId properties of Set-PnPContentType.
    Content types are matched by ID, so the script does not depend on localized names ('Item' vs. 'Položka').
    Works with PnP.PowerShell 1.x and 2.x.

.PARAMETER SiteUrl
    Required. URL of the target SharePoint Online site (e.g. https://contoso.sharepoint.com/sites/Web).

.PARAMETER ListTitle
    Required. Title or GUID of the target SharePoint list.

.PARAMETER Action
    What the script does:
    - 'Status' (default): shows the current form configuration of the list.
    - 'Enable': sets NewForm, EditForm and DisplayForm to the given ComponentId.
    - 'Disable': resets the forms to the default SharePoint forms (empty GUID).

.PARAMETER ComponentId
    Optional GUID of the Form Customizer component from the solution manifest.
    Default: 910d1ea6-1bac-43f1-8f31-01aeba0c3605.

.PARAMETER ClientId
    Client ID of your own Entra ID app registration for PnP.PowerShell 2.x interactive sign-in.
    PnP.PowerShell 2.x requires it; see https://pnp.github.io/powershell/articles/registerapplication.html.
    If an existing PnP connection to the site is open, it is reused and ClientId is not needed.

.EXAMPLE
    .\Manage-FormCustomizer.ps1 -SiteUrl "https://contoso.sharepoint.com/sites/intranet" -ListTitle "Requests" -Action Status -ClientId <guid>

.EXAMPLE
    .\Manage-FormCustomizer.ps1 -SiteUrl "https://contoso.sharepoint.com/sites/intranet" -ListTitle "Requests" -Action Enable -ClientId <guid>

.EXAMPLE
    .\Manage-FormCustomizer.ps1 -SiteUrl "https://contoso.sharepoint.com/sites/intranet" -ListTitle "Requests" -Action Disable -ClientId <guid>
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0, HelpMessage = "SharePoint Online site URL (e.g. https://contoso.sharepoint.com/sites/Web)")]
    [ValidateNotNullOrEmpty()]
    [string]$SiteUrl,

    [Parameter(Mandatory = $true, Position = 1, HelpMessage = "Title or ID of the SharePoint list")]
    [ValidateNotNullOrEmpty()]
    [string]$ListTitle,

    [Parameter(Mandatory = $false, Position = 2, HelpMessage = "Action: Enable, Disable or Status (default: Status)")]
    [ValidateSet("Enable", "Disable", "Status")]
    [string]$Action = "Status",

    [Parameter(Mandatory = $false, Position = 3, HelpMessage = "GUID of the Form Customizer component from the manifest")]
    [ValidateNotNullOrEmpty()]
    [string]$ComponentId = "910d1ea6-1bac-43f1-8f31-01aeba0c3605",

    [Parameter(Mandatory = $false, Position = 4, HelpMessage = "Client ID of your Entra ID app registration for PnP.PowerShell 2.x")]
    [string]$ClientId = ""
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Format-ComponentStatus {
    param(
        [Parameter(Mandatory = $true)]
        [string]$FormName,
        [Parameter(Mandatory = $false)]
        $CurrentGuid,
        [Parameter(Mandatory = $true)]
        [guid]$ExpectedGuid
    )

    $guidStr = if ($CurrentGuid) { $CurrentGuid.ToString() } else { [System.Guid]::Empty.ToString() }
    $isEmpty = ($guidStr -eq [System.Guid]::Empty.ToString()) -or [string]::IsNullOrWhiteSpace($guidStr)
    $isMatch = ($guidStr -eq $ExpectedGuid.ToString())

    if ($isMatch) {
        return [PSCustomObject]@{
            Form        = $FormName
            Status      = "ACTIVE (Form Customizer)"
            ComponentId = $guidStr
            StateColor  = "Green"
        }
    }
    elseif (-not $isEmpty) {
        return [PSCustomObject]@{
            Form        = $FormName
            Status      = "OTHER COMPONENT"
            ComponentId = $guidStr
            StateColor  = "Yellow"
        }
    }
    else {
        return [PSCustomObject]@{
            Form        = $FormName
            Status      = "NATIVE SHAREPOINT"
            ComponentId = "-"
            StateColor  = "Gray"
        }
    }
}

try {
    # 1. ComponentId format
    [guid]$parsedComponentGuid = [guid]::Empty
    if (-not [guid]::TryParse($ComponentId, [ref]$parsedComponentGuid)) {
        throw "Invalid ComponentId format: '$ComponentId'. A valid GUID is expected (e.g. 910d1ea6-1bac-43f1-8f31-01aeba0c3605)."
    }

    # 2. PnP.PowerShell module
    if (-not (Get-Module -ListAvailable -Name "PnP.PowerShell")) {
        Write-Warning "Module 'PnP.PowerShell' was not found. Install it with:"
        Write-Warning "Install-Module -Name PnP.PowerShell -Scope CurrentUser"
    }

    # 3. Reuse an existing connection to the site
    $needsConnect = $true
    try {
        $conn = Get-PnPConnection -ErrorAction SilentlyContinue
        if ($conn -and $conn.Url) {
            $connClean = $conn.Url.TrimEnd('/')
            $targetClean = $SiteUrl.TrimEnd('/')
            if ($connClean.Equals($targetClean, [System.StringComparison]::OrdinalIgnoreCase)) {
                $needsConnect = $false
                Write-Host "Reusing the existing PnP connection to: $connClean" -ForegroundColor DarkCyan
            }
        }
    }
    catch {
        $needsConnect = $true
    }

    if ($needsConnect) {
        Write-Host "Connecting to SharePoint Online: $SiteUrl ..." -ForegroundColor Cyan
        if ($ClientId -and -not [string]::IsNullOrWhiteSpace($ClientId)) {
            Connect-PnPOnline -Url $SiteUrl -Interactive -ClientId $ClientId
        }
        else {
            Write-Warning "No -ClientId given. PnP.PowerShell 2.x needs your own Entra ID app registration for interactive sign-in."
            Connect-PnPOnline -Url $SiteUrl -Interactive
        }
    }

    # 4. Target list and its content types
    Write-Host "Checking list '$ListTitle'..." -ForegroundColor Cyan
    $list = Get-PnPList -Identity $ListTitle -ErrorAction Stop

    if (-not $list) {
        throw "List '$ListTitle' was not found on site '$SiteUrl'."
    }

    Write-Host "Found list: $($list.Title) (ID: $($list.Id))" -ForegroundColor Gray

    # In SharePoint Online the Form Customizer is registered on the list content types.
    # The Folder content type (0x0120) has no item forms and is skipped.
    $allContentTypes = @(Get-PnPContentType -List $ListTitle -Includes NewFormClientSideComponentId, EditFormClientSideComponentId, DisplayFormClientSideComponentId -ErrorAction Stop)
    $contentTypes = @($allContentTypes | Where-Object { -not $_.Id.StringValue.StartsWith("0x0120") })
    if ($contentTypes.Length -eq 0) {
        $contentTypes = $allContentTypes
    }

    if ($contentTypes.Length -eq 0) {
        throw "No content type was found on list '$ListTitle'."
    }

    # 5. Requested action
    switch ($Action) {
        "Status" {
            Write-Host "`nSPFx Form Customizer status for list '$($list.Title)':" -ForegroundColor White
            Write-Host "------------------------------------------------------------" -ForegroundColor DarkGray

            foreach ($ct in $contentTypes) {
                Write-Host "Content type: $($ct.Name) (ID: $($ct.Id.StringValue))" -ForegroundColor Yellow
                $statuses = @(
                    Format-ComponentStatus -FormName "New form (NewForm)" -CurrentGuid $ct.NewFormClientSideComponentId -ExpectedGuid $parsedComponentGuid
                    Format-ComponentStatus -FormName "Edit form (EditForm)" -CurrentGuid $ct.EditFormClientSideComponentId -ExpectedGuid $parsedComponentGuid
                    Format-ComponentStatus -FormName "Display form (DisplayForm)" -CurrentGuid $ct.DisplayFormClientSideComponentId -ExpectedGuid $parsedComponentGuid
                )

                foreach ($item in $statuses) {
                    Write-Host ("  {0,-33} : " -f $item.Form) -NoNewline
                    Write-Host ("{0,-28}" -f $item.Status) -ForegroundColor $item.StateColor -NoNewline
                    Write-Host " $($item.ComponentId)" -ForegroundColor DarkGray
                }
                Write-Host ""
            }

            Write-Host "------------------------------------------------------------" -ForegroundColor DarkGray
            Write-Host "Expected Form Customizer ComponentId: $parsedComponentGuid`n" -ForegroundColor DarkGray
        }

        "Enable" {
            Write-Host "`nEnabling the Form Customizer ($parsedComponentGuid) on list '$($list.Title)'..." -ForegroundColor Cyan

            foreach ($ct in $contentTypes) {
                Write-Host "  -> Setting the forms of content type '$($ct.Name)'..." -ForegroundColor Gray
                $null = Set-PnPContentType -List $ListTitle -Identity $ct.Id.StringValue `
                    -NewFormClientSideComponentId $parsedComponentGuid.ToString() `
                    -EditFormClientSideComponentId $parsedComponentGuid.ToString() `
                    -DisplayFormClientSideComponentId $parsedComponentGuid.ToString() `
                    -ErrorAction Stop
            }

            # Read back the updated state
            $updatedCts = @(Get-PnPContentType -List $ListTitle -Includes NewFormClientSideComponentId, EditFormClientSideComponentId, DisplayFormClientSideComponentId -ErrorAction SilentlyContinue | Where-Object { -not $_.Id.StringValue.StartsWith("0x0120") })

            Write-Host "`n============================================================" -ForegroundColor Green
            Write-Host " SUCCESS: the SPFx Form Customizer is enabled." -ForegroundColor Green
            Write-Host "============================================================" -ForegroundColor Green
            Write-Host " Site:         $SiteUrl" -ForegroundColor Green
            Write-Host " List:         $($list.Title) (ID: $($list.Id))" -ForegroundColor Green
            Write-Host " ComponentId:  $parsedComponentGuid" -ForegroundColor Green
            foreach ($ct in $updatedCts) {
                Write-Host " Content type '$($ct.Name)':" -ForegroundColor Green
                Write-Host "   NewForm:     $($ct.NewFormClientSideComponentId)" -ForegroundColor Green
                Write-Host "   EditForm:    $($ct.EditFormClientSideComponentId)" -ForegroundColor Green
                Write-Host "   DisplayForm: $($ct.DisplayFormClientSideComponentId)" -ForegroundColor Green
            }
            Write-Host "============================================================`n" -ForegroundColor Green
        }

        "Disable" {
            Write-Host "`nDisabling the Form Customizer on list '$($list.Title)'..." -ForegroundColor Cyan

            foreach ($ct in $contentTypes) {
                Write-Host "  -> Resetting the forms of content type '$($ct.Name)'..." -ForegroundColor Gray
                $null = Set-PnPContentType -List $ListTitle -Identity $ct.Id.StringValue `
                    -NewFormClientSideComponentId "" `
                    -EditFormClientSideComponentId "" `
                    -DisplayFormClientSideComponentId "" `
                    -ErrorAction Stop
            }

            Write-Host "`n============================================================" -ForegroundColor Yellow
            Write-Host " SUCCESS: the Form Customizer is disabled." -ForegroundColor Yellow
            Write-Host "============================================================" -ForegroundColor Yellow
            Write-Host " List:         $($list.Title) (ID: $($list.Id))" -ForegroundColor Yellow
            Write-Host " Forms:        NewForm, EditForm and DisplayForm are back to the native SharePoint forms." -ForegroundColor Yellow
            Write-Host "============================================================`n" -ForegroundColor Yellow
        }
    }
}
catch {
    Write-Host "`n[ERROR] The operation failed: $($_.Exception.Message)" -ForegroundColor Red
    if ($_.ScriptStackTrace) {
        Write-Verbose "Error details: $($_.ScriptStackTrace)"
    }
    exit 1
}
