# Demo app

Counts widgets in the `demo` database (`count.sh`), and serves a page
rendered from it at http://127.0.0.1:8080/cgi-bin/widgets (`www/`).

`server start` is the environment's warm step: it starts the server in the
background and checks the page. It runs as `/opt/demo/server` (the `app`
step copies `app/` there) and serves `/workspace/app/www` if present, else
the `www/` beside it. Any other subcommand prints usage and exits 2.
