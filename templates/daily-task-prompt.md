# Daily task prompt (template)

Paste this as the prompt of a daily scheduled task in the Claude desktop app (Code tab > Scheduled). Replace every {{PLACEHOLDER}} first:

- {{PROJECT_DIR}}: absolute path to your clone of this repo
- {{INSTAGRAM_USERNAME}}: your Instagram handle
- {{MARKETING_COLLECTION_URL}}, {{AI_COLLECTION_URL}}: open each Saved collection in Chrome and copy its URL (rename the collections in the prompt if yours differ)
- {{SEEN_LIST_DOC_URL}}: a Claude Doc titled "Instagram saved posts: seen list" (create it empty; the first run fills it)

```text
Daily check for NEW Instagram saved posts in two Saved collections only, "AI" and "Marketing", turning step-by-step posts into DRAFT skills. Project folder: {{PROJECT_DIR}} (read its CLAUDE.md first; its rules win).

HARD RULES
- Read-only on Instagram: never like, comment, follow, unsave, message, or enter credentials.
- Only the collections named exactly "AI" and "Marketing". Ignore every other collection.
- Never guess spoken audio. Mark gaps "not stated" and unsupported claims "unverified".
- NEVER deploy a skill. Never write to ~/.claude/skills and never run scripts/deploy-skill.sh. Deploying happens only after the user says yes to a named skill in chat.
- If Chrome or the extension is unreachable, Instagram is signed out, shows a login wall, a challenge or a rate limit: STOP, no retry loop, and finish with one line saying what blocked the run.

STEPS
1. Load the Claude in Chrome tools in ONE ToolSearch call (tabs_context_mcp, tabs_create_mcp, tabs_close_mcp, navigate, computer, get_page_text, javascript_tool, browser_batch). Call tabs_context_mcp, then open a NEW tab. Collections:
   - Marketing: {{MARKETING_COLLECTION_URL}}
   - AI: {{AI_COLLECTION_URL}}
   If either URL does not show that collection, STOP and list the collection names you can see.
2. Seen list: the Claude doc "Instagram saved posts: seen list" at {{SEEN_LIST_DOC_URL}}. Load the docs guide (topic.index) before any docs call. Every Instagram link in the doc counts as seen.
3. In each collection read post links newest first (in JS, split hrefs on "/" before returning them, or the output filter masks them). Stop at the first seen link. Everything above it is new. A post in both collections counts once. At most 10 new posts per run; note how many remain.
4. For each new post, "watch" it:
   - Caption: get_page_text on the post. Only the FIRST block belongs to the post; the next block is another reel from the feed.
   - Video frames: define in the page
     window.seekTo=async f=>{const v=document.querySelector('video');v.muted=true;v.pause();v.currentTime=v.duration*f;await new Promise(r=>{v.addEventListener('seeked',r,{once:true});setTimeout(r,4000)});await v.play().catch(()=>{});await new Promise(r=>setTimeout(r,400));v.pause();return [v.duration,v.currentTime]}
     then seekTo(0.1), (0.25), (0.4), (0.6), (0.8), (0.95), and after each, zoom a screenshot of the video's bounding rect (get it with getBoundingClientRect, typically [554,16,916,664]) at scale 0.45. Read on-screen text, step cards, screen recordings and burned-in subtitles. If frames show step cards, sample extra frames between them so no step is missed.
   - Carousels: click ">" and screenshot each slide.
   Do it all in browser_batch calls where possible.
5. Classify each post:
   - KEEP: teaches a repeatable step-by-step process with 3+ concrete steps traceable to caption text or frames.
   - NEEDS MANUAL REVIEW: the steps are only spoken, or the post is private or removed.
   - DROP: tips with no real steps, an install pointer to someone else's skill or repo, a teaser that gates the steps behind "comment X", or an advert. Give a one-line reason. Name any repo seen on screen so the user can install it directly.
6. For each KEEP post, write a DRAFT skill to {{PROJECT_DIR}}/skill-drafts/<slug>/SKILL.md (slug: lowercase-hyphenated, from the topic, not the creator). Skip it if a folder with that slug already exists in skill-drafts/ or skill-drafts/_deployed/ or ~/.claude/skills/. Format:
   ---
   name: <slug>
   description: <one sentence: what it does and when to use it, under 200 characters>
   ---
   # <Title>
   Source: <post link> (@<creator>, Instagram, <collection>). Captured <date> from <caption / frames>.
   ## When to use
   ## Steps
   (numbered, imperative, each traceable to the post; adapt wording so Claude can follow it in chat or in Claude Code, without inventing steps)
   ## Not stated in the source
   ## Unverified claims
   Keep it under 80 lines. No credentials, no personal data.
7. Append ONE dated section "## New saves <YYYY-MM-DD>" to the end of the seen-list doc: a table of link, collection, class, reason; for KEEP posts add the draft slug. This also marks them seen. Check KEEP + NEEDS MANUAL REVIEW + DROP = posts looked at.
8. Close the tabs you opened.
9. Final message:
   - No new posts: exactly "No new saved posts in AI or Marketing."
   - Otherwise: counts of KEEP, NEEDS MANUAL REVIEW and DROP; one line per draft "<slug>: <topic> (<link>)"; then the line "Reply 'yes <slug>' in the Instagram-Skills project to deploy a draft to both Claude Code and Claude chat."```
