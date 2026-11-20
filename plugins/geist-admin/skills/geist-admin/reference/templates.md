# Page templates

## List page

PageHeader (title + primary action) → toolbar (filter input + column toggle + secondary actions) → data-grid card → pagination footer. See data-grid.md.

## Detail page

```
Breadcrumb
PageHeader: title (text-heading-24) + status Badge + actions (DropdownMenu)
Tabs: Overview | Settings | Activity | Danger
Tab content: Cards — label 13 gray-900 over value copy-14; "Danger" card has border-[var(--ds-red-400)] + destructive buttons
```

Two-column when metadata-heavy: `grid grid-cols-3 gap-6` → main `col-span-2`, side rail of key-value cards.

## Settings page

`Tabs` vertical or left-rail section nav (`w-48`, same nav-item style as sidebar). Each section = Card: `CardHeader` (`text-label-16` title + `text-copy-13` description), `CardContent` FieldGroup of inputs (`h-9`), `CardFooter` with Save `Button size="small"` right-aligned. Destructive section last, red-400 border.

## Dashboard / overview

Row of 3–4 stat cards: `rounded-lg border border-[var(--ds-gray-400)] p-4` — label `text-label-13 text-[var(--ds-gray-900)]`, value `text-heading-32` or `text-heading-24` (+delta in green-700/red-700 `text-label-13`). Then chart card (Recharts, gray-400 grid, blue-700 line) + recent-activity table.

## Auth / empty pages

Centered `max-w-sm`: logo mark, `text-heading-24`, `text-copy-14 text-[var(--ds-gray-900)]`, single primary button. No card chrome around it.
