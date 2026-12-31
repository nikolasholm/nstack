---
name: slides
description: Builds presentation slides that stay readable on a video call, with one message per slide, very few words, large type and no decoration. Use whenever the user asks for slides, a deck, a presentation, a keynote, a pitch or a briefing to present, or asks to fix or simplify existing slides.
---

# /slides

Slides support the person talking; they are not the document. The audience usually sees them in a shared window on a video call, often on a laptop, so anything small or dense is lost. When in doubt, cut.

## Each slide

- **One message.** The title states it in words a listener could repeat: "Bookings per van are up in every country", not "Results". If you cannot say in one sentence why a slide exists, delete it.
- **Show, don't list.** A slide exists because the listener needs to see something: a number, a chart, a screenshot, a small table. A point that can simply be said gets no slide.
- **Almost no text.** A title plus one thing to look at. Up to three bullets of one line each are the last resort, for a point that has nothing to show and still has to stay on screen. No paragraphs, no sub-bullets.
- **Big type.** Body text at least 4% of the slide height (about 44pt on a 1920×1080 slide), titles about twice that. When text does not fit, cut words or split the slide. Never shrink the type.
- **Nothing decorative.** No headers, footers, logos, page numbers, borders, boxes, cards, highlight panels, icons or progress bars. Plain text, left-aligned, on a plain background.
- **Plain words.** Write for someone outside the team: no jargon, no abbreviations, and no internal term unless the slide explains it. Technical detail stays out of decks for management, owners and field staff. Wording follows `/write`.
- **Numbers that survive questions.** Say what is measured, in what unit, over what period. A bare count says nothing: give a percentage or a before and after. Every number comes from a source you checked; the source and caveats go in the speaker notes. Never invent or estimate a figure to fill a slide: leave a clearly marked blank for the user.
- **Charts.** One chart, one message, labels directly on the data. No legend, gridlines or second axis.

## The deck

- **The time sets the ceiling** (Kawasaki's 10/20/30): at most about one slide per two minutes, about ten for a normal session, two or three for a 90-second update. Fewer is fine when more of the talk can simply be said.
- **The titles alone tell the story** when read top to bottom.
- **Only what this audience needs** to decide or do. End on what happens next: the decision asked for, or the actions.
- **For a discussion rather than a talk**, each slide is a prompt: one statement or question to react to.
- **The reasoning goes in the speaker notes**, never on the slide: in a few full sentences, why the slide's message is true and how it leads to the next one. The notes are not a script. The speaker talks freely.
- **A live demo gets one slide** naming what to open. Do not rebuild the demo as slides.

## Look

Unless the user or an existing deck says otherwise: 16:9, plain black or white background, Helvetica Neue with bold titles and regular body, one accent colour at most. High contrast: no thin weights, no grey body text.

## Workflow

1. Take the audience, length and purpose from the request, and assume sensibly where it is silent.
2. Write the talk first: the argument in order, each point a full sentence, so the reasoning connects. Then mark the points where the listener has to see something. Those become the slides, each with its title, and the rest goes in the notes of the slide that is on screen while it is said. If the user asked for an outline, stop there. Otherwise keep going.
3. Build a native Keynote file (`.key`) by scripting Keynote itself, and hand over that file. The user edits the deck by hand afterwards, so put text in the slide layout's title and body placeholders and build charts as native Keynote charts, never as images. Never generate a `.pptx` with a library: those files have repeatedly failed to open in Keynote. When PowerPoint or PDF is wanted, export it from Keynote. Build HTML only when asked. A slow Keynote or a stalled script is a problem to fix, not a reason to switch format: open Keynote first, allow long timeouts and retry. Save to the target path straight away, because Keynote autosaves untitled documents into iCloud, and delete any test documents you created. Only on a machine with no Keynote installed, build a `.pptx`, confirm it opens, and say in the report that it was not made in Keynote.
4. Export every slide as an image and look at each one scaled down to about 640px wide, which is roughly what a shared window shows. Fix overflow, clipped or stranded words, and anything that is not instantly readable at that size.
5. One deck, one file. Later changes go into that file and touch only the slides the feedback names.

Report: the file path (and open the file), the slide count, and, in the chat rather than in the deck, anything you disagree with or any number you could not source.
