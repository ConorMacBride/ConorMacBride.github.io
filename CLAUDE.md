# macbride.me

Conor MacBride's personal website and CV: a Jekyll 4.2 site served at https://macbride.me.

## Commands

The Makefile pins Homebrew's Ruby (`/opt/homebrew/opt/ruby/bin/bundle`). Gems install into `vendor/bundle` (gitignored).

- `make install`: install gems. Re-run after Homebrew upgrades Ruby. A `bundle exec` error listing "missing gems" means the gems need rebuilding for the new Ruby. It may add a platform line to `Gemfile.lock`; commit that.
- `make build`: one-off dev build into `_site/`.
- `make serve`: serves on port 80 with livereload. For previews, use the `jekyll` config in `.claude/launch.json` instead, which serves on port 4000.
- `make publish`: production build (`JEKYLL_ENV=production`) into `_live/`.

There are no tests. To check a change, build it and look at the result in the preview browser.

## Deployment

- GitHub Pages serves the **`gh-pages`** branch as-is (legacy build, no Actions). The custom plugins in `_plugins/` would not run under GitHub's own Jekyll, so the site is always built locally.
- `_live/` is a **git worktree checked out on `gh-pages`**. Do not delete it or replace it with a plain directory.
- To release, commit on `main`, then `make publish`, then commit in `_live/` with the same message, then push both branches. Pushing publishes the live site, so ask first.
- The footer copyright year is set at build time (`"now" | date: "%Y"`). Each new year needs a republish.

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
- Entry bodies are Liquid then Markdown, so `{{ site.gh }}` (GitHub icon) and `{% include publications.html context="phd" %}` work inside them.
- `homepage: true` shows the group on the home page's left column. Defaults for each collection are set in `_config.yml`.

Other pieces:

- `index.html`: the home page bio text, written in Markdown.
- `_layouts/cv.html`: CV page structure, including the hard-coded Certifications badges (images in `assets/images/`).
- `_plugins/external_links.rb`: automatically adds `target="_blank" rel="noopener noreferrer"` to external links, so templates don't need to.
- Styles live in `_sass/main.scss` and `_sass/navbar.scss`. The files in `assets/css/` only import them.
- `cv.pdf` is a separately maintained PDF. When CV content changes, remind Conor it may need updating too.

## Conventions

- British English (`locale: en_GB`): "organisation", "specialising".
- Commit messages are short, imperative, sentence case ("Add Azure Certification").
