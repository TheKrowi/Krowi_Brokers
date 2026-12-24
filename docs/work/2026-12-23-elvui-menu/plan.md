# Plan: The right-click menu opens without ElvUI Options
Brief: [brief.md](brief.md). Status: done

## Files that change
`Integrations/ElvUI.lua`, `CLAUDE.md` (the minors, the known debt), `_Packaging/Changelog.md`

## Order of work
The fix was built in the review of 2026-12-23; the test came after it. A departure from test first, made good by running the test against `main` without the fix. Moved from `fix/2026-12-23-review-fixes`, which no longer merged after the Titan fix.

## Risks
The fix leaves something out that should show or open: the unchanged cases in `repro.lua` cover that.

## Proof
- `& "E:\World of Warcraft Addon Development\Krowi_ClaudeKit\tools\lua51\lua.exe" docs\work\2026-12-23-elvui-menu\repro.lua`: every line PASS. On `main`: 4 of 7 fail.
- In game, Retail 12.1.7 (71586), ElvUI 16.04, 2026-12-24, this branch embedded in Krowi_Brokers_Currency, right-click on its broker on ElvUI's right chat panel, out of combat. With `ElvUI_Options` disabled: the menu opened without ElvUI's options. With it enabled and not loaded yet: the menu opened with *ElvUI Options* and its Show Icon, Show Label and Show Text. No Lua error in BugGrabber in either. ElvUI's own options window opened with the second menu, the known debt in `CLAUDE.md`.

## Follow-ups
None

## Review findings
| Finding | Fixed in | Lesson |
|---|---|---|
| None from `/code-review` (medium, 2026-12-23) | - | none: nothing found |
| Taint review: nothing new. Older: loading `ElvUI_Options` also opens ElvUI's options window, from our menu | not touched here | `CLAUDE.md`, *Known debt* |