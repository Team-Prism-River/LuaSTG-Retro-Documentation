---@diagnostic disable: missing-return

---@class lstg.Input.Keyboard
local Keyboard = {}

---Returns whether the physical key is held in the current frame.
---@param key lstg.Input.Key A key name from `lstg.Input.Key`.
---@return boolean
function Keyboard.isDown(key)
end

---Returns whether the physical key changed from up to down in the current frame.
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
