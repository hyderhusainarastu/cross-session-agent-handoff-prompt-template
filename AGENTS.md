# cross-session-agent-handoff-prompt-template

A fill-in Markdown prompt for handing work from one AI agent session to another.

## Using this in your project

- Copy `TEMPLATE.md` to `handoff.md` (git-ignored) and fill every `[[FILL-IN]]` slot, top to bottom.
- Section 3 (machine values): open each source file and copy the value verbatim. Never write it from memory. Put unverifiable values in the "unverified" list.
- Delete every guidance line (lines starting with `>`).
- Run `./check-fillins.sh handoff.md` before sending. Exit 0 means no marker remains; exit 1 means markers remain; exit 2 means usage error.
- Paste the result as the first message of the receiving session, in any assistant.
- Never paste secrets inline. Reference them by location.
- Never commit a filled handoff unless it is a deliberate, sanitised example.
- If you are the receiving session: follow the de-authorization section, treat source files as winning over the handoff when they disagree, and finish by writing the return artifact the gate asks for.
- `PROMPT.md` is an optional helper prompt: paste it into a chat assistant to be walked through filling `TEMPLATE.md`. `TEMPLATE.md` itself is the paste version for the receiving session.

## Working on this repo

- Setup: none. Plain Markdown and one POSIX shell script.
- Test: `sh tests/test_check_fillins.sh` (offline).
- Keep `examples/` fictional. Do not add real project, person or machine names.
- Related: https://github.com/hyderhusainarastu/evidence-ledger-and-phase-handoff-convention
