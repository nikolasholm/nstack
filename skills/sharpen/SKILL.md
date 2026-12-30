---
name: sharpen
description: Turns what the user corrected in the current chat into a change to the nstack skill that should have prevented it. Works on this chat only. Invoke explicitly with /sharpen.
disable-model-invocation: true
---

# /sharpen

Something in this chat went wrong that a skill should have prevented. Change the skill so it does not happen again in any project. `/sharpen <what>` takes the lesson as given. A bare `/sharpen` finds it in this chat.

1. **This chat only.** The lessons are the places where the user corrected you, rejected a result or had to say something twice. Read no other chats, transcripts or git history.
2. **Keep what is general.** A lesson counts if it would have gone wrong the same way in another project. A fact about this project belongs in that project's own rules, so name it and leave it alone. A one-off belongs nowhere. Most chats hold one lesson or none, so do not go looking for more.
3. **Find its home.** Read the skill that was in use when it went wrong, under `~/.nstack/skills/`. Behaviour that is not tied to one skill goes in `nstack`. Do not create a new skill.
4. **Check what is already there.** If a line already covers it and was not followed, that line was too weak or too vague, so rewrite it. Add a line only when nothing covers it.
5. **Write the rule, not the incident.** One line in the skill's own voice that says what to do, with the reason if it is not obvious. No mention of this chat, this project or what happened.
6. **Apply it.** Edit the file in `~/.nstack`. That is the git repo behind every installed skill, so the change is live in all projects at once. It sits outside the current project, so if the write is blocked, ask for access and do not put the rule anywhere else. If `skills/nstack/SKILL.md` changed, run `~/.nstack/install.sh`.
7. **Commit.** `git -C ~/.nstack commit -m "<the rule>" -- <files you edited>`, so nothing else in the repo goes along. Do not push.

Output: each changed line before and after with its file, anything left out and why, and that it is committed but not pushed. If nothing counted, say so and change nothing.
