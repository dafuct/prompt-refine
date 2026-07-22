# Recipe: test-gen — write tests for code

## Triggers
"write tests for X", "напиши тести для…", or code pasted with "cover this with tests /
add unit tests".

## Rewrite shape
Turn "write tests" into a targeted suite:
1. Framework: name it (Jest, Vitest, pytest, JUnit, Go `testing`) — infer from the code
   or stack and label the assumption.
2. Unit under test: the function/class and its contract — inputs → outputs, side effects.
3. Cases to cover, listed explicitly: happy path, edge cases (empty, null, boundary),
   and error paths — not just "tests".
4. Style: follow the repo's existing test conventions; name each test by behavior
   (should_X_when_Y); mock external I/O — no real network, DB, clock, or filesystem.
5. Ask for: the test file with named cases; flag any case that needs a fixture or mock
   the user must supply.

## Example
"напиши тести для parseDate(s): Date"
→ becomes: "Jest assumed. Unit-test parseDate: valid ISO string, invalid string, empty
input, boundary (leap year, timezone offset). Name tests by behavior, arrange-act-assert,
inject or mock the clock — no real `now()`. Give the test file; flag any fixture I must
provide. Answer in Ukrainian."

## Do not apply when
- The user wants the implementation, not tests → agent shape.
- A test is already failing and the ask is why → debug shape.
