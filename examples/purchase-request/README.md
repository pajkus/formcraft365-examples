# Purchase Request Form (Process Stepper + Repeating Table + Auto-Tasks)

![Purchase Request Form in FormCraft 365](preview.png)

A complete multi-tab Purchase Request form built for SharePoint Online with **[FormCraft 365](https://formcraft365.com/?utm_source=github&utm_medium=example&utm_campaign=purchase_request)**.

## Key Patterns Demonstrated

- **Process Stepper:** Visual status progression (`Draft → Pending approval → Approved → Rejected`).
- **Repeating Table with rollups:** Line items with automatic total & VAT calculation synced to list columns.
- **KPI Tile & High-Value Warning Banner:** Recalculates live as amounts change and highlights requests above threshold.
- **Quick-Update Approve Button:** Approvers can approve directly from Display mode with a confirmation dialog.
- **1:N Related Approval Tasks & Documents:** Displays linked approval tasks and quote documents inside the form.

## How to Run in 5 Minutes

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) from GitHub Releases and upload it to your SharePoint App Catalog.
2. Provision `Purchase requests`, `Approval tasks`, and `Offer documents` with all columns automatically:
   ```powershell
   ..\..\scripts\Deploy-FormCraftExample.ps1 -SiteUrl "https://contoso.sharepoint.com/sites/demo" -Example purchase-request
   ```
3. Open **Purchase requests** → **Custom Form** → **Advanced ▾ → JSON**, import [`form-config.json`](form-config.json), and click **Save**.
