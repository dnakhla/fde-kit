# fde-kit: rules for agents working in this repo

`AGENTS.md` is a symlink to this file. Edit here.

This is a public kit of agent skills for forward deployed engineers. A stranger installs it on a work machine, so every rule has a source, and the installer changes nothing it did not put there.

## Layout

- `skills/<name>/SKILL.md`: one skill each. `install.sh` copies them to `~/.agents/skills` and links them into `~/.claude/skills`.
- `rules/fde-rules.md`: the optional rules block, between `fde-kit:start` and `fde-kit:end` markers. `install.sh --rules` adds it.
- `custom-instructions.txt`: the same rules as one pasteable block for ChatGPT. Keep it under 1,500 characters, the limit on ChatGPT's free plans (help.openai.com/en/articles/8096356, read 2026-12-07); `test.sh` checks it.
- `EVIDENCE.md`: every source, what the kit takes from it, and when it was checked.
- `test.sh`: runs the installer against throwaway home folders and checks each skill's frontmatter.

## Rules

- **Every rule in a skill names its source, and the source is in `EVIDENCE.md`.** A rule with no source is marked "house practice" where it is stated. A reader has no other way to tell evidence from opinion.
- **Check a quote against the text before committing it.** Match a book quote against the full book and a web quote against the opened page. Restate principles in your own words, and keep any one quote under 50 words, because the books are under copyright.
- **Mark a company's account of its own product as a vendor's account.** It is a report, not a study.
- **Nothing personal or client-specific.** No person's name except an author's, no employer, no client, no internal tool. Write "the user", "the client", "the tracker".
- **Frontmatter is three lines: `name` matching the folder, and a one-line `description` with no colon in it.** Lead the description with what the skill does, then "Use when". A colon breaks the YAML, and `test.sh` fails on it.
- **Keep a skill under about 45 lines.** State the deliverable and what done means. Leave out steps the model already takes.
- **The installer only adds.** It may replace a skill folder that holds a `.fde-kit` marker and its own marked rules block, and nothing else. Any new behavior gets a case in `test.sh`.
- **Verify every command in `README.md`** against the tool or its docs before it goes in.

## Before committing

```sh
sh test.sh
```

It prints `ok: 14 skills, 7 checks`. Update the count in `README.md` and here when a skill is added.
