# cross-session-agent-handoff-prompt-template

A fill-in template for the message you write when work moves from one AI-agent
session to another — a new context window, a different repository, a different
machine, or a different day.

## Works with any assistant

The template is plain Markdown. Paste the filled text as the first message of the
receiving session in any assistant: ChatGPT, Claude (Claude.ai or Claude Code),
Codex, Cursor, Gemini, Copilot or a local model. Nothing in it depends on a
particular tool. `TEMPLATE.md` is already the paste version; `PROMPT.md` is an
optional helper that asks an assistant to walk you through filling it.

| Surface | How | Status |
| --- | --- | --- |
| ChatGPT, Claude.ai, Gemini, local models | Paste the filled `TEMPLATE.md` | not tested |
| Claude Code, Codex, Cursor, Copilot | Paste, or point the session at `handoff.md`; repo instructions live in `AGENTS.md` | not tested |

## The problem

Agent sessions end. The work does not. When you start a fresh session to carry on,
you write a paragraph or two of background and expect it to be enough. It usually
is not, and the ways it fails are consistent:

**Constraints do not survive the handoff.** The first session spent an hour
learning that a particular directory is generated and must not be hand-edited.
That knowledge lived in the conversation, not in a file. The second session edits
it on the first pass, because nothing told it not to, and the edit disappears at
the next regeneration.

**Settled decisions get re-litigated.** A capable agent given a goal will look for
the best way to reach it. If the previous session already evaluated three
approaches and chose the second one for a reason that is not visible in the code,
the new session sees only an odd-looking choice and improves it. The improvement
undoes the reasoning.

**Machine values drift when recalled instead of copied.** Identifiers written from
memory tend toward the conventional spelling rather than the actual one. A column
gains an `s`. A flag loses a dash. An environment key picks up the prefix that
similar keys usually have. Each drift is small, silent, and only surfaces at
runtime — often after it has been copied into several other places.

**Dead ends get re-walked.** The obvious approach is obvious to every session. If
session one built it and reverted it, session two will build it again unless told,
and will sometimes ship it, because session two never reproduces the failure that
made session one back out.

**"Done" is asserted rather than observed.** Without a stated acceptance check,
the receiving session decides for itself when the work is finished, and it decides
generously.

None of these are failures of capability. They are failures of transfer. The fix
is a written handoff with a fixed shape, so that the things that reliably get
dropped have a slot they cannot be dropped from.

## What is in here

| File | What it is |
| --- | --- |
| `TEMPLATE.md` | The blank template. Copy it, fill it, paste it as the first message of the receiving session. |
| `examples/atlas-crm-dashboard-handoff.md` | One fully worked example, entirely fictional. |
| `check-fillins.sh` | Pre-send check: exits 1 if any `[[FILL-IN]]` marker remains in a file. |
| `PROMPT.md` | Paste into a chat assistant to be walked through filling the template. |
| `AGENTS.md` | Instructions for agents using or working on this repo. |

## Quick start per platform

None of these paths has been tested end to end; they use only paste and file read.

- **ChatGPT, Claude.ai, Gemini, local models (chat UI):** paste `PROMPT.md` to be walked through filling the template, or fill `TEMPLATE.md` yourself. Paste the finished text as the first message of the new chat.
- **Claude Code:** `cp TEMPLATE.md handoff.md`, fill it, run `./check-fillins.sh handoff.md`, then start the new session and say: "Read handoff.md and follow it." `CLAUDE.md` points to `AGENTS.md`.
- **Codex:** same file steps; start `codex` in the repo and give the same instruction. Codex reads `AGENTS.md` automatically.
- **Cursor:** put the filled `handoff.md` in the workspace and tell the agent to read it, or paste it into the chat. Cursor reads `AGENTS.md`.
- **Gemini CLI and Copilot:** point the session at `handoff.md`, or paste it. `GEMINI.md` points to `AGENTS.md`.

## Quick start

1. Copy the template next to the work you are handing off:

   ```
   cp TEMPLATE.md handoff.md
   ```

2. Fill it top to bottom. The order matters — provenance and prohibitions before
   instructions, because the receiver reads in order and calibrates its
   assumptions from the first thing it sees.

3. When you reach section 3, **open the files**. This is the one section you must
   not write from memory. For each value, find where it is actually defined,
   copy the string, and record the file you copied it from. If you cannot find a
   source, the value goes in the "unverified" list rather than the table.

4. Delete the guidance blocks (every line beginning with `>`), run
   `./check-fillins.sh handoff.md` (it fails while any `[[FILL-IN]]` remains),
   work through the rest of the pre-send checklist at the bottom, and paste the
   result into the new session.

Here is what one filled row of section 3 looks like in practice, from the worked
example:

```
| `atlas_account_health` | table name | db/schema/003_health.sql line 12 | Singular "health", not "health_scores" — an earlier draft used the plural and it is gone |
```

The value, its kind, the file it was copied out of, and the specific confusion it
prevents. Every row in that section should carry all four.

The full example is in `examples/atlas-crm-dashboard-handoff.md`: a fictional team
handing a fictional dashboard rebuild from one session to the next. It is written
out completely, guidance blocks removed, exactly as it would be pasted.

## How each section prevents a specific failure

**1. Provenance header** — prevents the receiver from treating the handoff as
optional background. It also prevents the most damaging ambiguity in
multi-session work: whether the previous session is still running and still
writing to the same files.

**2. De-authorization directive** — prevents scope creep and prevents settled
decisions from being reopened. Stating what may not be touched is far more
reliable than describing what should be. A goal-directed agent will route around
vague guidance; it will not route around an enumerated prohibition with a reason
attached and a named escape hatch for when the prohibition blocks progress.

**3. Verbatim machine values** — prevents identifier drift. The mechanism is the
provenance note, not the value itself: requiring "copied verbatim from `<file>`"
next to each value makes it impossible to write the section from memory without
noticing that you are doing so. It also gives the receiver a tiebreaker rule —
if the file disagrees with the handoff, the file wins.

**4. Reverted attempts** — prevents rediscovery of dead ends. Recording the
failure *symptom* rather than just the conclusion is what makes it work: the
symptom is the thing the receiver will recognize if it starts drifting back
toward the same approach.

**5. Integration gate** — prevents "done" from being a matter of opinion. Commands
with expected outputs, plus an explicit list of things that must *not* have
changed, plus a required return artifact so the next handoff starts from a
written state rather than another empty context.

## When to use this

Worth the fifteen minutes:

- Work continuing across a context boundary where the reasoning is not all in the
  code.
- Handing between repositories, machines, or people.
- Anything where an over-eager improvement is expensive to detect or undo.
- Work that has already been through one or two reverted approaches.

Not worth it:

- Single-step tasks with a self-evident acceptance check.
- Exploratory work where you *want* the next session to reconsider everything.
- Work where the whole context is three files the receiver will read anyway.

## Limitations

- **It is prose, not enforcement.** Nothing here is executable. A receiving
  session can read a prohibition and violate it anyway. The template raises the
  odds that constraints survive; it does not guarantee it. Where a constraint
  matters enough that a violation is unacceptable, enforce it with permissions,
  file modes, or CI — and use the handoff to explain the enforcement rather than
  to substitute for it.

- **Its accuracy depends entirely on the author.** Section 3's value comes from
  the discipline of opening files while writing it. An author who fills that
  section from memory produces a document that looks rigorous and is wrong, which
  is worse than an obviously thin handoff.

- **It goes stale immediately.** A handoff is a snapshot. If the originating
  session keeps working after the handoff is written, the verbatim values and the
  reverted-attempt list start diverging from reality within minutes. The template
  asks whether the originating session continues, but it cannot resolve the
  conflicts that follow from a "yes".

- **It costs context.** A filled handoff is long. In a small context budget, that
  length competes with the code the receiver needs to read. For short tasks the
  overhead is not repaid.

- **Length can produce compliance theatre.** A receiver may acknowledge every
  section and then behave as if it had read none of them. The integration gate is
  the partial defence — it is checkable — but the earlier sections are not.

- **Minimal tooling.** `check-fillins.sh` only detects leftover `[[FILL-IN]]`
  markers. It cannot tell whether a value is correct or sourced. The rest of the
  pre-send checklist is manual.

- **Untested at scale.** This is a written pattern, not a measured result. There
  are no benchmarks here and no claims about how much it improves outcomes.

## Related

- [evidence-ledger-and-phase-handoff-convention](https://github.com/hyderhusainarastu/evidence-ledger-and-phase-handoff-convention): ledgers and phase-handoff briefs for resuming with no other context.
- [multi-agent-orchestration-playbook](https://github.com/hyderhusainarastu/multi-agent-orchestration-playbook): see `docs/resume-runbook.md` for resuming interrupted multi-agent work.
- [palimnote-agent-patterns](https://github.com/hyderhusainarastu/palimnote-agent-patterns): the catalog of agent patterns this belongs to.

Keywords: agent handoff, prompt template, context transfer, multi-session, coding agents.

## License

CC BY 4.0. See `LICENSE`.

Copyright (c) 2026 Hyder Husain Arastu

---

Part of palimnote-agent-patterns - more at https://github.com/hyderhusainarastu
