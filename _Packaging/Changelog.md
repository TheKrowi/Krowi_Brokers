# Changelog
All notable changes to this project will be documented in this file.

## 2.1 - 2026-12-24
### Fixed
- ElvUI: the right-click menu opens without an error when `ElvUI_Options` is disabled, and no longer loads it in combat; the ElvUI options are left out of the menu then
- Titan Panel: the right-click menu opens without an error when the addon is shown somewhere other than on a Titan bar

### Changed
- ElvUI and Titan Panel integration versions 0 → 1, so this copy replaces an older embedded one
- Updated supported interfaces: `120000, 110207 → 120107` (Midnight 12.1.7), `50503 → 50504` (Mists Classic), `20505 → 20506` (Burning Crusade Anniversary), `11508 → 11509` (Classic Era)

## 2.0 - 2026-01-14
### Changed
- **Breaking Change**: Migrated from LibStub-based library system to KROWI_LIBMAN library manager
- Renamed main file from `Krowi_Brokers-1.0.lua` to `Krowi_Brokers.lua`
- Renamed XML file from `Krowi_Brokers-1.0.xml` to `Krowi_Brokers.xml`
- Updated license headers to simplified copyright notices
- Refactored localization system:
  - Removed `Localization/Localization.lua`
  - Added `Localization/Shared.lua` for centralized locale handling
  - Updated locale files to use new initialization pattern
- Updated ElvUI and Titan Panel integration modules to use KROWI_LIBMAN submodule pattern
- Simplified locale caching in integration modules

## 1.0.6 - 2026-01-10
### Added
- Support for WoW 12.0.0 (Midnight)

### Changed
- Improved localization handling

### TBC Classic
- Support added

## 1.0.5 - 2026-01-07
### Changed
- Refactored ElvUI integration module: simplified function naming (removed redundant prefixes)
- Refactored Titan Panel integration module: simplified function naming and improved consistency
- Titan Panel integration module now also adds a hide button to the options
- Improved localization caching for both integration modules to avoid repeated lookups
- Code style improvements: removed semicolons from Lua files for consistency

### Fixed
- Fixed integration modules to properly cache both library localization and integration-specific localization
- Removed incomplete annotation comment from main library file

## 1.0.4 - 2026-01-06
### Changed
- Moved ElvUI and Titan Panel integration files to `Integrations/` folder
- Renamed integration files from `Krowi_Brokers_ElvUIIntegration.lua` and `Krowi_Brokers_TitanIntegration.lua` to `ElvUI.lua` and `Titan.lua`
- Refactored integration modules to use local functions and register menu creation methods on the main library
- Updated `InitBroker()` to automatically register ElvUI and Titan Panel options menu creation
- Changed integration API: `ExtendMenuBuilder()` replaced with module-specific extension methods (`ExtendMenuBuilderWithElvUIOptions()` and `ExtendMenuBuilderWithTitanOptions()`)
- Integration menu creation now requires passing `addonName` parameter to support multiple addons using the library

## 1.0.3 - 2026-01-05
### Added
- `ExtendMenuBuilder()` method for both ElvUI and Titan Panel integration libraries
- ElvUI integration module (`Krowi_Brokers_ElvUIIntegration-1.0`) with menu options
- Titan Panel integration module (`Krowi_Brokers_TitanIntegration-1.0`) with menu options
- Localization system with AceLocale-3.0 support
- `CreateElvUIMenu()` helper function for ElvUI-specific menu options
- `CreateTitanMenu()` helper function for Titan Panel-specific menu options
- Shared `KROWI_BROKERS_LIBRARY_MINOR` global for version consistency across modules

### Changed
- Event handlers no longer receive `self` parameter - signatures changed to `(event, ...)` instead of `(self, event, ...)`
- Update handlers no longer receive `self` parameter - signatures changed to `(elapsed)` instead of `(self, elapsed)`
- `InitBroker()` now uses global `addonName` and `addon` variables from the addon namespace

## 1.0.2 - 2026-01-03
### Added
- `RegisterOnUpdate()` function for handling OnUpdate events
- `GetHelperFrame()` function for accessing the shared helper frame

### Changed
- Renamed internal event frame to helper frame for better clarity
- Event frame is now created on-demand when first handler is registered
- Improved initialization order for event and update handlers

## 1.0.1 - 2026-01-03
### Added
- Initial release of Krowi_Brokers library
- `InitBroker()` function for simplified LibDataBroker data object initialization
- Integrated event handling system with shared event frame
- Support for multiple event handlers on the same event frame
- `RegisterEvents()` and `RegisterOnEvent()` for event management
- Custom callback support (OnEnter, OnLeave, OnClick, OnEvent)
- Automatic text updates via getDisplayText callback
- Optional menu and tooltip system integration
- LibStub-based library structure