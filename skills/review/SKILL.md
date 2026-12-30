---
name: review
description: Code review for bugs, database schema, unnecessary complexity and architectural problems. Reviews the current branch's changes or the code named in the request. Invoke explicitly with /review.
disable-model-invocation: true
---

# /review

Default scope: the current branch against its base, plus uncommitted changes. Read-only unless asked to fix.

When this chat wrote the change, hand the review to a fresh subagent, because the author agrees with its own reasoning. Give it the scope, what the change is meant to do and this skill, and nothing that was worked out here. If there are no subagents, review it yourself and say that the author reviewed its own work.

Look for, in this order:

1. **Bugs.** Wrong behaviour, real cases left unhandled, races, broken callers. Read the callers and the code around the change, not just the diff.
2. **Database schema.** Code is cheap to rewrite and data is not, so every table, column, constraint and migration in the change gets the hardest look. Flag a table or column the change does not need, a fact stored twice or one that can be derived, a nullable, text or JSON column standing in for a real type or relation, a missing constraint, and a migration that is unsafe on existing data. Give the simpler shape.
3. **Unnecessary complexity.** Code, abstractions, options or dependencies the change does not need.
4. **Architectural problems.** Logic in the wrong layer, a second source of truth, coupling that makes the next change hard, violations of the project's own rules.

When asked to review the schema itself, read all of it for the same things, plus tables and columns that nothing reads or writes. For each one, say what depends on it and how to migrate without losing data. A review never drops or alters anything in a database.

Skip style, formatting, naming taste and anything a linter catches.

Substantiate every finding by reading the code path, and by running it when that is cheap. Drop what does not hold up, or label it as a suspicion.

Output: a one-line verdict first (ship, or fix first), then findings ordered by severity. Each finding: `file:line`, what is wrong, the concrete failure or cost, the fix. If there is nothing to report, say so in one line.
