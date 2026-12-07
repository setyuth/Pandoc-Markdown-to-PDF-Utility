# MD to PDF Converter v2.3.0: Quick Start

Turns a Markdown (`.md`) file into a PDF with **Kantumruy Pro** (Khmer + English), a modern header and footer, and a table of contents.

## One-time setup (about 5 minutes)

1. **Install the font:** download **Kantumruy Pro** from Google Fonts, unzip, select the `.ttf` files, right-click **Install for all users**.
2. **Install the tools** (Command Prompt):
   - Pandoc: download from pandoc.org (version 3.8 or newer is needed for the syntax-highlighting option).
   - Node.js: download from nodejs.org, then run `npm install -g pagedjs-cli`
3. Restart Command Prompt. Check with `pandoc --version`.

## Convert a file

**Easiest:** drag your `.md` file and drop it on **`export_v2.bat`**.

**Or** in Command Prompt:

```
export_v2.bat "D:\path\Week-03-Lesson-Content.md"
```

The PDF is saved **next to your `.md` file**.

## Options

| Option | Meaning | Example |
|---|---|---|
| `--theme NAME` | `professional` (default), `academic`, `modern`, `minimal` | `--theme modern` |
| `--author "NAME"` | Name shown in the page header | `--author "Mr. SET YUTH"` |
| `--no-toc` | No table of contents | |
| `--no-highlight` | No code colours | |

Full example:

```
export_v2.bat "Week-03-Lesson-Content.md" --theme modern --author "Mr. SET YUTH"
```

## What you get on every page

- **Header** (not on page 1): document title (from the file name) and author.
- **Footer:** created date and **Page X / Y**.
- The header and footer colour follows the theme.

## If something goes wrong

| Problem | Fix |
|---|---|
| Warning: *Kantumruy Pro was not found* | Install the font (step 1), or copy the `.ttf` files into the `fonts` folder |
| Khmer looks different / wrong font | Same as above. Close and reopen Command Prompt after installing |
| `Unknown option --syntax-highlighting` | Update Pandoc to 3.8 or newer, or run with `--no-highlight` |
| `pagedjs-cli` not found | Run `npm install -g pagedjs-cli` |
| `Unknown theme` | Use one of: professional, academic, modern, minimal |
| File name has `&` or `%` and the title is wrong | Rename the file without those characters |
| Images missing in the PDF | Keep images in the same folder as the `.md` file (or use paths relative to it) |

## Change the font or colours later

- **Font:** open `fonts.css`, change `Kantumruy Pro` in `--font-body` and `--font-code`.
- **Header/footer design:** edit `header-footer.html` (colours are set per theme in `export_v2.bat`).
