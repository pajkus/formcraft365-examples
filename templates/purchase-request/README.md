# Purchase request (Community — Free)

![Purchase request FormCraft 365 Template](preview.png)

Purchase with approval: supplier, quantity and price with an automatic total, over-limit warning, Approve and Reject buttons.

> ✅ **Included free in FormCraft 365 Community Edition** — click **Browse Templates** in the visual designer to apply it with 1-click automatic column creation, or import [`form-config.json`](form-config.json) directly.

- **Tier:** Community (Free forever)
- **Category:** finance
- **Tabs:** 2 · **Rules:** 3 · **Columns:** 12
- **Languages:** Built-in EN, CS, DE, SK

## SharePoint List Columns

| Internal Name | Display Name | Type | Required | Choices |
|---|---|---|---|---|
| `Title` | What are we buying | text | Yes | — |
| `Supplier` | Supplier | text | Yes | — |
| `PurchaseCategory` | Category | choice | No | IT equipment, Office supplies, Services, Other |
| `Quantity` | Quantity | number | Yes | — |
| `UnitPrice` | Unit price | number | Yes | — |
| `TotalAmount` | Total | number | No | — |
| `CostCenter` | Cost center | text | No | — |
| `NeededBy` | Needed by | date | No | — |
| `Justification` | Justification | multiline | No | — |
| `Approver` | Approver | user | Yes | — |
| `Status` | Status | choice | Yes | Pending approval, Approved, Rejected, Ordered, Delivered |
| `ApproverComment` | Approver comment | multiline | No | — |

## How to Use

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) and deploy to your SharePoint App Catalog.
2. Create an empty SharePoint list (or open an existing one) and click **Custom Form**.
3. Click **Browse Templates** → select **Purchase request** → confirm 1-click creation of missing columns → **Save**.
