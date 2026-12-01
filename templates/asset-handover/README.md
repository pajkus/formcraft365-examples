# Asset handover (Pro Template)

![Asset handover FormCraft 365 Template](preview.png)

Handover and return of a laptop, phone or vehicle: asset tag and serial number, condition with damage description, accessories and employee confirmation.

> ⭐ **Built into FormCraft 365 Pro** — click **Browse Templates** in the visual designer to apply this template with 1-click automatic column creation. [Request a 30-day Pro trial](https://formcraft365.com/?utm_source=github&utm_medium=templates&utm_campaign=asset-handover#start).

- **Tier:** Pro
- **Category:** operations
- **Tabs:** 2 · **Rules:** 4 · **Columns:** 13
- **Languages:** Built-in EN, CS, DE, SK

## SharePoint List Columns

| Internal Name | Display Name | Type | Required | Choices |
|---|---|---|---|---|
| `Title` | Asset name | text | Yes | — |
| `AssetType` | Type | choice | Yes | Laptop, Phone, Monitor, Vehicle, Other |
| `AssetTag` | Asset tag | text | Yes | — |
| `SerialNumber` | Serial number | text | No | — |
| `Accessories` | Accessories | choice | No | Charger, Bag, Docking station, Headset |
| `Employee` | Receiving employee | user | Yes | — |
| `HandoverDate` | Handover date | date | No | — |
| `AssetCondition` | Condition | choice | No | New, Good, Worn, Damaged |
| `DamageDescription` | Damage description | multiline | No | — |
| `EmployeeConfirmed` | Employee confirms receipt | boolean | No | — |
| `Status` | Status | choice | No | Handed over, Returned |
| `ReturnDate` | Return date | date | No | — |
| `ReturnNotes` | Return notes | multiline | No | — |

## How to Use

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) and deploy to your SharePoint App Catalog.
2. Create an empty SharePoint list (or open an existing one) and click **Custom Form**.
3. Click **Browse Templates** → select **Asset handover** → confirm 1-click creation of missing columns → **Save**.
