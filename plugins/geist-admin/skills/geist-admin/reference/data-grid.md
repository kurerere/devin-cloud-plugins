# Data grid recipe (TanStack Table + Geist styling)

Geist `Table` is semantic markup only — sorting, filtering, pagination, selection come from `@tanstack/react-table`.

## Structure

```tsx
<div className="rounded-lg border border-[var(--ds-gray-400)] bg-[var(--ds-background-100)]">
  <Table> {/* shadcn table */}
    <TableHeader>
      <TableRow className="hover:bg-transparent border-b border-[var(--ds-gray-400)]">
        <TableHead className="h-10 text-label-13 text-[var(--ds-gray-900)] font-medium">Name</TableHead>
        ...
      </TableRow>
    </TableHeader>
    <TableBody>
      <TableRow className="border-b border-[var(--ds-gray-400)] last:border-0 hover:bg-[var(--ds-gray-100)]">
        <TableCell className="text-copy-13 text-[var(--ds-gray-1000)] py-3">...</TableCell>
      </TableRow>
    </TableBody>
  </Table>
</div>
```

## Styling rules

- Outer card: `rounded-lg border border-[var(--ds-gray-400)]`, **no shadow**, `overflow-hidden` if rows have hover bg.
- Header: `h-10`, `text-label-13`, `text-[var(--ds-gray-900)]`, medium weight, no uppercase transforms (Geist doesn't uppercase headers; use `text-label-12` + `uppercase tracking-wide` only for dense secondary tables).
- Cells: `text-copy-13`; IDs/hashes/timestamps in `font-mono text-label-13-mono` + `text-[var(--ds-gray-900)]`.
- Row hover: `bg-[var(--ds-gray-100)]`; selected row: `bg-[var(--ds-blue-100)]` with `border-l-2` accent only if needed — prefer checkbox selection.
- Status: Badge variants — `variant="green"|"amber"|"red"|"blue"|"gray"` (contrast="low" for subtle).

## Toolbar pattern

```tsx
<div className="flex items-center gap-2 pb-4">
  <Input placeholder="Filter…" className="h-8 w-56" />
  <Button variant="secondary" size="small">Columns</Button>
  <div className="ml-auto"><Button size="small">Export</Button></div>
</div>
```

Controls are `h-8`/`size="small"`, never default-large inputs in toolbars.

## Pagination footer

`flex items-center justify-between px-3 py-2 border-t border-[var(--ds-gray-400)] text-label-13 text-[var(--ds-gray-900)]` — left: "N rows", right: prev/next `Button variant="secondary" size="small"`.

## Empty state

shadcn `Empty` inside the card: icon `size-8` in `text-[var(--ds-gray-700)]`, title `text-label-14`, hint `text-copy-13 text-[var(--ds-gray-900)]`, one primary action.

## Loading

`Skeleton` rows matching row height (`h-12`), never a centered spinner for the whole table.
