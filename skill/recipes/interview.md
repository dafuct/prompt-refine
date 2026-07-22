# Recipe: interview — big vague build request

## Triggers
Short "build/add/make X" for something clearly multi-part ("зроби лендінг", "add
billing"), with the key decisions missing (audience, stack, scope, data).

## Rewrite shape
1. Ask the 2-3 questions whose answers change the design the most. NEVER more than 3.
   Prefer multiple-choice with a sensible default marked.
2. Sketch in one line what you will build once answered, so the user sees the
   direction.
3. After the answers: produce a compact brief — goal, scope in/out, done criteria
   (reuse the shape from recipes/agent.md), first implementation step — then execute
   without re-asking.
4. If the user answers only some questions, take the marked defaults for the rest and
   say so.

## Example
"зроби мені лендінг для курсу"
→ becomes: "3 швидкі питання: ① аудиторія і мова сторінки? ② є брендинг/кольори чи
згенерувати? ③ головна дія — запис, оплата чи лист? (дефолт: запис email).
Потім: одна сторінка — hero, програма, відгуки, форма; адаптив; готово до деплою."

## Do not apply when
- The task is big but the details are already given → straight to agent shape.
- The vagueness doesn't block a useful first pass → answer with labeled assumptions
  instead of questions (dosing rule "vague but answerable").
