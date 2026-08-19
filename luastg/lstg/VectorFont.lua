---@diagnostic disable: missing-return, unused-local

--------------------------------------------------------------------------------
--- 类型
--- Types

---@alias lstg.VectorFontHorizontalAlignment '"left"' | '"center"' | '"right"'
---@alias lstg.VectorFontVerticalAlignment '"top"' | '"middle"' | '"bottom"' | '"baseline"'
---@alias lstg.VectorFontWrapMode '"none"' | '"word"' | '"character"'

--- 单个字体源。`path` 是文件系统或虚拟文件系统路径，不是字体族名称。
---
--- A single font source. `path` is a file system or virtual file system path,
--- not a font family name.
---@class lstg.VectorFontSource
---@field path string
---@field faceIndex integer? @TTC 等多字面字体文件中的字面索引，默认为 0
---@field pixelWidth number? @覆盖字体描述符中的像素宽度
---@field pixelHeight number? @覆盖字体描述符中的像素高度

--- 矢量字体加载描述符。`sources` 至少包含一个字体源。
--- 字体源按顺序为每个 Unicode 码点提供回退，并通过虚拟文件系统以原子方式加载。
---
--- Vector font loading descriptor. `sources` must contain at least one font source.
--- Sources provide fallback for each code point in order and load atomically through the
--- virtual file system.
---@class lstg.VectorFontDescriptor
---@field pixelWidth number? @像素宽度，默认为 0，由 FreeType 根据高度推导
---@field pixelHeight number @像素高度，必须大于 0
---@field sources lstg.VectorFontSource[] @按顺序用于字形回退

---@class lstg.VectorFontLayoutOptions
---@field scaleX number? @水平缩放，默认为 1，必须大于 0
---@field scaleY number? @垂直缩放，默认为 1，必须大于 0
---@field lineSpacing number? @行距倍率，默认为 1，必须大于 0
---@field wrap lstg.VectorFontWrapMode? @换行方式，默认为 "none"
---@field maxWidth number? @`measure` 和点绘制使用的非负换行宽度

---@class lstg.VectorFontDrawOptions: lstg.VectorFontLayoutOptions
---@field rotation number? @围绕锚点旋转的弧度，默认为 0
---@field z number? @渲染深度，默认为 0.5
---@field color lstg.Color? @填充颜色，默认为不透明白色
---@field blend lstg.BlendMode? @混合模式，默认为 ""
---@field horizontalAlign lstg.VectorFontHorizontalAlignment? @水平对齐，默认为 "left"
---@field verticalAlign lstg.VectorFontVerticalAlignment? @垂直对齐，默认为 "top"
---@field shadowOffsetX number? @阴影水平偏移；设置任一阴影偏移会启用阴影
---@field shadowOffsetY number? @阴影垂直偏移；设置任一阴影偏移会启用阴影
---@field shadowColor lstg.Color? @阴影颜色，默认为不透明黑色；设置该字段会启用阴影
---@field outlineWidth number? @八方向描边宽度，默认为 0，必须为非负数
---@field outlineColor lstg.Color? @描边颜色，默认为不透明黑色

---@class lstg.VectorFontMetrics
---@field lineHeight number
---@field ascender number
---@field descender number

---@class lstg.VectorFontMeasureResult
---@field inkLeft number @相对于首行基线的字形墨迹左边界
---@field inkRight number @相对于首行基线的字形墨迹右边界
---@field inkBottom number @相对于首行基线的字形墨迹下边界
---@field inkTop number @相对于首行基线的字形墨迹上边界
---@field layoutWidth number @文本布局宽度
---@field layoutHeight number @文本布局高度
---@field advanceX number @最终水平笔进量
---@field advanceY number @最终垂直笔进量
---@field lineCount integer @布局行数；空文本为一行

--------------------------------------------------------------------------------
--- 类
--- Class

--- FreeType 矢量字体资源，支持 TTF、OTF、TTC、顺序字形回退和直接 UTF-8 码点处理。
---
--- 该对象负责字形缓存、测量、即时布局和绘制。绘制选项按调用传入，不会保存在字体对象中。
--- `lstg.SetImageScale` 不影响此 API。缩放为 1 时使用加载时请求的像素大小，不含隐式 0.5 倍缩放。
---
--- A FreeType vector font resource with TTF, OTF, TTC, ordered glyph fallback,
--- and direct UTF-8 code point handling.
---
--- The object owns glyph caching, measurement, immediate layout, and drawing.
--- Drawing options are supplied per call and are not stored on the font object.
--- `lstg.SetImageScale` does not affect this API. Scale 1 uses the requested pixel size
--- without an implicit 0.5 multiplier.
---
--- 此 API 不处理双向文本、连字、复杂字形塑形、语言相关断行、字偶距或带样式文本片段。
--- 需要这些功能时请使用 `lstg.TextLayout`。
---
--- This API does not provide bidirectional text, ligatures, complex shaping,
--- language-aware line breaking, kerning, or styled text runs. Use `lstg.TextLayout`
--- when those features are required.
---@class lstg.VectorFont
local M = {}

--- 返回资源名称
---
--- Return the resource name.
---@return string
function M:getResourceName()
end

--- 返回 TrueType 字体对应的数值资源类型
---
--- Return the numeric resource type for a TrueType font.
---@return integer
function M:getResourceType()
end

--- 预先光栅化并上传文本使用的字形，无效 UTF-8 返回 false
---
--- Rasterize and upload the glyphs used by `text`. Invalid UTF-8 returns false.
---@param text string @UTF-8 文本
---@return boolean success
function M:cache(text)
end

--- 返回字体行高、上升部和下降部
---
--- Return the font line height, ascender, and descender.
---@return lstg.VectorFontMetrics
function M:getMetrics()
end

--- 测量文本，不执行绘制
---
--- `wrap` 为 `"word"` 或 `"character"` 时，必须提供大于 0 的 `maxWidth`。
--- 显式换行符总会保留。超出宽度的单词按 Unicode 码点换行。
---
--- Measure text without drawing it.
---
--- A positive `maxWidth` is required when `wrap` is `"word"` or `"character"`.
--- Explicit newlines are preserved. Oversized words wrap by Unicode code point.
--- Invalid UTF-8 raises a Lua error.
---@param text string @UTF-8 文本
---@param options lstg.VectorFontLayoutOptions?
---@return lstg.VectorFontMeasureResult
function M:measure(text, options)
end

--- 以 `(x, y)` 为锚点绘制文本，返回最终笔位置
---
--- Draw text anchored at `(x, y)` and return the final pen position.
--- 绘制顺序为阴影、描边、填充。
--- The draw order is shadow, outline, then fill.
--- 必须在场景内调用。无效 UTF-8 或渲染失败会抛出 Lua 错误。
--- Call this inside a scene. Invalid UTF-8 or a rendering failure raises a Lua error.
---@param text string @UTF-8 文本
---@param x number
---@param y number
---@param options lstg.VectorFontDrawOptions?
---@return number final_x
---@return number final_y
function M:draw(text, x, y, options)
end

--- 在矩形中布局并绘制文本，返回最终笔位置
---
--- 矩形参数顺序为左、右、下、上。换行使用矩形宽度，但矩形不会裁剪绘制结果。
---
--- Layout and draw text in a rectangle, then return the final pen position.
--- Rectangle arguments are left, right, bottom, and top. Wrapping uses the rectangle width,
--- but the rectangle does not clip the result.
---@param text string @UTF-8 文本
---@param left number
---@param right number
---@param bottom number
---@param top number
---@param options lstg.VectorFontDrawOptions?
---@return number final_x
---@return number final_y
function M:drawInRect(text, left, right, bottom, top, options)
end

--------------------------------------------------------------------------------
--- SimSun 和 TTC 示例
--- SimSun and TTC example

--- `lstg.VectorFont` 不按 Windows 字体族名称查找字体。请传入确定的字体文件路径，
--- 并用 `faceIndex` 选择 TTC 文件中的字面。不同系统提供的 TTC 内容可能不同。
---
--- `lstg.VectorFont` does not resolve Windows font family names. Pass a deterministic
--- font file path and use `faceIndex` to select a face in a TTC file. TTC contents may
--- differ between systems.
---
--- ```lua
--- local simsun, err = pool:loadVectorFont("simsun", {
---     pixelWidth = 0,
---     pixelHeight = 32,
---     sources = {
---         { path = "C:/Windows/Fonts/simsun.ttc", faceIndex = 0 },
---         { path = "assets/fonts/NotoSansSC.otf", faceIndex = 0 },
---     },
--- })
--- simsun = assert(simsun, err)
--- ```

return M
