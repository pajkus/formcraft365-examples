# Document approval (Pro Template)

![Document approval FormCraft 365 Template](preview.png)

Review and approval of a policy or procedure: version, document link, reviewers, approver, Approve and Return buttons.

> ⭐ **Built into FormCraft 365 Pro** — click **Browse Templates** in the visual designer to apply this template with 1-click automatic column creation. [Request a 30-day Pro trial](https://formcraft365.com/?utm_source=github&utm_medium=templates&utm_campaign=document-approval#start).

- **Tier:** Pro
- **Category:** legal
- **Tabs:** 2 · **Rules:** 4 · **Columns:** 12
- **Languages:** Built-in EN, CS, DE, SK

## SharePoint List Columns

| Internal Name | Display Name | Type | Required | Choices |
|---|---|---|---|---|
| `Title` | Document title | text | Yes | — |
| `DocumentType` | Type | choice | Yes | Policy, Procedure, Guideline, Form |
| `DocumentVersion` | Version | text | No | — |
| `DocumentLink` | Document link | url | Yes | — |
| `DocumentAuthor` | Author | user | No | — |
| `EffectiveDate` | Effective from | date | No | — |
| `ChangeSummary` | Summary of changes | multiline | No | — |
| `Reviewers` | Reviewers | user | No | — |
| `Approver` | Approver | user | Yes | — |
| `Status` | Status | choice | No | Draft, In review, Approved, Published, Returned for changes |
| `ReviewComment` | Review comments | multiline | No | — |
| `ApprovedDate` | Approved on | date | No | — |

## How to Use

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) and deploy to your SharePoint App Catalog.
2. Create an empty SharePoint list (or open an existing one) and click **Custom Form**.
3. Click **Browse Templates** → select **Document approval** → confirm 1-click creation of missing columns → **Save**.
