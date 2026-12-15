# demo

A small app that [Bree](https://github.com/breehq/bree)'s end-to-end tests
run against. Its environments are in `.bree/environments/`:

- **`demo`**: PostgreSQL from its official image, seeded in a cached step
  that keeps its data, and a page rendered from it, served in the workspace
  by the warm stage. The seed step is keyed only on `db/`, so changing the app
  doesn't reseed.
- **`secrets`**: a build step that reads a mounted secret, and one that
  fetches through the builder's egress proxy, which adds a credential the
  step never holds.

The home repo's `bin/dev smoke` builds `demo` and asks Bree for a task here
that fetches the page.

## The `/cgi-bin/widgets` page

- **Served by** BusyBox `httpd` on `127.0.0.1:8080`, started with
  `app/server start`.
- **Handled by** the shell CGI script `app/www/cgi-bin/widgets`.
- **Renders** an inline HTML page with an `<h1>` with the widget count and a
  `<ul>` of the first 3 widget names.
- **On failure**: if the count query fails, it returns plain-text
  `500 no database`.
- **Data** comes from the PostgreSQL `demo` database (seeded by
  `db/seed.sql` with 50,000 rows) via `psql`.
