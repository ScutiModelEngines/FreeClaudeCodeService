# FreeClaudeCodeService

[free-claude-code](https://github.com/Alishahryar1/free-claude-code) is a local proxy that puts 60+ model providers (NVIDIA NIM, OpenRouter, Groq, Cerebras and more) behind Anthropic, OpenAI and Gemini endpoints. This service runs it in Docker on port `29657`. It is a FreeModels source in ClaudeBridge.

## Run

```
docker compose up -d --build
```

1. Set `FCC_ADMIN_OPEN=on` in `.env`, then `docker compose up -d`.
2. Open `http://<host>:29657/admin`. Add your provider keys and turn **Proxy Authentication** on (set a token).
3. Set `FCC_ADMIN_OPEN=off` and restart. The admin page has no sign-in through this port, so keep it closed when not in use.
4. In ClaudeBridge, save a FreeClaudeCode connection with `http://<host>:29657` and that token.

`FCC_VERSION` pins an upstream release at build time. Data lives in `data/.fcc`.

## Notes

- Free-tier limits belong to each upstream provider and change. The model list carries no price, so ClaudeBridge treats these routes as unverified until you opt in.
- Upstream is AGPL-3.0-only. This service runs the released package unmodified.
