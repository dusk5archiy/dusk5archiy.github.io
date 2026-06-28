# My Tutorial Site

A tutorial site built with [Typst](https://typst.app) and [Jekyll](https://jekyllrb.com), deployed to GitHub Pages.

## Project structure

```
src/
  theme.yml         ← active theme name (must match a folder in src/themes/)
  config.yml        ← Jekyll site configuration
  index.typ         ← home page
  posts/            ← tutorial pages (.typ files)
  themes/
    dark/           ← dark theme (layout.html + style.css)
    light/          ← light theme (layout.html + style.css)
scripts/
  build.sh          ← runs generate.py then jekyll build
  generate.py       ← generates all dynamic files into tmp/
  serve.sh          ← preview docs/ over HTTP
  list-themes.py    ← list themes available in src/themes/
docs/               ← built site output (GitHub Pages source)
tmp/                ← generated files (not committed)
```

## First-time setup

```bash
bash scripts/install.sh
```

The install script uses `sudo` to install Jekyll and Typst via apt/snap.

## Building the site

```bash
scripts/build.sh
```

Output is written to `docs/`. Preview locally with:

```bash
scripts/serve.sh         # default port 8080
scripts/serve.sh 3000    # custom port
```

Then open `http://localhost:8080` in your browser.

## Adding a lesson

1. Create `src/posts/03-your-topic.typ` using an existing post as a template
2. Add an entry to the `PAGES` list in `scripts/generate.py`
3. Add a link to the lesson in `src/index.typ`
4. Run `scripts/build.sh`

## Themes

List available themes:

```bash
python3 scripts/list-themes.py
```

Switch themes by editing `src/theme.yml`:

```yaml
theme: light
```

Then run `scripts/build.sh`. No reinstall needed — themes are local files.

## Adding a theme

Create a new folder under `src/themes/` with two files:

```
src/themes/my-theme/
  layout.html   ← Liquid layout ({{ content }} is where the page body goes)
  style.css     ← stylesheet (linked automatically by layout.html)
```

Then set `theme: my-theme` in `src/theme.yml` and run `scripts/build.sh`.

## Deploying

Push to the `main` branch. GitHub Actions (`.github/workflows/deploy.yml`) will build and deploy automatically to GitHub Pages.

Make sure GitHub Pages is configured to deploy via **GitHub Actions** in your repository settings.
