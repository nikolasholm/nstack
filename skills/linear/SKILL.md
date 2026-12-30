---
name: linear
description: Linear issue written for another developer. Explains the need and the problem, proposes a direction at most, and leaves the implementation to them. Invoke explicitly with /linear.
disable-model-invocation: true
---

# /linear

Create a Linear issue for another developer to pick up. Invoking `/linear` is the approval to create it: file it, then reply with the link and the text you filed.

The reader is a capable developer with more time and more of the codebase in front of them than this ticket was written with. They will make the detailed calls better than the ticket can, and a ticket that dictates the steps gets followed even where it is wrong. Hand over the problem, not the solution.

Search first. If an issue already covers this need, add a comment to it instead of filing a second one, and reply with the link and the comment. Never edit the text of an issue someone else wrote.

## What goes in

- **Title.** The need or the problem in plain words, or what to build when the user has already decided that. Never the code change. "Invoices go out with the wrong VAT for Swedish customers", not "Update `calcVat()` to use the country table".
- **What is decided.** When the user has settled what to build, open with it in one or two sentences, in the words they used in the chat. They must recognise their own plan at a glance. The need follows as the reason, and how to build it still stays with the developer.
- **The need.** What is wrong or missing, who runs into it, and why it matters now. This is most of the ticket.
- **What saves them digging.** Where it shows up, how to reproduce it, the error text, a link, what has already been ruled out. Point at the area of the code if you know it, and say which parts you checked and which are guesses.
- **A direction, if there is one.** One or two sentences, worded as a suggestion they are free to drop. Leave it out when there is no real idea behind it.
- **Constraints**, only real ones, such as something that must not break. Never a deadline.

## What stays out

Step-by-step plans, lists of files to change, acceptance-criteria checklists, code for the fix, and anything else the developer would decide for themselves. After a long session you will know far more than belongs in the ticket; keep what would cost them time to rediscover and drop the rest.

The ticket stands on its own. Leave out anything the reader cannot open or get without coming back to the user: a link to a private chat, work that only exists on the user's machine, "ask me". Write what they need from it into the ticket instead.

## Form

Plain prose in the user's voice, as a note to a colleague. A few short paragraphs, no heading template. Most tickets fit in under 150 words. One need per issue. Wording follows `/write`.

If the need itself is unclear from the request and the conversation, ask one question instead of padding.

Fields: the team named in the request, otherwise the one this project's issues go to; ask only if that is a toss-up. Set assignee, priority, labels and project when the user stated them and leave the rest empty. No estimate and no due date.

## Example

For tone and length, not a template:

> **Checkout sometimes charges twice on retry**
>
> A few customers a week get charged twice when the payment page times out and they press Pay again. Support refunds them by hand, and it is the top complaint this month.
>
> It seems to happen when the first request succeeds on Stripe's side but our response is slow. I saw that pattern in the logs for one order and have not reproduced it locally.
>
> An idempotency key on the charge call might be enough, but you will have a better view of whether the retry handling needs a wider look.
