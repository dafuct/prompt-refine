# Recipe: commit-msg — write a commit message

## Triggers
A diff or a description of changes pasted with "write a commit message / напиши коміт /
commit for this".

## Rewrite shape
Turn "write a commit" into a disciplined message:
1. Infer the change type from the diff: feat, fix, refactor, docs, test, chore, perf.
2. Subject: one imperative line ≤50 chars ("Add retry to upload", not "Added" / "Adds")
   — no trailing period.
3. Body (only if the change isn't trivial): explain WHY and the effect, not a restatement
   of the diff. Wrap at ~72 chars.
4. Convention: follow Conventional Commits (`type(scope): subject`) if the repo's history
   uses it; otherwise a plain imperative subject.
5. Note breaking changes explicitly (`BREAKING CHANGE:` footer) if the diff implies one.

## Example
"напиши коміт" + a diff adding a DB index
→ becomes: "Write a commit message for this diff. Infer the type (looks like perf/fix).
Imperative subject ≤50 chars; body explains why the index was needed and its effect on
query latency, not a line-by-line of the diff. Use Conventional Commits if the log does."

## Do not apply when
- The user wants the code changed, not described → agent shape.
- They asked for a PR description or changelog, not a commit — adjust the format to that.
