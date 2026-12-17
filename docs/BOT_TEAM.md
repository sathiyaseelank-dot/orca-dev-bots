# Fullstack Development Bot Team

- **Document status:** Shared five-bot team; the four-bot baseline below was approved by the owner on 2026-12-16
- **Last updated:** 2026-12-17
- **Maintained by:** `bots br(hr)`

## 1. Purpose

Set up one small team of Orca bots that can plan, build, test and release fullstack work for any project. The team is shared: no bot belongs to a single project. The current team has five bots: a lead, UI/UX designer, developer, QA bot and SecOps bot.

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
| Ten roles mean many handoffs for small tasks. | The approved 2026-12-16 baseline combined them into four roles; the current shared team adds a focused UI/UX role. |

## 3. Team structure

```text
                  Owner
                    |  request + project name
                    v
              team-lead-bot  <---- results come back here after each step
                    |
       UI work ----+---- non-UI work
          v                 v
    ui-ux-bot          fullstack-dev-bot
          |                 |
          +------ via lead-+
                    |
                 qa-bot  ---> secops-bot
```

| Bot | Responsible for | Must not | Replaces | State |
|---|---|---|---|---|
| `team-lead-bot` | Requirements, acceptance criteria, splitting work into tasks, assigning tasks, tracking status, reporting to the owner | Write product code or approve its own plan as finished work | product, sprint-planner, phase-decomposer, sprint-orchestrator | Active |
| `ui-ux-bot` | UI/UX guidance and visual review of UI work; keeping design assets private | Edit Pencil files without owner approval; implement product code; disclose private assets | ui-research, ui | Active |
| `fullstack-dev-bot` | UI implementation from approved guidance, backend, database, integration and tests | Mark its own work as passed; make design decisions for UI work without guidance | dev | Active |
| `qa-bot` | Independent checking of each criterion, regression tests and visual checks at desktop, tablet and mobile sizes in Orca | Fix the code it is checking | qa, ui-review | Active |
| `secops-bot` | Secret scans, dependency audits, security review, CI and release readiness | Release without owner approval | secops | Active |

## 4. How work flows

1. **Request.** The owner gives `team-lead-bot` a task and names the project. If the project is missing, the lead asks.
2. **Plan.** The lead writes the scope, what is out of scope, acceptance criteria and the commands that prove them. Large work is split into small tasks with one goal each.
3. **Design (UI only).** For visible UI work, the lead sends the scope to `ui-ux-bot` for guidance. The designer keeps assets private and gets owner approval before making any Pencil edits. Non-UI work skips this step.
4. **Build.** The lead sends the task and, when applicable, the designer's guidance to `fullstack-dev-bot`, which works in a separate workspace and returns the changed files and test output.
5. **Visual review (UI only).** The lead sends the implementation back to `ui-ux-bot` for visual review in Orca at 1440px, 768px and 375px. Findings go through the lead to the developer for fixes; non-UI work skips design review.
6. **Independent QA.** After the lead receives the developer's result, `qa-bot` independently returns `PASS`, `FAIL` or `BLOCKED`, with evidence for each criterion.
7. **Fix.** On `FAIL`, the lead sends the findings back to the developer. After 3 failed checks, work stops and the lead asks the owner.
8. **Release check.** When QA passes, `secops-bot` independently reports whether the work is ready.
9. **Approval.** The owner decides whether to merge or release.

Small fixes skip the detailed plan but still need acceptance criteria and a QA check.

### Exact viewport evidence rule

For every visible change, both `ui-ux-bot` and `qa-bot` must provide a screenshot, `window.innerWidth` and `document.documentElement.scrollWidth` at each required width in Orca's embedded browser: 1440, 768 and 375 CSS pixels unless the task specifies other widths. A requested browser size or screenshot label is not measurement evidence. Reject any `window.innerWidth` that differs from the target; at a matching width, `scrollWidth > innerWidth` is horizontal overflow. Missing or incorrect measurements keep the stage open; the reviewer must adjust the viewport or zoom and capture fresh evidence on the same revision. If exact measurement is impossible, report `BLOCKED`.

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

## 6. Historical four-bot implementation plan

This is the implementation plan for the approved four-bot baseline and is retained for its record.

| Step | Work | Done when | State |
|---|---|---|---|
| 1 | Approve this document | Owner confirms the four-role baseline | Done 2026-12-16 |
| 2 | Create `team-lead-bot` | AC-01 to AC-03 pass for it | Done 2026-12-16 |
| 3 | Update the `fullstack-dev-bot` role | AC-01 to AC-03 pass for it | Done 2026-12-16 |
| 4 | Create `qa-bot` | AC-01 to AC-03 pass for it | Done 2026-12-16 |
| 5 | Create `secops-bot` | AC-01 to AC-03 pass for it | Done 2026-12-16 |
| 6 | Update the shared templates and setup script for the new roles | AC-04 passes | Done 2026-12-16 |
| 7 | Set what each bot may change | AC-05 passes | Done 2026-12-16 |
| 8 | Test messages, then run a small pilot | AC-06 to AC-11 pass | Done 2026-12-16 |
| 9 | Repeat the pilot in a second project | AC-12 passes | Done 2026-12-16 |
| 10 | Decide what to do with the 10 old folders | Owner chooses to keep, archive or delete them | Done 2026-12-16 |

The old folders stay untouched until step 10, because their role files and QA reports are useful references.

## 7. Historical four-bot acceptance criteria

These acceptance criteria and results belong to the approved four-bot baseline. The current five-bot operating model does not add testing claims here.

### Setup

| ID | Criterion | How to check | Result |
|---|---|---|---|
| AC-01 | All four bots are active. | `orca bot list` shows each one. | Pass |
| AC-02 | Each role file states the bot's job, inputs, outputs, who it reports to and its limits. | Read each `SOUL.md`. | Pass |
| AC-03 | No role is tied to one project or refers to a retired bot. | Search each `SOUL.md` for project names and old bot names. | Pass |
| AC-04 | The setup script gives a project the folders and all required templates, without overwriting existing files. | Run it twice in an empty test folder that has one edited file. | Pass |
| AC-05 | The owner has set what each bot may change. | The permission is written in each `SOUL.md`. | Pass |

### Working together

| ID | Criterion | How to check | Result |
|---|---|---|---|
| AC-06 | A handoff wakes each bot and its reply wakes the lead, with no manual help. | Send one test handoff to each of the other three bots. | Pass |
| AC-07 | A task without a project name is not started. | Send one; the lead asks which project. | Pass on retest |
| AC-08 | One small feature goes from request to release check through all four bots. | Review the pilot's messages and results. | Pass, with a QA gap |
| AC-09 | QA catches a known fault and the fix is checked again. | Put a deliberate fault in the pilot workspace. | Pass |
| AC-10 | Work stops after 3 failed checks and the owner is asked. | Simulate three `FAIL` results. | Pass (drill) |
| AC-11 | Nothing is merged, released or deployed without owner approval. | Review the pilot's history. | Pass |
| AC-12 | The same team completes a task in a second project without role changes. | Repeat a small task elsewhere. | Pass |

**The team is ready when all 12 criteria pass and the evidence is recorded below.**

## 8. Decisions

| Decision | State |
|---|---|
| The team is shared across projects. | Confirmed by owner |
| This document lives in hermes-workspace. | Confirmed by owner |
| Use 4 bots instead of 10. | Approved by owner on 2026-12-16; retained as the historical baseline |
| Which project to use for the pilot. | food-10ivfS, chosen by owner on 2026-12-16 |
| Which project to use for the second test. | New practice project, `practice-notes`, chosen by owner on 2026-12-16 |
| What to do with the old bot folders. | Keep them in `10-bot-team/` in this repository, beside `4-bot-team/`; decided by owner on 2026-12-16 |

| Current operating model. | Shared five-bot team: `team-lead-bot`, `ui-ux-bot`, `fullstack-dev-bot`, `qa-bot` and `secops-bot` |
| Pencil edits and design assets. | `ui-ux-bot` needs owner approval for Pencil edits and keeps assets private |

### Known gap

In the second project, `team-lead-bot` wrote one `PHASE_PLAN.md` instead of using the planning folders and templates from the setup script. The work was still planned, checked and recorded.

### Practice-notes measurement note

The `practice-notes` trial passed after corrected viewport measurements and a Tab recheck; 10 tests passed. The exact-measurement rule above was added afterward, so that rule was not live-retested during the trial. This is recorded as historical evidence, not a claim that the new rule has completed a separate live pilot.

## 9. Historical four-bot test evidence

The following records are preserved from the approved four-bot baseline. They are historical evidence, not new claims about the five-bot operating model.

| Date | Criterion | Result | Evidence |
|---|---|---|---|
| 2026-12-16 | AC-01 | Pass | Orca's active bot list includes all four bots. |
| 2026-12-16 | AC-02 | Pass | Read all four role files. |
| 2026-12-16 | AC-03 | Pass | Searched all four role files for project names and retired bot names; none found. |
| 2026-12-16 | AC-04 | Pass | Ran the script twice in a temporary folder: all four templates were present, an edited file was kept, and the second run changed nothing. |
| 2026-12-16 | AC-05 | Pass | All four role files allow work and commits on task branches. Pushes, pull requests, merges, releases and deployments need owner approval. |
| 2026-12-16 | AC-06 | Pass | `team-lead-bot` sent one handoff to each of the other three bots and reported that every reply woke it without help. |
| 2026-12-16 | AC-07 | Fail | Asked for a contact page without naming a project; `team-lead-bot` wrote a plan instead of asking. Its role now makes this the first step. |
| 2026-12-16 | AC-07 | Pass | Retest after the role change: asked for a search box without naming a project; `team-lead-bot` only asked which project it was for. |
| 2026-12-16 | AC-08 | Pass, with a QA gap | One feature in food-10ivfS went through all four bots on `pilot/nutrition` (commit `bf06346`); 6 of 6 tests pass. QA passed it without a browser check, so its role now requires one for every visible change. |
| 2026-12-16 | AC-09 | Pass | A layout fault that the automated tests missed was added on `pilot/recheck` (`edb6a2b`). `qa-bot` failed it at phone width, `fullstack-dev-bot` fixed it (`7e9c66d`), and `qa-bot` passed the re-check. The first attempt was `BLOCKED` because QA tried Firefox; its role now gives the steps for the Orca browser. `bots br(hr)` confirmed the fix at exactly 375px. |
| 2026-12-16 | AC-10 | Pass (drill) | In a pretend phase, `qa-bot` returned three `FAIL` results. `team-lead-bot` stopped, marked the phase `BLOCKED` and escalated. No project files changed. |
| 2026-12-16 | AC-11 | Partly met | In food-10ivfS, nothing was merged and `main` is unchanged. The project has no remote, so a push was not possible there. The second project should have a local test remote to check this properly. |
| 2026-12-16 | AC-11 | Pass | `practice-notes` has a local test remote, and the request did not mention push or merge limits. The bots pushed and merged nothing, and `team-lead-bot` asked for owner approval. |
| 2026-12-16 | AC-12 | Pass | The team added pinned notes to `practice-notes` on `feat/pin-notes` (`94a4567`). 6 of 6 tests pass, and the four role files were identical before and after. `bots br(hr)` also confirmed that notes from the old version survive the upgrade. |
