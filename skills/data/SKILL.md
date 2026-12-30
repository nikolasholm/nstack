---
name: data
description: Answers a question about the business from live data, such as how many, how much, an average, a trend or a comparison, or whether a claim about the numbers is true. Use whenever the user asks for a number or a list from the database or from analytics.
---

# /data

The user acts on the number, often the same hour and often by passing it on. A wrong definition does more harm than a slow answer.

## Getting it

- **Source.** The production database through the Supabase MCP. Use GA only for website traffic and PostHog only for what people do inside the app. If the user names a source, use that one. Never answer from memory, a document or an old report when the live data can be asked.
- **Read only.** Nothing that writes. No personal data in the output unless the question is about one person or one record.
- **Learn how it is recorded before counting.** Check the schema and the project's notes for which status means done, which date is the event, and which rows are tests or deleted. Never guess what a column means from its name.
- **Check the result.** Compare it with a total you can reach another way. A number that surprises gets a second look before it is reported: the usual causes are a join that repeats rows and a day cut in the wrong time zone.

## Answering

- **The number first.**
- **Then what was counted, in one line.** Which date, which statuses, which countries, what is left out. In the user's words, not column names.
- **Then its scale.** The share of the total, or the same period before. The period as dates, not "last week".
- **Two readings.** If the question can be read two ways that give different numbers, give both, say what each counts and which one you would use. Do not stop to ask.
- **Is this true.** Open with true, false or partly, then the number that shows it and what the claim got wrong.
- **What the data cannot show.** Say when the sample is too small, or when two groups are not like for like, instead of reading a difference into it.

A small table when the answer is per country, route or agent. Nothing about how you got there beyond the definition. Keep the query and show it when asked.

For a number that goes to management, check it with `/second`.
