# FormCraft 365 — SharePoint Form Examples & Migration Scripts

Real-world **SharePoint Online** form configurations (JSON), 1-command demo provisioning scripts, InfoPath / SharePoint 2013 migration guides, and the **FormCraft 365** SPFx package — running **100% inside your Microsoft 365 tenant** with zero Power Apps licenses and zero external cloud backend.

[![Watch the 2-Minute Real 2012 InfoPath .xsn → SharePoint Modern Migration](https://img.youtube.com/vi/XCOIEV3M6jU/maxresdefault.jpg)](https://youtu.be/XCOIEV3M6jU)

> 📦 **Direct `.sppkg` download (no form, SHA-256 verified):** **[GitHub Releases → `v1.127.3`](https://github.com/pajkus/formcraft365-examples/releases/latest)** *(Community Edition runs free forever on up to 2 lists per site — no license key required)*  
> 🚀 **Need unlimited lists, Step Wizard, Cascading Lookups & AI Assistant?** **[Request a 30-day Pro Trial](https://formcraft365.com/?utm_source=github&utm_medium=repo&utm_campaign=examples#start)** · 📖 **[Documentation](https://docs.formcraft365.com/en/?utm_source=github&utm_medium=repo&utm_campaign=examples)** · 🎬 **[Product Overview (2 min)](https://youtu.be/z0jloNleq4I)** · 🤖 **[AI Assistant Demo (2 min)](https://youtu.be/kVW_EVpYq3k)**

---

## 5-Minute Working Demo (1 Command)

1. **Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest)** from GitHub Releases and upload it to your SharePoint **App Catalog** ([3-minute install guide](https://docs.formcraft365.com/en/admin/installation.html?utm_source=github&utm_medium=repo&utm_campaign=examples)).
2. **Create the SharePoint list(s) and all columns automatically** with one PnP PowerShell command:
   ```powershell
   .\scripts\Deploy-FormCraftExample.ps1 -SiteUrl "https://contoso.sharepoint.com/sites/demo" -Example invoice-approval
   ```
   *(Supports `invoice-approval`, `purchase-request`, or `it-helpdesk` — safe to re-run, skips existing lists/columns.)*
3. **Import the JSON config in the Visual Designer:**
   - Open the newly created SharePoint list and click **Custom Form** (or **Form Settings ⚙**).
   - Click **Advanced ▾ → JSON**, paste `examples/<example>/form-config.json`, and click **Apply**.
   - Test live over a real list item in **Try** mode, then click **Save**.

![FormCraft 365 Visual Designer](examples/it-helpdesk/preview.png)

---

## What's Inside

### 1. Ready-to-Run Form Examples (`examples/`)

| Example | Highlights | Files |
|---|---|---|
| **[⭐ InfoPath `.xsn` → FormCraft 365 (KAIZEN Migration)](examples/infopath-kaizen-migration/)** | **Real 2012 InfoPath Before/After:** 90-field / 142 `xsl:if` single-page `.xsn` modernized into **5 role-based tabs**, Teal brand theme, Chevron Stepper, 3 KPI tiles, dynamic Repeating Table (replacing 6 static rows), and `A+B+C` scoring | [README (Before/After)](examples/infopath-kaizen-migration/README.md) · [form-config.json](examples/infopath-kaizen-migration/form-config.json) |
| **[⭐ Project & Budget Hub (Full Showcase)](examples/project-portfolio/)** | **Full widget palette:** custom blue brand theme, Chevron Stepper, 3 live KPI tiles, **formatted 1:N Tasks** (badges, progress bars, past-due alerts), **inline PDF preview**, Repeating Table with `SUM`, and quick-update buttons | [README (3 screens)](examples/project-portfolio/README.md) · [form-config.json](examples/project-portfolio/form-config.json) |
| **[Invoice Approval (SP 2013 → Modern SPFx)](examples/invoice-approval/)** | Multi-step approval, **inline PDF invoice preview** next to fields, User Profile manager routing, role-based Approve/Reject buttons, on-save Task creation (0 Power Automate flows, 0 lines of JS) | [README](examples/invoice-approval/README.md) · [form-config.json](examples/invoice-approval/form-config.json) |
| **[Purchase Request](examples/purchase-request/)** | Process Stepper, **Repeating Table** with VAT & total rollups, KPI tile, 1:N Related Tasks & Documents, quick-approve button in Display mode | [README](examples/purchase-request/README.md) · [form-config.json](examples/purchase-request/form-config.json) |
| **[IT Helpdesk Ticket](examples/it-helpdesk/)** | Tabbed layout, priority-driven visibility & required rules, SLA warning banner, internal IT-only resolution section, quick-resolve action | [README](examples/it-helpdesk/README.md) · [form-config.json](examples/it-helpdesk/form-config.json) |

### 2. Built-in 12-Template Gallery (`templates/`)

Browse live SharePoint Online screenshots, column schemas, and ready-to-import configs for all **12 built-in templates** (5 Free Community + 7 Pro, available in EN / CS / DE / SK with 1-click automatic column creation inside the designer):

👉 **[Open the full 12-Template Visual Gallery (`templates/README.md`)](templates/README.md)**

- **Community (Free):** [Purchase Request](templates/purchase-request/README.md) · [Leave Request](templates/leave-request/README.md) · [IT Helpdesk](templates/it-request/README.md) · [Visitor Registration](templates/visitor-registration/README.md) · [Meeting Minutes (Repeating Table)](templates/meeting-minutes/README.md)
- **Pro Showcase:** [Employee Onboarding (Step Wizard)](templates/employee-onboarding/README.md) · [Travel & Expense (Repeating Table)](templates/travel-expense/README.md) · [Contract Approval](templates/contract-approval/README.md) · [Document Approval](templates/document-approval/README.md) · [Change Request](templates/change-request/README.md) · [Customer Complaint](templates/customer-complaint/README.md) · [Asset Handover](templates/asset-handover/README.md)

### 3. PowerShell Provisioning, Migration & Admin Scripts (`scripts/`)

| Script | Purpose |
|---|---|
| **[`Deploy-FormCraftExample.ps1`](scripts/Deploy-FormCraftExample.ps1)** | **1-command demo setup:** automatically provisions all SharePoint lists, libraries, lookups, and columns needed for `invoice-approval`, `purchase-request`, or `it-helpdesk`. |
| **[`Convert-InfoPathXsnForAI.ps1`](scripts/Convert-InfoPathXsnForAI.ps1)** | **Zero-InfoPath `.xsn` extractor:** unpacks any InfoPath `.xsn` CAB archive locally (no InfoPath Designer required), extracts `myschema.xsd` fields, view labels, and `xsl:if` logic — stripping internal URLs and item data — into a clean Markdown blueprint for the FormCraft 365 AI Assistant. |
| **[`Export-SP2013FormForAI.ps1`](scripts/Export-SP2013FormForAI.ps1)** | Exports a legacy SharePoint list's **column schema, choices, and attached JSLink / custom scripts** (zero list item data!) into a clean Markdown prompt bundle for the FormCraft 365 AI Assistant. |
| **[`Get-FormCraftInventory.ps1`](scripts/Get-FormCraftInventory.ps1)** | Optional tenant-wide SharePoint governance script that scans sites/lists and exports an inventory (CSV/JSON) of deployed FormCraft 365 forms and Storage Lock status. `sample-config.json` next to it is used by `-SelfTest`. |
| **[`Manage-FormCustomizer.ps1`](scripts/Manage-FormCustomizer.ps1)** | Enables, disables or checks the FormCraft 365 forms on a list (`-Action Enable|Disable|Status`) across all its content types. Needs PnP.PowerShell and your own Entra ID app registration (`-ClientId`). |

### 4. AI Agent Skill for Claude Code, Cursor & Antigravity (`skills/`)

- **[`skills/formcraft365-form-designer/`](skills/formcraft365-form-designer/README.md)** — Official open-source **AI Agent Skill** (auto-synced with FormCraft 365 **v1.128.0** schema on every release). Drop it into Claude Code, Cursor, Antigravity, or Codex so your AI agent generates valid `FormConfig` JSON from SharePoint column metadata or `Convert-InfoPathXsnForAI.ps1` exports on the first try.

### 5. Migration Guides (`docs/`)

- **[InfoPath & SharePoint 2013 → FormCraft 365 Feature Mapping](docs/infopath-to-formcraft-mapping.md)** — 1:1 mapping of InfoPath views, Repeating Tables, formatting/validation rules, secondary data connections, User Profile lookups, and print views. Also see [formcraft365.com/infopath-alternative](https://formcraft365.com/infopath-alternative?utm_source=github&utm_medium=repo&utm_campaign=examples).

---

## Questions or Migration Case?

- 💬 Have a question, InfoPath migration scenario, or feature idea? Open a thread in **[GitHub Discussions](https://github.com/pajkus/formcraft365-examples/discussions)** or file an **[Issue](https://github.com/pajkus/formcraft365-examples/issues)**.
- ✉️ Prefer email or a 15-minute walkthrough? Reach out at `hello@formcraft365.com` or visit **[formcraft365.com](https://formcraft365.com/?utm_source=github&utm_medium=repo&utm_campaign=examples)**.

## Architecture & Licensing

- **100% client-side SPFx:** Served from your SharePoint App Catalog; form configs live in `SiteAssets/FormCustomizer/<listId>/` with automatic **Storage Lock**.
- **Community Edition:** Free forever (up to 2 lists per site, 2 tabs, 3 rules, 5 templates) — download directly from [Releases](https://github.com/pajkus/formcraft365-examples/releases/latest).
- **Pro Edition:** **Site License ($390 / year)** for 1 site, or **Tenant / Enterprise licensing (on request)** for unlimited sites &amp; users (offline licensing — forms never stop working).

## License

All example JSON configurations, documentation, and PowerShell helper scripts in this repository are licensed under the [MIT License](LICENSE).
