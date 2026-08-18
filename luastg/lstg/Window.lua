---@diagnostic disable: missing-return

--------------------------------------------------------------------------------
--- 类
--- Class

---@class lstg.Window
local M = {}

--------------------------------------------------------------------------------
--- 窗口信息
--- Window info

--- 获取当前窗口客户区的逻辑尺寸。
---
--- Get the current client-area size in logical units.
---@return lstg.Display.Size size
function M:getSize()
end

--- 获取当前窗口客户区的像素尺寸。渲染后端使用这个尺寸。
---
--- Get the current client-area size in pixels. The renderer uses this size.
---@return lstg.Display.Size size
function M:getPixelSize()
end

---@param width integer
---@param height integer
---@return boolean success
function M:setSize(width, height)
end

---@return lstg.Display.Point position
function M:getPosition()
end

---@param x integer
---@param y integer
---@return boolean success
function M:setPosition(x, y)
end

--- 获取当前窗口框体样式，初始值为 `lstg.Window.FrameStyle.normal`  
--- 注意：全屏模式下返回的是上次设置的样式，而不是当前窗口的样式（无边框模式）  
---   
--- Get the current Window Decorations style, initial value is `lstg.Window.FrameStyle.normal`  
--- Note: Fullscreen mode returns the last style set by `lstg.Window.setWindowed`
--- or other APIs, not the current window's style (borderless)  
---@see lstg.Window.setWindowed
---@return lstg.Window.FrameStyle style
function M:getStyle()
end

---@param style lstg.Window.FrameStyle
---@return boolean success
function M:setStyle(style)
end

---@return string title
function M:getTitle()
end

---@see lstg.Display.getDisplayScale
---@return number scale
function M:getDisplayScale()
end

--------------------------------------------------------------------------------
--- 窗口设置
--- Window setup

--- 设置窗口标题栏文本  
--- 
--- Modify the text of the window TitleBar  
---@param text string
function M:setTitle(text)
end

---@return boolean visible
function M:isVisible()
end

---@param visible boolean
---@return boolean success
function M:setVisible(visible)
end

---@param enabled boolean
---@return boolean success
function M:setAlwaysOnTop(enabled)
end

---@return boolean success
function M:raise()
end

---@param display lstg.Display?
---@return boolean success
function M:setCentered(display)
end

--- 进入窗口模式  
--- 参数 `width` 和 `height` 决定窗口客户区的逻辑尺寸。
--- 可选的参数 `style` 用于修改窗口框体样式  
--- 可选的参数 `display` 用于指定窗口位于哪个显示器  
---   
--- Enter windowed mode  
--- The `width` and `height` parameters specify the client-area size in logical units.
--- The optional parameter `style` is used to modify Window Decorations style  
--- The optional parameter `display` is used to specify the Display
--- in which the window is located  
---@param width number
---@param height number
---@param style lstg.Window.FrameStyle?
---@param display lstg.Display?
---@return boolean success
function M:setWindowed(width, height, style, display)
end

--- 进入全屏模式  
--- 可选的参数 `display` 用于指定窗口位于哪个显示器  
---   
--- Enter fullscreen mode  
--- The optional parameter `display` is used to specify the Display
--- in which the window is located  
---@param display lstg.Display?
---@return boolean success
function M:setFullscreen(display)
end

--------------------------------------------------------------------------------
--- Cursor settings

---@param visible boolean
function M:setCursorVisibility(visible)
end

---@return boolean visible
function M:getCursorVisibility()
end

---@param cursor lstg.Window.Cursor
---@return boolean success
function M:setCursor(cursor)
end

---@return lstg.Window.Cursor cursor
function M:getCursor()
end

--------------------------------------------------------------------------------
--- 拓展
--- Extension

--- 查询特定的拓展接口是否可用，接口不存在或者不支持将返回 nil  
---   
--- Query whether a specific extention interface is available,
--- return `nil` if the interface does not exist or is not supported  
---   
--- 例如 | Example:  
---   
--- ```lua
--- local Window = require("lstg.Window")
--- local main_window = Window.getMain()
--- local extension = main_window:queryInterface("lstg.Window.TextInputExtension")
--- if extension then
---     -- todo...
--- end
--- ```
---@generic T
---@param name `T`
---@return T?
function M:queryInterface(name)
end

--------------------------------------------------------------------------------
--- 拓展：输入法
--- Extension: Input Method

---@class lstg.Window.InputMethodExtension
local InputMethodExtension = {}

---@see lstg.Window.InputMethodExtension.setInputMethodEnabled
---@return boolean
function InputMethodExtension:isInputMethodEnabled()
end

--- 启用或禁用输入法  
--- 注：默认情况下输入法被禁用  
--- 
--- Enable or disable Input Method  
--- Note: Input Method is disabled by default  
---@param enabled boolean
function InputMethodExtension:setInputMethodEnabled(enabled)
end

--- 设置输入法组词和候选词窗口出现位置  
--- 
--- Set the position of the composition window and candidates window  
---@param x number
---@param y number
function InputMethodExtension:setInputMethodPosition(x, y)
end

--------------------------------------------------------------------------------
--- 拓展：文本输入
--- Extension: Text Input

---@class lstg.Window.TextInputExtension
local TextInputExtension = {}

---@see lstg.Window.TextInputExtension.setEnabled
---@return boolean
function TextInputExtension:isEnabled()
end

---@param enabled boolean
function TextInputExtension:setEnabled(enabled)
end

function TextInputExtension:clear()
end

---@return string
function TextInputExtension:toString()
end

---@see lstg.Window.TextInputExtension.setCursorPosition
---@return integer position
function TextInputExtension:getCursorPosition()
end

--- 设置当前虚拟光标位置，虚拟光标决定了用户输入文本时，文本插入的位置  
--- 虚拟光标位置从 0 开始，按照 Unicode 码点计算位置  
--- 
--- Set the current virtual cursor position,
--- which determines the insertion position of text when the user inputs text.  
--- Virtual cursor position starts from 0 and
--- calculates position based on Unicode code points.  
---@param position integer
function TextInputExtension:setCursorPosition(position)
end

---@see lstg.Window.TextInputExtension.setCursorPosition
---@param offset integer
function TextInputExtension:addCursorPosition(offset)
end

---@param position integer
---@param text string
---@overload fun(self:lstg.Window.TextInputExtension, text:string)
function TextInputExtension:insert(position, text)
end

--- 从虚拟光标位置 `position` 删除 `count` 个字符  
--- 不填写 `position` 是默认为当前虚拟光标位置  
--- 不填写 `count` 时默认删除 1 个字符  
--- 
--- Delete 'count' characters from the virtual cursor position `position`.  
--- If `position` parameter not provided, default to current virtual cursor position.  
--- If `count` parameter not provided, default to 1.  
---@param position integer?
---@param count integer?
function TextInputExtension:remove(position, count)
end

--- 用于模拟退格键的行为，删除字符同时虚拟光标位置向前移动  
--- 不提供 `count` 参数时，默认删除 1 个字符  
--- 
--- Used to simulate the behavior of the _Backspace_,
--- deleting characters and moving the virtual cursor forward  
--- If `count` parameter not provided, 1 character is deleted by default  
---@param count integer?
function TextInputExtension:backspace(count)
end

--------------------------------------------------------------------------------
--- 静态方法
--- Static methods

--- 获取主窗口  
--- 
--- Get instance of main window  
---@return lstg.Window
function M.getMain()
end

return M
