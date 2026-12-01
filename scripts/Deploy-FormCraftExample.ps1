<#
.SYNOPSIS
  Creates the SharePoint lists, libraries, and columns required for any FormCraft 365 example
  in this repository in a single command (5-minute working demo).

.DESCRIPTION
  Uses PnP.PowerShell to provision the target SharePoint list(s) and columns for:
    - invoice-approval  (Invoices + InvoiceDocuments library + InvoiceTasks task list)
    - purchase-request  (Purchase requests + Approval tasks + Offer documents library)
    - it-helpdesk       (IT Tickets)

  Safe to re-run: skips lists and columns that already exist.

.EXAMPLE
  .\Deploy-FormCraftExample.ps1 -SiteUrl "https://contoso.sharepoint.com/sites/demo" -Example invoice-approval

.EXAMPLE
  .\Deploy-FormCraftExample.ps1 -SiteUrl "https://contoso.sharepoint.com/sites/demo" -Example it-helpdesk -ClientId "<app-guid>"

.NOTES
  Requires: PnP.PowerShell (Install-Module PnP.PowerShell -Scope CurrentUser)
  After running this script, open the created list -> Custom Form -> Advanced -> JSON
  and paste examples/<example>/form-config.json.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory = $true)]
  [string]$SiteUrl,

  [Parameter(Mandatory = $true)]
  [ValidateSet("invoice-approval", "purchase-request", "it-helpdesk")]
  [string]$Example,

  [string]$ClientId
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

function Ensure-List {
  param([string]$Title, [string]$Template = "GenericList")
  $existing = Get-PnPList -Identity $Title -ErrorAction SilentlyContinue
  if ($existing) {
    Write-Host "  [exists] $Title" -ForegroundColor DarkGray
    return $existing
  }
  Write-Host "  [create] $Title ($Template)" -ForegroundColor Green
  return New-PnPList -Title $Title -Template $Template
}

function Ensure-Field {
  param(
    [string]$ListTitle,
    [string]$InternalName,
    [string]$DisplayName,
    [string]$Type,
    [string[]]$Choices = @(),
    [string]$LookupListTitle = "",
    [string]$LookupField = "Title"
  )
  $existing = Get-PnPField -List $ListTitle -Identity $InternalName -ErrorAction SilentlyContinue
  if ($existing) {
    Write-Host "    [exists] $InternalName" -ForegroundColor DarkGray
    return
  }
  if ($LookupListTitle) {
    $lookupList = Get-PnPList -Identity $LookupListTitle
    $xml = "<Field Type='Lookup' DisplayName='$DisplayName' Name='$InternalName' StaticName='$InternalName' List='{$($lookupList.Id)}' ShowField='$LookupField' />"
    Add-PnPFieldFromXml -List $ListTitle -FieldXml $xml | Out-Null
    Write-Host "    [create] $InternalName (Lookup -> $LookupListTitle)" -ForegroundColor Green
    return
  }
  if ($Type -eq "Choice" -and $Choices.Count -gt 0) {
    Add-PnPField -List $ListTitle -DisplayName $DisplayName -InternalName $InternalName -Type Choice -Choices $Choices -AddToDefaultView | Out-Null
  } else {
    Add-PnPField -List $ListTitle -DisplayName $DisplayName -InternalName $InternalName -Type $Type -AddToDefaultView | Out-Null
  }
  Write-Host "    [create] $InternalName ($Type)" -ForegroundColor Green
}

switch ($Example) {
  "invoice-approval" {
    Write-Host "`nProvisioning Invoice Approval example..." -ForegroundColor Cyan
    Ensure-List -Title "Invoices" -Template GenericList | Out-Null
    Ensure-Field -ListTitle "Invoices" -InternalName "InvoiceNumber" -DisplayName "Invoice No." -Type Text
    Ensure-Field -ListTitle "Invoices" -InternalName "DueDate" -DisplayName "Due Date" -Type DateTime
    Ensure-Field -ListTitle "Invoices" -InternalName "AmountExclVat" -DisplayName "Amount excl. VAT" -Type Number
    Ensure-Field -ListTitle "Invoices" -InternalName "Currency" -DisplayName "Currency" -Type Choice -Choices @("EUR","USD","CZK")
    Ensure-Field -ListTitle "Invoices" -InternalName "InvoiceStatus" -DisplayName "Invoice Status" -Type Choice -Choices @("Draft","1. Pending approval","2. Pending approval","Approved","Rejected")
    Ensure-Field -ListTitle "Invoices" -InternalName "CostCenter" -DisplayName "Cost Center" -Type Choice -Choices @("Procurement","Operations","IT","Finance")
    Ensure-Field -ListTitle "Invoices" -InternalName "CostType" -DisplayName "Cost Type" -Type Choice -Choices @("Procurement","Services","Equipment","Software")
    Ensure-Field -ListTitle "Invoices" -InternalName "Source" -DisplayName "Source" -Type Choice -Choices @("Production materials","Overhead","Rebill","Project")
    Ensure-Field -ListTitle "Invoices" -InternalName "Approver1" -DisplayName "1st Approver" -Type User
    Ensure-Field -ListTitle "Invoices" -InternalName "Approver2" -DisplayName "2nd Approver" -Type User
    Ensure-Field -ListTitle "Invoices" -InternalName "Approver1Decision" -DisplayName "1st Approver Decision" -Type Choice -Choices @("Pending","Approved","Rejected")
    Ensure-Field -ListTitle "Invoices" -InternalName "RejectionReason" -DisplayName "Rejection Reason" -Type Note

    Ensure-List -Title "InvoiceDocuments" -Template DocumentLibrary | Out-Null
    Ensure-Field -ListTitle "InvoiceDocuments" -InternalName "InvoiceId" -DisplayName "Invoice" -LookupListTitle "Invoices" -LookupField "Title"

    Ensure-List -Title "InvoiceTasks" -Template TasksWithTimelineAndHierarchy | Out-Null
    Ensure-Field -ListTitle "InvoiceTasks" -InternalName "InvoiceId" -DisplayName "Invoice" -LookupListTitle "Invoices" -LookupField "Title"
  }

  "purchase-request" {
    Write-Host "`nProvisioning Purchase Request example..." -ForegroundColor Cyan
    Ensure-List -Title "Purchase requests" -Template GenericList | Out-Null
    Ensure-Field -ListTitle "Purchase requests" -InternalName "RequestNumber" -DisplayName "Request Number" -Type Text
    Ensure-Field -ListTitle "Purchase requests" -InternalName "Status" -DisplayName "Status" -Type Choice -Choices @("Draft","Pending approval","Approved","Rejected")
    Ensure-Field -ListTitle "Purchase requests" -InternalName "Department" -DisplayName "Department" -Type Choice -Choices @("IT","Operations","Finance","HR","Sales")
    Ensure-Field -ListTitle "Purchase requests" -InternalName "Supplier" -DisplayName "Supplier" -Type Text
    Ensure-Field -ListTitle "Purchase requests" -InternalName "EstimatedPrice" -DisplayName "Estimated Price" -Type Number
    Ensure-Field -ListTitle "Purchase requests" -InternalName "PriceWithVat" -DisplayName "Price with VAT" -Type Number
    Ensure-Field -ListTitle "Purchase requests" -InternalName "Approver" -DisplayName "Approver" -Type User
    Ensure-Field -ListTitle "Purchase requests" -InternalName "RequestedItems" -DisplayName "Requested Items" -Type Note
    Ensure-Field -ListTitle "Purchase requests" -InternalName "Notes" -DisplayName "Notes" -Type Note

    Ensure-List -Title "Approval tasks" -Template TasksWithTimelineAndHierarchy | Out-Null
    Ensure-Field -ListTitle "Approval tasks" -InternalName "RequestId" -DisplayName "Purchase Request" -LookupListTitle "Purchase requests" -LookupField "Title"

    Ensure-List -Title "Offer documents" -Template DocumentLibrary | Out-Null
    Ensure-Field -ListTitle "Offer documents" -InternalName "RequestId" -DisplayName "Purchase Request" -LookupListTitle "Purchase requests" -LookupField "Title"
  }

  "it-helpdesk" {
    Write-Host "`nProvisioning IT Helpdesk example..." -ForegroundColor Cyan
    Ensure-List -Title "IT Tickets" -Template GenericList | Out-Null
    Ensure-Field -ListTitle "IT Tickets" -InternalName "Status" -DisplayName "Status" -Type Choice -Choices @("New","In Progress","Waiting for User","Resolved")
    Ensure-Field -ListTitle "IT Tickets" -InternalName "Category" -DisplayName "Category" -Type Choice -Choices @("Hardware","Software","Access & Permissions","Network","Other")
    Ensure-Field -ListTitle "IT Tickets" -InternalName "Priority" -DisplayName "Priority" -Type Choice -Choices @("Low","Normal","High","Critical")
    Ensure-Field -ListTitle "IT Tickets" -InternalName "AffectedUsers" -DisplayName "Affected Users" -Type Number
    Ensure-Field -ListTitle "IT Tickets" -InternalName "Description" -DisplayName "Description" -Type Note
    Ensure-Field -ListTitle "IT Tickets" -InternalName "AssignedTo" -DisplayName "Assigned To" -Type User
    Ensure-Field -ListTitle "IT Tickets" -InternalName "DueDate" -DisplayName "Due Date" -Type DateTime
    Ensure-Field -ListTitle "IT Tickets" -InternalName "ResolutionNotes" -DisplayName "Resolution Notes" -Type Note
  }
}

Write-Host "`nDone! Next steps:" -ForegroundColor Green
Write-Host "  1. Upload formcraft365.sppkg (from GitHub Releases) to your SharePoint App Catalog."
Write-Host "  2. Open the created list -> click Custom Form -> Advanced -> JSON."
Write-Host "  3. Paste examples/$Example/form-config.json and click Save."
