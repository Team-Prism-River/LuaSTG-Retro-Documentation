---@diagnostic disable: missing-return

---@class lstg.Input.Gamepad
local Gamepad = {}

---Returns the currently connected mapped gamepads.
---@return lstg.Input.Gamepad[]
function Gamepad.getAll()
end

---@return integer id Opaque instance ID for this connection.
function Gamepad:getId()
end

---@return boolean
function Gamepad:isConnected()
end

---Returns an empty string after the device disconnects.
---@return string
function Gamepad:getName()
end

---Returns false after the device disconnects.
---@param button lstg.Input.GamepadButton
---@return boolean
function Gamepad:isDown(button)
end

---@param button lstg.Input.GamepadButton
---@return boolean
function Gamepad:wasPressed(button)
end

---@param button lstg.Input.GamepadButton
---@return boolean
function Gamepad:wasReleased(button)
end

---Stick axes use `[-1, 1]`; trigger axes use `[0, 1]`.
---The engine does not apply a dead zone. Returns `0` after disconnection.
---@param axis lstg.Input.GamepadAxis
---@return number
function Gamepad:getAxis(axis)
end

---Returns `-1` if no player index is assigned or the device is disconnected.
---@return integer
function Gamepad:getPlayerIndex()
end

---Use `-1` to clear the assigned player index.
---@param player_index integer
---@return boolean success
function Gamepad:setPlayerIndex(player_index)
end

---Starts a rumble effect. Magnitudes are clamped to `[0, 1]`.
---Returns false if rumble is unavailable or the device disconnected.
---@param low_frequency number
---@param high_frequency number
---@param duration_ms integer
---@return boolean success
function Gamepad:rumble(low_frequency, high_frequency, duration_ms)
end

return Gamepad
