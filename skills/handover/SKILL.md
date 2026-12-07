---
name: handover
description: Write the handover for a system the client's team runs after you leave, covering what it is, how to run it, how it fails and who owns what. Use at the end of an engagement or a phase, or when the user asks for a runbook, an operations guide, a transition plan or docs for the client's team.
---

# Handover

The reader is the engineer on the client's team who was not in the room and gets paged at night. Write for that one person (*Software Engineering at Google*, chapter 10, on writing for a single audience).

Read first: the repo, the deploy scripts, the decision records, the open issues and the alerts that fired during the engagement. Run every command before you write it down.

## What it holds

1. **What this is.** Two paragraphs: what the system does, for whom, and what it does not do.
2. **How it is put together.** One diagram (`arch-diagram`) and which store is the system of record. Say how to rebuild anything derived from it (Kleppmann, *Designing Data-Intensive Applications*).
3. **Run it.** How to deploy, roll back, restart, and check health. One action per step, with the result the reader sees in the same step (Google developer documentation style guide).
4. **When it breaks.** The failures you saw or expect. For each: the exact error text, the cause, and the fix. Then where the logs and dashboards are.
5. **Access.** Every account, key and permission the system needs, by name and where it is stored. Never the secret itself.
6. **Decisions.** Links to the decision records, with one line each on what was chosen and what was given up.
7. **Not done.** Known defects, shortcuts and the work that was cut, each with its issue link.
8. **Owners.** Who owns the system from now on, who to call for each dependency, and the date your access ends.

## Rules

- Keep the docs in the repo beside the code, reviewed like code, with a named owner (*Software Engineering at Google*).
- Split by purpose. A runbook, a reference and an explanation of the design are three documents, not one.
- No untested commands. A command either ran and printed what you wrote, or it is marked untested.
- Test it on a real reader. Someone from the client's team follows the runbook cold while you watch and stay quiet. Fix every place they stop.

## Done

A client engineer deployed, rolled back and recovered from one staged failure using only the document, and the open issues are in their tracker, not yours.
