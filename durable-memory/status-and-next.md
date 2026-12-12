# Status and next steps

The workflow combines ClaudeMock scenario coverage, a pinned miniplayer path, and locally runnable suite controls. Compatibility with moving lmctl versions varies by tier.

- T1 skips when lmctl lacks the miniplayer provider. Keep the pinned coverage in view when changing the matrix or runtime setup. See [T1 provider compatibility](t1-provider-compatibility.md).
- The ported suite run is advisory while published lmctl lags the vendored tests. The current [allowlist](../suites/mono-test/allowlist.json) contains entries that expired on 2026-11-30. Recheck the suites against published lmctl, refresh any still-needed entries, and remove the advisory flag once the versions align. See [vendored suite policy](vendored-suite-policy.md).
- The [README](../README.md) lists Windows runs and a second compatibility compiler slot as gaps. It also documents live and source-dependent cases outside the current portable suite. Current hosted CI results and branch protection are unknown from the checkout.
