---@diagnostic disable: missing-return, unused-local

--- 可变文本缓冲区，用于 `InputText` 系列控件。
--- 调用输入控件前使用 `resize` 分配空间（包含末尾的零字节）；仅调用 `reserve` 不会增加 `size()`。
--- `c_str()` 按 `size()` 返回字节，输入后的字符串可能包含零字节及其后的缓冲区内容。
--- Mutable buffer for `InputText` widgets. Use `resize` to allocate space including the terminating
--- zero byte; `reserve` alone does not increase `size()`. `c_str()` returns `size()` bytes,
--- so edited text may include a zero byte and the remaining buffer contents.
---@class imgui.ImGuiTextBuffer
local M = {}

---@return integer size
function M:size()
end

---@return boolean empty
function M:empty()
end

function M:clear()
end

---@param size integer
function M:resize(size)
end

---@param capacity integer
function M:reserve(capacity)
end

---@return string text
function M:c_str()
end

---@param text string
function M:append(text)
end

--- 有额外参数时使用 Lua `string.format` 规则；否则原样追加字符串。
--- Format with Lua `string.format` when extra arguments are supplied; otherwise append literally.
---@param fmt string
---@vararg any
function M:appendf(fmt, ...)
end

--- 当前绑定不支持此接口，调用会抛出 `not supported`。
--- Unsupported in this binding; raises `not supported`.
---@return never
function M:appendfv()
end

-- C++ 的 begin/end 指针接口未实现。
-- C++ begin/end pointer accessors are unsupported.

return M
