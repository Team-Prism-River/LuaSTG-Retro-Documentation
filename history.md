# LuaSTG Retro update changelog

* LuaSTG-Retro v0.0.2 (pre-release)
    * API
        * API change: Resource pools are now created and managed through `lstg.ResourceManager`.
        * API change: Resource loading and creation APIs are now methods of `lstg.ResourcePool`.
        * API change: Global resource loading functions accept a resource pool name as their first argument.
        * API addition: Resource loading functions now have asynchronous variants that return `lstg.AsyncResourceJob` objects.
        * Compatibility: The global `lstg` resource APIs remain available for existing projects.
    * Resource system
        * Added custom named resource pools and configurable lookup order.
        * Added logging and an ImGui status interface for resource pools.
    * Development tools
        * Added Lua module hot reloading and an ImGui control window.
        * Added a command-line tool for building DAT archives.
        * Added Ninja configure, build, and workflow presets.
    * Libraries
        * Added SQLite support through LuaSQL and bundled SQLite 3.
    * Misc
        * Localized more spdlog messages.
        * Updated the application artwork.

* LuaSTG-Retro v0.0.1 (pre-release)
    * API
        * API addition: `lstg.SwapChain.ScalingMode.integer_aspect_ratio ` has been added.
        * API addition: `lstg.DiscordRPC` has been added.
    * Archive
        * Support for managing game resources and assets using the DAT archive format is now available.
    * Misc
        * Translation of the entire console
