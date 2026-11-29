# Instagram saved posts → skills

Private working notes (not in the public repo): @docs/instagram-skills-handoff.md (start at section 10). Public summary: docs/project-history.md. Never commit the handoff file, skill-drafts/ or skill-zips/; never add account handles, collection IDs, doc links or local paths to tracked files.

Rules that always apply:
- Read-only on Instagram: never like, comment, follow, unsave, message, or enter credentials.
- Only the Saved collections named "AI" and "Marketing".
- Never guess spoken audio; mark gaps "not stated" and unsupported claims "unverified".
- Never deploy a skill without the user's explicit yes for that skill. Drafts are fine; deploying is not.
- If Chrome is disconnected, Instagram is signed out, or rate-limited: stop and say so, no retry loop.

Pipeline:
- Daily local task `instagram-saved-to-skills` (10:00, this app) watches new saves, logs them in the seen-list doc, and writes drafts to `skill-drafts/<slug>/SKILL.md`. It never deploys.
- When the user says "yes <slug>" (or approves a named draft), that yes covers both deploy targets (user decision, 2026-11-30):
  1. Claude Code: run `scripts/deploy-skill.sh <slug>`. It copies the skill to `~/.claude/skills/<slug>/`, writes `skill-zips/<slug>.zip`, and moves the draft into `skills/<slug>/` (the public library; commit and push it only when the user asks).
  2. Claude chat: with Claude in Chrome (load tabs_context_mcp, tabs_create_mcp, tabs_close_mcp, navigate, computer, find, file_upload in one ToolSearch), open a new tab at https://claude.ai/plugins/new/upload, `find` the hidden "Plugin file" file input, `file_upload` the zip to it (never click the browse area: it opens a native picker), check the Preview shows the right name, click Upload, and confirm the toast "<Name> is added and ready to use". Close the tab.
  3. If the Chrome upload fails (page changed, signed out, error), stop, do not retry in a loop, and send the user the zip to upload by hand at that same page (Plugins > Add > Upload plugin).
  Tested working 2026-11-30 with expert-reframe-prompt.
- "no <slug>": move the draft to `skill-drafts/_rejected/`. "fix <slug>: ...": edit the draft and show it again; do not deploy.
