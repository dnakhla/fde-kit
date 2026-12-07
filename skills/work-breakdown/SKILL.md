---
name: work-breakdown
description: Break a project or a design into milestones and issues that engineers and coding agents can pick up in parallel, in Linear, Jira, or GitHub Issues. Use when the user asks to break up work, plan an implementation, set up a project in the tracker, or decide who does what. To write one ticket use task-spec.
---

# Work breakdown

The result is a project whose issues can each be finished and reviewed alone, in an order that gets something working end to end first.

Read first: the design or the ask, the repo, what the tracker already holds for this work (search before creating, so nothing is duplicated), and who is on the team and in which time zone.

## How to cut

- **Cut into slices that can each be finished.** Don't cut by layer or by person. Singer (*Shape Up*) has the team list "the things that can be worked on and finished independently of each other." A slice that only works once three others land is not a slice.
- **The first slice runs end to end.** One thin path through every layer, at production quality, before anything is widened. Thomas and Hunt (*The Pragmatic Programmer*): "Tracer code is not disposable: you write it for keeps."
- **Unknowns first.** Put the piece nobody knows how to do ahead of the routine ones, so a surprise costs days and not the deadline (Singer: work moves from unknown to known to done).
- **Keep a slice inside one time zone.** Work that needed two sites took about two and a half times as long (Herbsleb and Mockus 2003). Where two builders must meet, write the interface between them into both issues first.
- **One issue is one reviewable PR.** If it won't fit, split it or make it a parent with sub-issues.
- **Give parallel agents separate files.** Two agents editing the same module produce a merge conflict, not speed. Cut their slices along module boundaries and give each its own branch or worktree.

## In the tracker

- A project is one deliverable with a date. Its milestones are stages the client or a lead would recognize.
- Every issue follows `task-spec`. Title it by the outcome ("Upload accepts .xlsx"), not the activity.
- Write down what blocks what: name the issue that must land first.
- Reuse what the team has. Read its labels, states, estimate scale, and templates and use them. Create a new one only when the user asks.
- New work found mid-build becomes a new issue in the same milestone, so the plan shows the real size.
- Status goes out as a project update. Use `status-report` for the text.
- For the tracker's own tool calls, use the vendor's skill or connector if one is installed. This skill decides what to create, not how to call the API.

## Done

Show the user the plan as an outline first: milestones, then each issue in one line, the order, who takes it and in which time zone, and what is still unknown. Create it in the tracker after the user says go, then give the links.
