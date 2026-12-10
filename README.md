# Herbarium

A quiet Jekyll theme for writing, with botanical plates. Semantic HTML, one plain CSS file, no JavaScript. Works on GitHub Pages as-is, using only the plugins GitHub Pages supports (`jekyll-feed`, `jekyll-seo-tag`, `jekyll-sitemap`).

- Fluid layouts that stack on small screens without breakpoints; media queries only add margin notes on wide screens.
- Light and dark mode from `prefers-color-scheme`.
- Margin notes (sidenotes), kramdown footnotes, pull quotes, drop caps with `initial-letter` where supported.
- Hand-drawn style SVG plates that follow the colour scheme (`currentColor` + CSS custom properties).
- Archive grouped by year, a topics page built from tags, RSS, sitemap and SEO tags.

## Publish on GitHub Pages

### Option A — use this repo as your site (simplest)

1. Create a repository named `YOUR-USERNAME.github.io` (or any name for a project site).
2. Upload or push the contents of this folder to it.
3. In `_config.yml`, set `title`, `description`, `author` and `url` (`https://YOUR-USERNAME.github.io`). For a project site, also set `baseurl: "/REPO-NAME"`.
4. On GitHub: **Settings → Pages → Build and deployment → Deploy from a branch**, branch `main`, folder `/ (root)`.

Your site appears at the URL shown on that page within a minute or two.

### Option B — use it as a remote theme

Keep the theme in its own repo (`YOUR-USERNAME/jekyll-theme-herbarium`), then in your site's `_config.yml`:

```yaml
remote_theme: YOUR-USERNAME/jekyll-theme-herbarium
plugins:
  - jekyll-remote-theme
  - jekyll-feed
  - jekyll-seo-tag
  - jekyll-sitemap
```

Copy `index.md`, `writing.md`, `topics.md`, `plates.md`, `about.md` and `404.html` into your site and adjust them. Layouts and includes come from the theme; any file you put in your own `_includes/` or `_layouts/` overrides the theme's.

## Run it locally

```sh
bundle install
bundle exec jekyll serve
```

Then open <http://localhost:4000>.

## Writing

Posts go in `_posts/` as `YYYY-MM-DD-slug.md`:

```yaml
---
title: On soil as a relation, not a resource
description: One sentence shown under the title and in lists.
kind: Essay              # shown as a label: Essay, Note, Field note…
tags: [Soil, Care]       # appear on the Topics page
drop_cap: false          # optional, turns the drop cap off
plate:                   # optional drawing above the text
  name: plantain         # an SVG in _includes/plates/
  number: III
  latin: Plantago lanceolata
  common: Ribwort plantain
---
```

**Margin note** — inline, straight after the sentence (and after any footnote marker):

```liquid
…taking part in it.[^1]{% include sidenote.html text="A note, *markdown* allowed." %}
```

**Footnotes** — standard kramdown: `[^1]` in the text, `[^1]: The note.` at the end.

**Pull quote** — a blockquote followed by `{: .pullquote}` on the next line.

## Plates

Three drawings ship with the theme: `fern`, `umbel` (wild carrot) and `plantain`. To add your own:

- **SVG**: save it as `_includes/plates/NAME.svg`. Use `stroke="currentColor"` so it follows light/dark mode; give filled leaf shapes `class="lf"` to use the theme's leaf tint.
- **Image** (a scan of a drawing): put it in `assets/plates/` and use `image: /assets/plates/oak.png` and `alt: …` instead of `name`.

In any page: `{% include plate.html name="fern" number="I" latin="Polypodium vulgare" common="Common polypody" %}`.

## Customising

In `_config.yml`:

- `navigation` — header links, in order.
- `herbarium.accent` / `herbarium.accent_dark` — the accent colour in light and dark mode.
- `herbarium.footer_text` (markdown) and `herbarium.footer_links`.
- `herbarium.words_per_minute` — for the reading time.

All colours, fonts and measures are custom properties at the top of `assets/css/herbarium.css`.

Fonts (Newsreader, Instrument Sans) load from Google Fonts in `_includes/head.html`. To self-host, download the files into `assets/fonts/`, add `@font-face` rules to the CSS and remove the Google Fonts links.

## Licence

MIT
