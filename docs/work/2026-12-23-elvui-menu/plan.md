# Plan: The right-click menu opens without ElvUI Options
Brief: [brief.md](brief.md). Status: built, waiting for the in-game check

## Files that change
`Integrations/ElvUI.lua`, `CLAUDE.md` (the minors, the known debt), `_Packaging/Changelog.md`

## Order of work
The fix was built in the review of 2026-12-23; the test came after it. A departure from test first, made good by running the test against `main` without the fix. Moved from `fix/2026-12-23-review-fixes`, which no longer merged after the Titan fix.

## Risks
The fix leaves something out that should show or open: the unchanged cases in `repro.lua` cover that.

## Proof
- `& "E:\World of Warcraft Addon Development\Krowi_ClaudeKit\tools\lua51\lua.exe" docs\work\2026-12-23-elvui-menu\repro.lua`: every line PASS. On `main`: 4 of 7 fail.
- In game: not run yet.

## Follow-ups
None

## Review findings
| Finding | Fixed in | Lesson |
|---|---|---|
| None from `/code-review` (medium, 2026-12-23) | - | none: nothing found |
| Taint review: nothing new. Older: loading `ElvUI_Options` also opens ElvUI's options window, from our menu | not touched here | `CLAUDE.md`, *Known debt* |