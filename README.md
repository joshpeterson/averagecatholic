# averagecatholic.com

Jekyll site for **averagecatholic.com**, built on the
[Feeling Responsive](https://phlow.github.io/feeling-responsive/) theme
(pulled in as a remote theme) and deployed to GitHub Pages via GitHub Actions.

Planned structure:

- `/` — homepage
- `/fathers/` — Voice of the Fathers (imported from `~/code/voice-of-the-fathers`)
- `/shorts/` — Bible Shorts (imported from `~/code/blaise`)

## Local development

```sh
./serve.sh
```

Then open <http://localhost:4000>. The script runs Jekyll with the dev
config overlay (`--config _config.yml,_config_dev.yml`) and livereload —
the overlay points `url` and `urlimg` at localhost so styles, the header
image, and links all work locally.

**Don't prefix the dev server with `JEKYLL_ENV=production`** — that's
only for production builds (`JEKYLL_ENV=production bundle exec jekyll
build`). Serving with it makes every page link to
`https://averagecatholic.com`, so the local site renders unstyled.

Config changes (`_config.yml`, `_config_dev.yml`) require a restart;
content, layout, and data-file changes reload automatically.

## How the theme works

The theme is not committed to this repo — `remote_theme: Phlow/feeling-responsive`
in `_config.yml` downloads it at build time (works locally and on GitHub Actions).
Because a remote theme's `_config.yml` and `_data/` are not merged into your
site, this repo carries its own copies of the keys and data files the theme
needs:

- `_config.yml` — all theme settings (URLs, logo, favicons, defaults…)
- `_data/navigation.yml` — top navigation bar
- `_data/socialmedia.yml`, `_data/services.yml`, `_data/network.yml` — footer menus
- `_data/language.yml` — UI strings
- `_data/authors.yml` — author info for post metadata

To override a layout or include, copy it from
[the theme repo](https://github.com/Phlow/feeling-responsive/tree/gh-pages)
into this repo at the same path (e.g. `_includes/_footer.html`) and edit it —
your copy wins. To rebrand, drop your own `logo.png` and favicons into
`assets/img/`. Theme docs:
<https://phlow.github.io/feeling-responsive/documentation/>

## Deployment

Pushing to `main` triggers `.github/workflows/pages.yml`, which builds with
Jekyll 4.3 and deploys to GitHub Pages. The repo must have
**Settings → Pages → Build and deployment → Source: GitHub Actions**.

## Custom domain (averagecatholic.com)

The domain is registered at Squarespace. When you're ready to go live:

1. In the GitHub repo: **Settings → Pages → Custom domain** → `averagecatholic.com`
   (the `CNAME` file at the repo root already declares it).
2. In Squarespace DNS settings for `averagecatholic.com`:
   - `A` records for `@` pointing to GitHub Pages:
     `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`
   - `CNAME` record for `www` → `joshpeterson.github.io`
3. Wait for DNS to propagate, then enable **Enforce HTTPS** in repo settings.
   GitHub provisions the certificate automatically once DNS resolves.
