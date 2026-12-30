# Design principles

## Interface

- Minimal and functional. Content first; every element has a job or it goes.
- One primary action per view. Secondary actions are visibly quieter.
- Lists and tables for data, not grids of cards.
- Numbers in tables use tabular figures so columns line up.
- Text labels over icons wherever an icon alone would be ambiguous.
- Every view has its empty, loading and error state designed.
- Say a thing once. No text that repeats what the screen already shows. Show state with a mark, not a sentence.
- What the system can do in one go, it does. Never make the user click through a list item by item.
- One way to do one thing: the same drawer creates and edits, one save button.
- One descriptive label per field, not a label plus a placeholder plus helper text saying the same thing. If the label needs explaining, write a better label. Required is an asterisk, never the word "Optional".
- A missing or invalid field gets a red border on the field, not an alert box or a banner.
- Never show a control the user cannot use.
- Short button labels: "Create", "Cancel", "CSV". No heading that only names what is below it.
- Siblings look the same: one font size, weight and colour. The same icon and the same word for the same thing everywhere. No italics.
- Loading is a skeleton, not the word "Loading".

## Not this

No generic AI-generated dashboard look:

- Gradient text, purple or indigo gradients, glassmorphism, glow.
- Serif headings with a green palette, the default Claude look.
- Rows of stat cards with an icon, a big number and a trend arrow.
- Cards inside cards. Shadows and large radii on everything.
- Emoji or sparkle icons as decoration. Badges on everything.
- Centred hero layouts for screens that are tools.

## Components

- shadcn throughout: shadcn-svelte in SvelteKit projects, shadcn/ui in React projects.
- Use the stock component and its existing variants before writing a custom one.
- Reference implementations live in `components/`, screenshots in `references/`.

## Mobile and web

- Design the narrow layout first, then widen.
- Touch targets at least 44px. Nothing that works only on hover.
- Form inputs at 16px or larger so iOS does not zoom. Never disable zoom to stop it.
- Each input opens the right keyboard: `type="email"`, `type="tel"`, `inputmode="numeric"` for codes, `inputmode="decimal"` for amounts.
- Full-height layouts use `100dvh`, not `100vh`, so a bottom button is never under the browser bar.
- Sheets on mobile where desktop uses a dialog. A form fills the screen, with a sticky header and a sticky footer holding a full-width primary button.
- Respect safe-area insets. They only work with `viewport-fit=cover` in the viewport meta tag.
- Less padding on mobile, so the content gets the space.
- When a row does not fit, tighten it first, then stack it, and only then drop what is secondary. Keep what fits, and never drop a label that leaves an ambiguous icon. Desktop keeps the full layout.
- The page never scrolls sideways. Truncate long text with an ellipsis.
