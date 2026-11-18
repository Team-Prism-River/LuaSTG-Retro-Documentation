---Keyboard and mouse input use SDL3. Controllers use the backend selected at build time.
---Windows runtime builds use GameInput. Builds without the Microsoft.GameInput target
---use SDL3 controllers. Both backends expose the same `lstg.Input` Lua API.
---@class lstg.Input
local M = {}

M.Key = require("lstg.Input.Key")
M.Keyboard = require("lstg.Input.Keyboard")
M.MouseButton = require("lstg.Input.MouseButton")
M.Mouse = require("lstg.Input.Mouse")
M.GamepadButton = require("lstg.Input.GamepadButton")
M.GamepadAxis = require("lstg.Input.GamepadAxis")
M.Gamepad = require("lstg.Input.Gamepad")
M.JoystickHat = require("lstg.Input.JoystickHat")
M.Joystick = require("lstg.Input.Joystick")

return M
