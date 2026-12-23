# Brief: The right-click menu opens off a Titan bar
Asked by Krowi. Source: a review of the addons on 2026-12-23, asked for together with its fixes.
Status: done, signed (agent, 2026-12-23)

## What you want and why
With Titan Panel 9.3.7 installed, right-clicking a Krowi broker that is not on a Titan bar gave an error and no menu.

## Done when
1. The menu opens without an error off a Titan bar, without Titan's options. Evidence: `repro.lua`; in game for Brokers Currency and Brokers Time.
2. On a Titan bar Titan's options show, also with an older Titan that still has the prefix. Evidence: `repro.lua`.

## Root cause
`Integrations/Titan.lua`, `IsFrame`: `name:find(TITAN_PANEL_DISPLAY_PREFIX)`, a global Titan Panel 9.3.7 no longer defines.

## Decisions
None for Krowi: each fix makes the addon do what its own text already says. Decided by the session, because each keeps the change small or does what the game already does:
- A fix merges when it ran in game; a part of it that could not be reached there is proven by its test alone, and *Done when* says so.
- A broker on an ElvUI bar with Titan installed opens without the Titan error; an error of the ElvUI part itself is *Out of scope*.

Brief check: 2026-12-23, Sonnet, 9 cases, 1 conflicts, 1 gaps: each fixed in the text or answered under *Decisions*. Run again on the revised text: 10 cases, 0 conflicts, 0 gaps

## Rollout
1. A pull request into `main`, merged by the session once the review is clean.
2. The release, later and on Krowi's go.

## Undo
Revert the PR's merge commit on `main`. Nothing is live for players until a release; a local client gets the old code back with `Deploy.ps1`.

## Areas of concern
- Data leaving the machine, money, live devices, anything irreversible: none in the rollout.
- Other addons: Titan Panel only. Embedded library: decided by the session, the Titan minor goes from 0 to 1, so this copy replaces an older one.
- Every client the TOC claims, other addons on the same frames, saved variables, locales, data snapshots: checked, no change beyond what is named above; no text shown in game changes.

### Rules nothing enforces
The review before the merge.

## Needs you
None now. The release is asked for when it is next.

## Out of scope
- The ElvUI menu fix (`60ada11` on `fix/2026-12-23-review-fixes`): not tested in game, ElvUI is off on the test character.
- The library's release and the submodule bump in each addon that embeds it, all of them in one go. Players get the fix only after both.