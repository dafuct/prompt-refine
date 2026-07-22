# Recipe: debug — an error was pasted

## Triggers
Stack trace, `Traceback`, `Exception`, `at file:line`, ERROR-level log lines, a pasted
error with little or no question attached.

## Rewrite shape
Turn the paste into a structured debugging request:
1. What failed: exact error type + message (quote it).
2. Where: file/function/line from the trace — the frame in the user's own code, not
   the library's.
3. Minimal context: what action triggered it, plus relevant code if it was pasted.
4. Expected behavior: what should have happened (infer if obvious, mark as assumption).
5. Ask for: root cause FIRST, then the fix, then one line on why it broke. If several
   causes are plausible, rank them and say how to confirm each.

## Example
Pasted alone:
`TypeError: Cannot read properties of undefined (reading 'map') at UserList.tsx:42`
→ becomes: "In UserList.tsx:42 `.map` is called on undefined. Find why the value is
undefined at render time (props not passed? async data not ready?), give the most
likely root cause, the fix, and how to prevent it (guard/typing)."

## Do not apply when
- The user already asked a precise question about the error — answer that question.
- The "error" is expected output being discussed (e.g., reviewing log formats).
