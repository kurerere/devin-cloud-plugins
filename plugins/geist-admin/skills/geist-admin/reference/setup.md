# Setup: wire Geist into a Next.js + Tailwind v4 + shadcn project

## Install

```bash
npm i geist @tanstack/react-table @tanstack/react-query react-hook-form zod @hookform/resolvers recharts sonner cmdk lucide-react
npx shadcn@latest init   # if not already done
npx shadcn@latest add button input table badge dropdown-menu dialog tabs card skeleton separator tooltip sidebar command empty avatar field input-group select checkbox switch breadcrumb
```

Do NOT add `@vercel/geistcn` unless `npm view @vercel/geistcn` succeeds — it is not public.

## Tokens

Copy `assets/geist-tokens.css` to `app/geist-tokens.css` and import it in `app/globals.css` **before** the `@theme` block:

```css
@import "tailwindcss";
@import "./geist-tokens.css";

@theme inline {
  --color-background: var(--ds-background-100);
  --color-background-2: var(--ds-background-200);
  --color-foreground: var(--ds-gray-1000);
  --color-muted-foreground: var(--ds-gray-900);
  --color-border: var(--ds-gray-400);
  --color-input: var(--ds-gray-400);
  --color-ring: var(--ds-focus-color);
  --color-primary: var(--ds-gray-1000);          /* Geist primary button is black-on-light */
  --color-primary-foreground: var(--ds-background-100);
  --color-accent: var(--ds-blue-700);            /* links / info accent */
  --color-accent-foreground: var(--ds-blue-1000);
  --color-secondary: var(--ds-gray-100);
  --color-secondary-foreground: var(--ds-gray-1000);
  --color-muted: var(--ds-gray-100);
  --color-destructive: var(--ds-red-700);
  --color-destructive-foreground: var(--ds-red-1000);
  --color-success: var(--ds-green-700);
  --color-warning: var(--ds-amber-700);
  --color-card: var(--ds-background-100);
  --color-card-foreground: var(--ds-gray-1000);
  --color-popover: var(--ds-background-100);
  --color-popover-foreground: var(--ds-gray-1000);
  --radius: 6px;
  --radius-lg: 12px;
  --font-sans: var(--font-geist-sans);
  --font-mono: var(--font-geist-mono);
}
```

Direct `var(--ds-*)` usage in `className` is fine too: `bg-[var(--ds-gray-100)]`, `border-[var(--ds-gray-400)]`, `text-[var(--ds-gray-900)]`.

## Fonts (app/layout.tsx)

```tsx
import { GeistSans } from 'geist/font/sans'
import { GeistMono } from 'geist/font/mono'

<html lang="en" className={`${GeistSans.variable} ${GeistMono.variable}`}>
```

## Dark theme

`next-themes` with `attribute="class"`. The token file already defines `.dark`/`.dark-theme` overrides — switching the class is enough. Do not write `dark:` utilities for colors.

## shadcn component tweaks for the Geist look

- Buttons: primary is **black fill** (`--ds-gray-1000` bg, `--ds-background-100` text), not blue. Blue is for links/accents.
- Radius: set `--radius: 6px` (above); large surfaces use `--radius-lg: 12px`.
- Borders: replace default `border-border` hairlines — they already map to `--ds-gray-400`.
- Shadows: remove `shadow-sm` on cards; Geist cards are flat + bordered. Shadows only via material classes for floating layers.
