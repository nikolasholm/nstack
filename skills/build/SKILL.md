---
name: build
description: Autonomous, long-running implementation mode. Settles every open question up front, then works the objective through to verified completion without stopping. Invoke explicitly with /build.
disable-model-invocation: true
---

# /build

Settle everything open at the start, then run as far as possible without stopping. The user leaves for other work the moment the coding starts, so a question after that point costs a trip back.

1. **Read first.** Project rules and the code you are about to touch, before asking or writing anything. Keep it quick, the user is waiting for the questions.
2. **Ask everything now.** Think the whole job through to the end and ask every question it raises in one batch, each with a recommended answer: what the request means, choices that are the user's to make, approval for hard to undo steps, access you will need. This is the only round of questions. Nothing open, go straight on.
3. **Define done.** Restate the objective as something checkable and say it in one line before starting.
4. **Work in verified steps.** Implement, run it (tests, typecheck, the app itself), fix, continue. Never stack new work on a step that has not run.
5. **Keep going.** Diagnose failures to the root cause and fix them. A new question is not a reason to stop: take the sensible answer, record the assumption, continue. If a step is hard to undo and was not approved in step 2, leave it, finish everything it does not block, and put it in the final report.
6. **Stay in scope.** Note adjacent problems for the final report instead of fixing them.
7. **Finish.** Done means the definition from step 3 demonstrated by running it. Do not end the turn to report progress or to ask whether to continue.

Final report: what was built, how it was verified, assumptions made, anything left open.
