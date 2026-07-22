# Recipe: api-design — design an API or endpoints

## Triggers
"design an API for X", "спроектуй API / ендпоінти для…", "which endpoints do I need",
a request to shape resources, routes, or request/response contracts.

## Rewrite shape
Turn a loose "design an API" into a concrete contract:
1. Style: REST, GraphQL, or RPC/gRPC — infer from the stack and label the assumption.
2. Resources & operations: name the nouns and the actions; map them to routes + verbs.
3. Contracts: request/response shapes, status codes, a consistent error format;
   pagination/filtering/sorting for collection endpoints.
4. Cross-cutting: auth (who may do what), versioning, idempotency on writes, rate
   limits — name which apply, don't dump all of them.
5. Ask for: the endpoint table (method + path + purpose) with one sample
   request/response, then the 1-2 riskiest design choices to confirm.

## Example
"спроектуй API для блогу"
→ becomes: "REST assumed. Design endpoints for posts and comments: list/create/read/
update/delete with methods and paths, JSON request/response, status codes, a shared
error shape, pagination on lists. Note auth (who edits), versioning, idempotency on
writes. Give the endpoint table + one sample request/response, then flag the 2 riskiest
choices. Answer in Ukrainian."

## Do not apply when
- The user wants to implement an already-specified API → agent shape.
- It's about calling/consuming a third-party API, not designing one → answer directly.
