# Purchase Request Form (Process Stepper + Repeating Table + Auto-Tasks)

![Purchase Request Form in FormCraft 365](preview.png)

A complete multi-tab Purchase Request form built for SharePoint Online with **[FormCraft 365](https://formcraft365.com/?utm_source=github&utm_medium=example&utm_campaign=purchase_request)**.

## Key Patterns Demonstrated

- **Process Stepper:** Visual status progression (`Draft → Pending approval → Approved → Rejected`).
- **Repeating Table with rollups:** Line items with automatic total & VAT calculation synced to list columns.
- **KPI Tile & High-Value Warning Banner:** Recalculates live as amounts change and highlights requests above threshold.
- **Quick-Update Approve Button:** Approvers can approve directly from Display mode with a confirmation dialog.
- **1:N Related Approval Tasks & Documents:** Displays linked approval tasks and quote documents inside the form.

## How to Use

1. Install FormCraft 365 ([instant free Community `.sppkg`](https://formcraft365.com/#start?utm_source=github&utm_medium=example&utm_campaign=purchase_request)).
2. Open your Purchase Requests list → **Custom Form** → **Advanced ▾ → JSON**.
3. Import [`form-config.json`](form-config.json) and adjust any column names to match your list.
