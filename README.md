# Enigma Machine — Complete Reference (site)

The deployment for the **Enigma Machine — Complete Reference**, the full HTML reference
guide for the [Texas Tech Enigma Encryption Typewriter project](https://github.com/deosgracius/Texas-Tech-University---Enigma-Encryption-Typewriter-Project)
(an Enigma I cipher embedded in a Brother SX-4000 typewriter on a TI MSP432E401Y).

**Live:** https://enigma-reference.fly.dev/

## What this repo is

A single static page (`index.html`) served as a tiny container, plus a small live
**page-view counter** backed by Supabase.

| Piece | Role |
|---|---|
| `index.html` | The complete reference document (self-contained: inline CSS/JS, Google Fonts) |
| `Dockerfile` | `nginx:alpine` serving the page on port 80 |
| `fly.toml` | Fly.io app config — scales to zero when idle |

## Stack

- **Hosting:** [Fly.io](https://fly.io) — `nginx:alpine` static container, `auto_stop_machines = "stop"` + `min_machines_running = 0` so it costs ~nothing when idle (first visit after idle has a ~1–2 s cold start).
- **View counter:** [Supabase](https://supabase.com) — the page calls a `increment_page_view()` Postgres function via the public *publishable* key. Row Level Security is enabled and the anon role can only call the function, never read or write the table directly. No personal data is stored — only an integer per page.

## Deploy / update

```bash
# edit index.html, then:
flyctl deploy --remote-only
```

(`flyctl` authenticated as the app owner; the app is `enigma-reference`.)

## Notes

- The reference document also lives in the firmware repo; this repo is the deployable
  copy. Keep `index.html` in sync if you edit the firmware-repo copy.
- The Supabase publishable key embedded in `index.html` is safe to expose by design —
  it is the client-side anon/publishable key, protected by Row Level Security.
