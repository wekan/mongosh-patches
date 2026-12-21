# Failed-build manifest fixture

The `packages/cli-repl/package.json` and compressed root `package-lock.json`
are copied unchanged from `mongodb-js/mongosh` commit
`b2ae6251aeeb89787be8ac46be545f094569dbad`, the source commit that failed
the December 21, 2026 Release All build. They retain the new Atlas API
workspace dependency so the telemetry-removal patch is tested against that
manifest and lockfile shape.

The remaining upstream files used by the patch test come from the earlier
fixtures. The upstream `LICENSE` is included in the base fixture.
