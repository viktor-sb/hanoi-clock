# Hanoi Clock

A tiny single-page web app that shows the **current time in Hanoi**
(timezone `Asia/Ho_Chi_Minh`, UTC+7), updating every second. It's one
self-contained `index.html` (inline CSS + JS, no build step, no
dependencies) served by nginx.

## Run with Docker

```bash
docker build -t hanoi-clock .
docker run --rm -p 8080:80 hanoi-clock
```

Then open http://localhost:8080 — it serves the live Hanoi time.

## Files

- `index.html` — the whole app (clock + date, `Intl.DateTimeFormat` with `timeZone: 'Asia/Ho_Chi_Minh'`).
- `nginx.conf` — minimal server block serving `/usr/share/nginx/html` on port 80.
- `Dockerfile` — `nginx:alpine`, copies the page + conf, exposes port 80.
