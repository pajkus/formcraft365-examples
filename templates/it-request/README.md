# IT request & incident (helpdesk) (Community — Free)

![IT request & incident (helpdesk) FormCraft 365 Template](preview.png)

Helpdesk ticket: request type with dynamic sections for software and access, priority with a critical-incident alert, assignee and resolution.

> ✅ **Included free in FormCraft 365 Community Edition** — click **Browse Templates** in the visual designer to apply it with 1-click automatic column creation, or import [`form-config.json`](form-config.json) directly.

- **Tier:** Community (Free forever)
- **Category:** it
- **Tabs:** 2 · **Rules:** 3 · **Columns:** 14
- **Languages:** Built-in EN, CS, DE, SK

## SharePoint List Columns

| Internal Name | Display Name | Type | Required | Choices |
|---|---|---|---|---|
| `Title` | Subject | text | Yes | — |
| `RequestType` | Request type | choice | Yes | Hardware, Software, Access rights, Incident / outage, Other |
| `Priority` | Priority | choice | No | Low, Normal, High, Critical |
| `Description` | Description | multiline | Yes | — |
| `Device` | Device / asset tag | text | No | — |
| `SoftwareName` | Software name and version | text | No | — |
| `LicenseNeeded` | I need a new license | boolean | No | — |
| `SystemName` | System / application | text | No | — |
| `AccessLevel` | Access level | choice | No | Read, Edit, Administrator |
| `AccessUntil` | Access until | date | No | — |
| `AssignedTo` | Assigned to | user | No | — |
| `Status` | Status | choice | No | New, In progress, Waiting for user, Resolved, Closed |
| `Resolution` | Resolution | multiline | No | — |
| `ResolvedDate` | Resolved on | date | No | — |

## How to Use

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) and deploy to your SharePoint App Catalog.
2. Create an empty SharePoint list (or open an existing one) and click **Custom Form**.
3. Click **Browse Templates** → select **IT request & incident (helpdesk)** → confirm 1-click creation of missing columns → **Save**.
