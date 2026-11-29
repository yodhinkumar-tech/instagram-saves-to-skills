# Project history

A short, public version of how this pipeline was built (November 2026). The private working notes stay out of the repo.

## Timeline

| Date | Step |
| --- | --- |
| 2026-11-29 | A daily cloud routine checked two Instagram Saved collections and recorded a baseline of 25 posts in a seen-list doc. |
| 2026-11-29 | Asked to analyse posts for skill creation, not just list them. Frame sampling was added so reels could be "watched" without audio. |
| 2026-11-29 | A local video tool (Watch Skill) was installed for later transcript work. Transcription is not yet switched on. |
| 2026-11-30 | All 25 baseline posts were classified: 7 KEEP, 7 NEEDS MANUAL REVIEW, 11 DROP. |
| 2026-11-30 | The pipeline moved to a local daily task, because a cloud routine cannot write skill files on the Mac. Approval model chosen: auto-draft, deploy on a yes. |
| 2026-11-30 | First skill deployed to Claude Code and, through Claude in Chrome, to Claude chat. |

## What the 25-post baseline showed

- Most saved "AI tip" reels are not processes. 11 of 25 were dropped: pointers to someone else's repo, prompt "codes", adverts, or steps hidden behind "comment X to get the guide".
- About a quarter teach steps only by voice. Frames alone cannot recover them, so they are flagged rather than guessed.
- The usable ones put the steps in the caption, on carousel slides, or on on-screen step cards.

## Technical lessons

- **Instagram page text:** the reel page's text holds the target caption first, then the next reel in the feed. Only the first block belongs to the post.
- **Masked links:** some tool output filters mask Instagram hrefs. Split them on "/" before returning them.
- **Frame sampling:** seeking a reel and screenshotting too fast returns stale frames. Wait for the video's `seeked` event, play for about 400 ms, then pause.
- **No captions track:** Instagram reels expose no text tracks, so there is no built-in transcript.
- **Claude chat skills:** they now live under Plugins. The upload page at `claude.ai/plugins/new/upload` accepts a skill zip directly through its hidden file input.
- **Surfaces do not sync:** Claude Code skills are folders on disk, Claude chat skills are uploads, and API skills are separate again.

## Open decisions

- **Transcripts for spoken reels:** either a paid transcript API (sends post links to a third party) or local Whisper transcription (needs Instagram cookies from the browser).
