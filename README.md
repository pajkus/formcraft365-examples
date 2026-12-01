# FormCraft 365 — SharePoint Form Examples & Migration Scripts

Real-world **SharePoint Online** form configurations (JSON), InfoPath / SharePoint 2013 migration guides, and PowerShell helper scripts for **[FormCraft 365](https://formcraft365.com/?utm_source=github&utm_medium=repo&utm_campaign=examples)** — a visual SPFx Form Customizer that runs **100% inside your Microsoft 365 tenant** with zero Power Apps licenses and zero external cloud backend.

[![Watch the 2-minute FormCraft 365 Walkthrough](https://img.youtube.com/vi/z0jloNleq4I/maxresdefault.jpg)](https://youtu.be/z0jloNleq4I)

> **Free Community Edition (instant `.sppkg` download):** Try FormCraft 365 free forever on up to 2 lists per site — no license key required:  
> 👉 **[Download FormCraft 365 Community (.sppkg)](https://formcraft365.com/#start?utm_source=github&utm_medium=repo&utm_campaign=examples)** · 📖 **[Documentation](https://docs.formcraft365.com/en/?utm_source=github&utm_medium=repo&utm_campaign=examples)** · 🎬 **[AI Assistant Demo (2 min)](https://youtu.be/kVW_EVpYq3k)**

---

## What's Inside

### 1. Ready-to-Import Form Examples (`examples/`)

| Example | Highlights | Files |
|---|---|---|
| **[Invoice Approval (SP 2013 → Modern SPFx)](examples/invoice-approval/)** | Multi-step approval, **inline PDF invoice preview** next to fields, User Profile manager routing, role-based Approve/Reject buttons, on-save Task creation (0 Power Automate flows, 0 lines of JS) | [README](examples/invoice-approval/README.md) · [form-config.json](examples/invoice-approval/form-config.json) |
| **[Purchase Request](examples/purchase-request/)** | Process Stepper, **Repeating Table** with VAT & total rollups, KPI tile, 1:N Related Tasks & Documents, quick-approve button in Display mode | [README](examples/purchase-request/README.md) · [form-config.json](examples/purchase-request/form-config.json) |
| **[IT Helpdesk Ticket](examples/it-helpdesk/)** | Tabbed layout, priority-driven visibility & required rules, SLA warning banner, internal IT-only resolution section, quick-resolve action | [README](examples/it-helpdesk/README.md) · [form-config.json](examples/it-helpdesk/form-config.json) |

### 2. PowerShell Migration & Admin Scripts (`scripts/`)

| Script | Purpose |
|---|---|
| **[`Export-SP2013FormForAI.ps1`](scripts/Export-SP2013FormForAI.ps1)** | Exports a legacy SharePoint list's **column schema, choices, views, and attached JSLink / custom scripts** (zero list item data!) into a clean Markdown prompt bundle you can feed into the FormCraft 365 AI Assistant. |
| **[`Get-FormCraftInventory.ps1`](scripts/Get-FormCraftInventory.ps1)** | Tenant-wide SharePoint admin governance script that scans sites/lists and exports an inventory (CSV/JSON) of all lists using FormCraft 365, their config version, rules/scripts count, and Storage Lock status. |

### 3. Migration Guides (`docs/`)

- **[InfoPath & SharePoint 2013 → FormCraft 365 Feature Mapping](docs/infopath-to-formcraft-mapping.md)** — 1:1 mapping of InfoPath views, Repeating Tables, formatting/validation rules, secondary data connections, User Profile lookups, and print views. Also see [formcraft365.com/infopath-alternative](https://formcraft365.com/infopath-alternative?utm_source=github&utm_medium=repo&utm_campaign=examples).

---

## How to Import an Example in 60 Seconds

1. Install `formcraft365.sppkg` into your SharePoint App Catalog ([3-minute installation guide](https://docs.formcraft365.com/en/admin/installation.html)).
2. Open your target SharePoint list and click **Custom Form** (or **Form Settings ⚙**).
3. Open **Advanced ▾ → JSON**, paste any `form-config.json` from this repository, and adjust column internal names to match your list.
4. Test live over a real list item in **Try** mode, then click **Save**.

---

## Architecture & Licensing

- **100% client-side SPFx:** Served from your SharePoint App Catalog; form configs live in `SiteAssets/FormCustomizer/<listId>/` with automatic **Storage Lock**.
- **Community Edition:** Free forever (up to 2 lists per site, 2 tabs, 3 rules, 5 templates).
- **Pro Edition:** Flat **$990 / year per tenant** (unlimited users, sites, lists, and forms; offline licensing — forms never stop working).

## License

All example JSON configurations, documentation, and PowerShell helper scripts in this repository are licensed under the [MIT License](LICENSE).
