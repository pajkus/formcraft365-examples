# Invoice Approval Form (SharePoint 2013 jQuery → Modern SPFx)

![Invoice Approval Form with Inline PDF Preview](preview.png)

A real-world multi-step invoice approval form rebuilt from a legacy SharePoint 2013 + jQuery form into a single **[FormCraft 365](https://formcraft365.com/?utm_source=github&utm_medium=example&utm_campaign=invoice_approval)** JSON configuration — with **0 lines of custom JavaScript** and **0 Power Automate flows**.

## Key Patterns Demonstrated

- **Side-by-side inline PDF preview:** Approvers review the invoice PDF right next to the posting and approval fields without downloading files.
- **Role-based Approve / Reject buttons:** Approval buttons appear only for the assigned approver at the active stage.
- **Manager routing via SharePoint User Profile:** Automatically resolves the 1st approver's manager into a Form Variable (`{var:approver1Manager}`) if a 2nd approver is not explicitly set.
- **On-save Task list automation (no Power Automate):** Automatically creates and updates approval tasks in a native SharePoint Tasks list (`InvoiceTasks`) on save.
- **Conditional validation (`blockSave`):** Enforces Cost Type & Source fields before the 1st approver can approve.

## Expected SharePoint List Columns

| Internal Name | Type | Notes |
|---|---|---|
| `Title` | Single line of text | Supplier / Vendor name |
| `InvoiceNumber` | Single line of text | Invoice number |
| `DueDate` | Date | Payment due date |
| `AmountExclVat` | Number | Net amount |
| `Currency` | Choice | `EUR`, `USD`, `CZK` |
| `InvoiceStatus` | Choice | `Draft`, `1. Pending approval`, `2. Pending approval`, `Approved`, `Rejected` |
| `CostCenter` | Choice / Text | Cost center |
| `CostType` | Choice | Required for 1st approver |
| `Source` | Choice | Required for 1st approver |
| `Approver1` | Person | 1st approver |
| `Approver2` | Person | 2nd approver (auto-filled from manager if empty) |
| `Approver1Decision` | Choice | `Pending`, `Approved`, `Rejected` |
| `RejectionReason` | Multi-line text | Required when rejected |

## How to Run in 5 Minutes

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) from GitHub Releases and upload it to your SharePoint App Catalog.
2. Provision `Invoices`, `InvoiceDocuments`, and `InvoiceTasks` with all columns automatically:
   ```powershell
   ..\..\scripts\Deploy-FormCraftExample.ps1 -SiteUrl "https://contoso.sharepoint.com/sites/demo" -Example invoice-approval
   ```
3. Open **Invoices** → **Custom Form** → **Advanced ▾ → JSON**, paste [`form-config.json`](form-config.json), and click **Save**.
