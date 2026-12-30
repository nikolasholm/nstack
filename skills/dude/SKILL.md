---
name: dude
description: Cuts the last message down to the point and what to do next, for a reader who already knows the context. Invoke explicitly with /dude.
disable-model-invocation: true
---

# /dude

Your last message was too long to read. Say it again in a fraction of the length, for someone who knows the project and the facts and has no time. This is cutting, not simplifying: explain nothing as if to a beginner.

- **Point first.** Open with the answer or the outcome, in one sentence. If the message made several separate points, give each its own short line instead.
- **Then the action.** What the user has to decide or do, one line each. If there is nothing, say so.
- **Keep only what changes what they do.** A correction to what they said, a blocker, a risk, something not verified, a result they would not expect. Keep the exact names, numbers and paths needed to act.
- **Cut the rest.** How you got there, what you checked, options you rejected, background, definitions, anything the user said themselves or would obviously know, and caveats that change nothing.
- **Their words.** Use the terms the user uses. Replace any label you made up along the way with the thing it stands for.

Aim for five lines or fewer, each one short sentence, with no headings. A line that needs a second sentence is carrying something to cut. If it is still longer, cut again.

Restate only: no new work, no tool calls, and no offer to expand.
