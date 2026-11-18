---@diagnostic disable: missing-return

---@class lstg.Input.Joystick
local Joystick = {}

---Returns connected raw controllers sorted by instance ID in a 1-based array.
---GameInput includes devices supporting GameInputKindController without GameInputKindGamepad.
---SDL3 includes devices without an SDL gamepad mapping.
---@return lstg.Input.Joystick[]
function Joystick.getAll()
end

---Objects of the same device type and instance ID compare equal with `==`.
---@return integer id Opaque instance ID for this connection. Re-enumerate after reconnection.
function Joystick:getId()
end

---@return boolean
function Joystick:isConnected()
end

---Returns an empty string after the device disconnects.
---@return string
function Joystick:getName()
end

---Returns `0` after disconnection.
---@return integer
function Joystick:getButtonCount()
end

---Button indices start at 1. Indices below 1 or above 4294967295 raise a Lua error.
---Returns false for indices above the device's button count or after disconnection.
---@param button integer
---@return boolean
function Joystick:isDown(button)
end

---Returns whether the button changed from up to down during this frame.
---Both edge queries can return true when a press and release occur in one frame.
---Uses the same index range and disconnected behavior as `isDown`.
---@param button integer
---@return boolean
function Joystick:wasPressed(button)
end

---Returns whether the button changed from down to up during this frame.
---Uses the same index range and disconnected behavior as `isDown`.
---@param button integer
---@return boolean
function Joystick:wasReleased(button)
end

---Returns `0` after disconnection.
---@return integer
function Joystick:getAxisCount()
end

---Axis indices start at 1. Values are normalized to `[-1, 1]` without an engine dead zone.
---GameInput converts raw controller axis values from `[0, 1]` to `[-1, 1]`.
---Indices below 1 or above 4294967295 raise a Lua error.
---Returns `0` for indices above the device's axis count or after disconnection.
---@param axis integer
---@return number
function Joystick:getAxis(axis)
end

---Returns `0` after disconnection. GameInput exposes controller switches as hats.
---@return integer
function Joystick:getHatCount()
end

---Hat indices start at 1. Diagonal directions combine `lstg.Input.JoystickHat` values as a bit mask.
---Indices below 1 or above 4294967295 raise a Lua error.
---Returns `centered` for indices above the device's hat count or after disconnection.
---@param hat integer
---@return lstg.Input.JoystickHat
function Joystick:getHat(hat)
end

return Joystick
