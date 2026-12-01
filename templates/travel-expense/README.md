# Travel & expense report (Pro Template)

![Travel & expense report FormCraft 365 Template](preview.png)

Business trip and expenses: transport with plate for car trips, expense table with total, KPI tile with the amount and approval.

> ⭐ **Built into FormCraft 365 Pro** — click **Browse Templates** in the visual designer to apply this template with 1-click automatic column creation. [Request a 30-day Pro trial](https://formcraft365.com/?utm_source=github&utm_medium=templates&utm_campaign=travel-expense#start).

- **Tier:** Pro
- **Category:** finance
- **Tabs:** 3 · **Rules:** 2 · **Columns:** 13
- **Languages:** Built-in EN, CS, DE, SK

## SharePoint List Columns

| Internal Name | Display Name | Type | Required | Choices |
|---|---|---|---|---|
| `Title` | Trip purpose | text | Yes | — |
| `Traveller` | Traveller | user | Yes | — |
| `Destination` | Destination | text | Yes | — |
| `DepartureDate` | Departure | date | Yes | — |
| `ReturnDate` | Return | date | Yes | — |
| `Transport` | Transport | choice | No | Company / private car, Train, Plane, Bus |
| `CarPlate` | Licence plate | text | No | — |
| `Advance` | Advance | number | No | — |
| `Expenses` | Expenses | repeatingTable | No | — |
| `TotalExpenses` | Total expenses | number | No | — |
| `Approver` | Approver | user | Yes | — |
| `Status` | Status | choice | No | Submitted, Approved, Paid, Rejected |
| `ApproverComment` | Comment | multiline | No | — |

## How to Use

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) and deploy to your SharePoint App Catalog.
2. Create an empty SharePoint list (or open an existing one) and click **Custom Form**.
3. Click **Browse Templates** → select **Travel & expense report** → confirm 1-click creation of missing columns → **Save**.
