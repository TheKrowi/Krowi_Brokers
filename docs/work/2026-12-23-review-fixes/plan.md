# Plan: The right-click menu opens off a Titan bar
Brief: [brief.md](brief.md). Status: done

## Files that change
`Integrations/Titan.lua`, `CLAUDE.md` (the minors), `_Packaging/Changelog.md`

## Order of work
The fixes were built and tested in game first; the test and this folder were added before the merge. A departure from test first, made good by running the test against `main` without the fixes.

## Risks
A guard that stops too early would sell, buy or show less than asked: the uninterrupted cases in the proof cover that.

## Proof
- `& "E:\World of Warcraft Addon Development\Krowi_ClaudeKit\tools\lua51\lua.exe" docs\work\2026-12-23-review-fixes\repro.lua`: every line PASS. On `main` before the fixes: 1 of 3 fails.
- In game: Retail 12.1.7, 2026-12-23, through Krowi_Brokers_Currency: the error before the fix, none after, for the Currency and Time menus. The build also held the ElvUI fix, which does not run without ElvUI.

## Follow-ups
None

## Review findings
| Finding | Fixed in | Lesson |
|---|---|---|
| An addon that registered before the newer copy loads keeps the old error, so Currency, System and Time all need the submodule bump, never Time or System alone | the brief, *Out of scope* | this plan, for the release |