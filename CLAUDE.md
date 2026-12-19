# macbride.me

Conor MacBride's personal website and CV: a Jekyll 4.4 site (Dart Sass) served at https://macbride.me.

## Commands

The Makefile pins Homebrew's Ruby (`/opt/homebrew/opt/ruby/bin/bundle`). Gems install into `vendor/bundle` (gitignored).

- `make install`: install gems. Re-run after Homebrew upgrades Ruby. A `bundle exec` error listing "missing gems" means the gems need rebuilding for the new Ruby. It may add a platform line to `Gemfile.lock`; commit that.
- `make build`: one-off dev build into `_site/`.
- `make serve`: serves on port 80 with livereload. For previews, use the `jekyll` config in `.claude/launch.json` instead, which serves on port 4000.
- `make prod`: production build (`JEKYLL_ENV=production`) into `_site/`.

There are no tests. To check a change, build it and look at the result in the preview browser.

## Deployment

- `.github/workflows/pages.yml` builds the site on every push to any branch, so a failed run means a broken build. Only pushes to `main` deploy to GitHub Pages. **Pushing to `main` publishes the live site, so ask first.**
- CI uses Ruby 4.0 on Linux. `Gemfile.lock` must keep the `x86_64-linux` platform. After `bundle update`, check it's still listed; if not, add it back with `bundle lock --add-platform x86_64-linux`.
- GitHub's own Jekyll can't be used because it doesn't run the custom plugins in `_plugins/`.
- The old `gh-pages` branch and the `_live/` worktree from the previous manual publish flow are no longer used.
- The footer copyright year is set at build time (`"now" | date: "%Y"`), so the first push of each year updates it. To update it without a content change, re-run the workflow from the Actions tab.

## Content model

Most edits are front matter in a collection. Dates are ISO (`YYYY-MM-DD`).

| Collection | Shows on | Key fields |
|---|---|---|
| `_experience/` | CV (right column), home page | `start`, `date` (end), `organisation`, `role`, `homepage`, `noexpand` |
| `_education/` | CV (left column), home page | same as experience |
| `_volunteering/` | CV (right column) | same as experience |
| `_publications/` | `/publications/`, plus inside the PhD entry | `context`, `date`, `journal`, `title`, `authors`, `leading_author`, `publisher`/`ads`/`arxiv`/`github` |
| `_talks/` | inside the PhD entry | `context`, `date`, `group`, `title`, `duration`, `project`/`paper`/`slides`/`recording` |
| `_posts/` | `/blog/` | `layout: post`, `title`, `excerpt` (HTML), `permalink`, `mathjax` |

The experience, education and volunteering conventions are implemented in `_plugins/generate_grouped_entries.rb`:

- Entries are **grouped by `organisation`**, so several roles at one employer render as one block. `organisation: n/a` hides the organisation heading.
- `date` is the **end** date. A year above ~2128 (the convention is `9999-MM-01`) renders as "Present". Entries sort by `date` descending, so the month in `9999-MM` orders current roles among themselves.
- Entry bodies are Liquid then Markdown, so includes such as `{% include icons/github.svg %}` and `{% include publications.html context="phd" %}` work inside them.
- `noexpand: true` (set on every experience and volunteering entry) collapses the entry behind "Read more" below the 961px two-column breakpoint and always shows it in full above it. This is pure CSS, in `_sass/_expander.scss`.
- `homepage: true` shows the group on the home page's left column. Defaults for each collection are set in `_config.yml`.

Other pieces:

- `index.html`: the home page bio text, written in Markdown.
- `_layouts/cv.html`: CV page structure, including the hard-coded Certifications badges (images in `assets/images/`).
- `_plugins/external_links.rb`: automatically adds `target="_blank" rel="noopener noreferrer"` to external links, so templates don't need to.
- Styles: `assets/css/styles.scss` is the only stylesheet and just `@use`s the partials in `_sass/`, one per area (`_base`, `_header`, `_layout`, `_entries`, `_expander`, `_pages`), each with its own responsive rules.
  - `_tokens.scss` holds fonts, sizes and the named breakpoints, with `from()`/`below()` media-query mixins. Use these instead of raw pixel widths.
  - `_colors.scss` holds every colour as a CSS custom property, light and dark. Add new colours there rather than as literals.
  - Pages other than the home page get `<header class="compact">`, which becomes a one-line bar on narrow screens.
- `cv.pdf` is a separately maintained PDF. When CV content changes, remind Conor it may need updating too.

## Conventions

- British English (`locale: en_GB`): "organisation", "specialising".
- Commit messages are short, imperative, sentence case ("Add Azure Certification").
