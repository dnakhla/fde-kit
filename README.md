# fde-kit

Fourteen skills for Codex and Claude Code that help a forward deployed engineer run a client engagement: find the real problem, scope it, design it, split it across people and agents, report on it, and hand it over.

Each skill is a short instruction file the agent loads when your request matches it. The rules in them come from books and studies, listed with links in [EVIDENCE.md](EVIDENCE.md).

## Install

You need Codex or Claude Code, and `git`.

```sh
git clone https://github.com/dnakhla/fde-kit.git
sh fde-kit/install.sh
```

The installer copies the skills into `~/.agents/skills`, where Codex reads personal skills, and links them into `~/.claude/skills` if you use Claude Code. It prints `installed 14 skills`. If you already have a skill with one of these names, it stops and changes nothing.

To update, run `git pull` in the clone and run the installer again.

## Use a skill

Ask for the work in plain words. The agent loads the skill whose description matches. To pick one yourself, type `$estimate` in Codex or `/estimate` in Claude Code.

| When you are | Skill | Ask for |
|---|---|---|
| Meeting a client about a problem | `discovery` | "Prep me for Thursday's call with the ops team" |
| Agreeing what to build | `scope-engagement` | "Write the scope for a six-week pilot" |
| Asked for a date | `estimate` | "Can we hit March 1?" |
| Choosing how to build it | `design-doc` | "Design the ingestion service, two options" |
| Explaining the system | `arch-diagram` | "Draw the AWS architecture" |
| Changing a prompt, a model, or search | `ai-eval` | "Is the new retriever better?" |
| Splitting the work | `work-breakdown` | "Break this design into issues for three people" |
| Handing off one piece | `task-spec` | "Write the ticket for the upload endpoint" |
| Leading the team | `team-lead` | "Reviews wait a day across time zones. What do I change?" |
| Setting up a coding agent | `agent-instructions` | "Write the AGENTS.md for this repo" |
| Reporting progress | `status-report` | "Write this week's client update" |
| Facing a new ask or a slip | `scope-change` | "The client wants SSO added. Draft my reply" |
| Presenting what you found | `readout` | "Write the end-of-pilot readout" |
| Leaving | `handover` | "Write the runbook for their team" |

## Follow one engagement

A logistics client asks for "a chatbot over our shipping manuals."

1. `discovery` prepares questions about what the dispatchers do today. The call shows the real cost is 40 minutes per exception looking up customs rules.
2. `scope-engagement` writes a six-week pilot: one outcome, one measure, what is out, and what the client must provide.
3. `estimate` checks the date against how long similar work took, and returns a range with its assumptions.
4. `design-doc` compares two designs and recommends one. `arch-diagram` draws it.
5. `ai-eval` builds a test set from 60 real dispatcher questions before any tuning starts.
6. `work-breakdown` cuts the design into issues. `task-spec` writes each one so an engineer or a coding agent can build it without a call.
7. `status-report` writes the weekly update from the tracker and the code host.
8. In week four the client asks for a second language. `scope-change` drafts a reply that trades it against another item.
9. `readout` presents the pilot's result, with the recommendation first.
10. `handover` writes the runbook, and a client engineer follows it without help.

## Set up the agent for client work

The skills assume the agent can read your code host, issue tracker, chat, and mail through connectors or command-line tools. They read from those tools and draft what goes out. They never send.

Make sending wait for your approval in the tool's own settings, because an instruction in a prompt is weighed and a setting is enforced.

For Codex, add to `~/.codex/config.toml`:

```toml
[apps._default]
default_tools_approval_mode = "writes"
```

This prompts before any connected-app tool that is not marked read-only. Then add to `~/.codex/rules/default.rules`:

```
prefix_rule(pattern=["git", "push"], decision="prompt", justification="A push is public before anyone can pull it back.")
```

For Claude Code, add to `~/.claude/settings.json`:

```json
{ "permissions": { "ask": ["Bash(git push *)"] } }
```

## Add the rules block

The kit includes a short rules file that tells the agent how to work on an engagement: read the tools first, link every claim, draft before sending, verify every change.

```sh
sh fde-kit/install.sh --rules
```

This adds one marked block to `~/.agents/AGENTS.md` if you have that file, or to `~/.codex/AGENTS.md` if you don't. It keeps a dated copy of the file first and leaves the rest of the file as it was. For Claude Code, it prints the one line to add to `~/.claude/CLAUDE.md`.

## Use it in ChatGPT

ChatGPT has no skills folder, so the kit carries the same rules as one block of text. In ChatGPT on the web, open **Settings**, select **Personalization**, and under **Custom instructions** select **ChatGPT**. Paste the contents of [custom-instructions.txt](custom-instructions.txt) there. The block is under 1,500 characters, the limit on ChatGPT's free plans.

Codex takes its custom instructions from `AGENTS.md`, which the rules block in the preceding section covers.

## Remove it

Delete the skill folders that contain a `.fde-kit` file from `~/.agents/skills`, delete the links with the same names from `~/.claude/skills`, and delete the lines between `fde-kit:start` and `fde-kit:end` in your rules file.

## What it doesn't do

- It doesn't call your tracker's API. Use the vendor's own skill or connector for that, such as OpenAI's `linear` skill. `work-breakdown` decides what to create.
- It doesn't set prices. The skills leave commercial terms blank.
- It doesn't replace the client's security rules. Client data stays where the client keeps it.

## Change a skill

Read [CLAUDE.md](CLAUDE.md) first. Run `sh test.sh` before you commit.

## License

MIT. Book quotations in the skills are short excerpts with attribution.
