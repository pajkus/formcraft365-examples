# Real-World InfoPath `.xsn` → FormCraft 365 Migration (KAIZEN Continuous Improvement)

[![Watch the 2-Minute Real 2012 InfoPath Migration Walkthrough](https://img.youtube.com/vi/XCOIEV3M6jU/maxresdefault.jpg)](https://youtu.be/XCOIEV3M6jU)

A real production **2012 InfoPath 2010/2013 `.xsn` template** (90 schema fields, 112 KB single XSL view with 142 `xsl:if` conditional blocks, and **9 color-coded role sections stacked on one giant scrolling page**) modernized into a clean **FormCraft 365** native SharePoint Online SPFx form.

> **Edition note:** Because this enterprise KAIZEN form uses **5 role-based tabs**, **7 WHEN/THEN rules**, and a **custom Teal brand theme**, it requires **FormCraft 365 Pro** (or the free **[30-day Pro Trial](https://formcraft365.com/infopath-alternative?utm_source=github&utm_medium=readme&utm_campaign=infopath_kaizen#start)**). Simpler forms (up to 2 tabs, 3 rules, 2 lists per site) run free forever in **Community Edition**.

---

## Before: Legacy InfoPath 2012 (`.xsn`)

Rendered directly from the original unpacked `view1.xsl` (anonymized, zero client URLs or item data):

![Legacy 2012 InfoPath KAIZEN form rendered from view1.xsl](before-infopath-2012.png)

**Legacy pain points:**
- **90 XML fields & 142 `xsl:if` blocks** in a single 112 KB `view1.xsl` view
- **7 sequential roles** (Employee → Shift Lead → Dept Manager → HSE → Quality → Engineering → Committee & HR) crammed onto one scrolling page
- **6 hardcoded team member rows** (`jmeno1`..`jmeno6`, `oscislo1`..`oscislo6`) instead of a dynamic repeating table
- Requires deprecated **InfoPath Designer 2013** (end of support July 2026) and legacy Form Library XML files

---

## After: Modern FormCraft 365 (SharePoint Online SPFx)

### 1. Proposal, Workflow Stepper, Live KPIs & Dynamic Team Table

![Modernized FormCraft 365 KAIZEN form — Proposal & KPIs](after-kaizen-overview.png)

### 2. Committee Scoring Rubric (`A + B + C = TotalScore`) & Conditional HR Payout

![Modernized FormCraft 365 KAIZEN form — Committee Scoring & HR Payout](after-kaizen-scoring.png)

---

## What Changed in the Modernization

| Aspect | Legacy InfoPath `.xsn` (2012) | Modern FormCraft 365 (SPFx) |
|---|---|---|
| **Storage** | XML files in an InfoPath Form Library | Native SharePoint Online List columns (reportable in Power BI & List Views) |
| **Layout** | 1 giant scrolling page for all 7 roles | **5 role-based tabs** (`1. Proposal`, `2. Shift Lead`, `3. Dept Manager`, `4. HSE, Quality & Eng.`, `5. Committee & HR`) |
| **Workflow progress** | Static status text buried in the form | Interactive **6-stage Chevron Process Stepper** + 1-click **`Approve Reward`** / **`Send to Dept Manager`** toolbar buttons |
| **Team members** | 6 hardcoded static rows (`jmeno1`..`jmeno6`) | Dynamic **Repeating Table** (`TeamMembers` JSON column) with unlimited rows |
| **Scoring & KPIs** | Manual XPath expressions in InfoPath | Auto-calculated `TotalScore = [ScoreA] + [ScoreB] + [ScoreC]` + **3 live KPI tiles** (Hard Savings, Soft Savings, Score Progress Bar) |
| **Conditional logic** | 142 `xsl:if` blocks in `view1.xsl` | Clean declarative **FormCraft Rules** (High-Impact banner when `HardSavings >= 1000`, required `RewardAmount` when `PayReward = true`) |
| **Branding** | Hardcoded green/orange HTML tables | Native **Modern Teal** FormCraft theme (`#0F766E`) with full-width layout |

---

## How to Migrate Your Own `.xsn` File (Step-by-Step)

You do **not** need InfoPath Designer installed — an `.xsn` file is a standard Windows CAB archive.

### Step 1: Extract a clean, AI-ready blueprint from your `.xsn`

Run [`Convert-InfoPathXsnForAI.ps1`](../../scripts/Convert-InfoPathXsnForAI.ps1) locally on your `.xsn` file. It unpacks `myschema.xsd`, `manifest.xsf`, and `view*.xsl`, extracts field names, data types, view labels, and conditional logic, and **strips internal URLs and sample data**:

```powershell
pwsh -File .\scripts\Convert-InfoPathXsnForAI.ps1 `
  -XsnPath "C:\path\to\YourLegacyForm.xsn" `
  -OutputPath ".\your-form-for-ai.md"
```

### Step 2: Generate the modernized FormCraft 365 configuration

1. Create your target SharePoint Online List with clean modern columns (replace hardcoded repeated columns like `Member1..Member6` with a single Multiple-lines-of-text column for a Repeating Table).
2. Open **Form Settings → AI Assistant** in FormCraft 365 on that list.
3. Paste the generated `your-form-for-ai.md` summary and ask the AI Assistant to organize roles into tabs, add a Process Stepper, KPI tiles, and conditional rules.
4. Click **Apply** and **Save** — or import [`form-config.json`](form-config.json) directly to try this KAIZEN example immediately.

---

## Files in This Example

- [`form-config.json`](form-config.json) — Strictly validated FormCraft 365 v1.128.0 configuration (`validate-config.mjs --strict`)
- [`before-infopath-2012.png`](before-infopath-2012.png) — Authentic 2012 InfoPath view rendered from `view1.xsl`
- [`after-kaizen-overview.png`](after-kaizen-overview.png) — Live SharePoint Online screenshot (Tab 1: Proposal, Stepper, KPIs, Repeating Table)
- [`after-kaizen-scoring.png`](after-kaizen-scoring.png) — Live SharePoint Online screenshot (Tab 5: Committee Scoring & HR Payout)

> **Ready to try FormCraft 365 on your own SharePoint Online tenant?**
> Download the Community Edition `.sppkg` (free, zero data leaves your tenant) at [formcraft365.com/infopath-alternative](https://formcraft365.com/infopath-alternative?utm_source=github&utm_medium=readme&utm_campaign=infopath_kaizen).
