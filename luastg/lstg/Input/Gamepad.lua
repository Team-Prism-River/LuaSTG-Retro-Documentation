---@diagnostic disable: missing-return

---Standardized gamepad input from GameInput or SDL3.
---GameInput maps `guide` to the system Guide button and `misc1` to Share when available.
---With GameInput, `touchpad` and `misc2` through `misc6` always return false.
---@class lstg.Input.Gamepad
local Gamepad = {}

---Returns connected gamepads sorted by instance ID in a 1-based array.
---GameInput includes devices supporting GameInputKindGamepad.
---SDL3 includes devices with an SDL gamepad mapping.
---@return lstg.Input.Gamepad[]
function Gamepad.getAll()
end

---Objects of the same device type and instance ID compare equal with `==`.
---@return integer id Opaque instance ID for this connection. Re-enumerate after reconnection.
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

---Returns whether the button changed from up to down during this frame.
---Both edge queries can return true when a press and release occur in one frame.
---Returns false after disconnection.
---@param button lstg.Input.GamepadButton
---@return boolean
function Gamepad:wasPressed(button)
end

---Returns whether the button changed from down to up during this frame.
---Returns false after disconnection.
---@param button lstg.Input.GamepadButton
---@return boolean
function Gamepad:wasReleased(button)
end

---Stick axes use `[-1, 1]`. Positive X points right and positive Y points down.
---Trigger axes use `[0, 1]`, with `0` released and `1` fully pressed.
---The engine does not apply a dead zone. Returns `0` after disconnection.
---@param axis lstg.Input.GamepadAxis
---@return number
function Gamepad:getAxis(axis)
end

---Returns `-1` if no player index is assigned or the device is disconnected.
---GameInput initializes this from the device's XInput index when available.
---@return integer
function Gamepad:getPlayerIndex()
end

---Use `-1` to clear the assigned player index.
---GameInput stores this assignment in the engine for the current connection.
---SDL3 forwards the assignment to SDL_SetGamepadPlayerIndex.
---Returns false after disconnection.
---@param player_index integer Player index in `[-1, 2147483647]`.
---@return boolean success
function Gamepad:setPlayerIndex(player_index)
end

---Starts a rumble effect. Magnitudes are clamped to `[0, 1]`.
---Both magnitudes must be finite. Invalid arguments raise a Lua error.
---Two zero magnitudes stop the effect on supported devices.
---GameInput also stops the effect when the duration is `0`.
---Returns false if rumble is unavailable or the device disconnected.
---@param low_frequency number
---@param high_frequency number
---@param duration_ms integer Duration in milliseconds, in `[0, 4294967295]`.
---@return boolean success
function Gamepad:rumble(low_frequency, high_frequency, duration_ms)
end

return Gamepad
