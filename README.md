# Instagram saves → Claude skills

Save a how-to reel on Instagram. The next morning Claude has watched it, decided whether it teaches a real step-by-step process, and drafted a reusable skill. You reply `yes <skill-name>`, and the skill is installed in both Claude Code and Claude chat.

```
Instagram Saved          Daily task (Claude desktop app)          You              Deploy
"AI" / "Marketing"  ──▶  watch: caption + 6 video frames    ──▶  yes <slug>  ──▶  ~/.claude/skills/  (Claude Code)
                          classify: KEEP / REVIEW / DROP                          claude.ai Plugins  (Claude chat)
                          log every post in a seen-list doc                       skills/            (this repo)
                          KEEP → skill-drafts/<slug>/SKILL.md
```

## What is in this repo

| Path | What it is |
| --- | --- |
| `skills/` | Published skills, each approved by hand. Each credits and links its source post. |
| `templates/daily-task-prompt.md` | The daily task prompt, with placeholders for your account. |
| `scripts/deploy-skill.sh` | Installs an approved draft for Claude Code, zips it for Claude chat, and moves it into `skills/`. |
| `CLAUDE.md` | Rules any Claude session in this folder follows, including the approval gate and the Claude chat upload steps. |
| `docs/project-history.md` | How the pipeline was built and what was learned along the way. |

## Use a published skill

- **Claude Code:** copy a folder from `skills/` to `~/.claude/skills/`.
- **Claude chat:** zip the folder (for example `cd skills && zip -r expert-reframe-prompt.zip expert-reframe-prompt`), then upload it in claude.ai under Plugins > Add > Upload plugin.

## Run the pipeline yourself

Requirements: the Claude desktop app (Code tab), the Claude in Chrome extension with Instagram signed in, and two Instagram Saved collections (the template uses "AI" and "Marketing").

1. Clone this repo and open the folder in the Claude desktop app's Code tab.
2. Create an empty Claude Doc titled "Instagram saved posts: seen list".
3. Fill in the placeholders in `templates/daily-task-prompt.md` and create a daily scheduled task with it.
4. Keep the app and Chrome running. The task runs only while the app is open; a missed run starts the next time it is.
5. When a run lists drafts, reply in this folder with `yes <slug>`, `no <slug>` or `fix <slug>: <what to change>`.

## Rules the pipeline keeps

- Read-only on Instagram: it never likes, comments, follows, unsaves, messages or enters credentials.
- It reads only the two named collections.
- It never guesses spoken audio. Missing details are marked "not stated" and unsupported claims "unverified".
- Nothing is deployed without a yes for that specific skill.
- If Chrome is disconnected, or Instagram is signed out or rate-limited, it stops and says so.

## Limits

- **Spoken content:** audio is not transcribed. Reels whose steps are only spoken are flagged for manual review.
- **Claude chat upload:** there is no official API to add skills to claude.ai. The upload is done by Claude in Chrome on the claude.ai upload page, and will break if that page changes. The fallback is a manual upload.
- **Source content:** each skill paraphrases a public post and links to it. The original ideas belong to their creators. If you are a creator and want a skill removed, open an issue.

## License

MIT for the scripts and templates (see `LICENSE`). Skills in `skills/` summarise third-party posts; their ideas remain with the credited creators.
