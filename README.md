# Book Companion

A "fill as you go" reading companion. Track the books you're reading and build up
notes on them as you go — chapters, characters and their relationships, locations,
and a story timeline of events — with a one-click Hardcover.app search to autofill
new books (cover included).

## Features

- **My Library** — the home page. Books are grouped into **Reading / Read / Unread**
  rows, with status filter chips and a sort control (title, author, year, recently
  added).
- **Books** — title, author, year, genres, themes, description, cover image, and a
  reading status with a quick three-way toggle on the book page.
- **Hardcover.app search** — on the "Add a book" page, debounced type-ahead search
  against the Hardcover API autofills the form and downloads the cover.
- **Chapters** — numbered/titled (titles optional), with a description, the
  characters who appear in them (each with a status: present, mentioned,
  introduced, died, departed), linked locations, and their own event timeline.
- **Characters** — role and description, with **relationships** to other characters
  (family, romantic, rival, mentor, …). Relationships are mutual — adding one shows
  it on both characters' pages — and have an inline editable note.
- **Locations** — book-scoped and reusable, linked to chapters and referenced by
  events.
- **Events** — live on chapter timelines, can be tagged with the characters
  involved and a location, and are reorderable. The book page shows a centered,
  horizontally-scrollable **story timeline** (chapters on a central axis, events
  alternating above/below); a character's page shows the events they're tagged in.
- **Notes** — freeform, polymorphic notes attach to chapters, characters, chapter
  appearances, events, and locations. Adding/removing notes updates in place via
  Turbo Streams.

## Tech stack

- Ruby 3.2.2, Rails 8.1
- SQLite (via `sqlite3`)
- Hotwire (Turbo + Stimulus) with `importmap-rails`
- Tailwind CSS (`tailwindcss-rails`)
- Active Storage for cover images (image variants via `image_processing` / libvips)

## Getting started

```bash
bin/setup        # installs gems, prepares the database, and (optionally) starts the server
```

Or step by step:

```bash
bundle install
bin/rails db:prepare   # create + migrate
bin/rails db:seed      # optional sample data
bin/dev                # starts the web server + Tailwind watcher
```

Then open **http://localhost:8069** (the project's configured port).

### Configuration

Hardcover search is optional. To enable it, set your API token (from
<https://hardcover.app/account/api>) in a `.env` file in the project root:

```
HARDCOVER_API_TOKEN=your_token_here
```

`.env` is loaded automatically in development/test and is gitignored. Without a
token, the "Add a book" page simply hides the search box and you fill the form
manually.

Cover image variants need libvips:

```bash
brew install vips
```

## Tests

```bash
bin/rails test
```

## Deployment

Configured for container deploys with [Kamal](https://kamal-deploy.org)
(`config/deploy.yml`) and a production `Dockerfile`.
