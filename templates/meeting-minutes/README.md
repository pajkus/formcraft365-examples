# Meeting minutes & action items (Community — Free)

![Meeting minutes & action items FormCraft 365 Template](preview.png)

Meeting record: attendees, agenda, decisions and an action-item table with owner, due date and status.

> ✅ **Included free in FormCraft 365 Community Edition** — click **Browse Templates** in the visual designer to apply it with 1-click automatic column creation, or import [`form-config.json`](form-config.json) directly.

- **Tier:** Community (Free forever)
- **Category:** operations
- **Tabs:** 2 · **Rules:** 1 · **Columns:** 10
- **Languages:** Built-in EN, CS, DE, SK

## SharePoint List Columns

| Internal Name | Display Name | Type | Required | Choices |
|---|---|---|---|---|
| `Title` | Meeting subject | text | Yes | — |
| `MeetingDate` | Date and time | date | No | — |
| `MeetingLocation` | Location / Teams | text | No | — |
| `Organizer` | Organizer | user | No | — |
| `Attendees` | Attendees | user | No | — |
| `Agenda` | Agenda | multiline | No | — |
| `Decisions` | Decisions and conclusions | multiline | No | — |
| `ActionItems` | Action items | repeatingTable | No | — |
| `NextMeeting` | Next meeting | date | No | — |
| `MinutesApproved` | Minutes approved | boolean | No | — |

## How to Use

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) and deploy to your SharePoint App Catalog.
2. Create an empty SharePoint list (or open an existing one) and click **Custom Form**.
3. Click **Browse Templates** → select **Meeting minutes & action items** → confirm 1-click creation of missing columns → **Save**.
