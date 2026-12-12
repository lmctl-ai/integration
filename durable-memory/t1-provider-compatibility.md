# T1 provider compatibility

T1 exercises lmscript through lmctl's miniplayer provider and ACP, with lmmock serving the HTTP API. The lmctl 0.2.450 entry in [versions.lock](../versions.lock) retains this provider path.

Commit `8b79b55` records that lmctl 0.2.521 and later dropped the miniplayer provider and that the available lmplayer provider uses OpenCode. The project removed its lmplayer shim and added an explicit capability check to the [AI scenario](../scenarios/t1-lmmock-ai/run.sh) and the [failure-mode scenario](../scenarios/t1-lmmock-modes/run.sh). Both report a skip when the required provider is absent.
