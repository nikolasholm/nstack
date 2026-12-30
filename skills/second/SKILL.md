---
name: second
description: Gets a blind second answer to the same question from another vendor's model and compares it with the first. For numbers that will be shown to other people, a bug where the first fix failed, or a judgment call the user doubts. Invoke explicitly with /second.
disable-model-invocation: true
---

# /second

Two models answer the same question without seeing each other, and the differences are the result. `/second <question>` runs both now. A bare `/second` checks your last answer.

1. **Spawn the second.** One subagent on the strongest available model from a different vendor than your own, running in the background. If there is none, use your own model in a fresh subagent and say so.
2. **Keep it blind.** Its prompt holds the question in the user's words, what the user stated as fact, and where to look: the repo path, the database or project, the tools to use. It holds nothing you worked out: no numbers, no queries, no definition you chose, no suspected cause, no recommendation. For a bug, pass the symptoms, the error text and the steps to reproduce.
3. **Read-only.** Tell it to change nothing: no writes to a database, no file edits, no messages sent.
4. **Ask for the working.** It returns the answer, the exact queries or code paths behind it, each choice it had to make (which status counts, which date, what is excluded), and what it is unsure of.
5. **Answer it yourself** while it runs, with the same care, unless your answer already exists.
6. **Settle each difference.** Find why the two differ, which is usually a definition and not arithmetic, then check the data or the code to see which one is right. Never average, and never pick the one that reads better. If only the business can say which definition is right, give both numbers and ask.

Agreement is not proof, since both can make the same assumption. State the definition both used.

Output: the answer first. Then what the two agreed on, each difference with its cause and which side held up, and anything the user has to decide. Name the model that gave the second answer.
