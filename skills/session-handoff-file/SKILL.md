---
name: session-handoff-file
description: Writes a six-part handoff.md for a long or stuck Claude session, then restarts clean from it. Use instead of /compact when taking a break or when Claude loops.
---
# Session handoff file

Source: https://www.instagram.com/reel/DgU-a9Yy5TY/ (@wallstreetgpt, Instagram, AI). Captured 2026-12-13 from on-screen step cards in the frames.

## When to use
- A session has run long (the post shows one chat "open for Day 3").
- The user is taking a break and wants to resume cleanly later.
- Claude is stuck in a loop on the same bug.
The post contrasts this with /compact, whose summary can carry dead ends and wrong guesses into the next reply.

## Steps
1. Write a file named `handoff.md` with six sections, in this order:
    1. The goal
    2. Where we are right now
    3. Files it's working on
    4. What changed
    5. What it tried that failed
    6. What comes next
2. Show the user the file and save it in the project folder.
3. End the old session: in Claude Code, `/clear`; in Claude chat, start a new chat.
4. Start fresh by asking Claude to read `handoff.md` first (in chat, attach or paste the file) and continue from "What comes next".

## Not stated in the source
- The exact prompt used to produce the file (the "full guide" is gated behind a comment).
- How much detail goes in each section, and where the file is stored.
- The full wording of the restart command; the frame cuts off after "Read handoff.md f".

## Unverified claims
- That a handoff fixes a bug the old chat could not fix (shown only as a "same bug: old chat vs after handoff" card).
- That /compact carries dead ends and wrong guesses forward.
