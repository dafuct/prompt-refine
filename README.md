# Refine — особистий скилл промпт-рефайну

Тихо переписує мої промпти в кращу форму перед відповіддю + видимі режими:
арена (`vs`), наставник (`teach`), рецепти за типом вставки, самоперевірка агента.


## Інсталяція

```bash
mkdir -p ~/.claude/skills
ln -s "$(pwd)/skill" ~/.claude/skills/refine
```

Після цього перезапустити сесію Claude Code. Правки файлів у цьому репо одразу живі
(симлінк).

## Команди

| Команда | Що робить |
|---|---|
| `/refine` | увімкнути тихий рефайн |
| `/refine off` | вимкнути |
| `/refine teach` | показувати анотоване переписування перед відповіддю |
| `/refine vs <промпт>` | дві відповіді поруч: без рефайну і з ним |
| `/refine audit` | розбір попередньої відповіді: хибне припущення → виправлення |
| `!raw <промпт>` | разово без рефайну |

## Опційний hook (жорстке ввімкнення в Claude Code)

Щоб режим переживав стиснення контексту — додати вручну в `~/.claude/settings.json`:

```json
{ "hooks": { "UserPromptSubmit": [ { "hooks": [ { "type": "command",
  "command": "sh ~/.claude/skills/refine/hooks/refine-gate.sh" } ] } ] } }
```

Гейт керується флаг-файлом `skill/hooks/.refine-active`: `/refine` створює його,
`/refine off` видаляє (Claude робить це сам). Без флага hook мовчить.

## Перед зміною файлів скіла

```bash
sh scripts/check-budget.sh
```

Бюджети: `SKILL.md` ≤ 8KB, кожен рецепт ≤ 2KB, `reminder.txt` ≤ 400 байт.
Перевірочні промпти: [docs/test-prompts.md](docs/test-prompts.md).
