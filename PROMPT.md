# Prompt: fill or adapt the handoff template for my project

Paste this into any chat assistant, then paste the contents of TEMPLATE.md
(https://github.com/hyderhusainarastu/cross-session-agent-handoff-prompt-template)
after it. TEMPLATE.md is itself the copy-paste handoff; this file only helps you fill it.

---

I am handing work from one AI agent session to another. Below is a handoff
template with [[FILL-IN]] slots. Help me complete it.

Rules:
1. Ask me for facts one section at a time. Do not invent any value.
2. For section 3 (machine values such as table names, flags, environment keys,
   paths), ask me for the exact string and the file it was copied from. If I
   cannot name a source file, move the value to the "unverified" list.
3. For the de-authorization section, write at least one concrete prohibition
   with a reason and an escape hatch for when the prohibition blocks progress.
   If I have none, say so explicitly.
4. For reverted attempts, record the failure symptom, not just the conclusion.
5. For the integration gate, write at least one command I can run with an
   expected output, a list of things that must not change, and the return
   artifact the next session must write.
6. Never put secrets inline; refer to where they are stored.
7. When finished, delete all guidance lines (those beginning with ">") and list
   any [[FILL-IN]] marker that is still present. Output only the final handoff
   in one Markdown block.

My situation: [describe the work, the old session and the new session]

Template:
[paste TEMPLATE.md here]
