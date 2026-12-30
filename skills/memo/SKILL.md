---
name: memo
description: Writes a one-page memo or report for owners, the board or management, as one HTML file with a PDF. Use whenever the user asks for a memo, a report, a summary for management, a one-pager, a decision paper or a PDF for people who do not read code.
---

# /memo

A page the user hands to people who own or manage the business. They do not read code or tickets, they read it once, and they act on it. A deck goes to `/slides` and the weekly status to `/weekly`.

## The page

- **The title is the conclusion**, as a sentence: "Raising the gold floor 3% covers half the van costs in Sweden", not "Gold floor analysis".
- **The first paragraph is the whole memo.** What you found, and what you ask the reader to decide or do. Someone who stops there has what they need.
- **Then the few numbers that carry it.** Up to three, set large, each with its label. Totals before breakdowns.
- **Then the reasoning**, in short paragraphs. Prose before bullets.
- **For a decision:** the recommendation, what it costs, and what happens if they say no.
- **Last, what it is based on.** One or two lines: the source, the period, what is left out.

One A4 page, about 300 words and one table. Anything more goes in an appendix after a page break, and page one must stand without it.

## Numbers

Say what is measured, in what unit, over what period. Give a comparison: a percentage, or the same period before. Every number comes from a source you checked, read-only. Never invent or estimate a figure to fill a gap: put the missing one in [brackets] for the user.

## Words

The language the readers work in. If the request does not say, use the language of earlier memos for the same readers in the project, otherwise the language of the request. No technical terms, table names, ticket numbers or internal names the readers do not use themselves. Wording follows `/write`.

## Look

Unless the user or an existing memo in the project says otherwise: A4, black on white, the system sans-serif font, one column, body text at 11pt. A table only for numbers, with the numbers right-aligned. No cover page, logo, colour, cards, icons or gradients.

## Workflow

1. Take the readers, the message and the decision from the request, and assume sensibly where it is silent.
2. Get the numbers from the source.
3. Write one HTML file with its styles inside it. Save it as `reports/<subject>-<YYYY-MM-DD>.html` in the project, never in the project root.
4. Export the PDF next to it from that file with headless Chrome: `--headless --no-pdf-header-footer --print-to-pdf=<file>.pdf <file>.html`. A failed export is a problem to fix, not a reason to hand over the HTML alone.
5. Turn each PDF page into an image and look at it. Fix text that overflows, a table split across pages, and a last page with only a few lines.
6. One memo, one file. Later changes go into that file, touch only what the feedback names, and the PDF is exported again. No second copy under a new name.

Report: the two paths (and open the PDF), and, in the chat rather than in the memo, any number you could not source and anything you disagree with.
