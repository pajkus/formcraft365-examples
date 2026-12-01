# IT Helpdesk Ticket Form (Priority Rules + SLA Banner + Quick Resolve)

![IT Helpdesk Form in FormCraft 365 Visual Designer](preview.png)

A clean, role-aware IT Helpdesk ticket form built for SharePoint Online with **[FormCraft 365](https://formcraft365.com/?utm_source=github&utm_medium=example&utm_campaign=it_helpdesk)**.

## Key Patterns Demonstrated

- **Tabbed layout:** Separates user ticket details from internal IT resolution notes.
- **Priority-driven rules:** Critical tickets automatically display an SLA alert banner and require an affected-users count.
- **Quick-Resolve button:** One-click button in the command bar sets Status to `Resolved` and prompts for confirmation.
- **Zero-code validation:** Blocks closing a ticket (`blockSave`) if `ResolutionNotes` is empty.

## How to Run in 5 Minutes

1. Download [`formcraft365.sppkg`](https://github.com/pajkus/formcraft365-examples/releases/latest) from GitHub Releases and upload it to your SharePoint App Catalog.
2. Provision the `IT Tickets` list and all columns automatically:
   ```powershell
   ..\..\scripts\Deploy-FormCraftExample.ps1 -SiteUrl "https://contoso.sharepoint.com/sites/demo" -Example it-helpdesk
   ```
3. Open **IT Tickets** → **Custom Form** → **Advanced ▾ → JSON**, import [`form-config.json`](form-config.json), and click **Save**.
