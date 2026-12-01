# Project & Budget Hub — Full Widget & Formatting Showcase

A flagship SharePoint Online form demonstrating the full visual and functional palette of **[FormCraft 365](https://formcraft365.com/?utm_source=github&utm_medium=example&utm_campaign=project_portfolio)** — custom brand theme, Chevron Process Stepper, live KPI tiles, formatted 1:N Related Items, Related Documents with inline PDF preview, Repeating Table with `SUM` rollups, live formulas, and quick-update buttons (**0 lines of JavaScript, 0 Power Automate flows**).

---

## 1. Overview & KPIs (Brand Theme, Chevron Stepper, Live Variable Banner & KPI Tiles)

![Project Portfolio Overview & KPIs](overview.png)

- **Custom Brand Theme:** Corporate blue header accent (`#0F6CBD`), rounded corners, and `filled` section cards.
- **Chevron Process Stepper:** Interactive lifecycle (`Initiation → Planning → Execution → UAT → Closed`) with confirmation dialog.
- **Form Variable + Conditional Banner:** Reads the live count of open tasks from `Showcase - Project Tasks` (`{var:var_open_tasks}`) and displays a warning banner + requires `Risk Mitigation Plan` whenever `Health` is `At Risk` or `Delayed`.
- **3 Executive KPI Tiles:** Approved Budget (`tile`), Spent vs. Budget (`progress` against `[Budget]` field), and Overall Completion (`progress`).
- **Quick-Update Action Button:** `Move to UAT` updates the stage directly in Display or Edit mode with one click.

---

## 2. Tasks & Charter PDF (Formatted 1:N Related Items + Inline PDF Preview)

![Formatted Project Tasks & Inline PDF Preview](tasks-docs.png)

- **Formatted 1:N Related Items (`Showcase - Project Tasks`):**
  - `Status` column formatted as color-coded **Badges** (`Completed` green, `In Progress` yellow, `Blocked` red).
  - `% Complete` column rendered as inline **Progress Bars**.
  - `Due Date` column with automatic **Past-Due Alerts** (`11/28/2026 (Past due)`).
  - Live search filter + `+ New item` prefilled with the parent Project ID.
- **Related Documents + Inline Document Preview:** Drag-and-drop library upload on the left, live embedded PDF preview of `Project-Charter-PRJ-2026-04.pdf` on the right — no downloads required.

---

## 3. Budget Breakdown (Repeating Table + Live Formulas)

![Budget Breakdown Repeating Table](budget.png)

- **Repeating Table:** Typed workstream rows (`Workstream`, `Category`, `Allocated`, `Spent`) with automatic `SUM` footer rollups.
- **Live Safe Formula (`setExpression`):** `Remaining Budget` recalculates `[Budget] - [Spent]` automatically with formatted `USD` display (`60,500 USD`).
- **Field-to-Field Date Rule (`compareToField`):** Blocks saving (`blockSave`) if `Start Date` is later than `Target Go-Live` — no helper column needed.

---

## Files & How to Try

- **Validated FormConfig JSON (`validate-config.mjs --strict`):** [`form-config.json`](form-config.json)
- **Download FormCraft 365 (`.sppkg`):** [GitHub Releases](https://github.com/pajkus/formcraft365-examples/releases/latest) *(Pro features used: 4 tabs, brand theme — [start a 30-day Pro trial](https://formcraft365.com/?utm_source=github&utm_medium=example&utm_campaign=project_portfolio#start))*
