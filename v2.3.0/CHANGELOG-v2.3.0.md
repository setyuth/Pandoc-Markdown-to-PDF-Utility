# Changes in v2.3.0 (from v2.1.0 / batch script 2.2.0)

**Font (Kantumruy Pro only)**
- New `fonts.css`: one place that defines the font (`--font-body`, `--font-code`). Loaded before every theme.
- All 4 themes: every `font-family` now uses those variables (Georgia, Segoe UI, Inter, etc. removed).
- Header and footer use Kantumruy Pro too (page margin boxes do not inherit the body font).
- Batch script warns if the font is not installed. New optional `fonts/` folder for portable use.

**Header and footer**
- Redesigned: small-caps accent title (left) + author (right) on a hairline; footer with date (left) and **Page X / Y** (right) in the accent colour; larger page margins (20 / 12 / 20 / 14 mm); first page has no header.
- Accent colours follow the theme (professional blue, academic dark red, modern indigo, minimal charcoal).
- The header now shows the document title (the old rule read a `<meta name="title">` that Pandoc did not create).

**Batch script (`export_v2.bat`)**
- Drag-and-drop support; PDF saved next to the `.md` file; works from any folder.
- Checks the theme name; a real exit-code check (the old cleanup `del` could hide a failed export).
- `--resource-path` so images next to the `.md` file are found.

Not changed: theme layouts/colours, cover page, callout and footnote styles, Font Awesome link.
