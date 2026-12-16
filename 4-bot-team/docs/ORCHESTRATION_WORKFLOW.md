# Bot Team Workflow

How the four shared bots plan, build, check and prepare work for release in any project.

## Roles

| Bot | Job |
|---|---|
| `team-lead-bot` | Writes requirements, sprints and phases; assigns work; is the only bot that changes a phase's status |
| `fullstack-dev-bot` | Builds one phase at a time: UI design and code, database, backend, integration, tests |
| `qa-bot` | Checks each phase and the finished sprint, including visual checks |
| `secops-bot` | Checks security and release readiness after QA passes |

## Set up a project

Run `~/.orca/bots/scripts/init-project-docs.sh <project-path>`. It creates the planning folders, `docs/DESIGN_SYSTEM.md` and `docs/templates/`. It never overwrites existing files.

## Steps

1. The owner gives `team-lead-bot` a request and names the project.
2. The lead writes `docs/PRD.md` if needed, then `docs/sprints/SPRINT-XX.md` and `docs/phases/SPRINT-XX/PHASE-XX.md`. Each phase has one goal.
3. The lead hands one phase at a time to `fullstack-dev-bot`. For new UI, the developer first writes `docs/ui-specs/PHASE-XX-UI-SPEC.md`.
4. The lead hands the result to `qa-bot`, which replies `PASS`, `FAIL` or `BLOCKED` with evidence.
5. On `FAIL`, the lead returns the findings to the developer. After 3 failed checks the phase is `BLOCKED` and the lead asks the owner.
6. When every phase passes, `qa-bot` checks the whole sprint, then `secops-bot` checks release readiness.
7. The owner approves any push, pull request, merge, release or deployment.

Small fixes use one `HOTFIX` phase and skip the product and sprint plans. They still need acceptance criteria and a QA check.

## Phase status

`PENDING` -> `IN_PROGRESS` -> `REVIEW` -> `PASS`

A phase can also be `FAILED` (being fixed) or `BLOCKED` (needs the owner).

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
