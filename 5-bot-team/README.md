# 5-Bot Development Team

Five bots, shared across projects, that plan, design, build, check and prepare fullstack work for release.

| Bot | Job |
|---|---|
| [team-lead-bot](team-lead-bot/SOUL.md) | Plans and coordinates |
| [ui-ux-bot](ui-ux-bot/SOUL.md) | Provides UI/UX guidance and reviews visible work |
| [fullstack-dev-bot](fullstack-dev-bot/SOUL.md) | Builds |
| [qa-bot](qa-bot/SOUL.md) | Checks quality independently |
| [secops-bot](secops-bot/SOUL.md) | Checks security and release readiness |

Give a request to `team-lead-bot` and name the project. See [the workflow](docs/ORCHESTRATION_WORKFLOW.md) and the [templates](templates/).

## Set up on another computer

1. Create the five bots in Orca with the names above.
2. Copy each `SOUL.md` into the folder Orca made for that bot in `~/.orca/bots`. Orca may add a number to a folder name; verify the bot name in the file, not just the folder suffix.
3. Review "What I may do" in each file. It records what this team's owner allowed.
4. Copy `templates/`, `scripts/` and `docs/` into `~/.orca/bots`, because the bots look for them there.

UI/UX design files and screenshots stay private and are not part of this repository. The ignored local files `/login.pen`, `/signin.pen`, `/pencil-shadcn.pen` and `/signin.png` must remain ignored.
