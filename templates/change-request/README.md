# Change request (Pro Template)

![Change request FormCraft 365 Template](preview.png)

ITIL-style change management: change type with emergency mode, impact and risk, rollback plan, CAB approval and implementation.

> ⭐ **Built into FormCraft 365 Pro** — click **Browse Templates** in the visual designer to apply this template with 1-click automatic column creation. [Request a 30-day Pro trial](https://formcraft365.com/?utm_source=github&utm_medium=templates&utm_campaign=change-request#start).

- **Tier:** Pro
- **Category:** it
- **Tabs:** 3 · **Rules:** 4 · **Columns:** 15
- **Languages:** Built-in EN, CS, DE, SK

## SharePoint List Columns

| Internal Name | Display Name | Type | Required | Choices |
|---|---|---|---|---|
| `Title` | Change title | text | Yes | — |
| `ChangeType` | Change type | choice | Yes | Standard, Normal, Emergency |
| `ChangeCategory` | Area | choice | No | Infrastructure, Application, Network, Security |
| `EmergencyJustification` | Emergency justification | multiline | No | — |
| `ChangeDescription` | What will change | multiline | Yes | — |
| `ChangeReason` | Why | multiline | No | — |
| `Impact` | Impact | choice | No | Low, Medium, High |
| `Risk` | Risk | choice | No | Low, Medium, High |
| `PlannedStart` | Planned start | date | No | — |
| `PlannedEnd` | Planned end | date | No | — |
| `RollbackPlan` | Rollback plan | multiline | No | — |
| `ChangeOwner` | Change owner | user | No | — |
| `Status` | Status | choice | No | Submitted, Assessed, Approved by CAB, Implemented, Closed, Rejected |
| `CabComment` | CAB comment | multiline | No | — |
| `ImplementedDate` | Implemented on | date | No | — |

## How to Use

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) and deploy to your SharePoint App Catalog.
2. Create an empty SharePoint list (or open an existing one) and click **Custom Form**.
3. Click **Browse Templates** → select **Change request** → confirm 1-click creation of missing columns → **Save**.
