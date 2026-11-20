# devin-cloud-plugins

Personal Devin plugin bundle that loads **only in Devin cloud sessions** (`platforms: ["cloud"]`) — never in Devin CLI or Devin Desktop.

## Layout

- `plugins/cloud-only/` — the meta plugin to install. It carries `platforms: ["cloud"]`, a `.mcp.json` (context7 + playwright), and `requiredPlugins` that pull in everything below. Required plugins inherit the cloud-only restriction.
- `plugins/<name>/` — vendored skills where upstream ships more than wanted, so they're wrapped as individual sub-plugins.

## Skills

| Skill | Source | How it's included |
|---|---|---|
| pstack (all) | `backnotprop/pstack` | `requiredPlugins` — tracks upstream automatically |
| impeccable (all) | `pbakaus/impeccable` | `requiredPlugins` — tracks upstream automatically |
| modern-web-guidance | `GoogleChrome/modern-web-guidance` | vendored, synced weekly |
| shadcn | `shadcn-ui/ui` (`skills/shadcn`) | vendored, synced weekly |
| archify | `tt-a1i/archify` (`archify/`) | vendored, synced weekly |
| refine-requirements | `kurerere/skills` | vendored, synced weekly |
| sylixos | `kurerere/skills` | vendored, synced weekly |
| geist-admin | authored here (Vercel Geist tokens extracted from vercel.com/geist) | local |

## MCP servers

`context7` (remote HTTP) and `playwright` (`npx @playwright/mcp@latest`), declared in `plugins/cloud-only/.mcp.json`.

## Upstream tracking

- Plugins pulled via `requiredPlugins` re-fetch their tracked branch every time a cloud session starts — upstream updates land automatically.
- Vendored skills are refreshed by `.github/workflows/sync-upstream.yml` (weekly + manual `workflow_dispatch`). Since cloud sessions fetch the plugin repo at session start, a sync commit becomes visible to new sessions immediately.

## Install

Install the meta plugin in Devin: **Customize → Plugins → Add plugin → From repository**, pointing at `plugins/cloud-only` in this repo, or:

```bash
devin plugins install kurerere/devin-cloud-plugins#plugins/cloud-only
```
