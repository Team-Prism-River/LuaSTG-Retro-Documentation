---@diagnostic disable: missing-return, unused-local

--- Dear ImGui 的窗口和控件 API，使用 `require("imgui").ImGui` 访问。
--- 标志通过 `bit.bor` 组合。标量控件返回 `changed, value`；数组控件原地修改并返回同一个表。
--- Lua 数组从 1 开始；选择项、表格行列和回调索引沿用 ImGui 的从 0 开始的索引。
--- Scalar 系列不支持 Bool/String，64 位整数的精度受 Lua 数值表示限制。
---
--- Window and widget APIs, available through `require("imgui").ImGui`.
--- Combine flags with `bit.bor`. Scalar widgets return `changed, value`;
--- array widgets modify and return the same table.
--- Lua arrays are one-based; selections, table rows/columns and callback indices remain zero-based.
--- Scalar APIs do not support Bool/String. Lua numeric representation limits 64-bit integer precision.
---@class imgui.ImGui
local M = {}

--------------------------------------------------------------------------------
--- 帧与调试窗口 / Frames and debug windows

--- 返回当前样式的引用，修改会立即影响后续控件。
--- Return the current style by reference.
---@return imgui.ImGuiStyle style
function M.GetStyle()
end

--- 开始构建本帧 UI；先调用 backend.NewFrame。
--- Begin this frame's UI after calling backend.NewFrame.
function M.NewFrame()
end

--- 结束本帧 UI 构建；Render 也会自动结束尚未结束的帧。
--- Finish building this frame's UI. Render also ends an unfinished frame.
function M.EndFrame()
end

--- 生成绘制数据，随后调用 backend.RenderDrawData 提交。
--- Generate draw data, then submit it with backend.RenderDrawData.
function M.Render()
end

--- 无参数调用时不返回值。
--- Return no values when called without arguments.
---@overload fun()
---@param open boolean
---@return boolean open
function M.ShowDemoWindow(open)
end

--- 无参数调用时不返回值。
--- Return no values when called without arguments.
---@overload fun()
---@param open boolean
---@return boolean open
function M.ShowMetricsWindow(open)
end

--- 无参数调用时不返回值。
--- Return no values when called without arguments.
---@overload fun()
---@param open boolean
---@return boolean open
function M.ShowDebugLogWindow(open)
end

--- 无参数调用时不返回值。
--- Return no values when called without arguments.
---@overload fun()
---@param open boolean
---@return boolean open
function M.ShowIDStackToolWindow(open)
end

--- 无参数调用时不返回值。
--- Return no values when called without arguments.
---@overload fun()
---@param open boolean
---@return boolean open
function M.ShowAboutWindow(open)
end

---@param style imgui.ImGuiStyle
function M.ShowStyleEditor(style)
end

---@param label string
---@return boolean changed
function M.ShowStyleSelector(label)
end

---@param label string
function M.ShowFontSelector(label)
end

function M.ShowUserGuide()
end

---@return string version
function M.GetVersion()
end

--- 省略 style 时修改当前全局样式。
--- Omit style to modify the current global style.
---@param style imgui.ImGuiStyle?
function M.StyleColorsDark(style)
end

--- 省略 style 时修改当前全局样式。
--- Omit style to modify the current global style.
---@param style imgui.ImGuiStyle?
function M.StyleColorsLight(style)
end

--- 省略 style 时修改当前全局样式。
--- Omit style to modify the current global style.
---@param style imgui.ImGuiStyle?
function M.StyleColorsClassic(style)
end

--------------------------------------------------------------------------------
--- 窗口 / Windows

--- 无论 visible 是否为 true，都必须调用 End。只传 name 时返回一个值。
--- Always call End, even when visible is false. Passing only name returns one value.
---@overload fun(name: string): boolean
---@param name string
---@param open boolean
---@param flags imgui.ImGuiWindowFlags? @默认 0 / Default 0.
---@return boolean visible
---@return boolean open
function M.Begin(name, open, flags)
end

function M.End()
end

--- 无论返回值如何，都必须调用 EndChild。
--- Always call EndChild, regardless of the result.
---@param id string|integer
---@param size imgui.ImVec2?
---@param child_flags imgui.ImGuiChildFlags? @默认 0 / Default 0.
---@param window_flags imgui.ImGuiWindowFlags? @默认 0 / Default 0.
---@return boolean visible
function M.BeginChild(id, size, child_flags, window_flags)
end

function M.EndChild()
end

---@return boolean
function M.IsWindowAppearing()
end

---@return boolean
function M.IsWindowCollapsed()
end

---@param flags imgui.ImGuiFocusedFlags? @默认 0 / Default 0.
---@return boolean
function M.IsWindowFocused(flags)
end

---@param flags imgui.ImGuiHoveredFlags? @默认 0 / Default 0.
---@return boolean
function M.IsWindowHovered(flags)
end

---@return imgui.ImVec2
function M.GetWindowPos()
end

---@return imgui.ImVec2
function M.GetWindowSize()
end

---@return number
function M.GetWindowWidth()
end

---@return number
function M.GetWindowHeight()
end

---@param pos imgui.ImVec2
---@param cond imgui.ImGuiCond? @默认 0 / Default 0.
---@param pivot imgui.ImVec2?
function M.SetNextWindowPos(pos, cond, pivot)
end

---@param size imgui.ImVec2
---@param cond imgui.ImGuiCond? @默认 0 / Default 0.
function M.SetNextWindowSize(size, cond)
end

--- 回调中向 DesiredSize 赋值；数据仅在回调期间有效。
--- Assign DesiredSize inside the callback; do not retain callback data.
---@param size_min imgui.ImVec2
---@param size_max imgui.ImVec2
---@param callback fun(data: imgui.ImGuiSizeCallbackData)?
function M.SetNextWindowSizeConstraints(size_min, size_max, callback)
end

---@param size imgui.ImVec2
function M.SetNextWindowContentSize(size)
end

---@param collapsed boolean
---@param cond imgui.ImGuiCond? @默认 0 / Default 0.
function M.SetNextWindowCollapsed(collapsed, cond)
end

function M.SetNextWindowFocus()
end

---@param scroll imgui.ImVec2
function M.SetNextWindowScroll(scroll)
end

---@param alpha number
function M.SetNextWindowBgAlpha(alpha)
end

--- 可用 name 参数指定窗口。
--- Supply name to address a named window.
---@overload fun(name: string, value: imgui.ImVec2, cond?: imgui.ImGuiCond)
---@param pos imgui.ImVec2
---@param cond imgui.ImGuiCond? @默认 0 / Default 0.
function M.SetWindowPos(pos, cond)
end

--- 可用 name 参数指定窗口。
--- Supply name to address a named window.
---@overload fun(name: string, value: imgui.ImVec2, cond?: imgui.ImGuiCond)
---@param size imgui.ImVec2
---@param cond imgui.ImGuiCond? @默认 0 / Default 0.
function M.SetWindowSize(size, cond)
end

---@overload fun(name: string, collapsed: boolean, cond?: imgui.ImGuiCond)
---@param collapsed boolean
---@param cond imgui.ImGuiCond? @默认 0 / Default 0.
function M.SetWindowCollapsed(collapsed, cond)
end

---@param name string?
function M.SetWindowFocus(name)
end

--------------------------------------------------------------------------------
--- 滚动与样式栈 / Scrolling and style stacks

---@return number
function M.GetScrollX()
end

---@return number
function M.GetScrollY()
end

---@return number
function M.GetScrollMaxX()
end

---@return number
function M.GetScrollMaxY()
end

---@return number
function M.GetFontSize()
end

---@return number
function M.CalcItemWidth()
end

---@param scroll_x number
function M.SetScrollX(scroll_x)
end

---@param center_x_ratio number? @默认 0.5 / Default 0.5.
function M.SetScrollHereX(center_x_ratio)
end

---@param local_x number
---@param center_x_ratio number? @默认 0.5 / Default 0.5.
function M.SetScrollFromPosX(local_x, center_x_ratio)
end

---@param scroll_y number
function M.SetScrollY(scroll_y)
end

---@param center_y_ratio number? @默认 0.5 / Default 0.5.
function M.SetScrollHereY(center_y_ratio)
end

---@param local_y number
---@param center_y_ratio number? @默认 0.5 / Default 0.5.
function M.SetScrollFromPosY(local_y, center_y_ratio)
end

---@param idx imgui.ImGuiCol
---@param col integer|imgui.ImVec4
function M.PushStyleColor(idx, col)
end

---@param count integer? @默认 1 / Default 1.
function M.PopStyleColor(count)
end

---@param idx imgui.ImGuiStyleVar
---@param val number|imgui.ImVec2
function M.PushStyleVar(idx, val)
end

---@param idx imgui.ImGuiStyleVar
---@param val_x number
function M.PushStyleVarX(idx, val_x)
end

---@param idx imgui.ImGuiStyleVar
---@param val_y number
function M.PushStyleVarY(idx, val_y)
end

---@param count integer? @默认 1 / Default 1.
function M.PopStyleVar(count)
end

---@param option imgui.ImGuiItemFlags
---@param enabled boolean
function M.PushItemFlag(option, enabled)
end

function M.PopItemFlag()
end

---@param item_width number
function M.PushItemWidth(item_width)
end

---@param item_width number
function M.SetNextItemWidth(item_width)
end

function M.PopItemWidth()
end

---@param wrap_local_pos_x number? @默认 0.5 / Default 0.5.
function M.PushTextWrapPos(wrap_local_pos_x)
end

function M.PopTextWrapPos()
end

---@return imgui.ImVec2
function M.GetFontTexUvWhitePixel()
end

--- alpha_mul 仅用于整数颜色重载。
--- alpha_mul applies only to the packed-integer overload.
---@param col integer|imgui.ImVec4
---@param alpha_mul number? @默认 1 / Default 1.
---@return integer color
function M.GetColorU32(col, alpha_mul)
end

---@param idx imgui.ImGuiCol
---@param alpha_mul number? @默认 1 / Default 1.
---@return integer color
function M.GetStyleColorU32(idx, alpha_mul)
end

---@param idx imgui.ImGuiCol
---@return imgui.ImVec4 color
function M.GetStyleColorVec4(idx)
end

--------------------------------------------------------------------------------
--- 布局与 ID / Layout and IDs

---@return imgui.ImVec2
function M.GetCursorScreenPos()
end

---@return imgui.ImVec2
function M.GetContentRegionAvail()
end

---@return imgui.ImVec2
function M.GetCursorPos()
end

---@return imgui.ImVec2
function M.GetCursorStartPos()
end

---@return number
function M.GetCursorPosX()
end

---@return number
function M.GetCursorPosY()
end

---@return number
function M.GetTextLineHeight()
end

---@return number
function M.GetTextLineHeightWithSpacing()
end

---@return number
function M.GetFrameHeight()
end

---@return number
function M.GetFrameHeightWithSpacing()
end

---@param pos imgui.ImVec2
function M.SetCursorScreenPos(pos)
end

---@param local_pos imgui.ImVec2
function M.SetCursorPos(local_pos)
end

---@param local_x number
function M.SetCursorPosX(local_x)
end

---@param local_y number
function M.SetCursorPosY(local_y)
end

function M.Separator()
end

function M.NewLine()
end

function M.Spacing()
end

function M.BeginGroup()
end

function M.EndGroup()
end

function M.AlignTextToFramePadding()
end

function M.PopID()
end

---@param offset_from_start_x number? @默认 0 / Default 0.
---@param spacing number? @默认 -1 / Default -1.
function M.SameLine(offset_from_start_x, spacing)
end

---@param size imgui.ImVec2
function M.Dummy(size)
end

---@param indent_w number? @默认 0 / Default 0.
function M.Indent(indent_w)
end

---@param indent_w number? @默认 0 / Default 0.
function M.Unindent(indent_w)
end

---@param id string|integer|userdata
function M.PushID(id)
end

---@param id string|integer|userdata
---@return integer id
function M.GetID(id)
end

--------------------------------------------------------------------------------
--- 文本与基础控件 / Text and basic widgets

---@param text string
function M.TextUnformatted(text)
end

--- 有额外参数时按 Lua string.format 格式化；否则原样显示。
--- Use Lua string.format with extra arguments; otherwise display literally.
---@param fmt string
---@vararg any
function M.Text(fmt, ...)
end

---@param text string
function M._Text(text)
end

--- 有额外参数时按 Lua string.format 格式化；否则原样显示。
--- Use Lua string.format with extra arguments; otherwise display literally.
---@param fmt string
---@vararg any
function M.TextDisabled(fmt, ...)
end

---@param text string
function M._TextDisabled(text)
end

--- 有额外参数时按 Lua string.format 格式化；否则原样显示。
--- Use Lua string.format with extra arguments; otherwise display literally.
---@param fmt string
---@vararg any
function M.TextWrapped(fmt, ...)
end

---@param text string
function M._TextWrapped(text)
end

--- 有额外参数时按 Lua string.format 格式化；否则原样显示。
--- Use Lua string.format with extra arguments; otherwise display literally.
---@param fmt string
---@vararg any
function M.BulletText(fmt, ...)
end

---@param text string
function M._BulletText(text)
end

---@param col imgui.ImVec4
---@param fmt string
---@vararg any
function M.TextColored(col, fmt, ...)
end

---@param col imgui.ImVec4
---@param text string
function M._TextColored(col, text)
end

---@param label string
---@param fmt string
---@vararg any
function M.LabelText(label, fmt, ...)
end

---@param label string
---@param text string
function M._LabelText(label, text)
end

---@param label string
function M.SeparatorText(label)
end

---@param label string
---@param size imgui.ImVec2?
---@return boolean pressed
function M.Button(label, size)
end

---@param label string
---@return boolean pressed
function M.SmallButton(label)
end

---@param str_id string
---@param size imgui.ImVec2
---@param flags imgui.ImGuiButtonFlags? @默认 0 / Default 0.
---@return boolean pressed
function M.InvisibleButton(str_id, size, flags)
end

---@param str_id string
---@param dir imgui.ImGuiDir
---@return boolean pressed
function M.ArrowButton(str_id, dir)
end

--- 保存第二个返回值以更新状态。
--- Save the second return value to update state.
---@param label string
---@param v boolean
---@return boolean changed
---@return boolean v
function M.Checkbox(label, v)
end

---@param label string
---@param flags integer
---@param flags_value integer
---@return boolean changed
---@return integer flags
function M.CheckboxFlags(label, flags, flags_value)
end

--- 三参数重载返回 changed 和更新后的整数值。
--- The three-argument overload returns changed and the updated integer.
---@overload fun(label: string, v: integer, v_button: integer): boolean, integer
---@param label string
---@param active boolean
---@return boolean pressed
function M.RadioButton(label, active)
end

---@param fraction number
---@param size_arg imgui.ImVec2?
---@param overlay string?
function M.ProgressBar(fraction, size_arg, overlay)
end

function M.Bullet()
end

---@param label string
---@return boolean pressed
function M.TextLink(label)
end

---@param label string
---@param url string?
---@return boolean pressed
function M.TextLinkOpenURL(label, url)
end

--------------------------------------------------------------------------------
--- 下拉框 / Combo boxes

--- 返回 true 时调用 EndCombo。
--- Call EndCombo only when true.
---@param label string
---@param preview_value string
---@param flags imgui.ImGuiComboFlags? @默认 0 / Default 0.
---@return boolean open
function M.BeginCombo(label, preview_value, flags)
end

function M.EndCombo()
end

--- current_item 和 getter 的 idx 从 0 开始；Lua 数组从 1 开始。
--- 字符串重载用零字节分隔项目并以双零字节结束。
--- Selection and getter indices are zero-based; Lua arrays are one-based.
--- The string overload uses zero-separated items ending in two zero bytes.
---@overload fun(label: string, current_item: integer, items_separated_by_zeros: string, popup_max_height_in_items?: integer): boolean, integer
---@overload fun(label: string, current_item: integer, getter: fun(user_data: any, idx: integer): string, user_data: any, items_count: integer, popup_max_height_in_items?: integer): boolean, integer
---@param label string
---@param current_item integer
---@param items string[]
---@param items_count integer?
---@param popup_max_height_in_items integer? @默认 -1 / Default -1.
---@return boolean changed
---@return integer current_item
function M.Combo(label, current_item, items, items_count, popup_max_height_in_items)
end

--------------------------------------------------------------------------------
--- 拖拽、滑块与数值输入 / Drags, sliders and numeric inputs

---@param label string
---@param v number
---@param v_speed number? @默认 1 / Default 1.
---@param v_min number? @默认 0 / Default 0.
---@param v_max number? @默认 0 / Default 0.
---@param format string? @默认 %.3f / Default %.3f.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number v
function M.DragFloat(label, v, v_speed, v_min, v_max, format, flags)
end

---@param label string
---@param v number
---@param v_min number
---@param v_max number
---@param format string? @默认 %.3f / Default %.3f.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number v
function M.SliderFloat(label, v, v_min, v_max, format, flags)
end

--- 数组至少包含 2 个元素；原地修改并返回同一个表。
--- Provide at least 2 elements; the same table is modified and returned.
---@param label string
---@param v number[]
---@param v_speed number? @默认 1 / Default 1.
---@param v_min number? @默认 0 / Default 0.
---@param v_max number? @默认 0 / Default 0.
---@param format string? @默认 %.3f / Default %.3f.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[] v
function M.DragFloat2(label, v, v_speed, v_min, v_max, format, flags)
end

--- 数组至少包含 2 个元素；原地修改并返回同一个表。
--- Provide at least 2 elements; the same table is modified and returned.
---@param label string
---@param v number[]
---@param v_min number
---@param v_max number
---@param format string? @默认 %.3f / Default %.3f.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[] v
function M.SliderFloat2(label, v, v_min, v_max, format, flags)
end

--- 数组至少包含 2 个元素；原地修改并返回同一个表。
--- Provide at least 2 elements; the same table is modified and returned.
---@param label string
---@param v number[]
---@param format string? @默认 %.3f / Default %.3f.
---@param flags imgui.ImGuiInputTextFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[] v
function M.InputFloat2(label, v, format, flags)
end

--- 数组至少包含 3 个元素；原地修改并返回同一个表。
--- Provide at least 3 elements; the same table is modified and returned.
---@param label string
---@param v number[]
---@param v_speed number? @默认 1 / Default 1.
---@param v_min number? @默认 0 / Default 0.
---@param v_max number? @默认 0 / Default 0.
---@param format string? @默认 %.3f / Default %.3f.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[] v
function M.DragFloat3(label, v, v_speed, v_min, v_max, format, flags)
end

--- 数组至少包含 3 个元素；原地修改并返回同一个表。
--- Provide at least 3 elements; the same table is modified and returned.
---@param label string
---@param v number[]
---@param v_min number
---@param v_max number
---@param format string? @默认 %.3f / Default %.3f.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[] v
function M.SliderFloat3(label, v, v_min, v_max, format, flags)
end

--- 数组至少包含 3 个元素；原地修改并返回同一个表。
--- Provide at least 3 elements; the same table is modified and returned.
---@param label string
---@param v number[]
---@param format string? @默认 %.3f / Default %.3f.
---@param flags imgui.ImGuiInputTextFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[] v
function M.InputFloat3(label, v, format, flags)
end

--- 数组至少包含 4 个元素；原地修改并返回同一个表。
--- Provide at least 4 elements; the same table is modified and returned.
---@param label string
---@param v number[]
---@param v_speed number? @默认 1 / Default 1.
---@param v_min number? @默认 0 / Default 0.
---@param v_max number? @默认 0 / Default 0.
---@param format string? @默认 %.3f / Default %.3f.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[] v
function M.DragFloat4(label, v, v_speed, v_min, v_max, format, flags)
end

--- 数组至少包含 4 个元素；原地修改并返回同一个表。
--- Provide at least 4 elements; the same table is modified and returned.
---@param label string
---@param v number[]
---@param v_min number
---@param v_max number
---@param format string? @默认 %.3f / Default %.3f.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[] v
function M.SliderFloat4(label, v, v_min, v_max, format, flags)
end

--- 数组至少包含 4 个元素；原地修改并返回同一个表。
--- Provide at least 4 elements; the same table is modified and returned.
---@param label string
---@param v number[]
---@param format string? @默认 %.3f / Default %.3f.
---@param flags imgui.ImGuiInputTextFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[] v
function M.InputFloat4(label, v, format, flags)
end

---@param label string
---@param v_current_min number
---@param v_current_max number
---@param v_speed number? @默认 1 / Default 1.
---@param v_min number? @默认 0 / Default 0.
---@param v_max number? @默认 0 / Default 0.
---@param format string? @默认 %.3f / Default %.3f.
---@param format_max string?
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number v_current_min
---@return number v_current_max
function M.DragFloatRange2(label, v_current_min, v_current_max, v_speed, v_min, v_max, format, format_max, flags)
end

---@param label string
---@param size imgui.ImVec2
---@param v number
---@param v_min number
---@param v_max number
---@param format string? @默认 %.3f / Default %.3f.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number v
function M.VSliderFloat(label, size, v, v_min, v_max, format, flags)
end

---@param label string
---@param v integer
---@param v_speed number? @默认 1 / Default 1.
---@param v_min integer? @默认 0 / Default 0.
---@param v_max integer? @默认 0 / Default 0.
---@param format string? @默认 %d / Default %d.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return integer v
function M.DragInt(label, v, v_speed, v_min, v_max, format, flags)
end

---@param label string
---@param v integer
---@param v_min integer
---@param v_max integer
---@param format string? @默认 %d / Default %d.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return integer v
function M.SliderInt(label, v, v_min, v_max, format, flags)
end

--- 数组至少包含 2 个元素；原地修改并返回同一个表。
--- Provide at least 2 elements; the same table is modified and returned.
---@param label string
---@param v integer[]
---@param v_speed number? @默认 1 / Default 1.
---@param v_min integer? @默认 0 / Default 0.
---@param v_max integer? @默认 0 / Default 0.
---@param format string? @默认 %d / Default %d.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return integer[] v
function M.DragInt2(label, v, v_speed, v_min, v_max, format, flags)
end

--- 数组至少包含 2 个元素；原地修改并返回同一个表。
--- Provide at least 2 elements; the same table is modified and returned.
---@param label string
---@param v integer[]
---@param v_min integer
---@param v_max integer
---@param format string? @默认 %d / Default %d.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return integer[] v
function M.SliderInt2(label, v, v_min, v_max, format, flags)
end

--- 数组至少包含 2 个元素；原地修改并返回同一个表。
--- Provide at least 2 elements; the same table is modified and returned.
---@param label string
---@param v integer[]
---@param flags imgui.ImGuiInputTextFlags? @默认 0 / Default 0.
---@return boolean changed
---@return integer[] v
function M.InputInt2(label, v, flags)
end

--- 数组至少包含 3 个元素；原地修改并返回同一个表。
--- Provide at least 3 elements; the same table is modified and returned.
---@param label string
---@param v integer[]
---@param v_speed number? @默认 1 / Default 1.
---@param v_min integer? @默认 0 / Default 0.
---@param v_max integer? @默认 0 / Default 0.
---@param format string? @默认 %d / Default %d.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return integer[] v
function M.DragInt3(label, v, v_speed, v_min, v_max, format, flags)
end

--- 数组至少包含 3 个元素；原地修改并返回同一个表。
--- Provide at least 3 elements; the same table is modified and returned.
---@param label string
---@param v integer[]
---@param v_min integer
---@param v_max integer
---@param format string? @默认 %d / Default %d.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return integer[] v
function M.SliderInt3(label, v, v_min, v_max, format, flags)
end

--- 数组至少包含 3 个元素；原地修改并返回同一个表。
--- Provide at least 3 elements; the same table is modified and returned.
---@param label string
---@param v integer[]
---@param flags imgui.ImGuiInputTextFlags? @默认 0 / Default 0.
---@return boolean changed
---@return integer[] v
function M.InputInt3(label, v, flags)
end

--- 数组至少包含 4 个元素；原地修改并返回同一个表。
--- Provide at least 4 elements; the same table is modified and returned.
---@param label string
---@param v integer[]
---@param v_speed number? @默认 1 / Default 1.
---@param v_min integer? @默认 0 / Default 0.
---@param v_max integer? @默认 0 / Default 0.
---@param format string? @默认 %d / Default %d.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return integer[] v
function M.DragInt4(label, v, v_speed, v_min, v_max, format, flags)
end

--- 数组至少包含 4 个元素；原地修改并返回同一个表。
--- Provide at least 4 elements; the same table is modified and returned.
---@param label string
---@param v integer[]
---@param v_min integer
---@param v_max integer
---@param format string? @默认 %d / Default %d.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return integer[] v
function M.SliderInt4(label, v, v_min, v_max, format, flags)
end

--- 数组至少包含 4 个元素；原地修改并返回同一个表。
--- Provide at least 4 elements; the same table is modified and returned.
---@param label string
---@param v integer[]
---@param flags imgui.ImGuiInputTextFlags? @默认 0 / Default 0.
---@return boolean changed
---@return integer[] v
function M.InputInt4(label, v, flags)
end

---@param label string
---@param v_current_min integer
---@param v_current_max integer
---@param v_speed number? @默认 1 / Default 1.
---@param v_min integer? @默认 0 / Default 0.
---@param v_max integer? @默认 0 / Default 0.
---@param format string? @默认 %d / Default %d.
---@param format_max string?
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return integer v_current_min
---@return integer v_current_max
function M.DragIntRange2(label, v_current_min, v_current_max, v_speed, v_min, v_max, format, format_max, flags)
end

---@param label string
---@param size imgui.ImVec2
---@param v integer
---@param v_min integer
---@param v_max integer
---@param format string? @默认 %d / Default %d.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return integer v
function M.VSliderInt(label, size, v, v_min, v_max, format, flags)
end

--- 输入和返回值为弧度，显示范围为角度。
--- Values use radians; display limits use degrees.
---@param label string
---@param v_rad number
---@param v_degrees_min number? @默认 -360 / Default -360.
---@param v_degrees_max number? @默认 360 / Default 360.
---@param format string? @默认 %.0f deg / Default %.0f deg.
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number v_rad
function M.SliderAngle(label, v_rad, v_degrees_min, v_degrees_max, format, flags)
end

---@param label string
---@param v number
---@param step number? @默认 0 / Default 0.
---@param step_fast number? @默认 0 / Default 0.
---@param format string? @默认 %.3f / Default %.3f.
---@param flags imgui.ImGuiInputTextFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number v
function M.InputFloat(label, v, step, step_fast, format, flags)
end

---@param label string
---@param v integer
---@param step integer? @默认 1 / Default 1.
---@param step_fast integer? @默认 100 / Default 100.
---@param flags imgui.ImGuiInputTextFlags? @默认 0 / Default 0.
---@return boolean changed
---@return integer v
function M.InputInt(label, v, step, step_fast, flags)
end

---@param label string
---@param v number
---@param step number? @默认 0 / Default 0.
---@param step_fast number? @默认 0 / Default 0.
---@param format string? @默认 %.6f / Default %.6f.
---@param flags imgui.ImGuiInputTextFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number v
function M.InputDouble(label, v, step, step_fast, format, flags)
end

--- Bool/String 类型不受支持；S64/U64 受 Lua 数值精度限制。
--- Bool/String are unsupported; S64/U64 are limited by Lua numeric precision.
---@param label string
---@param data_type imgui.ImGuiDataType
---@param p_data number
---@param v_speed number? @默认 1 / Default 1.
---@param p_min number?
---@param p_max number?
---@param format string?
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number p_data
function M.DragScalar(label, data_type, p_data, v_speed, p_min, p_max, format, flags)
end

--- 原地修改前 components 个元素并返回同一个表。
--- Modify the first components elements in place and return the same table.
---@param label string
---@param data_type imgui.ImGuiDataType
---@param p_data number[]
---@param components integer
---@param v_speed number? @默认 1 / Default 1.
---@param p_min number?
---@param p_max number?
---@param format string?
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[] p_data
function M.DragScalarN(label, data_type, p_data, components, v_speed, p_min, p_max, format, flags)
end

--- 当前绑定将第 6 个参数同时读取为 format 和 flags，第 7 个参数不生效。
--- 通常请使用 SliderFloat、SliderInt 或 SliderScalarN。
--- The binding reads argument 6 as both format and flags and ignores argument 7.
--- Prefer SliderFloat, SliderInt or SliderScalarN.
---@param label string
---@param data_type imgui.ImGuiDataType
---@param p_data number
---@param p_min number
---@param p_max number
---@param format_or_flags string|integer?
---@return boolean changed
---@return number p_data
function M.SliderScalar(label, data_type, p_data, p_min, p_max, format_or_flags)
end

---@param label string
---@param data_type imgui.ImGuiDataType
---@param p_data number[]
---@param components integer
---@param p_min number
---@param p_max number
---@param format string?
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[] p_data
function M.SliderScalarN(label, data_type, p_data, components, p_min, p_max, format, flags)
end

---@param label string
---@param size imgui.ImVec2
---@param data_type imgui.ImGuiDataType
---@param p_data number
---@param p_min number
---@param p_max number
---@param format string?
---@param flags imgui.ImGuiSliderFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number p_data
function M.VSliderScalar(label, size, data_type, p_data, p_min, p_max, format, flags)
end

---@param label string
---@param data_type imgui.ImGuiDataType
---@param p_data number
---@param p_step number?
---@param p_step_fast number?
---@param format string?
---@param flags imgui.ImGuiInputTextFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number p_data
function M.InputScalar(label, data_type, p_data, p_step, p_step_fast, format, flags)
end

---@param label string
---@param data_type imgui.ImGuiDataType
---@param p_data number[]
---@param components integer
---@param p_step number?
---@param p_step_fast number?
---@param format string?
---@param flags imgui.ImGuiInputTextFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[] p_data
function M.InputScalarN(label, data_type, p_data, components, p_step, p_step_fast, format, flags)
end

--------------------------------------------------------------------------------
--- 文本输入与颜色 / Text input and colors

--- 原地修改缓冲区，只返回是否修改。buf_size 默认为 buf:size()，包含终止零字节，不能超过已分配空间。
--- 不支持输入回调及 Callback 标志。
--- Modify the buffer in place and return only changed. buf_size defaults to buf:size(),
--- includes the terminator and must fit the allocation. Input callbacks and Callback flags are unsupported.
---@param label string
---@param buf imgui.ImGuiTextBuffer
---@param buf_size integer?
---@param flags imgui.ImGuiInputTextFlags? @默认 0 / Default 0.
---@return boolean changed
function M.InputText(label, buf, buf_size, flags)
end

--- 原地修改缓冲区，只返回是否修改。buf_size 默认为 buf:size()，包含终止零字节，不能超过已分配空间。
--- 不支持输入回调及 Callback 标志。
--- Modify the buffer in place and return only changed. buf_size defaults to buf:size(),
--- includes the terminator and must fit the allocation. Input callbacks and Callback flags are unsupported.
---@param label string
---@param buf imgui.ImGuiTextBuffer
---@param buf_size integer?
---@param size imgui.ImVec2?
---@param flags imgui.ImGuiInputTextFlags? @默认 0 / Default 0.
---@return boolean changed
function M.InputTextMultiline(label, buf, buf_size, size, flags)
end

--- 原地修改缓冲区，只返回是否修改。buf_size 默认为 buf:size()，包含终止零字节，不能超过已分配空间。
--- 不支持输入回调及 Callback 标志。
--- Modify the buffer in place and return only changed. buf_size defaults to buf:size(),
--- includes the terminator and must fit the allocation. Input callbacks and Callback flags are unsupported.
---@param label string
---@param hint string
---@param buf imgui.ImGuiTextBuffer
---@param buf_size integer?
---@param flags imgui.ImGuiInputTextFlags? @默认 0 / Default 0.
---@return boolean changed
function M.InputTextWithHint(label, hint, buf, buf_size, flags)
end

--- 原地修改并返回传入的颜色表或向量。
--- Modify and return the input color table or vector.
---@param label string
---@param col number[]|imgui.ImVec4
---@param flags imgui.ImGuiColorEditFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[]|imgui.ImVec4 col
function M.ColorEdit3(label, col, flags)
end

--- 原地修改并返回传入的颜色表或向量。
--- Modify and return the input color table or vector.
---@param label string
---@param col number[]|imgui.ImVec4
---@param flags imgui.ImGuiColorEditFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[]|imgui.ImVec4 col
function M.ColorEdit4(label, col, flags)
end

--- 原地修改并返回传入的颜色表或向量。
--- Modify and return the input color table or vector.
---@param label string
---@param col number[]|imgui.ImVec4
---@param flags imgui.ImGuiColorEditFlags? @默认 0 / Default 0.
---@return boolean changed
---@return number[]|imgui.ImVec4 col
function M.ColorPicker3(label, col, flags)
end

--- 原地修改并返回传入的颜色表或向量。
--- Modify and return the input color table or vector.
---@param label string
---@param col number[]|imgui.ImVec4
---@param flags imgui.ImGuiColorEditFlags? @默认 0 / Default 0.
---@param ref_col number[]|imgui.ImVec4?
---@return boolean changed
---@return number[]|imgui.ImVec4 col
function M.ColorPicker4(label, col, flags, ref_col)
end

---@param desc_id string
---@param col imgui.ImVec4
---@param flags imgui.ImGuiColorEditFlags? @默认 0 / Default 0.
---@param size imgui.ImVec2?
---@return boolean pressed
function M.ColorButton(desc_id, col, flags, size)
end

---@param flags imgui.ImGuiColorEditFlags
function M.SetColorEditOptions(flags)
end

--------------------------------------------------------------------------------
--- 树、列表与图表 / Trees, lists and plots

--- 返回 true 时调用 TreePop；格式化重载遵循 Lua string.format。
--- Call TreePop when true; formatted overloads use Lua string.format.
---@overload fun(id: string|userdata, fmt: string, ...: any): boolean
---@param label string
---@return boolean open
function M.TreeNode(label)
end

---@overload fun(id: string|userdata, text: string): boolean
---@param label string
---@return boolean open
function M._TreeNode(label)
end

--- 展开且未设置 NoTreePushOnOpen 时调用 TreePop。
--- Call TreePop when open unless NoTreePushOnOpen is set.
---@overload fun(id: string|userdata, flags: imgui.ImGuiTreeNodeFlags, fmt: string, ...: any): boolean
---@param label string
---@param flags imgui.ImGuiTreeNodeFlags? @默认 0 / Default 0.
---@return boolean open
function M.TreeNodeEx(label, flags)
end

---@overload fun(id: string|userdata, flags: imgui.ImGuiTreeNodeFlags, text: string): boolean
---@param label string
---@param flags imgui.ImGuiTreeNodeFlags? @默认 0 / Default 0.
---@return boolean open
function M._TreeNodeEx(label, flags)
end

---@param id string|userdata
function M.TreePush(id)
end

function M.TreePop()
end

---@return number
function M.GetTreeNodeToLabelSpacing()
end

--- 不调用 TreePop。visible 重载返回更新后的可见状态。
--- Do not call TreePop. The visible overload also returns the updated visibility.
---@overload fun(label: string, visible: boolean, flags?: imgui.ImGuiTreeNodeFlags): boolean, boolean
---@param label string
---@param flags imgui.ImGuiTreeNodeFlags? @默认 0 / Default 0.
---@return boolean open
function M.CollapsingHeader(label, flags)
end

---@param is_open boolean
---@param cond imgui.ImGuiCond? @默认 0 / Default 0.
function M.SetNextItemOpen(is_open, cond)
end

---@param storage_id integer
function M.SetNextItemStorageID(storage_id)
end

---@param label string
---@param selected boolean? @默认 false / Default false.
---@param flags imgui.ImGuiSelectableFlags? @默认 0 / Default 0.
---@param size imgui.ImVec2?
---@return boolean pressed
---@return boolean selected
function M.Selectable(label, selected, flags, size)
end

--- 返回 true 时调用 EndListBox。
--- Call EndListBox only when true.
---@param label string
---@param size imgui.ImVec2?
---@return boolean open
function M.BeginListBox(label, size)
end

function M.EndListBox()
end

--- 选择索引和 getter 的 idx 从 0 开始，Lua 数组从 1 开始。
--- Selection and getter indices are zero-based; Lua arrays are one-based.
---@overload fun(label: string, current_item: integer, getter: fun(user_data: any, idx: integer): string?, user_data: any, items_count: integer, height_in_items?: integer): boolean, integer
---@param label string
---@param current_item integer
---@param items string[]
---@param items_count integer?
---@param height_in_items integer? @默认 -1 / Default -1.
---@return boolean changed
---@return integer current_item
function M.ListBox(label, current_item, items, items_count, height_in_items)
end

--- 默认绘制整个数组并自动计算范围。stride 单位为字节且必须是 4 的倍数；getter 的 idx 从 0 开始。
--- Defaults to the whole array and automatic scale limits. stride is in bytes and must be a multiple of 4; getter indices are zero-based.
---@overload fun(label: string, getter: fun(data: any, idx: integer): number, data: any, values_count: integer, values_offset?: integer, overlay_text?: string, scale_min?: number, scale_max?: number, graph_size?: imgui.ImVec2)
---@param label string
---@param values number[]
---@param values_count integer?
---@param values_offset integer? @默认 0 / Default 0.
---@param overlay_text string?
---@param scale_min number?
---@param scale_max number?
---@param graph_size imgui.ImVec2?
---@param stride integer? @默认 4 / Default 4.
function M.PlotLines(label, values, values_count, values_offset, overlay_text, scale_min, scale_max, graph_size, stride)
end

--- 默认绘制整个数组并自动计算范围。stride 单位为字节且必须是 4 的倍数；getter 的 idx 从 0 开始。
--- Defaults to the whole array and automatic scale limits. stride is in bytes and must be a multiple of 4; getter indices are zero-based.
---@overload fun(label: string, getter: fun(data: any, idx: integer): number, data: any, values_count: integer, values_offset?: integer, overlay_text?: string, scale_min?: number, scale_max?: number, graph_size?: imgui.ImVec2)
---@param label string
---@param values number[]
---@param values_count integer?
---@param values_offset integer? @默认 0 / Default 0.
---@param overlay_text string?
---@param scale_min number?
---@param scale_max number?
---@param graph_size imgui.ImVec2?
---@param stride integer? @默认 4 / Default 4.
function M.PlotHistogram(label, values, values_count, values_offset, overlay_text, scale_min, scale_max, graph_size, stride)
end

--- 数值分支按浮点数显示。
--- The numeric overload displays a floating-point value.
---@param prefix string
---@param value boolean|number
---@param float_format string?
function M.Value(prefix, value, float_format)
end

---@param prefix string
---@param value boolean
function M.ValueB(prefix, value)
end

---@param prefix string
---@param value integer
function M.ValueI(prefix, value)
end

---@param prefix string
---@param value number
---@param float_format string?
function M.ValueF(prefix, value, float_format)
end

--------------------------------------------------------------------------------
--- 菜单、提示与弹窗 / Menus, tooltips and popups

--- 返回 true 时调用对应的 End 函数。
--- Call the matching End function only when true.
---@return boolean open
function M.BeginMenuBar()
end

--- 返回 true 时调用对应的 End 函数。
--- Call the matching End function only when true.
---@return boolean open
function M.BeginMainMenuBar()
end

--- 返回 true 时调用对应的 End 函数。
--- Call the matching End function only when true.
---@return boolean open
function M.BeginTooltip()
end

--- 返回 true 时调用对应的 End 函数。
--- Call the matching End function only when true.
---@return boolean open
function M.BeginItemTooltip()
end

function M.EndMenuBar()
end

function M.EndMainMenuBar()
end

function M.EndMenu()
end

function M.EndTooltip()
end

function M.EndPopup()
end

--- 返回 true 时调用 EndMenu。
--- Call EndMenu only when true.
---@param label string
---@param enabled boolean? @默认 true / Default true.
---@return boolean open
function M.BeginMenu(label, enabled)
end

---@param label string
---@param shortcut string?
---@param selected boolean? @默认 false / Default false.
---@param enabled boolean? @默认 true / Default true.
---@return boolean pressed
---@return boolean selected
function M.MenuItem(label, shortcut, selected, enabled)
end

---@param fmt string
---@vararg any
function M.SetTooltip(fmt, ...)
end

---@param text string
function M._SetTooltip(text)
end

---@param fmt string
---@vararg any
function M.SetItemTooltip(fmt, ...)
end

---@param text string
function M._SetItemTooltip(text)
end

--- 返回 true 时调用 EndPopup。
--- Call EndPopup only when true.
---@param str_id string
---@param flags imgui.ImGuiWindowFlags? @默认 0 / Default 0.
---@return boolean open
function M.BeginPopup(str_id, flags)
end

--- open 为 nil 时不显示关闭按钮，第二返回值为 false。仅在 visible 为 true 时调用 EndPopup。
--- A nil open hides the close button and yields false as the second result. Call EndPopup only when visible.
---@param name string
---@param open boolean?
---@param flags imgui.ImGuiWindowFlags? @默认 0 / Default 0.
---@return boolean visible
---@return boolean open
function M.BeginPopupModal(name, open, flags)
end

---@param id string|integer
---@param popup_flags imgui.ImGuiPopupFlags? @默认 0 / Default 0.
function M.OpenPopup(id, popup_flags)
end

---@param str_id string?
---@param popup_flags imgui.ImGuiPopupFlags? @默认 1 / Default 1.
function M.OpenPopupOnItemClick(str_id, popup_flags)
end

function M.CloseCurrentPopup()
end

--- 返回 true 时调用 EndPopup。
--- Call EndPopup only when true.
---@param str_id string?
---@param popup_flags imgui.ImGuiPopupFlags? @默认 1 / Default 1.
---@return boolean open
function M.BeginPopupContextItem(str_id, popup_flags)
end

--- 返回 true 时调用 EndPopup。
--- Call EndPopup only when true.
---@param str_id string?
---@param popup_flags imgui.ImGuiPopupFlags? @默认 1 / Default 1.
---@return boolean open
function M.BeginPopupContextWindow(str_id, popup_flags)
end

--- 返回 true 时调用 EndPopup。
--- Call EndPopup only when true.
---@param str_id string?
---@param popup_flags imgui.ImGuiPopupFlags? @默认 1 / Default 1.
---@return boolean open
function M.BeginPopupContextVoid(str_id, popup_flags)
end

---@param str_id string
---@param flags imgui.ImGuiPopupFlags? @默认 0 / Default 0.
---@return boolean open
function M.IsPopupOpen(str_id, flags)
end

--------------------------------------------------------------------------------
--- 表格、分栏与标签页 / Tables, columns and tabs

--- 返回 true 时调用 EndTable。行列索引从 0 开始。
--- Call EndTable only when true. Row and column indices are zero-based.
---@param str_id string
---@param columns integer
---@param flags imgui.ImGuiTableFlags? @默认 0 / Default 0.
---@param outer_size imgui.ImVec2?
---@param inner_width number? @默认 0 / Default 0.
---@return boolean open
function M.BeginTable(str_id, columns, flags, outer_size, inner_width)
end

function M.EndTable()
end

---@param row_flags imgui.ImGuiTableRowFlags? @默认 0 / Default 0.
---@param min_row_height number? @默认 0 / Default 0.
function M.TableNextRow(row_flags, min_row_height)
end

---@return boolean visible
function M.TableNextColumn()
end

---@param column_n integer
---@return boolean visible
function M.TableSetColumnIndex(column_n)
end

---@param label string
---@param flags imgui.ImGuiTableColumnFlags? @默认 0 / Default 0.
---@param init_width_or_weight number? @默认 0 / Default 0.
---@param user_id integer? @默认 0 / Default 0.
function M.TableSetupColumn(label, flags, init_width_or_weight, user_id)
end

---@param cols integer
---@param rows integer
function M.TableSetupScrollFreeze(cols, rows)
end

---@param label string
function M.TableHeader(label)
end

function M.TableHeadersRow()
end

function M.TableAngledHeadersRow()
end

---@return integer
function M.TableGetColumnCount()
end

---@return integer
function M.TableGetColumnIndex()
end

---@return integer
function M.TableGetRowIndex()
end

---@return integer
function M.TableGetHoveredColumn()
end

---@param column_n integer? @默认 -1 / Default -1.
---@return string
function M.TableGetColumnName(column_n)
end

---@param column_n integer? @默认 -1 / Default -1.
---@return imgui.ImGuiTableColumnFlags
function M.TableGetColumnFlags(column_n)
end

---@param column_n integer
---@param enabled boolean
function M.TableSetColumnEnabled(column_n, enabled)
end

---@param target imgui.ImGuiTableBgTarget
---@param color integer
---@param column_n integer? @默认 -1 / Default -1.
function M.TableSetBgColor(target, color, column_n)
end

---@param count integer? @默认 1 / Default 1.
---@param id string?
---@param borders boolean? @默认 true / Default true.
function M.Columns(count, id, borders)
end

function M.NextColumn()
end

---@return integer
function M.GetColumnIndex()
end

---@return integer
function M.GetColumnsCount()
end

---@param column_index integer? @默认 -1 / Default -1.
---@return number
function M.GetColumnWidth(column_index)
end

---@param column_index integer? @默认 -1 / Default -1.
---@return number
function M.GetColumnOffset(column_index)
end

---@param column_index integer
---@param width number
function M.SetColumnWidth(column_index, width)
end

---@param column_index integer
---@param offset_x number
function M.SetColumnOffset(column_index, offset_x)
end

--- 返回 true 时调用 EndTabBar。
--- Call EndTabBar only when true.
---@param str_id string
---@param flags imgui.ImGuiTabBarFlags? @默认 0 / Default 0.
---@return boolean open
function M.BeginTabBar(str_id, flags)
end

function M.EndTabBar()
end

--- open 为 nil 时不显示关闭按钮，第二返回值为 false。仅在 visible 为 true 时调用 EndTabItem。
--- A nil open hides the close button and yields false as the second result. Call EndTabItem only when visible.
---@param label string
---@param open boolean?
---@param flags imgui.ImGuiTabItemFlags? @默认 0 / Default 0.
---@return boolean visible
---@return boolean open
function M.BeginTabItem(label, open, flags)
end

function M.EndTabItem()
end

---@param label string
---@param flags imgui.ImGuiTabItemFlags? @默认 0 / Default 0.
---@return boolean pressed
function M.TabItemButton(label, flags)
end

---@param tab_or_docked_window_label string
function M.SetTabItemClosed(tab_or_docked_window_label)
end

--------------------------------------------------------------------------------
--- 日志、禁用与焦点 / Logging, disabling and focus

---@param auto_open_depth integer? @默认 -1 / Default -1.
function M.LogToTTY(auto_open_depth)
end

---@param auto_open_depth integer? @默认 -1 / Default -1.
function M.LogToClipboard(auto_open_depth)
end

---@param auto_open_depth integer? @默认 -1 / Default -1.
---@param filename string?
function M.LogToFile(auto_open_depth, filename)
end

function M.LogFinish()
end

function M.LogButtons()
end

---@param fmt string
---@vararg any
function M.LogText(fmt, ...)
end

---@param text string
function M._LogText(text)
end

---@param disabled boolean? @默认 true / Default true.
function M.BeginDisabled(disabled)
end

function M.EndDisabled()
end

---@param clip_rect_min imgui.ImVec2
---@param clip_rect_max imgui.ImVec2
---@param intersect_with_current_clip_rect boolean
function M.PushClipRect(clip_rect_min, clip_rect_max, intersect_with_current_clip_rect)
end

function M.PopClipRect()
end

function M.SetItemDefaultFocus()
end

---@param offset integer? @默认 0 / Default 0.
function M.SetKeyboardFocusHere(offset)
end

---@param visible boolean
function M.SetNavCursorVisible(visible)
end

function M.SetNextItemAllowOverlap()
end

--------------------------------------------------------------------------------
--- 控件状态与工具函数 / Item queries and utilities

---@param flags imgui.ImGuiHoveredFlags? @默认 0 / Default 0.
---@return boolean
function M.IsItemHovered(flags)
end

---@param mouse_button imgui.ImGuiMouseButton? @默认 0 / Default 0.
---@return boolean
function M.IsItemClicked(mouse_button)
end

---@return boolean
function M.IsItemActive()
end

---@return boolean
function M.IsItemFocused()
end

---@return boolean
function M.IsItemVisible()
end

---@return boolean
function M.IsItemEdited()
end

---@return boolean
function M.IsItemActivated()
end

---@return boolean
function M.IsItemDeactivated()
end

---@return boolean
function M.IsItemDeactivatedAfterEdit()
end

---@return boolean
function M.IsItemToggledOpen()
end

---@return boolean
function M.IsAnyItemHovered()
end

---@return boolean
function M.IsAnyItemActive()
end

---@return boolean
function M.IsAnyItemFocused()
end

---@return integer
function M.GetItemID()
end

---@return imgui.ImVec2
function M.GetItemRectMin()
end

---@return imgui.ImVec2
function M.GetItemRectMax()
end

---@return imgui.ImVec2
function M.GetItemRectSize()
end

---@overload fun(rect_min: imgui.ImVec2, rect_max: imgui.ImVec2): boolean
---@param size imgui.ImVec2
---@return boolean
function M.IsRectVisible(size)
end

---@return number seconds
function M.GetTime()
end

---@return integer frames
function M.GetFrameCount()
end

---@param idx imgui.ImGuiCol
---@return string name
function M.GetStyleColorName(idx)
end

---@param text string
---@param hide_text_after_double_hash boolean? @默认 false / Default false.
---@param wrap_width number? @默认 -1 / Default -1.
---@return imgui.ImVec2 size
function M.CalcTextSize(text, hide_text_after_double_hash, wrap_width)
end

---@param color integer
---@return imgui.ImVec4
function M.ColorConvertU32ToFloat4(color)
end

---@param color imgui.ImVec4
---@return integer
function M.ColorConvertFloat4ToU32(color)
end

---@param r number
---@param g number
---@param b number
---@return number h
---@return number s
---@return number v
function M.ColorConvertRGBtoHSV(r, g, b)
end

---@param h number
---@param s number
---@param v number
---@return number r
---@return number g
---@return number b
function M.ColorConvertHSVtoRGB(h, s, v)
end

--------------------------------------------------------------------------------
--- 键盘、鼠标与快捷键 / Keyboard, mouse and shortcuts

---@param key imgui.ImGuiKey
---@return boolean
function M.IsKeyDown(key)
end

---@param key imgui.ImGuiKey
---@return boolean
function M.IsKeyReleased(key)
end

---@param key imgui.ImGuiKey
---@param repeat_ boolean? @默认 true / Default true.
---@return boolean
function M.IsKeyPressed(key, repeat_)
end

---@param key_chord integer
---@return boolean
function M.IsKeyChordPressed(key_chord)
end

---@param key imgui.ImGuiKey
---@param repeat_delay number
---@param rate number
---@return integer
function M.GetKeyPressedAmount(key, repeat_delay, rate)
end

---@param key imgui.ImGuiKey
---@return string
function M.GetKeyName(key)
end

---@param want_capture_keyboard boolean
function M.SetNextFrameWantCaptureKeyboard(want_capture_keyboard)
end

--- key_chord 可由 bit.bor(imgui.ImGuiMod.Ctrl, imgui.ImGuiKey.S) 等方式构造。
--- Build key_chord with bit.bor, e.g. Ctrl and S.
---@param key_chord integer
---@param flags imgui.ImGuiInputFlags? @默认 0 / Default 0.
---@return boolean pressed
function M.Shortcut(key_chord, flags)
end

---@param key_chord integer
---@param flags imgui.ImGuiInputFlags? @默认 0 / Default 0.
function M.SetNextItemShortcut(key_chord, flags)
end

---@param key imgui.ImGuiKey
function M.SetItemKeyOwner(key)
end

---@param button imgui.ImGuiMouseButton
---@return boolean
function M.IsMouseDown(button)
end

---@param button imgui.ImGuiMouseButton
---@return boolean
function M.IsMouseReleased(button)
end

---@param button imgui.ImGuiMouseButton
---@return boolean
function M.IsMouseDoubleClicked(button)
end

---@param button imgui.ImGuiMouseButton
---@param repeat_ boolean? @默认 false / Default false.
---@return boolean
function M.IsMouseClicked(button, repeat_)
end

---@param button imgui.ImGuiMouseButton
---@param delay number
---@return boolean
function M.IsMouseReleasedWithDelay(button, delay)
end

---@param button imgui.ImGuiMouseButton
---@return integer
function M.GetMouseClickedCount(button)
end

---@param r_min imgui.ImVec2
---@param r_max imgui.ImVec2
---@param clip boolean? @默认 true / Default true.
---@return boolean
function M.IsMouseHoveringRect(r_min, r_max, clip)
end

---@param mouse_pos imgui.ImVec2?
---@return boolean
function M.IsMousePosValid(mouse_pos)
end

---@return boolean
function M.IsAnyMouseDown()
end

---@return imgui.ImVec2
function M.GetMousePos()
end

---@return imgui.ImVec2
function M.GetMousePosOnOpeningCurrentPopup()
end

---@param button imgui.ImGuiMouseButton
---@param lock_threshold number? @默认 -1 / Default -1.
---@return boolean
function M.IsMouseDragging(button, lock_threshold)
end

---@param button imgui.ImGuiMouseButton? @默认 0 / Default 0.
---@param lock_threshold number? @默认 -1 / Default -1.
---@return imgui.ImVec2
function M.GetMouseDragDelta(button, lock_threshold)
end

---@param button imgui.ImGuiMouseButton? @默认 0 / Default 0.
function M.ResetMouseDragDelta(button)
end

---@return imgui.ImGuiMouseCursor
function M.GetMouseCursor()
end

---@param cursor_type imgui.ImGuiMouseCursor
function M.SetMouseCursor(cursor_type)
end

---@param want_capture_mouse boolean
function M.SetNextFrameWantCaptureMouse(want_capture_mouse)
end

--------------------------------------------------------------------------------
--- 剪贴板、配置与调试 / Clipboard, settings and debugging

---@return string
function M.GetClipboardText()
end

---@param text string
function M.SetClipboardText(text)
end

---@param ini_filename string
function M.LoadIniSettingsFromDisk(ini_filename)
end

---@param ini_filename string
function M.SaveIniSettingsToDisk(ini_filename)
end

---@param ini_data string
function M.LoadIniSettingsFromMemory(ini_data)
end

---@return string ini_data
function M.SaveIniSettingsToMemory()
end

---@param text string
function M.DebugTextEncoding(text)
end

---@param idx imgui.ImGuiCol
function M.DebugFlashStyleColor(idx)
end

function M.DebugStartItemPicker()
end

---@param fmt string
---@vararg any
function M.DebugLog(fmt, ...)
end

---@param text string
function M._DebugLog(text)
end

--------------------------------------------------------------------------------
--- 未实现接口 / Unsupported APIs
--- 下列名称已注册，但调用时均抛出 `not supported`。
--- These names are registered but always raise `not supported`.

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.AcceptDragDropPayload(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.BeginDragDropSource(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.BeginDragDropTarget(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.BeginMultiSelect(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.BulletTextV(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.CreateContext(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.DebugCheckVersionAndDataLayout(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.DebugLogV(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.DestroyContext(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.EndDragDropSource(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.EndDragDropTarget(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.EndMultiSelect(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.GetAllocatorFunctions(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.GetBackgroundDrawList(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.GetCurrentContext(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.GetDragDropPayload(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.GetDrawData(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.GetDrawListSharedData(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.GetFont(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.GetFontBaked(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.GetForegroundDrawList(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.GetIO(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.GetMainViewport(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.GetPlatformIO(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.GetStateStorage(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.GetWindowDrawList(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.Image(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.ImageButton(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.ImageWithBg(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.IsItemToggledSelection(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.LabelTextV(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.LogTextV(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.MemAlloc(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.MemFree(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.PopFont(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.PushFont(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.SetAllocatorFunctions(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.SetCurrentContext(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.SetDragDropPayload(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.SetItemTooltipV(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.SetNextItemSelectionUserData(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.SetStateStorage(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.SetTooltipV(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.TableGetSortSpecs(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.TextColoredV(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.TextDisabledV(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.TextV(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.TextWrappedV(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.TreeNodeExV(...)
end

--- 当前绑定不支持。
--- Unsupported in this binding.
---@vararg any
---@return never
function M.TreeNodeV(...)
end

return M
