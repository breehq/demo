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

## About

This repository exists purely as a test fixture, so it is safe to explore and
change. See `.bree/environments/` for the environment definitions.
