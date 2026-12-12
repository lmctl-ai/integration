# Overview

lmctl-ai/integration exercises installed lmctl, lmscript, and host artifacts through reusable GitHub Actions and mock-backed tests. It installs lmctl from npm, verifies host release assets against their published checksums, and builds miniplayer from a pinned source commit.

- [Setup action](../actions/setup/action.yml) installs the requested tools. [Reuse check](../.github/workflows/reuse-check.yml) exercises the action and the reusable workflow as downstream callers use them.
- [End-to-end workflow](../.github/workflows/e2e.yml) plans the matrix from inputs and [versions.lock](../versions.lock), then runs setup, scenario, and suite checks. The default matrix includes moving tags alongside pinned inputs.
- [Scenarios](../scenarios/) use ClaudeMock for T0 and miniplayer over ACP with lmmock for T1. The [scenario runner](../scripts/run-scenario.sh) makes a fresh copy and isolates local state.
- [Vendored mono-test suites](../suites/mono-test/SOURCE.md) exercise the installed lmctl. The [inventory](../suites/mono-test/inventory.tsv) records the upstream entries and their dispositions.
