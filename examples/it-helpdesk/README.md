# IT Helpdesk Ticket Form (Priority Rules + SLA Banner + Quick Resolve)

![IT Helpdesk Form in FormCraft 365 Visual Designer](preview.png)

A clean, role-aware IT Helpdesk ticket form built for SharePoint Online with **[FormCraft 365](https://formcraft365.com/?utm_source=github&utm_medium=example&utm_campaign=it_helpdesk)**.

## Key Patterns Demonstrated

- **Tabbed layout:** Separates user ticket details from internal IT resolution notes.
- **Priority-driven rules:** Critical tickets automatically display an SLA alert banner and require an affected-users count.
- **Quick-Resolve button:** One-click button in the command bar sets Status to `Resolved` and prompts for confirmation.
- **Zero-code validation:** Blocks closing a ticket (`blockSave`) if `ResolutionNotes` is empty.

## How to Use

1. Install FormCraft 365 ([instant free Community `.sppkg`](https://formcraft365.com/#start?utm_source=github&utm_medium=example&utm_campaign=it_helpdesk)).
2. Open your IT Tickets list → **Custom Form** → **Advanced ▾ → JSON**.
3. Import [`form-config.json`](form-config.json) and save.
