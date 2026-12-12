# Vendored suite policy

The project ports the mockable part of the private lmctlhq/lmctl-mono-test suite into public Actions. The upstream inventory classifies entries that need live vendors, private infrastructure, or a source checkout. The source revision and reproducible vendoring procedure are recorded in [SOURCE.md](../suites/mono-test/SOURCE.md).

The [runner](../suites/mono-test/run.mjs) isolates each suite's environment. A known failure requires a suite name, failure substring, reason, owner, and expiry in the [allowlist](../suites/mono-test/allowlist.json). Expired matches fail, and unused entries on passing suites are reported.

Commit `8622403` records the decision to make the ported-suite workflow step advisory after 19 of 39 vendored suites failed against published lmctl 0.2.519. The [workflow](../.github/workflows/e2e.yml) still gates on the broken-bin control, which checks that suites fail when lmctl exits successfully without producing output.
