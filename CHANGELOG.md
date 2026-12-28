# Platforms

- [Releases](https://github.com/wekan/mongosh-patches/releases)
- [Upstream mongosh](https://github.com/mongodb-js/mongosh)
- [Node runtimes](https://github.com/wekan/node-patches/releases)
- [Build design](docs/Design/How-the-build-works.md)

<details>
<summary>Version</summary>

The release tag is `main-` plus the first 12 characters of the resolved upstream
main commit SHA. Each archive records that one
JavaScript bundle and an independently checksum-verified Node runtime from the
newest node-patches release.

</details>

# TODO Later

<details>
<summary>Carried to a future release.</summary>

- Build and test target-native optional addons for Kerberos, client-side field
  encryption, keychains and machine identity on every additional Node port.

</details>

# Upcoming mongosh-patches release

- [Sign the Node runtime and notarize macOS mongosh packages while retaining the tarball format](https://github.com/wekan/mongosh-patches/commit/20c15ce393743f26bafb3de2a03e4dabb37c2bdc). Thanks to xet7.
- [Group Release All and Release All Missing under menu 6 on Unix and Windows](https://github.com/wekan/mongosh-patches/commit/76cb553a917eebb4702aab9fdf23d223de1fc39f). Thanks to xet7.
- [Add a Setup menu and `git-pull` and `git-push` commands to both build scripts](https://github.com/wekan/mongosh-patches/commit/8f13b3f760e1f71c65bbf5e587d0f9f1246416d8). Thanks to xet7.

# main-b2ae6251aeeb 2026-12-21 mongosh-patches release

**In short:** the telemetry removal now applies to upstream **b2ae625**, whose
new **Atlas API** workspace and dependency changes shifted the patch context.
The patch preserves caller-invoked Atlas API support while excluding
background telemetry.

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/f08cdba81869465f645ff2f59a664a6df3a6e471">Refresh telemetry removal for upstream mongosh b2ae6251aeeb</a>. Thanks to xet7.</summary>

Upstream b2ae6251aeeb added the `@mongosh/atlas-api` workspace and changed
dependency context in `package-lock.json`, so the prior telemetry patch stopped
applying. The refreshed patch removes only telemetry dependencies and preserves
`@mongosh/atlas-api`. The regression fixture captures the exact failed-build
CLI manifest and lockfile. Source URL review records the Atlas Admin API host
as an explicit service-account endpoint, not a background reporter. The
exact-source bundle build, bundle telemetry audit and runtime smoke test passed.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/0589582351fb04d3b3bd51665c24acfa0571ea49">Keep the patched mongosh CLI manifest valid JSON</a>. Thanks to xet7.</summary>

Remove the full native machine-ID entry from the CLI build
configuration. The exact upstream revision `cf96b853d3ec` built locally
with Node.js 26 and npm 12.0.2, passed the bundled telemetry runtime
check, and reported version `2.14.4-main.cf96b853d3ec`.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/b4d60bccb9144cfeb6791bec4e77a74a5a33c006">Refresh telemetry removal for upstream mongosh cf96b853d3ec</a>. Thanks to xet7.</summary>

The release source patch now applies to upstream cf96b853d3ec. The
refreshed patch removes the CLI's direct native machine-ID dependency
and leaves device identification disabled. The exact upstream source
passed patch checksum verification and the source audit.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/0ed14c183aa572c6d073d6ad6a291f8abadd17b5">Refresh telemetry removal for upstream mongosh 5f74d57f1797</a>. Thanks to xet7.</summary>

The build of upstream 5f74d57 stopped at prepare-source and published nothing:
upstream released @mongosh/cli-repl 2.14.3 with autocomplete and editor 5.9.12,
next to the lines the patch removes, so the manifest and lockfile hunks stopped
applying. The removals are unchanged - the same three telemetry packages, 39
lockfile and 9 manifest lines - and the patch is regenerated from 5f74d57 with
the same 21 files. The test overlay is 5f74d57's manifest and lockfile, on
which the previous patch fails the patch tests; a fresh checkout passes the
checksum, the patch and the telemetry audit, and the bundle built from it
reports its version and passes the bundle telemetry audit and runtime test.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/aff9e5cb7a6f722fefa74545faaebbf0b704292a">Refresh telemetry removal for upstream mongosh d9a50bfea8ef</a>. Thanks to xet7.</summary>

The build of upstream d9a50bf stopped at prepare-source and published nothing:
upstream moved cli-repl to the scoped
@mongodb-js/macos-export-certificate-and-key next to the lines the patch
removes, so the manifest and lockfile hunks stopped applying. The removals are
unchanged - the same three telemetry packages, 39 lockfile and 9 manifest
lines - and the patch is regenerated from d9a50bf with the same 21 files. The
test overlay is d9a50bf's manifest and lockfile, on which the previous patch
fails the patch tests; a fresh checkout passes the checksum, the patch and the
telemetry audit.

</details>

# main-cf50e9152f91 2026-11-12 mongosh-patches release

**In short:** the telemetry removal applies to upstream **88b5999** and
**80e71bc** again, whose cli-repl dependency updates and version bumps moved
the manifest and lockfile context.

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/3a7b66dad8a1177f05ded61020313f7f120ad61e">Refresh telemetry removal for upstream mongosh 80e71bce9f9c</a>. Thanks to xet7.</summary>

The main-80e71bce9f9c release stopped at prepare-source and published nothing:
upstream bumped cli-repl's @mongosh/* packages next to the lines the patch
removes, so the manifest and lockfile hunks stopped applying. The removals are
unchanged - the same three telemetry packages, 39 lockfile and 9 manifest
lines - and the patch is regenerated from 80e71bc with the same 21 files. The
test overlay is 80e71bc's manifest and lockfile; a fresh checkout passes the
checksum, the patch and the telemetry audit.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/e08b845d022bb3e228a400942046b866b3d71a90">Refresh telemetry removal for upstream mongosh 88b5999946ff</a>. Thanks to xet7.</summary>

Upstream updated cli-repl's dependencies (devtools-proxy-support, mongodb-log-writer
3, the acorn packages, is-recoverable-error inlined) next to the lines the patch
removes, so the manifest and lockfile hunks stopped applying and every build
stopped at prepare-source. The removals are unchanged - the same three
telemetry packages, 39 lockfile and 9 manifest lines - and the patch is
regenerated from 88b5999 with the same 21 files. The inlined
is-recoverable-error.ts has two URLs in comments only, now in the risk
baseline with that reason; the telemetry audit and the patch tests pass.

</details>

# main-a49b3fc93e86 2026-11-01 mongosh-patches release

**In short:** the telemetry removal applies to upstream **a49b3fc** again,
whose generated version bumps moved the manifest and lockfile context, after
**fb48923**, where the redact and build-info packages were renamed, and
**def034d** (mongosh 2.14.0).

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/7ae56fd">Refresh telemetry removal for upstream mongosh a49b3fc93e86</a>. Thanks to xet7.</summary>

Upstream's auto-generated version bumps sat next to the lines the patch
removes, so the manifest and lockfile hunks stopped applying and every build
stopped at prepare-source again. The removals are unchanged - the same three
telemetry packages go and nothing is added - and the patch is regenerated from
a49b3fc. The test overlay is a49b3fc's; the patch tests pass on it and the
previous patch fails four, and a fresh a49b3fc checkout applies the patch and
passes the telemetry audit.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/1a4d691">Refresh telemetry removal for upstream mongosh def034db7e5d</a>. Thanks to xet7.</summary>

Upstream moved `@mongosh/autocomplete` and `editor` to 5.9.5, which changed
the context of the manifest and lockfile hunks, and gave `cli-repl.ts` a
`hasTerminalInput` getter deciding which sessions are tracked, so every build
stopped at prepare-source. The same lines are removed, and the getter goes
with the tracking logic it served. The other files' sections are unchanged.
The test overlay is def034d's; the patch tests pass on it and the previous
patch fails four. `prepare-source.sh` on a fresh def034d applies the patch and
passes the telemetry and dependency audits.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/c1d6c73">Refresh telemetry removal for upstream mongosh fb48923a459d</a>. Thanks to xet7.</summary>

Upstream replaced `mongodb-redact` and `mongodb-build-info` with the scoped
`@mongodb-js/` packages, which moved the context of the manifest and lockfile
hunks, so every build stopped at prepare-source again. The same three
telemetry packages are removed; the renamed ones are ordinary dependencies and
stay. A new upstream CI test mock holding a github.com URL as data is recorded
in the source baseline with its reason. The test overlay is fb48923's; the
patch tests pass on it and the previous patch fails four, and a fresh fb48923
checkout applies the patch and passes the telemetry and dependency audits.

</details>

# main-1cbc6e5e9d31 2026-10-22 mongosh-patches release

**In short:** the release workflows use **actions/setup-node** v7.

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/67219d5">actions/setup-node v6 to v7 in both release workflows</a>. Thanks to xet7.</summary>

v7 is an ESM rewrite with manifest-fetch retries and Node version validation.
It no longer exports a dummy `NODE_AUTH_TOKEN`, which nothing here uses,
because these workflows publish nothing to npm. `tests/workflow-logic.sh`
passes.

</details>

# main-60413412c06c 2026-10-22 mongosh-patches release

**In short:** **Cancel workflow** stops a release run: the checks that still
run after a cancel now end on their own.

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/561152e">Cancel workflow stops the run: every job after a cancel has a timeout</a>. Thanks to xet7.</summary>

Both `publish` jobs run on `always()`, which Cancel workflow does not stop,
and had no `timeout-minutes`, so a hung `gh` call could keep a cancelled run
going for GitHub's six-hour default. They now have 30 minutes.
`tests/workflow-logic.sh` fails on a job on `always()` that is a reusable
workflow or has no timeout of 60 minutes or less.

</details>

# main-60413412c06c 2026-10-20 mongosh-patches release

**In short:** builds upstream mongosh `60413412c06c` (2.13.0, a flatted 3.4.3
dependency bump), whose source the telemetry removal applies to unchanged, and
the README says what the release really does: every target builds, and a
changed hash is reported, not fatal.

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/090a58b">README: every target builds, and a changed hash is reported, not fatal</a>. Thanks to xet7.</summary>

The README still said Windows ARM64 and FreeBSD x64 were blocked for want of
node-patches runtimes. node-patches v26.12.0 publishes both, and
main-e9818a9250ab carries all sixteen packages, so that paragraph and its TODO
Later item are gone. It also said new upstream code stops the build. Under the
best-effort policy a changed hash only warns; a new URL, a suspicious keyword or
a known telemetry hash stops it, and the README now says so. Before this
release, `prepare-source.sh` was run locally on upstream `60413412c06c`: both
patch checksums verify, the telemetry removal applies, and the audit passes.

</details>

# main-d8ec778c96d0 2026-10-16 mongosh-patches release

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/d32bf87">Make the telemetry removal apply to upstream mongosh d8ec778 again</a>. Thanks to xet7.</summary>

Upstream commit `d8ec778c96d0` bumped `@mongosh/arg-parser` to 5.6.1 and
`@mongosh/autocomplete` and `editor` to 5.9.3, next to the removed device-id,
get-os-info and native-machine-id dependencies, so the `package-lock.json` and
`packages/cli-repl/package.json` hunks stopped applying and every build failed
in `prepare-source.sh`. The same lines are removed from that source and the
patch regenerated; every other section is byte-identical, and the telemetry
audit passes on the patched source. The fixture overlay is now that commit's
two files; the previous patch fails four of the patch tests on it.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/1f4d6cf">Release All works with a GitHub CLI older than 2.48</a>. Thanks to xet7.</summary>

The release script read the list of earlier releases with
`gh api --paginate --slurp`, and `--slurp` exists only from GitHub CLI 2.48
on. With an older `gh` the release stopped with "unknown flag: --slurp".
`--paginate` alone prints the pages one after another, and `gh_pages()` now
reads them that way. A truncated page is still an error, never a shorter list.
`tests/remoteRelease.test.py` feeds it pages the way `gh` prints them.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/f022711">Make the telemetry removal apply to upstream mongosh 2.13.0 again</a>. Thanks to xet7.</summary>

Upstream commit `291267b46fe0` bumped cli-repl to 2.13.0 and the `@mongosh/*`
workspace packages to 5.9.2. The bumps sit next to the removed device-id,
get-os-info and native-machine-id dependencies, so the `package-lock.json` and
`packages/cli-repl/package.json` hunks stopped applying and the release failed
in `prepare-source.sh`. The same removals were made on that source and the
patch regenerated; all other hunks are unchanged, and the telemetry audit passes
on the patched source. A fixture overlay with the two unchanged upstream files
keeps the patch tests on the newest source; the previous patch fails four of
them.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/07211d3">Attach finished packages even when a release run is cancelled</a>. Thanks to xet7.</summary>

Cancelling Release All or Release All Missing attached no release files at all.
Every attach step now runs under `always()` once its own build step succeeded,
so packages that were finished before the cancel stay on the release. The final
job runs under `always()` once the release-creating job succeeded; it verifies
the attached packages against their checksums, reports the targets that were
not built, and fails only when every package job succeeded and a file is still
missing. Workflow tests pin both conditions, and negative tests reject attach
steps or a final job that cancellation would skip. actionlint passes. Not run
on GitHub.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/c444eed">Attach each package to the release as soon as its job has built it</a>. Thanks to xet7.</summary>

Packages appeared on the GitHub Release only after every target had finished,
because one final job collected all artifacts and uploaded them together. The
bundle job now creates the release and attaches the source manifest, and each
package job attaches its own archive and checksum as its last step through
`releases/upload-release-assets.sh` (`gh release upload --clobber`, retried).
The final job uploads nothing; it downloads each package built in the run from
the release and verifies its checksum. Release All Missing does the same for
repaired targets. Workflow tests require per-job uploads and checksum checks,
and fail on the previous workflows; actionlint passes. Not run on GitHub.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/c4ae8ad">Refresh telemetry removal for upstream lock timestamp fixes</a>. Thanks to xet7.</summary>

Fix the patch application failure in mongosh-patches4 at upstream commit
87266a2d7ed9. Upstream changed the lock timestamp and stale-lock checks in
analytics-helpers.ts; refresh the removal hunk and its checksum. The resulting
no-op analytics implementation is unchanged.

Add the exact upstream source as a fixture overlay and verify rejection of
unreviewed analytics changes without partial patching. All workflow tests pass;
the full failed source tree accepts the patch and passes its 478-file fingerprint
check and 565-file indicator scan. The full npm bundle and platform packages
were not rebuilt.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/e67fd05ec5abeefb64e56f3c1d696ede3927a410">Distinguish known upstream references from new audit findings</a>. Thanks to xet7.</summary>

Show the verified Node issue and Linux header comment references as known
references in build logs. The exact failed upstream source 166c7cdbdccf
passes after telemetry patching; no additional URL exemptions are needed.

Report counts of known baseline URL matches. Print documented reference
explanations only while the exact file hash matches. New URLs, suspicious
keywords and denied hashes still fail; no whole-domain or patch-directory
exemptions are added. Positive and negative audit tests pass. Full platform
builds and publication were not run.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/009d0c5">Fix build audit false positives for upstream patch references</a>. Thanks to xet7.</summary>

Record two exact upstream Node patch files whose added comment URLs link to
Node issue 52229 and a Linux memfd header. These references do not send data;
new URLs and telemetry keywords still fail the audit. The telemetry-removal
patch applies to the failed upstream commit 166c7cdbdccf, and its 478-file
fingerprint check and 565-file indicator scan pass. Positive and negative
regressions and workflow tests pass. The full npm bundle and hosted release
were not rebuilt.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/24051287cce871bd96b8fd5bd914efc15a127cc6">Distinguish known dependency keyword false positives from new findings</a>. Thanks to xet7.</summary>

Report documented, exact dependency keyword matches as known false
positives for default outbound reporting. New or changed matches remain
unclassified warnings for review. Independent source and binary risk
checks remain active. Current dependency inventories have no matches
requiring new exemptions. Positive and negative launcher tests, risk
tests and offline audits pass across all six release repositories.
This changes release logs only; no application UI or hosted release
was exercised. Existing Upcoming regression coverage is retained.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/2ff2f1d781daf2391d365d309ff4a58e88e6fbf8">Fix Windows release source paths and allow scoped version links</a>. Thanks to xet7.</summary>

Pass a shell-relative checkout path to the Node release resolver so
Git Bash does not receive a native Windows path. This fixes the shared
win64 and win-arm64 source-selection failure before compilation.
Optional per-file URL patterns permit explicitly configured version
links while other new hosts, paths and query strings still fail.
Offline positive and negative release and indicator tests pass; native
Windows builds and hosted publication were not run.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/757659f78a45f71b164e846e2ba5ae759feb4631">Accept valid GitHub SSH origins in release launchers</a>. Thanks to xet7.</summary>

Release All and Release All Missing accept HTTPS and SSH clone URLs
with or without .git, including git@github.com:wekan/mongosh-patches.
Incorrect repositories and lookalike hosts still stop the release.
Offline positive and negative launcher tests and source audits pass;
no hosted release was run.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/798bb7e">Add release menus and automated dependency checks</a>. Thanks to xet7.</summary>

Add Release All and Release All Missing to both shell and Windows menus.
Validate Upcoming notes for new releases, commit pending files, push the
prepared source version and dispatch Actions. Missing builds keep the
existing main-HASH version and fill absent packages.

Source and lockfile hash drift only warns. Automated known-hash, keyword and
new-URL findings stop builds; bundle signatures and runtime telemetry checks
remain. No comprehensive AI review is required. Launcher/indicator tests and
existing source, patch and target-planning tests pass. Hosted publication and
Windows execution were not run.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/485f8a9">Report telemetry gate failures clearly in both release workflows</a>. Thanks to xet7.</summary>

Source and bundle checks now emit GitHub error annotations, empty bundles fail,
and runtime regression failures explicitly stop packaging. Both workflows name
the telemetry-checked build. Source/patch/artifact tests and the compiled
eval/REPL network-guard tests pass.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/9aad034">Remove remaining telemetry and require upstream review</a>. Thanks to xet7.</summary>

The earlier sink replacement still left local telemetry collection and exported
transmission code in upstream main. Remove the HTTP client, event schemas,
queues, throttle files, session/command collectors and emitters, agent detection,
and machine/OS fingerprinting dependencies. Remove automatic upstream update and
marketing requests. Compatibility commands report removal; saved config and
environment settings cannot enable telemetry. Ordinary local diagnostic logs,
history, database connections and snippet downloads remain.

A reviewed inventory of 478 patched source, build and dependency files stops
builds when upstream code changes or adds another implementation. Bundle scans
run after compilation and before packaging, including cached local bundles.
Offline tests cover strict patch application, inert sinks, normal local logging,
source/dependency drift and rejection of older bundles. The real CLI smoke test
attempts to enable telemetry in eval and REPL sessions, intercepts outbound
requests and checks telemetry logs/state. Snippets are disabled in that test to
isolate telemetry from their separate index-download feature.

The complete Node.js 26.9.0/npm 12.0.2 build passes, including 18 workspaces,
webpack, version verification and runtime smoke tests. A fresh local macOS ARM64
build also passed database-connected insert, read, update and delete operations
against isolated MongoDB and FerretDB servers, with no startup errors. Patched
source and compiled-bundle telemetry checks and the eval/REPL network-guard
tests passed. Webpack reports optional module warnings; target-specific platform
archives and hosted release workflows were not run.
This also corrects the earlier local build validation: the patch fixture tests
were valid, but local git apply had inherited an enclosing repository and skipped
paths. Fresh source now has its own repository and passes the patched-source
hash audit before building. See the [audit](docs/Design/Telemetry-audit.md).

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/212b3f6">Fix telemetry patch application to upstream main</a>. Thanks to xet7.</summary>

The September 23 bundle job stopped before compilation because the telemetry
patch expected an older upstream comment. Refresh its context and checksum for
commit `1270eeb5425c13c10f9b25241cff43c1c4b82e6f`, retaining telemetry removal
and strict patch application. An unchanged upstream fixture now reproduces the
old failure. Regression tests apply every hunk, execute the no-op resolver, check
the device-ID/banner/home-path changes, and reject incompatible source without
partially patching other files.

The workflow logic suite passes. With Node.js 26.9.0 and npm 12.0.2, all 18 CLI
workspaces compile and webpack produces the bundle with warnings. The CLI reports
`2.10.0-main.1270eeb5425c`; a no-database evaluation returns 42. The local sandbox
blocks the normal home-directory write and prints a warning during that smoke
test. Target-specific archives and GitHub-hosted builds were not run.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/a990a21">Require Node.js 26 and npm 12 for mongosh packages</a>. Thanks to xet7.</summary>

Package the newest Node.js 26 runtime and use npm 12.0.2 in build workflows.
Release planning rejects runtimes from another Node.js major, and the bundle
builder verifies its Node.js and npm versions before packaging. Target planning
and workflow logic tests pass; platform packages will be built by GitHub workflows.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/e042127">Remove telemetry and fix startup errors in a homeless container user</a>. Thanks to xet7.</summary>

`dist/all/remove-telemetry.patch` makes `resolveToggleableAnalytics()` return
the no-op analytics sink unconditionally, so no telemetry HTTP request is
ever made regardless of the configured endpoint or
`MONGOSH_TELEMETRY_ENDPOINT`, and drops the native machine-id lookup that
only existed to key telemetry throttle state. The startup banner is
replaced with a notice that this fork does not collect or send anything,
instead of upstream's opt-out message which says data IS collected.
`disableTelemetry()` stays as a no-op for script compatibility.

The same patch fixes the errors seen running mongosh inside
`ghcr.io/wekan/ferretdb` as its default non-root user, which has no
`/etc/passwd` entry: `os.homedir()` then resolves to the unwritable
`/nonexistent`, producing a startup `EACCES ... mkdir '/nonexistent'`
warning and "Could not open history file" on every session.
Config/log/history storage now falls back to a writable directory under the
OS temp dir when the home directory is not writable. The patch is
checksum-verified and applies to every target; tests/workflow-logic.sh
checks the checksum, that the analytics sink is truly unconditional, that
machine-id fingerprinting is gone, that the writable-home fallback exists,
and that the opt-out banner text is replaced.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/c4406fd49ac71f0a21afa36b5b4fbba66d4aabf8">Build the newest upstream main commit as main-HASH</a>. Thanks to xet7.</summary>

Source resolution now reads upstream main once, fetches that exact full commit,
and verifies the checkout. Releases use `main-` plus the first twelve commit
characters. The CLI keeps a valid semantic version with a `-main.HASH` suffix;
the shared artifact and every archive include the full commit in
`mongosh-source.json`. Missing-only reruns resolve their requested main-HASH
commit, never the later main head. Invalid refs and mismatching API results fail
closed, and workflow inputs are passed as environment values rather than
interpolated shell code. Runtime availability planning remains in place.

Verified by resolving and building commit 79267331504d0e064d30ea29046b4204de720dae
from upstream main, then packaging it with the checksum-verified ARM64 Node
runtime. The archive checksum passes, its CLI reports
`2.10.0-main.79267331504d`, and its no-database JavaScript evaluation returns 42.
The source identity and runtime matrix suites pass; Windows ARM64 and FreeBSD
remain blocked by their missing Node runtime assets.

</details>

<details>
<summary><a href="https://github.com/wekan/mongosh-patches/commit/71c3497b59a0475e677349cc7cba0ca74fee0649">Schedule packages only when their Node runtime and checksum exist</a>. Thanks to xet7.</summary>

The September 7 build completed its mongosh bundle and fourteen packages, but
Windows ARM64 and FreeBSD x64 failed with HTTP 404 because node-patches v24.20.0
had not published either runtime. Both workflows now plan their matrices from
one release asset manifest. Missing prerequisites are named in the job summary;
they remain registered and are reconsidered by Release All Missing after the
runtime assets arrive. Local `build.sh all` uses the same availability planner.
A runtime without its checksum never qualifies, and missing-only still repairs
half-uploaded mongosh archives. No substitute architecture or older Node release
is selected. Offline matrix tests and an actual ARM64 repack/launch verify the
available-target path; Windows ARM64 and FreeBSD still need their Node builds.

</details>

**In short:** Build upstream mongosh once and package it for every ready-made
`wekan/node-patches` Node.js target without rebuilding Node or V8.

<details>
<summary>Package mongosh for Windows ARM64 and FreeBSD x64</summary>

The sixteen-target registries now include `win-arm64` and `freebsd-x64`, using
the matching checksum-verified node-patches runtime and the existing portable
mongosh bundle. Both full and missing-only workflows resolve one authenticated
Node release for their complete matrix, avoiding concurrent unauthenticated API
queries. Offline coverage keeps the workflow, scripts, menus and asset mapping
in agreement.

</details>

<details>
<summary>Use the published Windows checksums and one shared Node release</summary>

Windows packages now verify `node-win32.exe` and `node-win64.exe` with the
checksum filenames that node-patches actually publishes. Release All resolves
the Node release once with its authenticated workflow token and passes the same
tag to all fourteen package jobs, avoiding unauthenticated GitHub API rate
limits during the parallel matrix.

</details>

<details>
<summary>Compile internal mongosh workspaces before bundling</summary>

The bundle job now runs upstream's dependency-aware `compile-cli` target before
the `cli-repl` webpack task. This creates the JavaScript and TypeScript
declarations for every imported `@mongosh/*` workspace instead of failing with
`TS2307: Cannot find module` immediately after `npm ci`. Automatic releases now
use GitHub's newest published stable release rather than the greatest raw Git
tag, and execute the bundle with `--version` so draft or mismatched source cannot
be published under an incorrect version.

</details>

<details>
<summary>Initial patch-only multi-platform release build</summary>

The source resolver follows stable upstream tags. Patch checksums are verified
before applying. Release All shares one production JavaScript bundle across
fourteen packages, while each package downloads and verifies its exact
node-patches runtime. Archives and their checksums accumulate on one release.

</details>
