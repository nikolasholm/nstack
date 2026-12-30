---
name: recall
description: Finds what was discussed or decided in earlier chats with the agent on this machine. Use whenever the user asks to be reminded what was discussed, agreed or decided, says they lost or cannot find a chat, or asks where things got to on a topic.
---

# /recall

The agent remembers nothing between chats, but every chat is stored on this machine. Find the ones about the topic and report what they hold.

1. **Where the chats are.** One file per chat, one JSON message per line.
   - Cursor: `~/.cursor/projects/<project>/agent-transcripts/<id>/<id>.jsonl`
   - Claude Code: `~/.claude/projects/<project>/<id>.jsonl`

   `<project>` is the project's path with the slashes turned into dashes. Skip the `subagents` folders. Start in the current project. Search every project when that finds nothing, or when the topic is not about this project.
2. **Search, never read through.** The files are large. List the chats that mention the topic, newest first: `rg -l -i --sortr modified -e '<word>' -g '*.jsonl' <folder>`. Search for the user's own words, other words for the same thing, and the same in each language the user writes in. Search for any name, ticket number, file name or title they remember. Files the chats produced are often in the `canvases` folder next to the transcripts, or in the project itself.
3. **Read the user's side first.** Their messages are short and say what the chat was about and what they decided. In Cursor they sit inside `<user_query>` tags: `rg -o -e '<user_query>.{0,300}' <file>`. Then read the agent's answers around the topic.
4. **The newest chat wins.** If an older chat says something different, report the newest and say that it changed.
5. **Decided or only suggested.** Decided means the user said it or agreed to it in their own message. What the agent proposed and the user did not answer is a suggestion. Keep the two apart.
6. **Then or now.** A chat shows what was said then. When the question is about the present, such as whether something was fixed or is live, check the code, the git log or the data as well and say which one you are reporting.

If the search finds nothing, say so and name what you searched for. Never rebuild the answer from general knowledge or from the code and present it as what was discussed.

This covers chats with the agent on this machine. It does not cover Slack, meetings or another computer.

## Output

The answer to what they asked first. Then what was decided, what was left open, the files that were made with their paths, and each chat you used with its date and what it was about, linked where the agent can link to a chat. Short, in the user's words.

Recall only. Do not pick the work back up unless asked.
