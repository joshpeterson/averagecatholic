# AGENTS.md — working in the averagecatholic.com site

Jekyll 4.3 site using the **Feeling Responsive** theme, deployed to GitHub
Pages via GitHub Actions. `averagecatholic.com` is registered at Squarespace;
the custom domain is not attached yet (CNAME file and DNS steps are in the
README) — until then the live preview is unstyled at
`joshpeterson.github.io/averagecatholic/` because all URLs point at the
production domain.

## Serving locally

```sh
./serve.sh
```

This layers `_config_dev.yml` on top of `_config.yml` (localhost `url` and
`urlimg`) with livereload. **Never run the dev server with
`JEKYLL_ENV=production`** — it disables Jekyll's localhost URL override and
the site renders unstyled. Config changes require a restart (Ctrl+C, rerun);
content, layout, include, and data-file changes reload automatically. If a
CSS change doesn't appear, hard-refresh: the browser caches `custom.css`.

## The theme: remote theme + local overrides

The theme is pulled at build time via `remote_theme: Phlow/feeling-responsive`
in `_config.yml`. Nothing is vendored. Two consequences:

1. **The theme's own `_config.yml` and `_data/` are not merged** — this repo
   carries every setting and data file the templates need (`_config.yml`,
   `_data/navigation.yml`, `_data/language.yml`, etc.).
2. **A local file at the same path as a theme file wins.** Overrides in this
   repo (each has a header comment explaining the divergence — keep that
   convention when adding more):
   - `_includes/_head.html` — Google Fonts (EB Garamond, IM Fell English,
     Merriweather), favicon links, `custom.css` link, manifest/theme-color
   - `_includes/_masthead.html` — optional `header.subtitle` tagline support
   - `_includes/_navigation.html` — nav item stays highlighted on any page
     *under* its section (prefix match), not just exact URL match
   - `_layouts/default.html` — adds `page.body_class` front matter to the
     `<body>` class (how pages opt into scoped styling)

## Styling system

- **`assets/css/custom.css`** holds all custom styles, linked *after* the
  theme stylesheet so it wins at equal specificity. This is the file to edit.
- **Design language — "old document"**: parchment background `#F5EFDF`,
  sepia ink `#4E3629`/`#3B3025`, antique gold `#C9A66B`, brass `#B08D57`,
  aged leather `#8C6D46`, wax-seal red `#7B2D26`. Font families: **EB
  Garamond** (site body), **IM Fell English** (display/masthead), **EB
  Garamond** (nav/footer, pinned back so chrome is consistent across
  sections).
- **Section reading pages use Merriweather** via a body class scoped rule:
  pages set `body_class: <section>-page` (or a layout sets `format:
  <section>-page`); `custom.css` maps `body.<section>-page` to Merriweather
  and re-pins `#navigation`/`#footer` to EB Garamond. Follow this pattern
  when adding a new section.
- **Cards are the shared visual language**: `.author-cards` (3 → 2 → 1
  responsive grid, image on top, body below) for section home pages;
  `.book-cards`/`.book-card` for vertical lists on landing pages. Images get
  a sepia filter and gold frame.
- Page-level one-off CSS goes in `body_class`-scoped rules in custom.css,
  not inline styles.

## Page anatomy

- **Section home pages**: `layout: page-fullwidth` (full 12-column row),
  `header: false` (no masthead — the page's own H1 is the only title),
  `body_class: <section>-page`, `permalink: /<section>/`.
- **Reading/detail pages** (books, stories): clean pages with `header: false`
  via `_config.yml` defaults per collection/post type; content in a centered
  `.medium-8` column. Long prose uses a `.<name>-content` wrapper class.
- **Masthead text headers** (`header: title:`) are used only where a big
  title banner is wanted (e.g. the homepage); they render uppercase in IM
  Fell. `header: false` avoids the theme's placeholder "Feeling Responsive"
  logo masthead — always set it for new pages.
- Per-page CSS: the `style:` front-matter key injects a `<style>` block
  (the theme's hook); prefer custom.css + body classes for anything reusable.

## Adding content

Two models exist; follow whichever fits:

- **Collections** (structured content with custom layouts and flat URLs):
  define in `_config.yml` with `output: true` and a `permalink` like
  `/<section>/:path/`. **Important**: `:path` does *not* slugify — name
  source directories/files with slugs (`_books/ignatius-of-antioch/…`) or
  URLs will contain spaces. Per-document front-matter `permalink:` overrides
  the collection permalink, so strip it when migrating content.
  Collections get defaults (layout, `header: false`, etc.) in `_config.yml`.
- **Posts** (dated stories): `_posts/` with `permalink: /<section>/:title/`
  in front matter. Post images live in `assets/images/<post-filename>.jpg`
  (derived from the post's path — see the post layout). `jekyll-feed` picks
  them up automatically, and the FR frontpage shows the latest post on the
  homepage ("New Blog Articles" — currently unwanted there? decide with the
  user).

Audio narration: place MP3s at
`assets/sounds/<slug>/<item-slug>.mp3`; layouts detect them via
`site.static_files | where: "path", …` (note: the static-file drop exposes
the relative path as **`path`**, not `relative_path`) and render a player
automatically when the file exists.

**Generating narration audio**: `tools/tts.py` (from the voice-of-the-fathers
repo) synthesizes a book's markdown into an MP3 via the InWorld TTS API.

```sh
INWORLD_API_KEY=… python3 tools/tts.py _books/<author-slug>/<book-slug>.md
```

Requires `requests` (system python3 has it), `ffmpeg`, and the
`INWORLD_API_KEY` env var. It parses `## Chapter` headings, synthesizes
≤2000-char chunks with the voice given by `--voice-id` (default Graham),
and writes the MP3 to `assets/sounds/<author-slug>/<book-slug>.mp3` —
mirroring the input path, which is exactly where the book layout's
auto-detection looks. So the full recipe for a new book with audio:
create `_books/<author-slug>/<book-slug>.md` (slugged paths — the script
and the URL/audio conventions all depend on it), run the script, and the
player appears on the page automatically.

New sections should: get a nav entry in `_data/navigation.yml`, a
`<section>-page` body class, cards on the section home, and clean reading
pages — mirroring the existing sections.

## Known theme/Foundation quirks (already fixed — keep the fixes)

- Foundation adds `margin-bottom` to `<button>` elements, which breaks
  flex-column spacing (`.book-tool { margin: 0 }`).
- Foundation's global `p { font-size: 1rem }` defeats font-size inheritance —
  scaled content (Aa text-size toggle, section body 16px) needs
  `.<name>-content p { font-size: inherit }`.
- The theme decorates blockquotes with 80px `»` `«` guillemets — replaced
  with a gold left rule.
- `p { hyphens: auto }` hyphenates card teasers — disabled on
  `.author-card-body p`.
- Foundation's print styles append each link's URL in parentheses after it —
  suppressed on section pages.
- The `#up-to-top` footer arrow needs explicit print hiding.

## Print layout

Print is important to this site. Rules live in `@media print` in
`custom.css`: hide all chrome (nav, footer, `#up-to-top`, tool rails,
modals, back buttons), 12pt prose, 2cm `@page` margins, and the
`@page @bottom-center "Page N of M"` counter (current Chrome renders it).
Verify print changes by rendering:
`Google Chrome --headless=new --print-to-pdf=<file> --no-pdf-header-footer
<url>` and extracting text via macOS PDFKit (`osascript -l JavaScript`).

## Deployment

Pushing to `main` triggers `.github/workflows/pages.yml` (Jekyll 4.3 build →
`actions/deploy-pages`). Repo Pages source is set to GitHub Actions. Watch
with `gh run watch`. Gemfile.lock is committed with the Linux platform.
`JEKYLL_ENV=production bundle exec jekyll build` for local production
builds.

## Conventions

- **Never commit or push without explicit user instruction.** The user
  reviews and requests commits individually.
- The user can't be shown screenshots and this model can't view images —
  verify layout changes empirically: headless Chrome `--dump-dom` with
  `--virtual-time-budget` (inject a temporary script that writes
  measurements into a `data-` attribute, then grep the DOM; remove it
  afterward). Headless Chrome does run client-side JS (RefTagger etc.).
- The user iterates on design by looking at the running site and asking for
  tweaks — expect several rounds, keep changes small, and ask when a
  decision is ambiguous.
- Theme overrides always get a header comment explaining the divergence
  from upstream, so future re-syncs are possible.
