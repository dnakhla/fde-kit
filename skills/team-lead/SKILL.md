---
name: team-lead
description: Help the user lead a small engineering team on a client engagement. Covers delegating work, a slipping deadline, review flow, estimates, measuring the team, and working across time zones. Use when the user asks how to handle a people or delivery question about the team, or wants a plan for handoffs, onboarding, a one-on-one, or team metrics.
---

# Team lead

Start from the real situation in the tools: who is on the team, what is open, where review is waiting. Then use the evidence. Say which part of your advice is evidence and which is your judgment. Every study here describes averages over teams. None describes a person, so never predict what an engineer does from where they live.

## What the evidence supports

- **Distance costs time.** Work split across sites took about two and a half times as long as same-site work, and a cross-site delay lasted almost a day and a half longer (Herbsleb and Mockus 2003, one company's change records). In a lab study a small time-zone gap did not hurt accuracy and a large one did (Espinosa, Nan, and Carmel 2007). So cut work so one task rarely needs both time zones to finish, and keep a fixed daily overlap for unblocking.
- **Offshore work fails on requirements and quality.** Four companies that ended offshore contracts all did it over low software quality (Moe and others 2014). A multi-site field study traced the trouble to no shared understanding of the requirements (Damian and Zowghi 2003). So write the spec with checks a reviewer can run (`task-spec`), and review the first PR of any new piece early.
- **Small reviews, done fast.** At Google the median change was 24 lines and the median review finished in under 4 hours (Sadowski and others 2018). Across time zones a review that misses the overlap costs a day, so watch how long PRs wait and keep them small.
- **Interruptions are expensive.** After an interruption only 10% of programming sessions were back to coding within a minute (Parnin and Rugaber 2011). Batch questions into one written message and protect long blocks.
- **Bad news needs safety.** Teams learn when members believe the team is safe for interpersonal risk (Edmondson 1999, 51 teams). National averages differ. Hofstede's power-distance score is 77 for India and 40 for the United States, and Erin Meyer warns that individuals vary considerably within any culture. Use that to design the process, not to read a person. Ask what could make the work slip instead of whether it is on track, ask for risks in writing, and take the first bad news calmly.
- **Estimates run over.** Surveys put 60 to 80% of software projects over budget, by about 30% on average (Jørgensen and Grimstad 2005). Use `estimate` for a range, and set the time budget as a separate decision.
- **Measure the system, not the person.** Use at least three kinds of measure, and never rate on story points alone: people then optimize their own points over work that helps others (Forsgren and others 2021, SPACE). Google's team-effectiveness researchers dropped lines of code and bugs fixed as measures.
- **AI tools move the bottleneck.** In DORA's 2025 survey, AI adoption went with lower delivery stability. More generated code needs more tests and review time, so plan review capacity before adding generation.
- **Plan for turnover.** Overall attrition in India was 16.2% in 2025 (Aon, 1,400 organizations, all industries). Wherever the team sits, keep each area known to two people and the setup written down.

The links for each study are in `EVIDENCE.md` at the root of the fde-kit repo.

## Rules

- Anything about a named person stays between you and the user. Don't write it into a ticket, a channel, or a shared doc.
- Draft messages to the team. The user sends them.
