---@diagnostic disable: missing-return

---@class lstg.Input.Joystick
local Joystick = {}

---Returns raw devices that do not have an SDL gamepad mapping.
---@return lstg.Input.Joystick[]
function Joystick.getAll()
end

---@return integer id Opaque instance ID for this connection.
function Joystick:getId()
end

---@return boolean
function Joystick:isConnected()
end

---Returns an empty string after the device disconnects.
---@return string
function Joystick:getName()
end

---@return integer
function Joystick:getButtonCount()
end

---Button indices start at 1. Returns false after the device disconnects.
---@param button integer
---@return boolean
function Joystick:isDown(button)
end

---@param button integer
---@return boolean
function Joystick:wasPressed(button)
end

---@param button integer
---@return boolean
function Joystick:wasReleased(button)
end

---@return integer
function Joystick:getAxisCount()
end

---Axis indices start at 1. Values are normalized to `[-1, 1]` without an engine dead zone.
---Returns `0` after disconnection.
---@param axis integer
---@return number
function Joystick:getAxis(axis)
end

---@return integer
function Joystick:getHatCount()
end

---Hat indices start at 1. Diagonal directions combine `lstg.Input.JoystickHat` values as a bit mask.
---Returns `centered` after disconnection.
---@param hat integer
---@return lstg.Input.JoystickHat
function Joystick:getHat(hat)
end

return Joystick
