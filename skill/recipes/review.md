# Recipe: review — code pasted for a look

## Triggers
Code block + "take a look", "check this", "what do you think", "can this be better",
a diff/PR excerpt with a review-ish ask.

## Rewrite shape
Turn "take a look" into a structured review request:
1. Scope: review exactly the pasted code; name the language/framework detected.
2. Check in this order: correctness bugs → edge cases (empty/null/concurrency) →
   security (injection, secrets, unvalidated input) → performance (N+1, needless
   work) → readability/naming.
3. Output shape: findings ranked by severity; each = location, what's wrong, why it
   matters, concrete fix (show the corrected lines). End with one line on what is
   genuinely good.
4. If the code's purpose is unclear, state the assumed purpose first.

## Example
"глянь цей код" + a function
→ becomes: "Review this function: first correctness and edge cases, then security,
then performance, then style. Ranked findings with a concrete fix and corrected code
per finding; one line on what's already good. Answer in Ukrainian."

## Do not apply when
- A specific question was asked about the code ("why does this throw?") — answer it;
  if it's about a failure, debug shape wins anyway.
- The code is context for a build request, not the thing to review.
