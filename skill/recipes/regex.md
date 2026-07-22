# Recipe: regex — a pattern to write or explain

## Triggers
"write a regex for…", "регулярка, що матчить…", or a pattern pasted with "what does this
do / fix this / why doesn't it match".

## Rewrite shape
Turn a vague pattern ask into a testable one:
1. Target: state exactly what MUST match and what must NOT match — the second list is
   where most regexes fail.
2. Flavor: name it (PCRE, JavaScript, Python `re`, POSIX) — escaping, lookbehind, and
   Unicode support differ.
3. Anchoring & scope: full-string match or search-within; case sensitivity; multiline.
4. Ask for: the pattern, then 2 matching + 2 non-matching examples, then a plain-language
   breakdown of each part.
5. Name known limits honestly (e.g. "validates shape, not that the value really exists").

## Example
"напиши регулярку на email" (JavaScript)
→ becomes: "Regex for email in JavaScript. Must match `a@b.co`, `x.y@mail.io`; must NOT
match `a@`, `@b.com`, `a b@c.com`. Give the pattern, 2 matching + 2 non-matching
examples, and explain each segment. Note it checks shape, not deliverability. Answer in
Ukrainian."

## Do not apply when
- The real need is parsing structured data a regex is wrong for (HTML, nested JSON) →
  say so and suggest a parser instead.
- A regex is pasted as part of a larger bug → debug shape.
