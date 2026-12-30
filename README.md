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
| `/ship` | Verify, clean up and deploy |
| `/linear` | Ticket for another developer: the need, not the steps |
| `/weekly` | Weekly status for owners and management, from git, Linear and Slack |
| `/slides` | Presentation slides style |
| `/write` | Text for other people: email, Slack, documents |
| `/dude` | Cut the last message down to the point |
| `/second` | Blind second answer from another vendor's model, compared with the first |
| `/sharpen` | Turn a correction from this chat into a change to the skill that missed it |
