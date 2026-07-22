# Recipe: agent — direct order to change code

## Triggers
Imperative on this project's code: "додай", "поправ", "зроби", "implement", "fix",
"refactor" targeting files or features of the current repo, with enough detail to
start.

## Rewrite shape
Keep the task, append an execution contract:
1. Done criteria — observable results, not activities ("429 returned over the limit",
   not "add middleware"). Derive from the ask; label derived ones.
2. Verification duty: run the project's tests/linter after the change; if none apply,
   run or exercise the changed path once. NEVER report "done" without having
   verified — if verification is impossible, say so explicitly instead of claiming
   success.
3. Boundaries: touch only what the task needs; no drive-by refactors; follow the
   repo's existing patterns and CLAUDE.md rules.
4. Report shape: what changed (files), how it was verified (command + result), risks
   or follow-ups if any.

## Example
"додай rate limiting в API"
→ becomes: same task + "Done: перевищення ліміту → 429 з Retry-After; існуючі тести
зелені; нові тести покривають ліміт, burst і скидання вікна. Прожени тести перед
звітом. Зміни тільки шар API. Звіт: файли, команда перевірки, ризики."

## Do not apply when
- The request is to EXPLAIN or PLAN code, not change it.
- It's big and critically underspecified → interview shape first.
