---@diagnostic disable: missing-return

local M = {}

---@class lstg.SystemInfo.Cpu
---@field name string @CPU name; "Unknown" if the name cannot be read

---@class lstg.SystemInfo.Memory
---@field totalBytes number @Total physical memory in bytes
---@field availableBytes number @Currently available physical memory in bytes
---@field loadPercent integer @Physical memory usage percentage, from 0 to 100

---@class lstg.SystemInfo.Graphics
---@field currentDevice string @Name of the graphics adapter currently used by the engine
---@field adapters string[] @Names of adapters enumerated by the engine, indexed from 1; may omit adapters present in the system

---@class lstg.SystemInfo
---@field cpu lstg.SystemInfo.Cpu
---@field memory lstg.SystemInfo.Memory? @nil if the physical memory query fails
---@field graphics lstg.SystemInfo.Graphics? @nil if the application model or graphics device has not been initialized

--- Takes no arguments and returns a new table containing CPU, physical memory, and graphics device information.
--- Memory is queried on each call. Graphics information uses the engine's current adapter list.
--- `cpu.name` is "Unknown" if the CPU name cannot be read.
--- Memory sizes are in bytes; `loadPercent` ranges from 0 to 100.
--- `memory` is nil if the memory query fails. `graphics` is nil if the application model
--- or graphics device has not been initialized. The adapter array starts at 1 and may
--- omit graphics adapters that the engine does not enumerate.
---
--- ```lua
--- system_info = lstg.getSystemInfo()
--- print(system_info.cpu.name)
--- if system_info.memory then
---     print("Available memory (GiB):", system_info.memory.availableBytes / 1024 ^ 3)
--- end
--- if system_info.graphics then
---     print("Current graphics adapter:", system_info.graphics.currentDevice)
--- end
--- ```
---@return lstg.SystemInfo
function M.getSystemInfo()
end

return M
