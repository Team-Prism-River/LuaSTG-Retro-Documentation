---@diagnostic disable: missing-return, unused-local

---@class imgui.backend
local M = {}

--- 更新平台和渲染后端，并处理已启用的 Lua 模块热重载。随后调用 `imgui.ImGui.NewFrame()`。
--- Update platform/rendering backends and enabled Lua hot reloads, then call `imgui.ImGui.NewFrame()`.
---@param allow_set_cursor boolean? @是否允许设置鼠标光标，默认为 false / Allow cursor changes; default false.
function M.NewFrame(allow_set_cursor)
end

--- 设置显示尺寸及鼠标坐标变换：`display = (window - offset) * scale`。
--- 在 `backend.NewFrame()` 之前调用。宽、高和缩放必须为正数；所有参数必须为有限数。
--- 无参数调用时恢复窗口坐标。该设置不替代游戏侧的渲染目标呈现。
---
--- Set display size and mouse mapping: `display = (window - offset) * scale`.
--- Call before `backend.NewFrame()`. Dimensions and scales must be positive; all values must be finite.
--- Call without arguments to restore window coordinates. Present the render target separately.
---@overload fun()
---@param width number
---@param height number
---@param offset_x number? @默认 0 / Default 0.
---@param offset_y number? @默认 0 / Default 0.
---@param scale_x number? @默认 1 / Default 1.
---@param scale_y number? @默认 1 / Default 1.
function M.SetDisplayTransform(width, height, offset_x, offset_y, scale_x, scale_y)
end

--- 在 `imgui.ImGui.Render()` 之后提交 ImGui 绘制数据。
--- Submit ImGui draw data after `imgui.ImGui.Render()`.
function M.RenderDrawData()
end

--- 兼容占位接口，当前不执行任何操作。
--- Compatibility placeholder; currently does nothing.
---@deprecated
function M.CacheGlyphFromString()
end

--- 传入 `open` 时返回更新后的状态；无参数调用时不返回值。
--- Return the updated state when `open` is supplied; return no values otherwise.
---@overload fun()
---@param open boolean
---@return boolean open
function M.ShowTestInputWindow(open)
end

---@param open boolean? @默认 true / Default true.
---@return boolean open
function M.ShowMemoryUsageWindow(open)
end

---@param open boolean? @默认 true / Default true.
---@return boolean open
function M.ShowFrameStatistics(open)
end

---@overload fun()
---@param open boolean
---@return boolean open
function M.ShowResourceManagerDebugWindow(open)
end

---@overload fun(particle_system: lstg.ParticleSystem)
---@param open boolean
---@param particle_system lstg.ParticleSystem
---@return boolean open
function M.ShowParticleSystemEditor(open, particle_system)
end

--- 启用或关闭自动热重载。模块还需通过 `SetLuaHotReloadModuleEnabled` 单独启用。
--- Enable or disable automatic hot reload. Opt modules in with `SetLuaHotReloadModuleEnabled`.
---@param enabled boolean
function M.SetLuaHotReloadEnabled(enabled)
end

---@return boolean enabled
function M.IsLuaHotReloadEnabled()
end

--- 只有通过 `require` 加载、存在于物理文件系统且返回 table 的模块支持热重载。
--- Only physical, `require`-loaded modules that return tables support hot reload.
---@param module_name string
---@param enabled boolean
function M.SetLuaHotReloadModuleEnabled(module_name, enabled)
end

--- 手动重载模块。可重载模块应避免在顶层修改引擎状态或共享 table。
--- 成功时仅返回 true，失败时返回 false 和错误消息。
--- Reload a module manually. Avoid engine mutations and shared-table writes at module top level.
--- Return true on success, or false and an error message on failure.
---@param module_name string
---@return boolean success
---@return string? error_message
function M.ReloadLuaModule(module_name)
end

---@param open boolean? @默认 true / Default true.
---@return boolean open
function M.ShowLuaHotReloadWindow(open)
end

return M
