# devin-cloud-plugins

Personal Devin plugin bundle that loads everywhere — Devin cloud sessions, the CLI, and Devin Desktop.

## Layout

- `plugins/ku-devin-plugins/` — the global meta plugin to install. The plugin has no `platforms` restriction and loads in both cloud and local sessions. It carries a `.mcp.json` (context7 + playwright) and `requiredPlugins` that pull in everything below.
- `plugins/<name>/` — vendored skills where upstream ships more than wanted, so they're wrapped as individual sub-plugins.

## Skills

| Skill | Source | How it's included |
|---|---|---|
| pstack (all) | `kurerere/pstack` | `requiredPlugins` — tracks the fork's default branch (fork adds the Devin harness adapter) |
| impeccable (all) | `pbakaus/impeccable` | `requiredPlugins` — tracks upstream automatically |
| modern-web-guidance | `GoogleChrome/modern-web-guidance` | vendored, synced weekly |
| shadcn | `shadcn-ui/ui` (`skills/shadcn`) | vendored, synced weekly |
| archify | `tt-a1i/archify` (`archify/`) | vendored, synced weekly |
| agents-doc-optimizer | `kurerere/skills` | vendored, synced weekly |
| refine-requirements | `kurerere/skills` | vendored, synced weekly |
| sylixos | `kurerere/skills` | vendored, synced weekly |
| commit | `kurerere/skills` | vendored, synced weekly |
| deep-research | `google-gemini/demolab` (`skills/deep-research`) | vendored, synced weekly |
| deslop | `cursor/plugins` (`cursor-team-kit/skills/deslop`) | vendored, synced weekly |
| find-skills | `vercel-labs/skills` (`skills/find-skills`) | vendored, synced weekly |
| leanrea | `aicodeking/leanrea` (`leanrea/`) | vendored, synced weekly |
| migrate-radix-to-base | `shadcn-ui/ui` (`skills/migrate-radix-to-base`) | vendored, synced weekly |
| ui-sdk | `vercel-labs/ui` (`packages/core/skills/ui-sdk`) | vendored, synced weekly |
| vercel-composition-patterns | `vercel-labs/agent-skills` (`skills/composition-patterns`) | vendored, synced weekly |
| vercel-react-view-transitions | `vercel-labs/agent-skills` (`skills/react-view-transitions`) | vendored, synced weekly |
| web-design-guidelines | `vercel-labs/agent-skills` (`skills/web-design-guidelines`) | vendored, synced weekly |
| writing-guidelines | `vercel-labs/agent-skills` (`skills/writing-guidelines`) | vendored, synced weekly |

## MCP servers

`context7` (remote HTTP) and `playwright` (`npx @playwright/mcp@latest`), declared in `plugins/ku-devin-plugins/.mcp.json`.

## Devin Cloud orchestration

`plugins/ku-devin-plugins/rules/devin-cloud-orchestration.md` adapts natural-language parallel requests and pstack/Cursor-style fan-out to Devin Cloud: substantial parallel or staged work uses native `run_workflow` orchestration instead of flattening everything into local subagents, while small delegations still use `run_subagent`. It also records the safeguards for separate-VM quota use and explicitly approved shared-VM subagents.

## Upstream tracking

- Plugins pulled via `requiredPlugins` re-fetch their tracked branch when a new session starts — upstream updates land automatically.
- Vendored skills are refreshed by `.github/workflows/sync-upstream.yml` (weekly + manual `workflow_dispatch`). Since sessions fetch the plugin repo at session start, a sync commit becomes visible to new cloud and local sessions immediately.

## Install

Install the meta plugin in Devin: **Customize → Plugins → Add plugin → From repository**, pointing at `plugins/ku-devin-plugins` in this repo, or:

```bash
devin plugins install kurerere/devin-cloud-plugins#plugins/ku-devin-plugins
```
