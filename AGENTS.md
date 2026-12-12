# AGENTS.md

Integration tests of published lmctl-ai artifacts (npm `@lmctl-ai/lmctl`, lmmock, miniplayer). See `README.md` for the reusable action and workflow.

## Relationships

```repo-map
repo: lmctl-ai/integration
depends_on: lmctlhq/lmctl-mono-test
tests: lmctl-ai/lmctl, lmctl-ai/lmmock, lmctl-ai/miniplayer
```

- Small repo: no durable-memory directory; this file and `README.md` are the memory.
- Inputs are pinned in `versions.lock`; `latest` and `staging` legs run beside the pin.
- Local checks: `bash tests/scenario-controls.sh`, `bash tests/suite-controls.sh`, `bash tests/setup-selftest.sh`.
- `suites/mono-test` is vendored from the private lmctl-mono-test (`SOURCE.md`). Known skew against the published lmctl belongs in `suites/mono-test/allowlist.json` with owner and expiry. The ported-suites step in `e2e.yml` is advisory (`continue-on-error`) while the published lmctl lags the vendored tests; remove that flag once they match.
- Never commit secrets. Do not force-push.
