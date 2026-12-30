---
name: reply
description: Drafts the user's answer to a message someone sent them, such as a Slack thread, an email or a customer case. Reads the whole thread, checks what it claims against the data or the code, and returns a reply ready to paste. Use whenever the user pastes a message or a Slack link and asks what to say, answer or reply, or asks for help writing back.
---

# /reply

Someone wrote to the user and the user has to answer. The reply goes out under the user's name, to people who know the business and will notice a wrong fact. It has to be right before it is well worded.

1. **Read all of it.** A Slack link is the permission to read that thread and the messages around it, private channels included. For a pasted message with no link, search for it and read the rest of the thread. Open what the thread points to: the ticket, the pull request, the document. If something cannot be opened, say so and work from what was pasted.
2. **Say what it is.** In two or three lines: what is asked or claimed, and what they need from the user. If the user only asked what the thread is about or whether it makes sense, answer that and stop. Draft a reply when they ask what to say.
3. **Check the facts.** Every fact the reply will rest on, theirs and the user's, is checked against the data or the code before it goes in. A claim you could not check stays out of the reply or is worded as a question.
4. **Take the user's position.** If they gave one, the reply says that. If a fact speaks against it, tell the user below the draft and leave the draft as they asked. If they gave none, recommend one in a line and draft that.
5. **Draft.** Answer what was asked first, then the one or two facts that carry the answer, with the numbers. Write in the language the other person wrote in, and the way the user writes in that thread. About as long as the messages around it. Wording follows `/write`.

## What stays out

- A date, a delivery or a decision the user did not state. Never commit the user to anything.
- Blame. Criticise the thing and not the person, unless the user says otherwise.
- How you found the answer, table and file names, and anything the reader did not ask about.

## Output

The reply first, ready to paste. Below it, apart from the reply and in a few short lines: what you checked and what it showed, anything the user should know but not say in the channel, and anything you could not verify.

One version. When the user asks for a change, change only what they named. Never send or post it.
