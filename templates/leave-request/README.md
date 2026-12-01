# Leave request (Community — Free)

![Leave request FormCraft 365 Template](preview.png)

Vacation, sick leave, home office: day count, date check, substitute, attachments for sick leave and manager approval.

> ✅ **Included free in FormCraft 365 Community Edition** — click **Browse Templates** in the visual designer to apply it with 1-click automatic column creation, or import [`form-config.json`](form-config.json) directly.

- **Tier:** Community (Free forever)
- **Category:** hr
- **Tabs:** 2 · **Rules:** 3 · **Columns:** 12
- **Languages:** Built-in EN, CS, DE, SK

## SharePoint List Columns

| Internal Name | Display Name | Type | Required | Choices |
|---|---|---|---|---|
| `Employee` | Employee | user | Yes | — |
| `LeaveType` | Leave type | choice | Yes | Vacation, Sick leave, Home office, Unpaid leave, Other |
| `StartDate` | From | date | Yes | — |
| `EndDate` | To | date | Yes | — |
| `LeaveDays` | Days | number | No | — |
| `Title` | Note for colleagues | text | No | — |
| `Substitute` | Substitute | user | No | — |
| `Reason` | Reason / comment | multiline | No | — |
| `Attachments` | Attachments | attachments | No | — |
| `Manager` | Manager | user | Yes | — |
| `Status` | Status | choice | No | Pending approval, Approved, Rejected, Recorded by HR |
| `ManagerComment` | Manager comment | multiline | No | — |

## How to Use

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) and deploy to your SharePoint App Catalog.
2. Create an empty SharePoint list (or open an existing one) and click **Custom Form**.
3. Click **Browse Templates** → select **Leave request** → confirm 1-click creation of missing columns → **Save**.
