---@diagnostic disable: missing-return

---Queries physical key positions using the string constants in `lstg.Input.Key`.
---Unknown key names raise a Lua error.
---Queries return false while Dear ImGui captures keyboard input.
---Losing window focus releases held keys.
---@class lstg.Input.Keyboard
local Keyboard = {}

---Returns whether the physical key is held in the current frame.
---@param key lstg.Input.Key A key name from `lstg.Input.Key`.
---@return boolean
function Keyboard.isDown(key)
end

---Returns whether the physical key changed from up to down in the current frame.
---Keyboard auto-repeat does not generate additional presses.
---Both edge queries can return true when a press and release occur in one frame.
---@param key lstg.Input.Key A key name from `lstg.Input.Key`.
---@return boolean
function Keyboard.wasPressed(key)
end

---Returns whether the physical key changed from down to up in the current frame.
---@param key lstg.Input.Key A key name from `lstg.Input.Key`.
---@return boolean
function Keyboard.wasReleased(key)
end

return Keyboard
