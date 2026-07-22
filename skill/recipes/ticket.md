# Recipe: ticket — issue/story text pasted

## Triggers
Ticket-shaped text: title + description, acceptance criteria, "As a user…",
Jira/Linear copy-paste, "here's the task from my PM".

## Rewrite shape
Turn the ticket into a mini-spec before any code:
1. Goal in one sentence — what changes for the user when this is done.
2. Done criteria — explicit, testable list; pull from AC if present, derive if absent
   and label as derived.
3. Touch points — which parts of the codebase this likely affects (check before
   coding).
4. Open questions — anything the ticket leaves ambiguous; pick a sensible default for
   each and say so, don't stall.
5. Then propose the implementation order, smallest working step first.

## Example
"Add CSV export to the reports page. AC: user clicks Export, gets a file."
→ becomes: "Goal: reports page gets a working CSV export. Done: button on the page;
file contains the currently filtered rows; columns match the visible table; errors
show a toast. Derived defaults: UTF-8, comma separator, filename report-YYYY-MM-DD.csv.
Open: server-side or client-side generation — default client-side for current page
size. Plan the smallest step first."

## Do not apply when
- The user wants to DISCUSS the ticket (estimate, split, challenge it), not build it.
- The paste is a bug report → debug shape instead.
