# FormCraft 365 Form Designer — AI Agent Skill (v1.204.11)

An open-source **AI Agent Skill** (compatible with **Claude Code**, **Cursor**, **Google Antigravity**, **OpenAI Codex**, and **GitHub Copilot**) that teaches your AI assistant the exact **FormCraft 365 `FormConfig` JSON schema** — including all widgets, 12-column grids, Tabs, Step Wizard, Repeating Tables, 1:N Related Items/Documents, WHEN/THEN rules, safe expressions, custom buttons, and SharePoint 2013 / InfoPath migrations.

> **Always up to date:** This skill is generated automatically from the FormCraft 365 **v1.204.11** product schema on every release.

---

## Quick Install

Copy this folder (`skills/formcraft365-form-designer/`) into your agent's skills directory:

| AI Agent / IDE | Target Folder |
|---|---|
| **Claude Code** | `.claude/skills/formcraft365-form-designer/` (project) or `~/.claude/skills/formcraft365-form-designer/` (global) |
| **Google Antigravity** | `.agents/skills/formcraft365-form-designer/` (workspace) |
| **Cursor** | `.cursor/skills/formcraft365-form-designer/` (or reference `SKILL.md` in Cursor Rules) |
| **OpenAI Codex / Generic** | `.agents/skills/formcraft365-form-designer/` |

### One-line sparse clone (PowerShell)

```powershell
git clone --depth 1 --filter=blob:none --sparse https://github.com/pajkus/formcraft365-examples.git formcraft-skill
cd formcraft-skill
git sparse-checkout set skills/formcraft365-form-designer
```

---

## Real-World Workflow: InfoPath `.xsn` → Modern FormCraft 365

1. **Extract your legacy InfoPath `.xsn` locally** (zero InfoPath Designer required, zero item data shared):
   ```powershell
   .\scripts\Convert-InfoPathXsnForAI.ps1 -XsnPath "C:\path\to\LegacyForm.xsn" -OutputPath ".\form-for-ai.md"
   ```
2. **Ask your AI agent** (with this skill loaded):
   > *"Using the formcraft365-form-designer skill, design a modernized SharePoint Online list schema + FormCraft 365 FormConfig JSON from `form-for-ai.md`. Organize the legacy roles into clean tabs, add a Chevron Process Stepper, KPI tiles, and replace hardcoded repeated rows with a Repeating Table."*
3. **Apply in SharePoint Online:**
   - Open your SharePoint list → **Form Settings ⚙ → AI Assistant** (or **JSON** tab) → paste the generated JSON → click **Apply** → **Save**.

See a complete **Before / After** example in [`examples/infopath-kaizen-migration/`](../../examples/infopath-kaizen-migration/).

---

## What's Included

- [`SKILL.md`](SKILL.md) — Core instructions, decision checklist, Community vs. Pro limits, and strict JSON rules
- [`references/examples.md`](references/examples.md) — 5 complete validated `FormConfig` examples
- [`references/schema.md`](references/schema.md) — Complete `FormConfig` schema reference (auto-generated from FormCraft 365 v1.204.11)
- [`references/fields-and-widgets.md`](references/fields-and-widgets.md) — Every SharePoint column type & FormCraft widget card
- [`references/rules-and-expressions.md`](references/rules-and-expressions.md) — WHEN/THEN rules, operators, tokens (`@Me`, `@Today`), and safe expressions
- [`references/buttons-and-settings.md`](references/buttons-and-settings.md) — Custom toolbar buttons, `quickUpdate`, `openForm`, Step Wizard, and branding
- [`references/edit-operations.md`](references/edit-operations.md) — Modify-mode incremental operations protocol
- [`references/sp2013-migration.md`](references/sp2013-migration.md) — SharePoint 2013 / InfoPath / Nintex migration patterns
