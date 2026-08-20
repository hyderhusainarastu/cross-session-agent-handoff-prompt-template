# Cross-Session Agent Handoff

> Copy this file, fill every `[[FILL-IN]]` slot, delete the guidance blocks
> (the lines in `>` quotes), and paste the result as the first message of the
> receiving session. If a slot does not apply, write `none` — do not delete the
> slot. A missing slot and an empty slot look identical to the receiver; an
> explicit `none` is a decision, a blank is an oversight.

---

## 1. Provenance header

> The receiver needs to know where this text came from before it decides how much
> authority to give it. A handoff with no provenance reads like a suggestion. A
> handoff with provenance reads like a work order. State the origin, the moment it
> was captured, and — most importantly — the single job the receiving session is
> being started to do.

**Handoff author (role, not personal identity):** [[FILL-IN — e.g. "maintainer of the billing service", "session operator for the data-import workstream"]]

**Originating workspace / repository:** [[FILL-IN — repo name or working area, as the receiver will see it]]

**Originating session identifier:** [[FILL-IN — however your tooling names sessions; if none exists, invent a stable label and reuse it]]

**Captured at:** [[FILL-IN — date, and time zone if the sequencing matters]]

**State of the originating work at capture time:** [[FILL-IN — one of: complete and frozen / paused mid-task / abandoned in favour of this handoff]]

**Will the originating session continue running after this handoff?** [[FILL-IN — yes / no. If yes, name who arbitrates conflicts when both sessions touch the same files.]]

**The receiving session's job, in one sentence:**

> Write this as a single imperative sentence with an object. "Continue the work"
> is not a job. "Rebuild the settings page against the new form library, leaving
> routing untouched" is a job.

[[FILL-IN]]

**Explicitly out of the receiving session's job:** [[FILL-IN — the nearest-neighbour tasks a reasonable agent would assume are included, listed so it knows they are not]]

**Definition of the deliverable:** [[FILL-IN — the artifact that must exist at the end: a merged branch, a passing suite, a written document, a running service]]

---

## 2. De-authorization directive

> This is the section that most handoffs omit and most handoffs need. A capable
> agent handed a goal will optimize toward it, and optimizing toward a goal
> routinely means rewriting things the previous session settled after long
> deliberation. Authorization is cheap to state and expensive to recover. Write
> the prohibitions before the instructions.
>
> Phrase every line as a prohibition with a reason. Prohibitions without reasons
> get rationalized away the moment they become inconvenient.

**Files and directories that must not be modified:**

| Path | Why it is frozen |
| --- | --- |
| [[FILL-IN]] | [[FILL-IN]] |
| [[FILL-IN]] | [[FILL-IN]] |

**Files and directories that must not even be read:** [[FILL-IN — secrets, customer data, anything whose contents would contaminate the receiver's output; write `none` if there is nothing]]

**Decisions that are settled and must not be re-argued:**

> For each one, give the decision and a one-line reason. The reason is not there to
> persuade the receiver — it is there so the receiver can tell the difference
> between a decision that is settled and a decision that merely looks arbitrary.

| Settled decision | Rationale (short) |
| --- | --- |
| [[FILL-IN]] | [[FILL-IN]] |
| [[FILL-IN]] | [[FILL-IN]] |

**Scope that must not be expanded:** [[FILL-IN — "do not refactor adjacent modules you find untidy", "do not add dependencies", "do not upgrade the toolchain", "do not rename anything you did not create"]]

**Actions requiring an explicit human go-ahead before execution:** [[FILL-IN — schema migrations, deleting files, force-pushing, network calls to anything outside the workspace, installing packages]]

**What the receiver should do when the directive blocks progress:**

> There is always a case where following the prohibition makes the task
> impossible. Name the escape hatch, or the receiver will invent one.

[[FILL-IN — e.g. "stop, write the blocker at the end of your working notes, and wait for a human; do not route around it"]]

---

## 3. Verbatim machine values

> Every identifier the receiver types has a single correct spelling that lives in a
> file somewhere. Recalled-from-context identifiers drift: a column becomes
> plural, a flag loses a dash, an environment key gains a prefix that looks more
> conventional. The drift is silent until something fails at runtime, and by then
> it has been copied into six other places.
>
> Rule for this section: **every value below must be copied out of a machine
> source at the moment of writing this handoff, and must carry the source it was
> copied from.** If you cannot name the file you copied it from, do not put it in
> the table — put it in the "unverified" list at the bottom instead, and flag it.

**Verified values.** Each row is a literal string the receiver must reproduce exactly.

| Value (verbatim) | Kind | Copied verbatim from | Notes on use |
| --- | --- | --- | --- |
| `[[FILL-IN]]` | [[FILL-IN — identifier / table name / column / command / env key / route / version pin]] | [[FILL-IN — file path relative to repo root, plus line or key]] | [[FILL-IN]] |
| `[[FILL-IN]]` | [[FILL-IN]] | [[FILL-IN]] | [[FILL-IN]] |
| `[[FILL-IN]]` | [[FILL-IN]] | [[FILL-IN]] | [[FILL-IN]] |

**Commands the receiver will need, exactly as they must be run:**

```
[[FILL-IN — one command per line, copied from the script, task runner, or CI config that defines it]]
```

Source of each command above: [[FILL-IN — the file that defines them]]

**Values I could not verify (treat as unknown, not as true):**

- [[FILL-IN — value, why it could not be verified, and how the receiver should establish the real one]]

**Standing instruction to the receiver:**

> Keep this verbatim. It is the sentence that stops paraphrase.

Do not paraphrase, pluralize, re-case, or "correct" any value in this section.
If a value appears wrong, do not fix it from inference — open the named source
file, read the current value, and use what is written there. If the source file
disagrees with this handoff, the source file wins and the disagreement gets
reported.

---

## 4. Reverted attempts

> A new session with a clean context is unusually likely to try the most obvious
> approach — which is frequently the approach the previous session already tried
> and backed out of. Without this section the second session spends its budget
> rediscovering a dead end and, worse, sometimes ships it because it does not hit
> the failure the first session hit.
>
> List attempts that were *built and reverted*, not ideas that were merely
> discussed. Each entry needs the failure symptom, because the symptom is what the
> receiver will recognize if it drifts back toward the same approach.

### Attempt 1

- **What was tried:** [[FILL-IN]]
- **Why it was tried:** [[FILL-IN — so the receiver understands the pull toward it]]
- **How it failed:** [[FILL-IN — the concrete symptom: error, wrong output, performance cliff, review rejection]]
- **Whether the code still exists anywhere:** [[FILL-IN — reverted commit, stashed branch, deleted entirely]]
- **Under what changed condition it would become viable again:** [[FILL-IN, or `no known condition`]]

### Attempt 2

- **What was tried:** [[FILL-IN]]
- **Why it was tried:** [[FILL-IN]]
- **How it failed:** [[FILL-IN]]
- **Whether the code still exists anywhere:** [[FILL-IN]]
- **Under what changed condition it would become viable again:** [[FILL-IN]]

> Duplicate the block for each further attempt. If there are genuinely none,
> write "No approaches were built and reverted." — do not delete the section, or
> the receiver cannot distinguish "nothing was tried" from "nobody wrote it down".

**Known-bad patterns to avoid without re-testing:** [[FILL-IN — the smaller traps: a library method that misbehaves here, a config combination that deadlocks, an ordering that breaks]]

---

## 5. Integration gate

> The handoff is not finished when the receiver believes it is finished. It is
> finished when a stated check passes. Write the check as commands with expected
> results, so that "done" is something the receiver can observe rather than
> assert.

**The receiving session's work counts as complete only when all of the following hold.**

**A. Commands that must run clean**

| Command (verbatim) | Expected result | Copied verbatim from |
| --- | --- | --- |
| `[[FILL-IN]]` | [[FILL-IN — exit 0 / N tests pass / no output]] | [[FILL-IN — file that defines it]] |
| `[[FILL-IN]]` | [[FILL-IN]] | [[FILL-IN]] |

**B. Observable behaviour that must be true**

- [[FILL-IN — a behaviour someone can check by using the thing, not by reading the code]]
- [[FILL-IN]]

**C. Things that must NOT have changed**

> Cheap to check, and the most common way a handoff quietly fails.

- [[FILL-IN — e.g. "no files outside the two directories named in §2 appear in the diff", "the dependency manifest is byte-identical", "no public function signature changed"]]

**D. Review requirement**

- Who or what must review before this is considered accepted: [[FILL-IN]]
- What the reviewer is specifically asked to look for: [[FILL-IN]]
- Where the review outcome gets recorded: [[FILL-IN]]

**E. What the receiver must hand back**

> The receiver should end by producing the same shape of document it received.
> Handoffs that end without a return artifact leave the next session in the same
> position this one was in.

The receiving session must finish by writing:

1. A list of every file it created or modified.
2. The output of each gate command in section A.
3. Any value from section 3 that turned out to disagree with its source file.
4. Anything it was blocked on, and anything it chose not to do.
5. A filled copy of this template, if the work will pass to a further session.

**If the gate cannot be passed:** [[FILL-IN — the required behaviour, e.g. "leave the branch unmerged, write the failing gate output verbatim into the return notes, and stop"]]

---

## Pre-send checklist

Before pasting this into a new session, confirm:

- [ ] Every `[[FILL-IN]]` is replaced — including with `none` where it does not apply.
- [ ] Every guidance block (`>` lines) is deleted.
- [ ] Every value in section 3 has a real source file next to it.
- [ ] Section 2 contains at least one prohibition. If it truly contains none, say so explicitly.
- [ ] Section 5 contains at least one command that can be run without further interpretation.
- [ ] Nothing secret is pasted inline — secrets are referenced by location, never by value.
