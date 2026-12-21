# FreeClaudeCodeService

Runs the upstream [free-claude-code](https://github.com/Alishahryar1/free-claude-code) proxy (AGPL-3.0, Python 3.14.10) on port 29657. One port serves the API (`/v1/messages`, `/v1/chat/completions`, `/v1/responses`, `/v1/models`) and the admin page (`/admin`).

## Rules

- Never modify upstream code. AGPL: a patched copy served on a network needs its source offered. Install only the released package (`Dockerfile`, `FCC_VERSION`).
- State lives in `data/.fcc` (`HOME=/data`; upstream has no path override). Never read or print `data/`. Provider keys and Proxy Authentication are set in the upstream admin page, not `.env`.
- Upstream's admin page accepts loopback clients only and has no `/health`. `fcc_proxy` (nginx) shares the `fcc` network namespace so it can reach both, which makes the admin page reachable from the LAN without sign-in. Keep `/admin` closed unless `FCC_ADMIN_OPEN=on`, and keep `/v1` open only after Proxy Authentication is on.
- ServiceHub: `GET /health` is answered by nginx from upstream's status route. `extra_hosts` on the app service. Relative URLs only; if the admin page breaks under `/s/<id>/`, use `new_tab` in the hub.
- The Deploy menu copies `Dockerfile`, `docker-compose.yml` and `nginx.conf.template` only. Never copy `.env` or `data/`.
- Not verified yet (no image built, no run): the admin page under a prefix, `/health` through nginx, the `/v1/models` row shape, and whether Proxy Authentication is enforced.
