---
name: design-doc
description: Write a design doc or an architecture decision record for a change that is hard to undo, such as a new service, a data model, an integration, or a vendor choice. Use when the user asks for a design, an approach, an ADR, a tech proposal, or asks how to build something. A change that fits in one PR needs a PR description, not this.
---

# Design doc

Read the code and the existing docs before writing, and cite the files. A design that ignores what is already there gets rejected in review.

## Shape, two pages at most

1. **Problem as a gap.** What happens now, what is needed, and who is asking (link).
2. **Constraints.** The date, the client's environment, the data and its owner, security, and what cannot change.
3. **Two designs that really differ.** Even when one looks obvious, the second shows what the first costs (Ousterhout, *A Philosophy of Software Design*: design it twice). For each one:
   - The modules and their interfaces. Prefer a few deep modules with small interfaces over many shallow ones (Ousterhout).
   - Which store is the system of record and what is derived from it. Derived data must be rebuildable (Kleppmann, *Designing Data-Intensive Applications*).
   - What happens when each external call fails or times out. A timeout means the outcome is unknown, so a retried write needs an idempotency key checked where the write happens (Kleppmann).
   - Which modules a likely requirement change reaches. The target is one module (Thomas and Hunt, *The Pragmatic Programmer*: orthogonality).
4. **Recommendation.** One, with the reason and what evidence would change it. When two designs are close, take the one with fewer parts.
5. **First slice.** The thinnest path that runs end to end with production-quality code, built first (Thomas and Hunt: tracer bullets).
6. **Open questions.** Each with an owner.

Use the `arch-diagram` skill when a picture carries the structure better than a paragraph.

## Defaults the evidence supports

- **One deployable first, with real module boundaries.** Fowler: almost every successful microservice system started as a monolith that was split later. Newman: partitioning an existing system is much easier than guessing boundaries up front. Split out a service when a team's independence or a measured scaling limit forces it, and say which.
- **Loose coupling is the goal, not a pattern name.** DORA ties delivery performance to teams being able to test, deploy, and change their part without depending on others, whatever the platform. Amazon Prime Video cut the infrastructure cost of one service by over 90% by folding its distributed pieces back into one process.
- **Hide the decision likely to change.** Parnas 1972: cut modules around design decisions, such as a storage format, not around the steps of the flow.
- **Code health is cost.** In 39 commercial codebases, low-quality files had 15 times more defects (Tornhill and Borg 2022). Budget the cleanup in the design, not after it.
- **With coding agents, enforce boundaries mechanically.** OpenAI reports that dependency rules checked by linters and structural tests were an early prerequisite for building with agents (a vendor's account, not a study). See `agent-instructions`.

The links for each source are in `EVIDENCE.md` at the root of the fde-kit repo.

## Decision record

Once the user decides, write the decision record in the repo beside the code, in Michael Nygard's format: title, status, context, decision, consequences. Write the consequences that were accepted, the bad ones included. One decision per record, and never edit an accepted one: supersede it with a new record.
