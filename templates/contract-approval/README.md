# Contract approval (Pro Template)

![Contract approval FormCraft 365 Template](preview.png)

Contract lifecycle: counterparty, value, term with auto-renewal, legal review, signature and history.

> ⭐ **Built into FormCraft 365 Pro** — click **Browse Templates** in the visual designer to apply this template with 1-click automatic column creation. [Request a 30-day Pro trial](https://formcraft365.com/?utm_source=github&utm_medium=templates&utm_campaign=contract-approval#start).

- **Tier:** Pro
- **Category:** legal
- **Tabs:** 3 · **Rules:** 4 · **Columns:** 15
- **Languages:** Built-in EN, CS, DE, SK

## SharePoint List Columns

| Internal Name | Display Name | Type | Required | Choices |
|---|---|---|---|---|
| `Title` | Contract name | text | Yes | — |
| `ContractNumber` | Contract number | text | No | — |
| `Counterparty` | Counterparty | text | Yes | — |
| `ContractType` | Contract type | choice | Yes | Purchase, Sales, Services, NDA, Lease |
| `ContractOwner` | Contract owner | user | No | — |
| `ContractValue` | Contract value | number | No | — |
| `StartDate` | Valid from | date | No | — |
| `EndDate` | Valid until | date | No | — |
| `AutoRenewal` | Auto-renewal | boolean | No | — |
| `NoticePeriodDays` | Notice period (days) | number | No | — |
| `DocumentLink` | Document link | url | No | — |
| `LegalReviewer` | Legal reviewer | user | No | — |
| `Status` | Status | choice | No | Draft, Legal review, Approved, Signed, Returned for changes |
| `LegalComment` | Legal comment | multiline | No | — |
| `SignedDate` | Signed on | date | No | — |

## How to Use

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) and deploy to your SharePoint App Catalog.
2. Create an empty SharePoint list (or open an existing one) and click **Custom Form**.
3. Click **Browse Templates** → select **Contract approval** → confirm 1-click creation of missing columns → **Save**.
