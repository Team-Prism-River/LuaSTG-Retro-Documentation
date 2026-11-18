---@diagnostic disable: missing-return

---@class lstg.Input.MouseState
---@field x number Logical x position relative to the window's top-left corner.
---@field y number Logical y position relative to the window's top-left corner.
---@field delta_x number Horizontal movement accumulated during this frame.
---@field delta_y number Vertical movement accumulated during this frame.
---@field wheel_x number Horizontal wheel movement accumulated during this frame.
---@field wheel_y number Vertical wheel movement accumulated during this frame.

---Dear ImGui mouse capture makes button queries return false and movement and wheel
---queries return zero. Window and canvas position queries keep reporting coordinates.
---Losing window focus releases held buttons and clears pending movement and wheel input.
---@class lstg.Input.Mouse
local Mouse = {}

---@param button lstg.Input.MouseButton
---@return boolean
function Mouse.isDown(button)
end

---Returns whether the button changed from up to down during this frame.
---Both edge queries can return true when a press and release occur in one frame.
---@param button lstg.Input.MouseButton
---@return boolean
function Mouse.wasPressed(button)
end

---Returns whether the button changed from down to up during this frame.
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
---Coordinates outside the rendered canvas are returned without clamping, with `inside` set to false.
---@return number x
---@return number y
---@return boolean inside Whether the position is inside the rendered canvas.
function Mouse.getCanvasPosition()
end

---Returns the movement accumulated during this frame in logical window units.
---@return number x
---@return number y
function Mouse.getMovement()
end

---Returns the wheel movement accumulated during this frame, including fractional values.
---Flipped SDL wheel events have their direction corrected before accumulation.
---@return number x
---@return number y
function Mouse.getWheel()
end

return Mouse
