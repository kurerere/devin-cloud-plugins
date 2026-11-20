# App shell (Geist does not ship one — compose it)

## Anatomy

```
┌────────────────────────────────────────────┐
│ Topbar (h-12, border-b ds-gray-400)        │  logo · breadcrumb · ⌘K hint · avatar
├──────────┬─────────────────────────────────┤
│ Sidebar  │  Page content                   │
│ w-[240px]│  max-w-[1200px] px-6 py-6       │
│ bg-200   │  bg-100                         │
│ or bg-100│                                 │
└──────────┴─────────────────────────────────┘
```

- Sidebar: `w-[240px]`, `bg-[var(--ds-background-200)]` or white with `border-r border-[var(--ds-gray-400)]`. Nav items: `h-8 px-2 rounded-md text-label-14`, active = `bg-[var(--ds-gray-100)] text-[var(--ds-gray-1000)]`, inactive = `text-[var(--ds-gray-900)] hover:bg-[var(--ds-gray-100)]`. Icon `size-4` + `gap-2`.
- Topbar: `h-12`, sticky, `border-b border-[var(--ds-gray-400)] bg-[var(--ds-background-100)]`. Right side: ⌘K trigger + avatar.
- Content: `mx-auto w-full max-w-[1200px] px-6 py-6` (Geist `--ds-page-width` is 1400px; admin denser → 1200px).
- Use shadcn `sidebar` block when the project wants collapsible rails; restyle its tokens onto `--ds-*`.

## ⌘K command palette

`cmdk` + Dialog. Style: `material-modal` look — `rounded-lg` (12px), `border-[var(--ds-gray-400)]`, `shadow-[var(--ds-shadow-modal)]`, items `h-10 px-3`, `aria-selected:bg-[var(--ds-gray-100)]`.

## Breadcrumbs

`text-label-13`, segments `text-[var(--ds-gray-900)]`, current `text-[var(--ds-gray-1000)]`, separator `text-[var(--ds-gray-500)]`.

## Page header pattern

```tsx
<div className="flex items-center justify-between pb-6">
  <div>
    <h1 className="text-heading-24">Environments</h1>
    <p className="text-copy-13 text-[var(--ds-gray-900)]">Manage deployment targets.</p>
  </div>
  <Button>New environment</Button>
</div>
```

Title `text-heading-24` (max `text-heading-32` on dashboards); description `text-copy-13` in `gray-900`.
