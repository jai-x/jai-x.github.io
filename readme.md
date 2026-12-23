# jai.moe

My personal site: posts, projects and ideas.

## Setup

Install Ruby with `mise` (or any `.tool-versions` manager), then `bundle install`.

## Running

- `./run`: build with drafts, serve on http://localhost:8001, rebuild on change
- `./run generate`: build the production site into `www/`
- `./run serve`: serve `www/` only
- `bundle exec rubocop`: lint

## Structure

- `site.yml`: site name, nav links and dev server port
- `content/`: posts (`posts/*.md`), `projects.md` and `ideas.md`
- `public/`: copied as-is into `www/` (css, fonts, favicon, `misc/` pages)
- `src/`: `website.rb` (build + serve), `pages.rb` (the page list), `pages/` and `components/` (Phlex)
- `www/`: build output, not committed
