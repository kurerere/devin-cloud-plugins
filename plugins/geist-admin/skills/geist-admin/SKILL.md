---
name: geist-admin
description: Build Vercel-Geist-styled admin interfaces — dashboards, data tables, settings pages, CRUD screens — in Next.js + Tailwind + shadcn/ui projects. Use when the user asks for an "admin", "dashboard", "Vercel-style", "Geist", "Linear-style" or "developer-tool aesthetic" UI, or when a project already uses --ds-* tokens or @vercel/geistcn. Provides the real Geist token layer, component recipes for things Geist does not ship (app shell, data grid, command palette), page templates, and styling rules.
---

# Geist Admin

Build admin UIs that look like Vercel's dashboard: Geist design tokens (`--ds-*`), Geist Sans/Mono typography, sparse borders, compact density.

## Stack assumption

- Next.js App Router + React + TypeScript
- Tailwind CSS v4 (CSS-first config, `@theme`)
- shadcn/ui components as the interactive layer (Radix under the hood)
- Geist tokens as the design layer: copy `assets/geist-tokens.css` into the project — see [reference/setup.md](reference/setup.md)
- TanStack Table for data grids, react-hook-form + zod for forms, Recharts for charts, sonner for toasts, cmdk for ⌘K
- `geist` npm package (or `next/font`) for Geist Sans/Mono

## About `@vercel/geistcn`

Vercel publishes styled Geist components as `@vercel/geistcn` / `@vercel/geistcn-assets`, **but the packages are not on public npm** — they resolve only inside Vercel's registry. Two cases:

- `npm view @vercel/geistcn` succeeds (Vercel-internal or licensed project): prefer geistcn components, tokens come with the package.
- Otherwise (the common case): **recreate the Geist look** with `assets/geist-tokens.css` + shadcn components + the recipes here. Never leave a broken `@vercel/geistcn` dependency — check availability before adding it to package.json.

## Non-negotiable rules → [reference/rules.md](reference/rules.md)

- **Semantic steps only.** Scale steps have fixed meaning: `100–300` backgrounds (default/hover/active), `400–600` borders, `700–800` high-contrast backgrounds, `900–1000` text/icons. Never use `gray-700` for text or `blue-500` raw.
- **Two page backgrounds only.** `var(--ds-background-100)` is the page; `--ds-background-200` sparingly for differentiation. Cards sit on `--ds-background-100` with a `--ds-gray-400` border.
- **Typography classes, not raw sizes.** `text-label-14` (most text), `text-copy-13/14`, `text-heading-*` for titles, `-mono` variants for code/numbers. Never `text-[13px]`.
- **Materials for elevation.** `material-base`/`material-small` on surfaces, `material-menu`/`material-modal`/`material-tooltip` for floating. Radius is 6px on small, 12px on medium/large — no `rounded-xl` guesses.
- **Geist spacing rhythm.** Compact: 4px multiples, `gap-2`/`gap-3` inside components, `gap-4`/`gap-6` between sections. Dense, not airy.
- **Icons from Geist.** `@vercel/geistcn-assets` when available; otherwise `lucide-react` at 16px (`size-4`) — never emoji, never mixed sets.
- **Dark theme = `.dark` or `.dark-theme` class** toggling the same `--ds-*` names; never write `dark:` color overrides, change the token once.

## Recipes (read only what the task needs)

| Task | File |
|---|---|
| New project / wire tokens into Tailwind + shadcn | [reference/setup.md](reference/setup.md) |
| Pick the right token for a color/role | [reference/tokens.md](reference/tokens.md) |
| Sidebar, topbar, ⌘K palette, breadcrumbs, page container | [reference/app-shell.md](reference/app-shell.md) |
| Sortable/filterable/paginated table, row actions, density | [reference/data-grid.md](reference/data-grid.md) |
| List / detail / settings / dashboard page skeletons | [reference/templates.md](reference/templates.md) |
| Token layer to copy into the project | [assets/geist-tokens.css](assets/geist-tokens.css) |

## Design targets (what "looks right" means)

- White (`--ds-background-100`) page, hairline `--ds-gray-400` borders, almost no shadows except floating layers
- Numbers and IDs in Geist Mono; primary text `--ds-gray-1000`, secondary `--ds-gray-900`
- One accent: `--ds-blue-700` for primary actions/links; `red/amber/green` scales only for status
- Small radii (6px), tight spacing, uppercase-xs section labels sparingly

## Official references

Live docs (all have `.md` mirrors): `vercel.com/geist/colors.md`, `typography.md`, `materials.md`, `grid.md`, plus `vercel.com/geist/<component>.md`. Fetch when a detail here is stale.
