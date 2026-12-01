# Visitor registration (Community — Free)

![Visitor registration FormCraft 365 Template](preview.png)

Announce a visit to reception: host, contact with e-mail check, parking with licence plate, NDA and arrival log.

> ✅ **Included free in FormCraft 365 Community Edition** — click **Browse Templates** in the visual designer to apply it with 1-click automatic column creation, or import [`form-config.json`](form-config.json) directly.

- **Tier:** Community (Free forever)
- **Category:** operations
- **Tabs:** 1 · **Rules:** 2 · **Columns:** 13
- **Languages:** Built-in EN, CS, DE, SK

## SharePoint List Columns

| Internal Name | Display Name | Type | Required | Choices |
|---|---|---|---|---|
| `Title` | Visitor name | text | Yes | — |
| `Company` | Company | text | No | — |
| `VisitorEmail` | E-mail | text | No | — |
| `VisitorPhone` | Phone | text | No | — |
| `VisitDate` | Arrival date and time | date | Yes | — |
| `Host` | Host | user | Yes | — |
| `VisitPurpose` | Purpose | choice | No | Meeting, Interview, Service / maintenance, Delivery, Other |
| `NdaRequired` | NDA signature | boolean | No | — |
| `Parking` | Needs parking | boolean | No | — |
| `CarPlate` | Licence plate | text | No | — |
| `VisitNotes` | Note for reception | multiline | No | — |
| `Status` | Status | choice | No | Planned, Arrived, Left, Cancelled |
| `BadgeNumber` | Badge number | text | No | — |

## How to Use

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) and deploy to your SharePoint App Catalog.
2. Create an empty SharePoint list (or open an existing one) and click **Custom Form**.
3. Click **Browse Templates** → select **Visitor registration** → confirm 1-click creation of missing columns → **Save**.
