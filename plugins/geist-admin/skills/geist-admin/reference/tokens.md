# Geist token semantics

Scales: `backgrounds`, `gray`, `gray-alpha`, `blue`, `red`, `amber`, `green`, `teal`, `purple`, `pink`. Each non-background scale has steps `100`–`1000` with fixed roles.

## Step roles (applies to every scale)

| Steps | Role | Examples |
|---|---|---|
| `100` | Default component background | badge bg, subtle fills |
| `200` | Hover background | `hover:bg-[var(--ds-gray-200)]` |
| `300` | Active/pressed background | `active:` |
| `400` | Default border | hairlines, inputs, dividers |
| `500` | Hover border | `hover:border-[var(--ds-gray-500)]` |
| `600` | Active border | pressed control edges |
| `700` | High-contrast background | solid badges, primary accent fills |
| `800` | Hover high-contrast background | |
| `900` | Secondary text and icons | `text-[var(--ds-gray-900)]` |
| `1000` | Primary text and icons | `text-[var(--ds-gray-1000)]` |

## Backgrounds (2 only)

- `--ds-background-100` — page + default element background
- `--ds-background-200` — secondary background, use sparingly

## gray vs gray-alpha

- `gray-*`: text, icons, fills, borders, dividers (default)
- `gray-alpha-*`: only when the background must show through — overlays, translucent borders. Never stack two alpha borders on one edge (draw each border once).

## Status accents

- Info/link: `blue-700` (light) — the only accent for primary actions
- Success: `green-*`, warning: `amber-*`, error/destructive: `red-*`
- `purple`, `pink`, `teal`: categorical (charts, tags), not UI chrome

## Other token families in geist-tokens.css

- `--ds-shadow-*` (2xs→2xl, border-shadows, menu/modal/tooltip) — floating layers only
- `--ds-focus-ring` / `--ds-focus-color` — use as-is for `:focus-visible`
- `--ds-z-*` (drawer 200, modal 300, menu 2001, toast 5000, tooltip 99999)
- `--ds-motion-*` — overlay/popover timing (`swift` cubic-bezier)
- `--ds-page-width: 1400px`, `--ds-size-small/medium/large` (control heights)

## Mapping to shadcn semantic names

`background`→bg-100, `foreground`→gray-1000, `muted`/`muted-foreground`→gray-100/gray-900, `border`/`input`→gray-400, `ring`→focus-color, `primary`→gray-1000 (black button), `accent`→blue-700, `destructive`→red-700. See setup.md for the `@theme` block.
