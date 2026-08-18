---@diagnostic disable: missing-return

---@class lstg.Input.MouseState
---@field x number Logical x position relative to the window's top-left corner.
---@field y number Logical y position relative to the window's top-left corner.
---@field delta_x number Horizontal movement accumulated during this frame.
---@field delta_y number Vertical movement accumulated during this frame.
---@field wheel_x number Horizontal wheel movement accumulated during this frame.
---@field wheel_y number Vertical wheel movement accumulated during this frame.

---@class lstg.Input.Mouse
local Mouse = {}

---@param button lstg.Input.MouseButton
---@return boolean
function Mouse.isDown(button)
end

---@param button lstg.Input.MouseButton
---@return boolean
function Mouse.wasPressed(button)
end

---@param button lstg.Input.MouseButton
---@return boolean
function Mouse.wasReleased(button)
end

---@return lstg.Input.MouseState
function Mouse.getState()
end

---Returns the logical window position. The origin is the top-left corner.
---@return number x
---@return number y
function Mouse.getPosition()
end

---Returns the canvas position after applying the swap chain scaling mode. The origin is the bottom-left corner.
---@return number x
---@return number y
---@return boolean inside Whether the position is inside the rendered canvas.
function Mouse.getCanvasPosition()
end

---@return number x
---@return number y
function Mouse.getMovement()
end

---@return number x
---@return number y
function Mouse.getWheel()
end

return Mouse
