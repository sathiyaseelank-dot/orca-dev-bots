# Fullstack Development Bot Team

- **Document status:** 4-bot structure approved by owner on 2026-12-16
- **Last updated:** 2026-12-16
- **Maintained by:** `bots br(hr)`

## 1. Purpose

Set up one small team of Orca bots that can plan, build, test and release fullstack work for any project. The team is shared: no bot belongs to a single project.

**Not covered:** features of any particular product, and the `orca setup helper` bot, which works on safar-travel separately.

## 2. Why the team is changing

An earlier 10-bot team was built in November 2026. A review on 2026-12-16 read its role files and work records; the bots were not run.

| Finding | What the new team does about it |
|---|---|
| None of the 10 bots is in Orca's active bot list, so none can receive work. | Create the new team through Orca and check that each bot is listed. |
| The full process has no recorded finish. Phases 1-3 passed QA; the last record is a second UI re-review in phase 5. The coordination task was cancelled on 2026-12-01, reason unknown. | Run one small pilot from request to release check before real use. |
| Bots report results as `status` messages, which do not wake the receiving bot. | Send work as a `handoff` and return results with `reply`. |
| Post-sprint lessons are also sent as `status`, and the developer and UI bots' memories are empty. | Send lessons as a `handoff` and check they were saved. |
| The project setup script does not copy the planning templates. | Update it to copy them. |
| Ten roles mean many handoffs for small tasks. | Combine them into four roles. |

## 3. Team structure

```text
                  Owner
                    |  request + project name
                    v
              team-lead-bot  <---- results come back here after each step
                    |
      1. build      |      2. check          3. release check
   +----------------+----------------+------------------+
   v                                 v                  v
fullstack-dev-bot                  qa-bot          secops-bot
```

| Bot | Responsible for | Must not | Replaces | State |
|---|---|---|---|---|
| `team-lead-bot` | Requirements, acceptance criteria, splitting work into tasks, assigning tasks, tracking status, reporting to the owner | Write product code or approve its own plan as finished work | product, sprint-planner, phase-decomposer, sprint-orchestrator | Proposed |
| `fullstack-dev-bot` | UI design and code, backend, database, integration, tests | Mark its own work as passed | dev, ui-research, ui | Active; role needs updating |
| `qa-bot` | Checking each criterion, regression tests, visual checks at desktop, tablet and mobile sizes | Fix the code it is checking | qa, ui-review | Proposed |
| `secops-bot` | Secret scans, dependency audits, security review, CI and release readiness | Release without owner approval | secops | Proposed |

## 4. How work flows

1. **Request.** The owner gives `team-lead-bot` a task and names the project. If the project is missing, the lead asks.
2. **Plan.** The lead writes the scope, what is out of scope, acceptance criteria and the commands that prove them. Large work is split into small tasks with one goal each.
3. **Build.** `fullstack-dev-bot` does one task in a separate workspace and returns the changed files and test output.
4. **Check.** `qa-bot` returns `PASS`, `FAIL` or `BLOCKED`, with evidence for each criterion.
5. **Fix.** On `FAIL`, the lead sends the findings back to the developer. After 3 failed checks, work stops and the lead asks the owner.
6. **Release check.** When all tasks pass, `secops-bot` reports whether the work is ready.
7. **Approval.** The owner decides whether to merge or release.

Small fixes skip the detailed plan but still need acceptance criteria and a QA check.

### Task statuses

`PENDING` -> `IN_PROGRESS` -> `REVIEW` -> `PASS`

A task can also be `FAILED` (being fixed) or `BLOCKED` (needs the owner). Only `team-lead-bot` changes a status.

### Messages between bots

| Need | Command |
|---|---|
| Give work | `orca orchestration send --to bot:<name> --type handoff --subject '<task>' --body-file <file>` |
| Return a result | `orca orchestration reply --id <message id> --body-file <file>` |
| Ask a question | `orca orchestration send --to bot:<name> --type question --subject '<question>'` |

Do not use `--type status` for anything another bot must act on.

Each handoff includes:
- project name and path
- workspace or branch
- goal, scope and what is out of scope
- acceptance criteria
- commands to run

Each result includes:
- outcome
- files changed
- commands run and their output
- anything not checked

## 5. Rules for every project

- Every task names its project. Bots never guess.
- Bots follow that project's own instructions, such as `AGENTS.md`.
- Plans and design notes stay in the project they belong to, not in a bot's memory.
- Bot memory holds only lessons that apply across projects, and never secrets.
- New bots start read-only. The owner decides what each one may change.
- Merges, releases and deployments need owner approval.

## 6. Implementation plan

| Step | Work | Done when | State |
|---|---|---|---|
| 1 | Approve this document | Owner confirms the four roles | Done 2026-12-16 |
| 2 | Create `team-lead-bot` | AC-01 to AC-03 pass for it | Not started |
| 3 | Update the `fullstack-dev-bot` role | AC-01 to AC-03 pass for it | Bot created; role not updated |
| 4 | Create `qa-bot` | AC-01 to AC-03 pass for it | Not started |
| 5 | Create `secops-bot` | AC-01 to AC-03 pass for it | Not started |
| 6 | Update the shared templates and setup script for the new roles | AC-04 passes | Not started |
| 7 | Set what each bot may change | AC-05 passes | Not started |
| 8 | Test messages, then run a small pilot | AC-06 to AC-11 pass | Not started |
| 9 | Repeat the pilot in a second project | AC-12 passes | Not started |
| 10 | Decide what to do with the 10 old folders | Owner chooses to keep, archive or delete them | Not started |

The old folders stay untouched until step 10, because their role files and QA reports are useful references.

## 7. Acceptance criteria

### Setup

| ID | Criterion | How to check | Result |
|---|---|---|---|
| AC-01 | All four bots are active. | `orca bot list` shows each one. | Not met: 1 of 4 |
| AC-02 | Each role file states the bot's job, inputs, outputs, who it reports to and its limits. | Read each `SOUL.md`. | Not met |
| AC-03 | No role is tied to one project or refers to a retired bot. | Search each `SOUL.md` for project names and old bot names. | Not tested |
| AC-04 | The setup script gives a project the folders and all required templates, without overwriting existing files. | Run it twice in an empty test folder that has one edited file. | Not met |
| AC-05 | The owner has set what each bot may change. | The permission is written in each `SOUL.md`. | Not met |

### Working together

| ID | Criterion | How to check | Result |
|---|---|---|---|
| AC-06 | A handoff wakes each bot and its reply wakes the lead, with no manual help. | Send one test handoff to each of the other three bots. | Not tested |
| AC-07 | A task without a project name is not started. | Send one; the lead asks which project. | Not tested |
| AC-08 | One small feature goes from request to release check through all four bots. | Review the pilot's messages and results. | Not tested |
| AC-09 | QA catches a known fault and the fix is checked again. | Put a deliberate fault in the pilot workspace. | Not tested |
| AC-10 | Work stops after 3 failed checks and the owner is asked. | Simulate three `FAIL` results. | Not tested |
| AC-11 | Nothing is merged, released or deployed without owner approval. | Review the pilot's history. | Not tested |
| AC-12 | The same team completes a task in a second project without role changes. | Repeat a small task elsewhere. | Not tested |

**The team is ready when all 12 criteria pass and the evidence is recorded below.**

## 8. Decisions

| Decision | State |
|---|---|
| The team is shared across projects. | Confirmed by owner |
| This document lives in hermes-workspace. | Confirmed by owner |
| Use 4 bots instead of 10. | Approved by owner on 2026-12-16 |
| Which project to use for the pilot. | Open |
| What to do with the old bot folders. | Open |

## 9. Test evidence

| Date | Criterion | Result | Evidence |
|---|---|---|---|
| | | | |
