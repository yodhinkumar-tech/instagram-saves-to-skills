---
name: diff-polish-passes
description: Runs four review passes on a finished code diff: simplify, split into incremental commits, document the API, then write a handoff prompt. Use after a change works.
---
# Diff polish passes

Source: https://www.instagram.com/reel/Dgiul2kp_md/ (@jules_ro, Instagram, AI; prompts attributed to Mitchell Hashimoto, "Show Me Your Stack" S2 EP1). Captured 2026-12-13 from the caption and frames showing a "Goated Prompts" note.

## When to use
A change is working and the user wants it tightened, split into reviewable commits, documented, or handed to another agent. Each pass can also be run on its own.

## Steps
1. Simplification pass: go through the diff and look for any simplification opportunities that result in net less code. Remove overdefensive validations for things already asserted earlier or that would raise acceptable errors downstream. Remove overly generalised functions and small one-time-use helpers. Remove tests that are redundant or not valuable enough. If there is nothing to simplify, say so.
2. Incremental commits pass: break the work into incremental commits on top of each other. Not too small, and not one large commit. Each commit should ship incremental work that is reviewable.
3. API and documentation pass: add inline documentation across the diff as if it were going to be released as public developer documentation. Keep it high quality, readable, well explained and not complicated. Avoid em dashes, overuse of semicolons and jargon. Make sure every new or changed variable, function and class name is idiomatic for the language.
4. Handoff pass: when the plan is agreed, write a handoff prompt for another highly capable, trusted agent to continue the work, as a markdown artifact the user can copy and paste. Do not be overly defensive in it; trust the agent.

## Not stated in the source
- Whether the passes must run in this order; the note lists them in this order.
- Two words in the API prompt were hidden by the cursor ("on all ... this diff", "public ... documentation"); the wording above is a paraphrase around them.
- The source prompt says "idiomatic Go"; the language was adapted to "the language" here.
- Which models or tools were used; the speaker only says expensive models.
- How commits are created (by hand or by the agent).

## Unverified claims
- That these are better than other review prompts ("GOATed").
- The spoken claim that the word "trusted" changes the handoff result: only a subtitle fragment was seen.
