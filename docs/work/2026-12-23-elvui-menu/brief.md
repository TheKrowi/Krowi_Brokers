# Brief: The right-click menu opens without ElvUI Options
Asked by Krowi. Source: the review of 2026-12-23, asked for together with its fixes; split off from [2026-12-23-review-fixes](../2026-12-23-review-fixes/brief.md).
Status: done, signed (agent, 2026-12-23)

## What you want and why
With ElvUI on and `ElvUI_Options` disabled, right-clicking a Krowi broker on an ElvUI bar gives an error and no menu.

## Done when
1. With `ElvUI_Options` disabled since the last login or reload, the menu opens on an ElvUI bar without an error and without ElvUI's options, in and out of combat. Evidence: `repro.lua`; in game out of combat on Retail, before the merge.
2. With `ElvUI_Options` enabled and out of combat, it is loaded on demand and ElvUI's options show as before. Evidence: `repro.lua`; in game on Retail, before the merge.
3. In combat `ElvUI_Options` is never loaded: when it is not loaded yet the menu opens without ElvUI's options, when it already is they show. Evidence: `repro.lua`.

## Root cause
`Integrations/ElvUI.lua`, `LoadIntegrationLocale`: it ignores a failed `LoadAddOn('ElvUI_Options')` and calls `unpack(GetElvUI().Config)`. `Config` is set only by `ElvUI_Options` itself (its `Game/Shared/Core.lua:18-20`), so it is nil then and `unpack(nil)` throws.

## Decisions
None for Krowi: the menu does what it already promises. Decided by the session:
- The ElvUI submenu is left out rather than shown in English: its three labels are ElvUI's own texts, and they come back as soon as ElvUI's options can load.
- No message says why it is missing: a player who disabled ElvUI Options chose that.
- "In combat" is what `InCombatLockdown()` says when the menu opens. A menu already open is not redrawn; the options are there the next time it opens.
- What counts is whether `Config` holds ElvUI's texts, not what `LoadAddOn` returns: without them the submenu is left out.

Brief check: 2026-12-23, Sonnet, 20 cases, 3 conflicts, 4 gaps: the conflicts and the merge gate fixed in *Done when*, *Rollout* and *Needs you*, the other gaps answered above

## Rollout
1. A pull request into `main`, merged by the session after both in-game checks and a clean review.
2. The release, later and on Krowi's go, with the submodule bump in Currency, System and Time together.

## Undo
Revert the PR's merge commit. Nothing is live for players until a release; a local client gets the old code back with `Deploy.ps1`.

## Areas of concern
- Data leaving the machine, money, live devices, anything irreversible: none in the rollout.
- Other addons: ElvUI only. Embedded library: the ElvUI minor goes from 0 to 1, so this copy replaces an older one.
- Taint: less than before, since nothing is loaded in combat any more.
- Clients, saved variables, locales, data snapshots: no change beyond what is named above.

### Rules nothing enforces
The review before the merge.

## Needs you
None for the fix. For the in-game checks, Krowi ticks ElvUI and ElvUI Libraries on Krowi on Frostmane, without ElvUI Options for check 1, then with it for check 2.

## Out of scope
- The Titan menu fix, merged already.
- The library's known debt on event handlers and strings after an upgrade.
- ElvUI's options window opening when `ElvUI_Options` is loaded for the menu, which it does today too (`CLAUDE.md`, *Known debt*).