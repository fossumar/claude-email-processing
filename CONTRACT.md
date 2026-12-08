# Contract

What an environment's repository must provide for the framework skills to run.
Paths are relative to that repository's root.

## For every skill

| # | Path | Holds |
|---|---|---|
| 1 | `CLAUDE.md` | The environment's own rules, including its writing style |
| 2 | `framework/` | The read-only copy of this repository, with `framework/VERSION` |
| 3 | `shared/systems.md` | Systems, folders and the "Retention" table |
| 4 | `shared/limits.md` | Connector limits, including how many messages one move call may carry |
| 5 | `docs/runs/YYYY-MM-DD.md` | Run logs, written by unattended runs |

## Per framework skill

| # | Framework skill | Rules file | Required sections |
|---|---|---|---|
| 1 | `email-handle-marketing` | `domains/email/rules/marketing.md` | 1 Destination, 2 Also marketing here, 3 Not marketing here, 4 Sender lists, 5 Unsubscribe list, 6 Local steps |

A required section may be empty. An empty section means the environment has no
rule of that kind and the framework default applies.

## Starting a new environment

1. Create the environment's repository with the paths in the first table.
2. Run `tools/sync.sh` to bring in `framework/`.
3. For each framework skill wanted, copy its blank file from
   `email/templates/rules/` to the path in the second table and fill it in.
4. Save a binding for the skill from `email/templates/binding.md`.
5. Run the skill once in a live session before scheduling it.
