---
name: task-spec
description: Write a ticket or a task spec that an engineer or a coding agent can build without a call, including someone working in another time zone. Use when the user asks to write up, break down, or hand off a piece of work, or to turn a chat thread or a client ask into tickets.
---

# Task spec

The builder may start this while the user is offline and wait a working day for any answer. A coding agent gets no answer at all. The spec has to answer the questions they would have asked.

Read first: the thread or ask it came from, the code it touches, and the tickets already open for it. Name real files and functions.

## What a spec holds

1. **Problem.** What is wrong or missing, for whom, with a link to the ask. One paragraph.
2. **Appetite.** How much time this is worth. It is a budget set before the work, not an estimate made after designing it: fix the time and let the scope vary (Singer, *Shape Up*). If the user hasn't given one, ask. Don't guess it.
3. **Approach.** The modules to change, the interface or data shape that must not change, and one example input with its expected output. Stop there: the builder picks the tasks and the implementation inside these bounds (Singer).
4. **Rabbit holes.** The traps you can already see, each with the decision made, so nobody loses a day finding it.
5. **Out of bounds.** What this ticket does not do, named.
6. **Done.** Checks a reviewer can run: the command and the result it prints. "Works correctly" is not a check.
7. **If blocked.** Who to ask, and what to pick up meanwhile so a blocked day is not a lost day.

## Rules

- One ticket is one reviewable PR. If it won't fit, split it.
- Each ticket reads alone. No "as discussed": link the thread and restate the decision.
- Short sentences, no idioms, the same word for the same thing every time. The reader may not have English as a first language (Google developer documentation style guide, on writing for a global audience).
- Draft the tickets in the reply first. Create them in the tracker after the user says go.
