# Rules (Incorrect → Correct)

## Tokens & color

- ❌ `bg-white dark:bg-neutral-900` / hardcoded hex / `bg-gray-100` (Tailwind scale)
  ✅ `bg-[var(--ds-background-100)]` or the `@theme`-mapped `bg-background`; dark handled by token swap, never `dark:` overrides.
- ❌ `border-gray-200`, `divide-gray-200`
  ✅ `border-[var(--ds-gray-400)]` (or `border-border` after setup.md mapping).
- ❌ `text-gray-500` for secondary text, `text-black`
  ✅ `text-[var(--ds-gray-900)]` secondary, `text-[var(--ds-gray-1000)]` primary.
- ❌ `bg-blue-500` primary button
  ✅ primary = `--ds-gray-1000` fill; blue-700 reserved for links/accents.
- ❌ `hover:bg-gray-50`, `hover:border-gray-300`
  ✅ hover bg `--ds-gray-200`, hover border `--ds-gray-500` (step roles are fixed).

## Typography

- ❌ `text-sm font-medium`, `text-[13px]`, `font-semibold text-lg`
  ✅ `text-label-14` / `text-copy-13` / `text-heading-24`; `<strong>` inside for Strong modifier.
- ❌ `font-mono` (Tailwind stack) for IDs/numbers
  ✅ `font-mono` mapped to Geist Mono + `text-label-13-mono` sizing.

## Surfaces & elevation

- ❌ `shadow-md`/`shadow-lg` on cards, `rounded-2xl`
  ✅ flat card: `rounded-lg border border-[var(--ds-gray-400)]` (12px); shadows only `--ds-shadow-menu|modal|tooltip` on floating layers.
- ❌ `rounded`/`rounded-md` inconsistency
  ✅ small controls `rounded-md` (6px), cards/popovers `rounded-lg` (12px).
- ❌ alpha border + solid border overlapping the same edge
  ✅ draw each border once; `gray-alpha-*` only where background must show through.

## Density & spacing

- ❌ `space-y-4`, `p-8` sections, airy gaps
  ✅ `flex flex-col gap-3`/`gap-4`; compact paddings (`p-4` cards, `py-3` cells).
- ❌ full-height marketing-style hero in an admin
  ✅ PageHeader `pb-6`, sections `gap-6` max.

## Components

- ❌ custom `<div>` badge/tag/empty-state/spinner
  ✅ shadcn `Badge` (map variants to Geist scale colors), `Empty`, `Skeleton`, `Spinner`.
- ❌ toast via custom markup / alert() / bespoke modal
  ✅ `sonner` toasts; Dialog/Sheet with `--ds-z-*` handled by library + `material-modal` look.
- ❌ `@vercel/geistcn` imports when the package doesn't resolve
  ✅ check `npm view @vercel/geistcn` first; fall back to shadcn + tokens.

## Focus & motion

- ❌ `outline-none` without replacement
  ✅ `focus-visible:shadow-[var(--ds-focus-ring)]` or `ring-[var(--ds-focus-color)]`.
- ❌ long `transition-all duration-500`
  ✅ 150–300ms, `--ds-motion-timing-swift` for overlays/popovers.
