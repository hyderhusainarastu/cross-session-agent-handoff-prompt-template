# Cross-Session Agent Handoff

*Fictional worked example. Atlas CRM, the Vellum framework, the Quarry build tool,
the Tidewater chart library, and everything else named below are invented for
illustration. The file paths, commands, and values are not real and will not run.*

---

## 1. Provenance header

**Handoff author (role, not personal identity):** session operator for the Atlas CRM web client workstream

**Originating workspace / repository:** `atlas-crm-web`

**Originating session identifier:** `dashboard-rebuild-a`

**Captured at:** 2027-04-09, late afternoon UTC

**State of the originating work at capture time:** paused mid-task — the data layer for the new dashboard is finished and merged; the visual layer is not started

**Will the originating session continue running after this handoff?** No. Session `dashboard-rebuild-a` is closed. No other session is writing to this repository. If that changes, whoever opens a second session owns reconciling the two.

**The receiving session's job, in one sentence:**

Rebuild the Atlas CRM account dashboard's visual layer on top of the already-merged
`useHealthFeed` data hook, replacing the four legacy chart panels with Tidewater
charts, without touching the data layer or the routing.

**Explicitly out of the receiving session's job:**

- The data layer. `useHealthFeed` and everything under `src/data/` is finished and reviewed. Do not extend it, do not add fields to it, do not "just add one more query".
- Routing. The dashboard's route, its params, and its loading boundary stay exactly as they are.
- The legacy dashboard at `src/pages/DashboardLegacy.vlm`. It is still serving traffic behind a flag and is deleted in a separate piece of work.
- Mobile layout. The rebuild is desktop-width only for now; mobile is a follow-up with its own design input.

**Definition of the deliverable:** a branch off `main` in which `src/pages/Dashboard.vlm` renders four Tidewater panels fed by `useHealthFeed`, the full gate in section 5 passes, and a reviewer has signed off.

---

## 2. De-authorization directive

**Files and directories that must not be modified:**

| Path | Why it is frozen |
| --- | --- |
| `src/data/` (all files) | Reviewed and merged this week. The hook's shape is depended on by the export job as well as the dashboard; changing it breaks a consumer you cannot see from this task. |
| `db/schema/` | Schema changes go through a migration process this session is not authorized to start. |
| `src/routes.vlm` | Route params are referenced by saved links in customer emails. Changing them silently breaks inbound links. |
| `src/pages/DashboardLegacy.vlm` | Still live behind a flag. It is removed by other work; editing it here creates a merge conflict with that work. |
| `quarry.config.json` | Build config was tuned to fix a chunking problem. See reverted attempt 2. |

**Files and directories that must not even be read:** `ops/secrets/` — it holds credential material and nothing in this task needs it. If something appears to require a credential, that is a signal the task has drifted, not a signal to open the directory.

**Decisions that are settled and must not be re-argued:**

| Settled decision | Rationale (short) |
| --- | --- |
| Tidewater is the chart library. Not a different one, not hand-written SVG. | Chosen after an accessibility review; it is the only candidate whose tooltips are reachable by keyboard, which is a requirement here. |
| Health scores are displayed as integers 0–100, never as percentages with a `%` sign. | The score is not a percentage of anything. Support has spent months correcting customers who thought it was. |
| The dashboard fetches once on mount and does not poll. | The feed updates hourly upstream; polling produced load with no freshness benefit. |
| Panels render an explicit empty state, never a zeroed chart, when the account has no history. | A zeroed chart was read as "your health is zero" during testing. |
| Component files use the `.vlm` extension and live beside their tests. | Repository-wide convention. Not up for local revision. |

**Scope that must not be expanded:**

- Do not add dependencies. Tidewater and Vellum are already installed; nothing else may be.
- Do not refactor components you happen to open. Several are untidy. They are not yours this session.
- Do not rename existing exports, files, or CSS classes you did not create.
- Do not upgrade Vellum, Quarry, Tidewater, or the test runner. Versions are pinned deliberately — see section 3.
- Do not add analytics, telemetry, or logging that was not requested.

**Actions requiring an explicit human go-ahead before execution:**

- Deleting any file.
- Any command that writes to the database.
- Installing or removing a package.
- Force-pushing, rebasing shared history, or merging to `main`.

**What the receiver should do when the directive blocks progress:**

Stop. Write the blocker into your return notes with the exact prohibition it
conflicts with and what you would need in order to proceed, and wait for a human.
Do not route around it, and do not implement a partial version that technically
avoids the prohibited file while achieving the prohibited effect.

---

## 3. Verbatim machine values

**Verified values.** Each row is a literal string to reproduce exactly.

| Value (verbatim) | Kind | Copied verbatim from | Notes on use |
| --- | --- | --- | --- |
| `useHealthFeed` | hook export name | `src/data/useHealthFeed.vlm` line 4 | Default export. Not `useHealthFeeds`, and not the older `useAccountHealth`, which no longer exists. |
| `atlas_account_health` | table name | `db/schema/003_health.sql` line 12 | Singular "health", not "health_scores" — an earlier draft used the plural and it is gone. Read-only from this task's perspective. |
| `score_recorded_on` | column name | `db/schema/003_health.sql` line 17 | A date, not a timestamp. Do not format it with a time component. |
| `renewal_window_days` | column name | `db/schema/003_health.sql` line 21 | Integer. Can be negative for overdue renewals; the panel must handle that. |
| `ATLAS_DASHBOARD_V2` | feature flag key | `src/flags/registry.json` line 9 | Uppercase with underscores. The new dashboard renders only when this is on. |
| `tidewater@4.2.1` | pinned dependency | `package-manifest.json` line 31 | Pinned exactly. 4.3 changed the axis API and is not compatible with the wrappers in this repo. |
| `vellum@3.9.0` | pinned dependency | `package-manifest.json` line 28 | Pinned exactly. |
| `panel-health`, `panel-renewal`, `panel-activity`, `panel-owners` | test IDs | `tests/dashboard.spec.vlm` lines 22–25 | The existing test file already asserts these four IDs. Your panels must carry them, spelled this way. |

**Commands the receiver will need, exactly as they must be run:**

```
quarry dev
quarry build
quarry test tests/dashboard.spec.vlm
quarry lint --strict
```

Source of each command above: `package-manifest.json`, `scripts` block, lines 6–11.

**Values I could not verify (treat as unknown, not as true):**

- The exact upper bound the health score can take. The schema does not constrain it and the seeding script generates 0–100. Do not hard-code a maximum; read the range from the data or clamp defensively and say so in your return notes.
- Whether `renewal_window_days` is ever null. No constraint in the schema, no null in the sample data. Handle null rather than assuming it cannot occur, and record what you decided.

**Standing instruction to the receiver:**

Do not paraphrase, pluralize, re-case, or "correct" any value in this section.
If a value appears wrong, do not fix it from inference — open the named source
file, read the current value, and use what is written there. If the source file
disagrees with this handoff, the source file wins and the disagreement gets
reported.

---

## 4. Reverted attempts

### Attempt 1

- **What was tried:** Rendering all four panels from a single shared Tidewater chart instance, switching its dataset per panel.
- **Why it was tried:** It looked like the way to avoid four near-identical wrapper components, and the library's docs suggest instance reuse for performance.
- **How it failed:** Tooltip state leaked between panels. Hovering the renewal panel showed the activity panel's last tooltip content, and the keyboard focus order collapsed to a single stop — which breaks the accessibility requirement that made Tidewater the choice in the first place.
- **Whether the code still exists anywhere:** Reverted. Nothing remains on `main`.
- **Under what changed condition it would become viable again:** If Tidewater ever isolates tooltip state per mount point. As of 4.2.1 it does not.

### Attempt 2

- **What was tried:** Lazy-loading Tidewater as a separate chunk so the dashboard's initial bundle stayed under the size budget.
- **Why it was tried:** Adding the chart library pushed the dashboard entry over the configured budget and the build warned about it.
- **How it failed:** Quarry's chunk splitter hoisted the library back into the shared vendor chunk anyway, so the split produced no size benefit while adding a visible blank frame on first paint. The budget was raised instead, in `quarry.config.json` — which is why that file is frozen in section 2.
- **Whether the code still exists anywhere:** Reverted. The budget change it forced is still there and is intentional.
- **Under what changed condition it would become viable again:** If the vendor-chunk grouping is reworked. Not this session's job.

### Attempt 3

- **What was tried:** Deriving the empty state by checking whether the health array's length was zero.
- **Why it was tried:** It is the obvious check.
- **How it failed:** The feed returns a one-element array with a null score for brand-new accounts, so the obvious check let a null through and the chart rendered a single point at the origin. The correct condition is "no element has a non-null score", which is what `useHealthFeed` already exposes as `hasHistory`.
- **Whether the code still exists anywhere:** Reverted. `hasHistory` is on the hook and ready to use.
- **Under what changed condition it would become viable again:** None. Use `hasHistory`.

**Known-bad patterns to avoid without re-testing:**

- Tidewater's `autoScale` option combined with negative values renders an inverted axis. `renewal_window_days` can be negative. Set the domain explicitly.
- Formatting `score_recorded_on` with a time zone conversion shifts dates by a day for accounts recorded near midnight. It is a date; format it as one.
- Mounting a Tidewater chart inside a Vellum transition wrapper drops the first render. Mount outside the transition.

---

## 5. Integration gate

**The receiving session's work counts as complete only when all of the following hold.**

**A. Commands that must run clean**

| Command (verbatim) | Expected result | Copied verbatim from |
| --- | --- | --- |
| `quarry build` | Exit 0, no size-budget warnings | `package-manifest.json` scripts, line 7 |
| `quarry test tests/dashboard.spec.vlm` | All 14 existing assertions pass, none skipped, none modified | `package-manifest.json` scripts, line 8 |
| `quarry lint --strict` | Exit 0, zero warnings | `package-manifest.json` scripts, line 10 |

**B. Observable behaviour that must be true**

- With `ATLAS_DASHBOARD_V2` on, an account with history shows four panels carrying the test IDs listed in section 3.
- An account with no history shows four explicit empty states, not zeroed charts.
- An account with a negative `renewal_window_days` renders a correctly oriented axis, not an inverted one.
- Every chart tooltip is reachable and readable using the keyboard alone.
- Scores render as bare integers with no `%` sign anywhere on the page.
- With `ATLAS_DASHBOARD_V2` off, the legacy dashboard renders exactly as before.

**C. Things that must NOT have changed**

- No file under `src/data/`, `db/schema/`, `ops/`, or `src/routes.vlm` appears in the diff.
- `quarry.config.json` is byte-identical.
- `package-manifest.json` is byte-identical — no dependency added, removed, or version-bumped.
- `tests/dashboard.spec.vlm` is unmodified. The panels adapt to the tests, not the reverse.
- No existing exported component or CSS class was renamed.

**D. Review requirement**

- Who or what must review before this is accepted: one human reviewer from the web client group, plus an accessibility pass on the keyboard tooltip path.
- What the reviewer is specifically asked to look for: whether any panel silently re-implements something `useHealthFeed` already provides, and whether the empty-state condition uses `hasHistory` rather than an array-length check.
- Where the review outcome gets recorded: the pull request thread on the branch.

**E. What the receiver must hand back**

The receiving session must finish by writing:

1. A list of every file it created or modified.
2. The output of each gate command in section A.
3. Any value from section 3 that turned out to disagree with its source file.
4. Anything it was blocked on, and anything it chose not to do — including what it decided about the two unverified values.
5. A filled copy of this template, if the work will pass to a further session.

**If the gate cannot be passed:** leave the branch unmerged, paste the failing gate
output verbatim into the return notes, and stop. Do not disable a failing check,
do not mark a test as skipped, and do not widen the size budget.
