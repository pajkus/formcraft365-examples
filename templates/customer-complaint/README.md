# Customer complaint (Pro Template)

![Customer complaint FormCraft 365 Template](preview.png)

Complaint handling: customer and product, severity with alert, root-cause investigation, corrective action with deadline and closure.

> ⭐ **Built into FormCraft 365 Pro** — click **Browse Templates** in the visual designer to apply this template with 1-click automatic column creation. [Request a 30-day Pro trial](https://formcraft365.com/?utm_source=github&utm_medium=templates&utm_campaign=customer-complaint#start).

- **Tier:** Pro
- **Category:** quality
- **Tabs:** 3 · **Rules:** 3 · **Columns:** 16
- **Languages:** Built-in EN, CS, DE, SK

## SharePoint List Columns

| Internal Name | Display Name | Type | Required | Choices |
|---|---|---|---|---|
| `Title` | Complaint subject | text | Yes | — |
| `Customer` | Customer | text | Yes | — |
| `CustomerEmail` | Customer e-mail | text | No | — |
| `Product` | Product / batch | text | No | — |
| `OrderNumber` | Order number | text | No | — |
| `ComplaintDate` | Received on | date | No | — |
| `Severity` | Severity | choice | Yes | Minor, Major, Critical |
| `ComplaintDescription` | Defect description | multiline | Yes | — |
| `Attachments` | Photos and documents | attachments | No | — |
| `QualityOwner` | Owner | user | No | — |
| `RootCause` | Root cause | multiline | No | — |
| `CorrectiveAction` | Corrective action | multiline | No | — |
| `ActionDue` | Action due | date | No | — |
| `Status` | Status | choice | No | Received, Investigation, Corrective action, Closed |
| `Resolution` | Outcome | choice | No | Accepted – replacement, Accepted – discount, Rejected |
| `CustomerNotified` | Customer notified | boolean | No | — |

## How to Use

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) and deploy to your SharePoint App Catalog.
2. Create an empty SharePoint list (or open an existing one) and click **Custom Form**.
3. Click **Browse Templates** → select **Customer complaint** → confirm 1-click creation of missing columns → **Save**.
