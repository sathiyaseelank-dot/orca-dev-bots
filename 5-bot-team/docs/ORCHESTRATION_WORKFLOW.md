# Bot Team Workflow

How the five shared bots plan, design, build, check and prepare work for release in any project.

## Roles

| Bot | Job |
|---|---|
| `team-lead-bot` | Writes requirements and acceptance criteria, assigns work, tracks status and reports to the owner |
| `ui-ux-bot` | Provides UI/UX guidance and reviews visible UI work while keeping design assets private |
| `fullstack-dev-bot` | Implements one task at a time: UI, database, backend, integration and tests |
| `qa-bot` | Independently checks each criterion, including visual checks |
| `secops-bot` | Checks security and release readiness after QA passes |

## Set up a project

Run `~/.orca/bots/scripts/init-project-docs.sh <project-path>`. It creates the planning folders, `docs/DESIGN_SYSTEM.md` and `docs/templates/`. It never overwrites existing files.

## Steps

1. The owner gives `team-lead-bot` a request and names the project.
2. The lead writes scope, out-of-scope items, acceptance criteria and verification commands, then splits large work into small tasks.
3. For visible UI work, the lead asks `ui-ux-bot` for guidance before coding and for a visual review after implementation. Non-UI work skips this step.
4. The lead hands one task at a time to `fullstack-dev-bot`, including approved UI guidance when applicable.
5. `qa-bot` independently replies `PASS`, `FAIL` or `BLOCKED` with evidence for every criterion.
6. On `FAIL`, the lead returns the findings to the developer. After 3 failed checks the task is `BLOCKED` and the lead asks the owner.
7. When QA passes, `secops-bot` checks security and release readiness.
8. The owner approves any push, pull request, merge, release or deployment.

Small fixes use one `HOTFIX` phase and skip the product and sprint plans. They still need acceptance criteria and an independent QA check.

## Exact viewport evidence rule

For every visible change, both `ui-ux-bot` and `qa-bot` must provide a screenshot, `window.innerWidth` and `document.documentElement.scrollWidth` at each required width in Orca's embedded browser: 1440, 768 and 375 CSS pixels unless the task specifies other widths. A requested browser size or screenshot label is not measurement evidence. Reject any `window.innerWidth` that differs from the target; at a matching width, `scrollWidth > innerWidth` is horizontal overflow. Missing or incorrect measurements keep the stage open; the reviewer must adjust the viewport or zoom and capture fresh evidence on the same revision. If exact measurement is impossible, report `BLOCKED`.

## Phase status

`PENDING` -> `IN_PROGRESS` -> `REVIEW` -> `PASS`

A phase can also be `FAILED` (being fixed) or `BLOCKED` (needs the owner). Only `team-lead-bot` changes a phase's status.

## Messages

```bash
# Give work
orca orchestration send --to bot:<name> --type handoff --subject '<task>' --body-file <file>
# Return a result
orca orchestration reply --id <message id> --body-file <file>
# Ask a question
orca orchestration send --to bot:<name> --type question --subject '<question>'
```

Never use `--type status` for anything another bot must act on: it does not wake that bot. Send lessons learned as a `handoff` too.

A handoff includes the project and path, workspace or branch, goal, scope, what is out of scope, acceptance criteria and commands to run. A result includes the outcome, files changed, commands run with their output, and anything not checked.
