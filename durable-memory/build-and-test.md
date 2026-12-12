# Build and test

The local checks are shell scripts run from the repository root. GitHub Actions installs the matrix artifacts before running controls that need lmctl.

| Command | What it checks | Local result |
| --- | --- | --- |
| `bash tests/setup-selftest.sh` | Setup downloads, checksum failures, tag errors, and miniplayer pin validation. It uses a fake `gh` and real npm for the unknown lmctl version. | Passed. |
| `bash tests/suite-controls.sh` | Suite result handling, allowlist expiry, and fault-injection controls. | Passed. |
| `bash tests/scenario-controls.sh` | Scenario baselines and deliberate failures. It needs lmctl and lmscript on PATH. T1 also needs lmmock, miniplayer, `INTEGRATION_ASSETS_LMMOCK`, and a compatible lmctl provider. | T0 passed with lmctl 0.2.522-dev.258bb37a. T1 was skipped with lmmock and miniplayer absent from PATH. |

The [workflow](../.github/workflows/e2e.yml) runs scenarios by tier with `bash scripts/run-all-scenarios.sh t0` and `bash scripts/run-all-scenarios.sh t1`. It runs the vendored suites with `node suites/mono-test/run.mjs` and their negative control with `node suites/mono-test/run.mjs --control broken-bin`.
