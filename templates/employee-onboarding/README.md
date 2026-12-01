# Employee onboarding (Pro Template)

![Employee onboarding FormCraft 365 Template](preview.png)

Four steps from personal data through position and IT equipment to the HR checklist; conditional sections for phone and remote work.

> ⭐ **Built into FormCraft 365 Pro** — click **Browse Templates** in the visual designer to apply this template with 1-click automatic column creation. [Request a 30-day Pro trial](https://formcraft365.com/?utm_source=github&utm_medium=templates&utm_campaign=employee-onboarding#start).

- **Tier:** Pro
- **Category:** hr
- **Tabs:** 4 · **Rules:** 3 · **Columns:** 20
- **Languages:** Built-in EN, CS, DE, SK

## SharePoint List Columns

| Internal Name | Display Name | Type | Required | Choices |
|---|---|---|---|---|
| `Title` | Full name | text | Yes | — |
| `PersonalEmail` | Personal e-mail | text | No | — |
| `MobilePhone` | Mobile | text | No | — |
| `StartDate` | Start date | date | Yes | — |
| `JobTitle` | Job title | text | Yes | — |
| `Department` | Department | choice | Yes | Sales, Marketing, Finance, IT, Operations, HR |
| `Manager` | Manager | user | Yes | — |
| `Buddy` | Buddy | user | No | — |
| `ContractType` | Contract type | choice | No | Full-time, Part-time, Contractor |
| `WorkMode` | Work mode | choice | No | Office, Hybrid / remote |
| `Laptop` | Laptop | choice | Yes | Standard, Developer, Not needed |
| `NeedsPhone` | Company phone | boolean | No | — |
| `SystemAccess` | System access | choice | No | E-mail and Teams, ERP, CRM, VPN |
| `ItNotes` | Note for IT | multiline | No | — |
| `ShippingAddress` | Shipping address | multiline | No | — |
| `Status` | Status | choice | No | Preparation, IT ready, First day, Completed |
| `ContractSigned` | Contract signed | boolean | No | — |
| `WelcomePack` | Welcome pack ready | boolean | No | — |
| `SafetyTraining` | Safety training | boolean | No | — |
| `OnboardingNotes` | HR notes | multiline | No | — |

## How to Use

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) and deploy to your SharePoint App Catalog.
2. Create an empty SharePoint list (or open an existing one) and click **Custom Form**.
3. Click **Browse Templates** → select **Employee onboarding** → confirm 1-click creation of missing columns → **Save**.
