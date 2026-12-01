# InfoPath & SharePoint 2013 → FormCraft 365 Feature Mapping

Migrating retired Microsoft InfoPath forms or legacy SharePoint 2013/2016/2019 jQuery forms to SharePoint Modern does not require rebuilding every list in Power Apps or managing per-user licenses.

| Legacy InfoPath / SP 2013 Pattern | FormCraft 365 Equivalent (SharePoint Modern) | Notes |
|---|---|---|
| **Multiple InfoPath Views** | Tabs, Step Wizard, separate New / Edit / Display layouts, and role-based **Form Variants** | Switch views cleanly by mode or condition without duplicating lists. |
| **Repeating Tables & Totals** | **Repeating Table** widget (typed columns + `SUM`/`AVG`/`MIN`/`MAX`/`COUNT`) or **1:N Related Items** | Stores JSON in a multi-line column or links a child SharePoint list (even cross-site). |
| **Formatting & Validation Rules** | Visual **WHEN / THEN** rules, **Compare with: field**, and `blockSave` | Nested AND/OR groups, safe formulas without `eval`, no JavaScript required. |
| **Secondary Data Connections** | **Form Variables** (Lists & Libraries) | Read count, exists, single value, or multiple columns of a related item in one query. |
| **User Profile (`GetUserProfileByName`)** | **Form Variables → SharePoint User Profile** | Resolve current user's or any person field's manager (1–5 levels up), department, or title. |
| **SP 2013 Approval / Task Workflows** | On-save **Create item** / **Update item** actions (up to 20 per form) | Creates and updates tasks in native SharePoint Task lists (templates 107/171) with zero Power Automate flows. |
| **Attachments & Document Review** | **Related Documents** + inline **Document Preview** widget | Preview PDF and Office files directly beside approval fields without downloading. |
| **Print Views** | Built-in **Print** button & stylesheet | Automatically expands all visible tabs into a clean multi-page PDF. |
| **Document Library Metadata Forms** | Native **Document Library** support (template 101) | Edit metadata & rename files (preserving extension) with *Current file* inline preview. |

## Quick 4-Step Migration Checklist

1. **Inventory & export schema:** Use [`scripts/Export-SP2013FormForAI.ps1`](../scripts/Export-SP2013FormForAI.ps1) to export your list's column structure and legacy JS logic (without exporting any item data).
2. **Keep existing SharePoint data:** Install `formcraft365.sppkg` into your App Catalog and attach FormCraft 365 directly to your existing list — all historical items and permissions remain untouched.
3. **Draft layout & rules:** Import a template, build visually in the 1:1 WYSIWYG designer, or paste the exported schema into the **FormCraft 365 AI Assistant** to generate an initial JSON config.
4. **Verify & go live:** Test over a real list item in **Try** mode, check rule evaluation in the in-form **Debug Panel** (`?fcdebug=1`), and save with automatic **Storage Lock**.

---

👉 **Full guide & instant free Community `.sppkg` download:** [formcraft365.com/infopath-alternative](https://formcraft365.com/infopath-alternative?utm_source=github&utm_medium=docs&utm_campaign=infopath_mapping)  
📖 **Documentation:** [docs.formcraft365.com/en/](https://docs.formcraft365.com/en/?utm_source=github&utm_medium=docs&utm_campaign=infopath_mapping)
