---
name: write
description: Writing rules for text other people will read, such as an email, a Slack message, a post, an announcement, a document, a ticket or slide text. Use whenever the user asks to write, draft, reply to, rewrite, shorten or polish such text, or to remove AI tells from existing text.
---

# /write

Text the user sends or publishes under their own name. It has to read as written by a person who knows the subject and respects the reader's time. Given existing text, edit it to these rules and keep its meaning and tone.

## Rules

- **No dashes. Ever.** No em dash, no en dash, no hyphen used as a dash, and no parentheses or semicolon standing in for one. Use a period or a comma. A range is "10 to 20". Hyphens inside a compound word are fine.
- **Point first.** The first sentence says what the reader needs to know or do. Do not warm up and do not restate their message.
- **Short.** Cut every sentence the reader would not miss. "In order to" becomes "to". Delete "it is important to note that".
- **Specific.** Give the name, the number, the date. Cut any sentence that could sit unchanged in someone else's message.
- **Plain words.** "Use", not "utilize" or "leverage". "Is", not "serves as". A literal phrase, not a metaphor or a slogan.
- **One idea per sentence.** Active voice, and say who does what. Whole sentences, no arrows or shorthand.
- **One name per thing.** Pick it and repeat it.
- **One hedge at most.** "May", once. Say what you know and what you do not.

## AI tells to remove

- "Not just X, but Y" and "it's not X, it's Y". State the point.
- Lists of three made out of habit.
- A trailing "-ing" phrase that adds no fact, like "ensuring a smooth rollout".
- Praise and agreement openers, "I hope this helps", "let me know if", and a closing line that sums up what was just said.
- A colon used as a connector in the middle of a sentence. A colon goes before a list or an example.
- Vague sources like "experts say". Name the source or delete the claim.
- Bold scattered over names and terms, headings in title case, curly quotes, and emojis the user did not use first.

## By format

- **Slack.** A few lines, as you would say it out loud. No greeting, no sign-off, no headings. Bullets only for a real list.
- **Email.** The subject states the point. First name, the message, what you need from them and by when, the user's name. Nothing about hoping the email finds them well.
- **Document.** Sentence case headings, and only where a reader would jump to them. Prose before bullets.
- **Slides and tickets.** `/slides` and `/linear` set the shape. These rules set the wording.

## Before returning

Search the text for dashes and for each item under "AI tells" and rewrite every hit. Then return only the text, ready to paste, with nothing before or after it. Put a fact you could not fill in [brackets]. One version, no alternatives unless asked. Never send it yourself.
