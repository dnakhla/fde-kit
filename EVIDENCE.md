# Evidence

Every rule in the skills comes from a book, a study, or a vendor's documentation. This file lists each source, what the kit takes from it, and how it was checked.

How the sources were checked, on 2026-12-07:

- **Books.** Each quoted sentence was matched against the full text of the book. Principles are restated in the kit's own words, and quotes are kept short.
- **Studies and web pages.** Each link was opened, and the number or sentence the kit uses was found on the page.
- **Vendor accounts.** A company describing its own product is marked as a vendor's account. Treat it as a report, not as a study.

A rule with no source is marked as house practice in the skill that states it.

## Books

### Working with a client

- **Peter Block, *Flawless Consulting* (third edition, 2011).** Do your own discovery before accepting the client's statement of the problem. Settle what each side owes during contracting, and renegotiate at the moment the client's wants change. Name resistance in neutral words, then stop talking. Finish presenting in the first fifth of a readout meeting. "The point of maximum leverage for consultants is probably during the contracting phase of the project." Used in `discovery`, `scope-engagement`, `scope-change`, `readout`.
- **David Maister, Charles Green, and Robert Galford, *The Trusted Advisor* (2000).** An accurate problem statement is most of the solution. Don't ask for follow-on work too soon. Used in `discovery`, `readout`.
- **Barbara Minto, *The Pyramid Principle* (2009 ed.).** Write the likely causes before gathering data. Put the action before the argument. Open with the situation, the complication, and the question. Used in `discovery`, `readout`, `status-report`.
- **Richard Rumelt, *Good Strategy Bad Strategy* (2011).** Diagnose before recommending, and test a favored idea instead of defending it. "The kernel of a strategy contains three elements: a diagnosis, a guiding policy, and coherent action." Used in `discovery`, `readout`.
- **Rob Fitzpatrick, *The Mom Test* (2013).** Ask about what people did, not what they think of your idea, and end a conversation with a commitment. "Compliments are the fool's gold of customer learning: shiny, distracting, and entirely worthless." Used in `discovery`.
- **Neil Rackham, *SPIN Selling* (1988).** In large sales, a need the buyer states predicts success and a complaint does not. Presenting capabilities too soon is a common mistake. Aim each conversation at one agreed action. Used in `discovery`.
- **Alan Weiss, *Value-Based Fees* (2002).** Write a proposal only after agreement on objectives, measures, and value. State outcomes, not tasks. Offer options. Take scope out when the budget goes down. "Fine, but what value would you like me to remove?" Used in `discovery`, `scope-engagement`, `scope-change`.
- **Roger Fisher and William Ury, *Getting to Yes* (1981).** Ask instead of assert, decide on a standard and not on pressure, and involve the other side in shaping the plan. "Statements generate resistance, whereas questions generate answers." Used in `scope-engagement`, `scope-change`.
- **Chris Voss, *Never Split the Difference* (2016).** Say the worst thing the other side could say about you before they do. Used in `scope-change`.
- **Robert Cialdini, *Influence* (1984).** A written commitment holds better than a spoken one. Used in `scope-change`.

### Scoping and estimating

- **Ryan Singer, *Shape Up* (2019).** Set the time budget before the design and let the scope vary. Name the rabbit holes and what is out. Cut work into scopes that can each be finished, and track whether work is still unknown or only needs doing. "You can think of the appetite as a time budget for a standard team size." Used in `scope-engagement`, `task-spec`, `work-breakdown`, `status-report`, `estimate`.
- **Philip Tetlock and Dan Gardner, *Superforecasting* (2015).** Start from how often similar cases turned out a given way. Break a question into parts. Update often and in small steps. "by breaking down the question, we can better separate the knowable and the unknowable." Used in `estimate`.
- **Daniel Kahneman, *Thinking, Fast and Slow* (2011).** Anchor on a base rate. Stated ranges are too narrow: chief financial officers' 80% ranges missed 67% of the time. Run a premortem before committing. Used in `estimate`.

### Designing software

- **John Ousterhout, *A Philosophy of Software Design* (second edition, 2021).** Prefer deep modules with small interfaces, and design it twice. "Complexity is caused by two things: dependencies and obscurity." Used in `design-doc`.
- **David Thomas and Andrew Hunt, *The Pragmatic Programmer* (twentieth anniversary edition, 2019).** A requirement change belongs in one module. Build a thin end-to-end path first. "Tracer code is not disposable: you write it for keeps." Used in `design-doc`, `work-breakdown`.
- **Martin Kleppmann, *Designing Data-Intensive Applications*.** Keep one system of record and make derived data rebuildable. A timeout means the outcome is unknown, so a retried write needs an idempotency key. Used in `design-doc`, `handover`.

### Evaluating AI systems

- **Trey Grainger, Doug Turnbull, and Max Irwin, *AI-Powered Search* (2024).** Grade documents against queries in a judgment list. Chunking has no settled answer. Rank fusion helps when the result lists complement each other. Used in `ai-eval`.
- **Christopher Manning, Prabhakar Raghavan, and Hinrich Schütze, *Introduction to Information Retrieval* (2008).** Relevance is judged against the information need. Use at least 50 needs. Accuracy misleads on skewed data. Used in `ai-eval`.
- **Shunyu Yao and others, "ReAct: Synergizing Reasoning and Acting in Language Models" (2022).** Uninformative search made up 23% of the agent's error cases. Used in `ai-eval`. <https://arxiv.org/abs/2210.03629>

### Writing documentation

- **Titus Winters, Tom Manshreck, and Hyrum Wright, *Software Engineering at Google* (2020), chapter 10.** Write for one audience and one purpose. Keep docs beside the code, owned and reviewed like code. Used in `handover`.
- **Google developer documentation style guide.** One action per step, with its result. Plain words for a global audience. Used in `handover`, `task-spec`. <https://developers.google.com/style>

## Studies

### Distributed teams

- Herbsleb and Mockus (2003). Cross-site work took about two and a half times as long. <https://mockus.org/papers/delay.pdf>
- Espinosa, Nan, and Carmel (2007). A large time-zone gap hurt accuracy and a small one did not. <https://api.figshare.com/v2/articles/23889075>
- Moe and others (2014). Four companies ended offshore contracts over low software quality. <https://link.springer.com/article/10.1007/s10664-013-9272-x>
- Damian and Zowghi (2003). Multi-site trouble traced to no shared understanding of requirements. <https://link.springer.com/article/10.1007/s00766-003-0173-1>
- Hofstede country scores. Power distance 77 for India and 40 for the United States. <https://www.theculturefactor.com/country-comparison-tool?countries=india%2Cunited+states>
- Erin Meyer. Individuals vary considerably within a culture. <https://erinmeyer.com/team-culture-mapping-report/>
- Aon (2026). Attrition in India was 16.2% in 2025 across 1,400 organizations. <https://www.aon.com/apac/in-the-press/asia-newsroom/2026/aon-survey-projects-slight-uptick-in-salaries-in-india-2026>

### Review, focus, and safety

- Sadowski and others (2018). At Google the median change was 24 lines and the median review took under 4 hours. <https://storage.googleapis.com/gweb-research2023-media/pubtools/4476.pdf>
- Parnin and Rugaber (2011). After an interruption, 10% of sessions resumed coding within a minute. <http://chrisparnin.me/pdf/parnin-sqj11.pdf>
- Edmondson (1999). Psychological safety and learning in 51 work teams. <https://web.mit.edu/curhan/www/docs/Articles/15341_Readings/Group_Performance/Edmondson%20Psychological%20safety.pdf>

### Estimates and measurement

- Jørgensen and Grimstad (2005). Surveys put 60 to 80% of projects over budget, by about 30% on average. <https://cms.simula.no/sites/default/files/publications/Jorgensen.2005.2.pdf>
- Jørgensen and Sjøberg (2001). Optimistic estimates led to more errors in the code. <https://cms.simula.no/sites/default/files/publications/SE.4.Joergensen.2001.a.pdf>
- Forsgren and others (2021), the SPACE framework. Use several kinds of measure, never one. <https://people.uncw.edu/vetterr/classes/csc550-spring2023/The%20SPACE%20of%20Developer%20Productivity.pdf>
- Google re:Work, team effectiveness. Lines of code and bugs fixed were dropped as measures. <https://rework.withgoogle.com/intl/en/guides/understand-team-effectiveness>
- DORA (2025). AI adoption went with lower delivery stability. <https://cloud.google.com/blog/products/ai-machine-learning/announcing-the-2025-dora-report>

### Architecture

- Martin Fowler, MonolithFirst. <https://martinfowler.com/bliki/MonolithFirst.html>
- Sam Newman, microservices for greenfield. <https://samnewman.io/blog/2015/04/07/microservices-for-greenfield>
- DORA, loosely coupled teams. <https://dora.dev/capabilities/loosely-coupled-teams>
- Amazon Prime Video (2023, archived), a vendor's account. Folding a distributed service into one process cut its infrastructure cost by over 90%. <https://web.archive.org/web/20230504060528/https://www.primevideotech.com/video-streaming/scaling-up-the-prime-video-audio-video-monitoring-service-and-reducing-costs-by-90>
- Parnas (1972), on the criteria for decomposing systems into modules. <https://win.tue.nl/~wstomv/edu/2ip30/references/criteria_for_modularization.pdf>
- Tornhill and Borg (2022). Low-quality files had 15 times more defects in 39 codebases. <https://arxiv.org/abs/2203.04374>

### Working with coding agents

- Gloaguen and others (2026). Context files did not generally improve task success and raised inference cost by over 20%. <https://arxiv.org/abs/2602.11988>
- Lulla and others (2026). `AGENTS.md` went with 28.64% lower median runtime at comparable completion. <https://arxiv.org/abs/2601.20404>
- Anthropic, prompting best practices. Give the reason behind an instruction, and use XML tags to separate parts of a prompt. <https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices>
- Anthropic, Claude Code memory docs. `CLAUDE.md` is context, not enforced configuration. Target under 200 lines. <https://code.claude.com/docs/en/memory>
- Anthropic, effective context engineering, a vendor's account. <https://www.anthropic.com/research/effective-context-engineering-for-ai-agents>
- Anthropic, harnesses for long-running agents, a vendor's account. <https://www.anthropic.com/research/effective-harnesses-for-long-running-agents>
- OpenAI, harness engineering, a vendor's account. <https://openai.com/index/harness-engineering/>
- Cursor, scaling agents, a vendor's account. <https://cursor.com/blog/scaling-agents>

## Known gaps

- No book on managing engineers is behind `team-lead`. It rests on the studies listed here.
- The kit has no rule about pricing. That decision belongs to whoever owns the commercial relationship.
- Two studies of instruction files disagree, and both are listed. The kit's advice to keep such files short is a judgment made between them.
