---@diagnostic disable: missing-return, unused-local

--- LuaSTG Retro 内置 Dear ImGui Lua 绑定。
--- 通过 `require("imgui")` 加载；窗口和控件函数位于 `imgui.ImGui`。
--- 此文件用于编辑器补全，不要作为运行时模块打包。
---
--- LuaSTG Retro's built-in Dear ImGui Lua binding.
--- Load with `require("imgui")`; window and widget functions are in `imgui.ImGui`.
--- This file provides editor annotations; do not package it as a runtime module.
---@class imgui: imgui.Constants
local M = require("imgui.Constants")

M.ImGui = require("imgui.ImGui")
M.backend = require("imgui.backend")

---@type string
M.IMGUI_VERSION = "1.92.5"
---@type integer
M.IMGUI_VERSION_NUM = 19250
---@type integer
M.ImTextureID_Invalid = 0

---@class imgui.ImVec2
---@field x number
---@field y number

--- 无参数时创建零向量；指定分量时必须同时提供 x 和 y。
--- Create a zero vector with no arguments, or provide both x and y.
---@overload fun(): imgui.ImVec2
---@param x number
---@param y number
---@return imgui.ImVec2
function M.ImVec2(x, y)
end

---@class imgui.ImVec4
---@field x number
---@field y number
---@field z number
---@field w number

--- 无参数时创建零向量；指定分量时必须提供全部四个分量。
--- Create a zero vector with no arguments, or provide all four components.
---@overload fun(): imgui.ImVec4
---@param x number
---@param y number
---@param z number
---@param w number
---@return imgui.ImVec4
function M.ImVec4(x, y, z, w)
end

--- 纹理 ID 使用 `"imgui.ImTextureID:<十进制 ID>"` 格式的字符串传递。
--- Texture IDs use strings in the form `"imgui.ImTextureID:<decimal ID>"`.
---@class imgui.ImTextureRef
---@field GetTexID fun(self: imgui.ImTextureRef): string

---@overload fun(): imgui.ImTextureRef
---@param texture_id string
---@return imgui.ImTextureRef
function M.ImTextureRef(texture_id)
end

--- 创建独立的默认样式。`ImGui.GetStyle()` 返回当前全局样式的引用。
--- Create an independent default style. `ImGui.GetStyle()` returns the current style by reference.
---@return imgui.ImGuiStyle
function M.ImGuiStyle()
end

---@return imgui.ImGuiTextBuffer
function M.ImGuiTextBuffer()
end

--- 窗口尺寸回调数据仅在回调期间有效。向量读取为副本，修改尺寸时写回 `DesiredSize`。
--- `Pos` 和 `CurrentSize` 只读；不支持访问 `UserData`。
--- Callback data is valid only during the callback. Vector getters return copies;
--- assign `DesiredSize` to change the size. `Pos` and `CurrentSize` are read-only.
--- Access to `UserData` is unsupported.
---@class imgui.ImGuiSizeCallbackData
---@field Pos imgui.ImVec2
---@field CurrentSize imgui.ImVec2
---@field DesiredSize imgui.ImVec2

--- 帧循环示例 / Frame loop example:
--[[
imgui = require("imgui")
show_tools = true
show_demo = false

function FrameFunc()
    imgui.backend.NewFrame(true)
    imgui.ImGui.NewFrame()
    if show_tools then
        tools_visible, show_tools = imgui.ImGui.Begin("Tools", show_tools)
        if tools_visible then
            demo_changed, show_demo = imgui.ImGui.Checkbox("Show demo", show_demo)
        end
        imgui.ImGui.End()
    end
    if show_demo then
        show_demo = imgui.ImGui.ShowDemoWindow(show_demo)
    end
    imgui.ImGui.EndFrame()
    return false
end

function RenderFunc()
    lstg.BeginScene()
    imgui.ImGui.Render()
    imgui.backend.RenderDrawData()
    lstg.EndScene()
end
]]

return M
