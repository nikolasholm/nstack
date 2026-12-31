# nstack

Personal skills for AI coding agents. `nstack` is the default working mode that sets how the agent communicates, decides and writes code. The other skills are slash commands for specific jobs.

## Install for Cursor

```sh
git clone https://github.com/nikolasholm/nstack.git
./nstack/install.sh
```

The installer links the repo to `~/.nstack`, links each skill into `~/.agents/skills` where Cursor finds it, and writes the default working mode to `~/.cursor/rules/nstack.mdc` as an always-on rule. Type `/` in a Cursor chat to see the skills.

The same run sets up Claude Code and Codex.

To update, run `git pull` and then `./install.sh` again. Cursor reads a copy of the default working mode, so it needs the rerun.

## Skills

| Skill | Use for |
| --- | --- |
| `/nstack` | Default working mode, applied to every task |
| `/build` | Autonomous, long-running implementation |
| `/design` | Visual language, components and UI patterns |
| `/review` | Bugs, database schema, unnecessary complexity, architectural problems |
| `/security` | Supabase security: quick check, or `/security full` for the full analysis |
| `/update` | Which package updates and advisories matter, and what breaks |
| `/test` | Click a feature through in the local browser and leave the view open |
| `/ship` | Verify, clean up and deploy |
| `/logs` | What broke in production and who is probing the app |
| `/linear` | Ticket for the team, a named person or `me`: the need, not the steps. `/linear auto` writes a detailed one for a coding agent |
| `/weekly` | Weekly status for owners and management, from git, Linear and Slack |
| `/slides` | Presentation slide style |
| `/memo` | One-page memo or report for owners and management |
| `/write` | Text for other people: email, Slack, documents |
| `/reply` | Answer to a Slack thread or message, with the facts checked |
| `/work` | Unanswered Slack and Gmail: what needs you, each next step left as a draft |
| `/data` | A number or a list from live data, or a check of a claim |
| `/think` | Sparring on a judgment call or a plan |
| `/recall` | What earlier chats decided |
| `/dude` | Cut the last message down to the point |
| `/second` | Blind second answer from another vendor's model, compared with the first |
| `/sharpen` | Turn a correction from this chat into a change to the skill that missed it |
