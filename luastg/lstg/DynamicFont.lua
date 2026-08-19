---@diagnostic disable: missing-return, unused-local

--------------------------------------------------------------------------------
--- 类型
--- Types

---@alias lstg.DynamicFontHorizontalAlignment '"left"' | '"center"' | '"right"'
---@alias lstg.DynamicFontVerticalAlignment '"top"' | '"middle"' | '"bottom"' | '"baseline"'
---@alias lstg.DynamicFontWrapMode '"none"' | '"word"' | '"character"'
---@alias lstg.DynamicFontRasterMode '"grayscale"' | '"monochrome"'
---@alias lstg.DynamicFontHinting '"native"' | '"auto"' | '"none"'
---@alias lstg.DynamicFontHintingTarget '"normal"' | '"light"' | '"monochrome"'
---@alias lstg.DynamicFontSamplerState '"point+wrap"' | '"point+clamp"' | '"linear+wrap"' | '"linear+clamp"'

--- 单个字体源。`path` 是文件系统或虚拟文件系统路径，不是字体族名称。
---
--- A single font source. `path` is a file system or virtual file system path,
--- not a font family name.
---@class lstg.DynamicFontSource
---@field path string
---@field faceIndex integer? @TTC 等多字面字体文件中的字面索引，默认为 0
---@field pixelWidth number? @覆盖字体描述符中的像素宽度
---@field pixelHeight number? @覆盖字体描述符中的像素高度

--- 动态字体加载描述符。`sources` 至少包含一个字体源。
--- 字体源按顺序为每个 Unicode 码点提供回退，并通过虚拟文件系统以原子方式加载。
---
--- 光栅化、微调和透明度阈值对所有回退源生效，字体加载后不能修改。
---
--- Dynamic font loading descriptor. `sources` must contain at least one font source.
--- Sources provide fallback for each code point in order and load atomically through the
--- virtual file system.
---
--- Rasterization, hinting, and the alpha threshold apply to every fallback source. You
--- cannot change them after the font loads.
---@class lstg.DynamicFontDescriptor
---@field pixelWidth number? @像素宽度，默认为 0，由 FreeType 根据高度推导
---@field pixelHeight number @像素高度，必须大于 0
---@field rasterMode lstg.DynamicFontRasterMode? @光栅化模式，默认为 "grayscale"
---@field hinting lstg.DynamicFontHinting? @FreeType 微调模式，默认为 "native"
---@field hintingTarget lstg.DynamicFontHintingTarget? @微调目标；灰度字体默认为 "normal"，单色字体默认为 "monochrome"；`hinting = "none"` 时忽略
---@field alphaThreshold integer? @0 到 255；低于阈值的覆盖率变为 0，等于或高于阈值的覆盖率保留；0 表示禁用
---@field sampler lstg.DynamicFontSamplerState? @图集采样状态，默认为 "linear+clamp"
---@field sources lstg.DynamicFontSource[] @按顺序用于字形回退

---@class lstg.DynamicFontLayoutOptions
---@field scaleX number? @水平缩放，默认为 1，必须大于 0
---@field scaleY number? @垂直缩放，默认为 1，必须大于 0
---@field lineSpacing number? @行距倍率，默认为 1，必须大于 0
---@field wrap lstg.DynamicFontWrapMode? @换行方式，默认为 "none"
---@field maxWidth number? @换行宽度，由 `measure` 和 `draw` 使用；`wrap` 不为 `"none"` 时必须大于 0；`drawInRect` 改用矩形宽度

--- 绘制选项。设置 `shadowOffsetX`、`shadowOffsetY` 或 `shadowColor` 中的任意一个即启用阴影。
---
--- Draw options. Setting any one of `shadowOffsetX`, `shadowOffsetY`, or `shadowColor`
--- enables the shadow.
---@class lstg.DynamicFontDrawOptions: lstg.DynamicFontLayoutOptions
---@field rotation number? @围绕锚点旋转的弧度，默认为 0
---@field z number? @渲染深度，默认为 0.5
---@field color lstg.Color? @填充颜色，默认为不透明白色
---@field blend lstg.BlendMode? @混合模式，默认为 ""
---@field horizontalAlign lstg.DynamicFontHorizontalAlignment? @水平对齐，默认为 "left"
---@field verticalAlign lstg.DynamicFontVerticalAlignment? @垂直对齐，默认为 "top"
---@field shadowOffsetX number? @阴影水平偏移
---@field shadowOffsetY number? @阴影垂直偏移
---@field shadowColor lstg.Color? @阴影颜色，默认为不透明黑色
---@field outlineWidth number? @八方向描边宽度，默认为 0，必须为非负数
---@field outlineColor lstg.Color? @描边颜色，默认为不透明黑色

---@class lstg.DynamicFontMetrics
---@field lineHeight number
---@field ascender number
---@field descender number

---@class lstg.DynamicFontMeasureResult
---@field inkLeft number @相对于首行基线的字形墨迹左边界
---@field inkRight number @相对于首行基线的字形墨迹右边界
---@field inkBottom number @相对于首行基线的字形墨迹下边界
---@field inkTop number @相对于首行基线的字形墨迹上边界
---@field layoutWidth number @文本布局宽度
---@field layoutHeight number @文本布局高度
---@field advanceX number @最终水平笔进量，对应 `draw` 返回的最终笔位置
---@field advanceY number @最终垂直笔进量，对应 `draw` 返回的最终笔位置
---@field lineCount integer @布局行数；空文本为一行

--- `getGlyph` 返回的 A8 字形快照。`pixels` 与内部图集相互独立，不会因后续缓存或采样状态修改而改变。
--- 像素按从左到右、从上到下的顺序紧密排列，每个像素一个透明度字节。
---
--- A copied A8 glyph snapshot returned by `getGlyph`. `pixels` is independent of the
--- internal atlas and does not change after later cache or sampler operations. Pixels
--- are tightly packed from left to right and top to bottom, one alpha byte per pixel.
---@class lstg.DynamicFontGlyph
---@field codepoint integer @Unicode 标量值
---@field sourceIndex integer @选中的回退源序号，从 1 开始
---@field missing boolean @找不到码点并使用最后一个源的 `.notdef` 字形时为 true
---@field width integer @位图宽度
---@field height integer @位图高度
---@field stride integer @每行字节数；请始终用 `stride` 计算行偏移，不要假定它等于 `width`
---@field bearingX number @字形相对笔位置的水平偏移
---@field bearingY number @字形相对基线的垂直偏移
---@field advanceX number @水平笔进量
---@field advanceY number @垂直笔进量
---@field format '"a8"' @位图格式，当前只有 "a8"
---@field pixels string @不可变的二进制透明度数据；空字形返回空字符串

--------------------------------------------------------------------------------
--- 类
--- Class

--- FreeType 动态字体资源，支持 TTF、OTF、TTC、顺序字形回退和直接 UTF-8 码点处理。
---
--- 该对象负责字形缓存、测量、即时布局和绘制。绘制选项按调用传入，不会保存在字体对象中。
--- `lstg.SetImageScale` 不影响此 API。缩放为 1 时使用加载时请求的像素大小，不含隐式 0.5 倍缩放。
---
--- 字体对象只能通过资源池创建，例如 `lstg.ResourcePool:loadDynamicFont`。
---
--- 字体变体通过 `sources` 中明确的 `path` 和 `faceIndex` 选择。`FontCollection`、
--- `FontStyle`、`FontWeight` 和 `FontWidth` 只用于 `TextLayout` 的字体族匹配。
---
--- 错误约定：`cache` 遇到无效 UTF-8 时返回 false，`getGlyph` 光栅化失败时返回 `nil, error`；
--- 参数错误，以及 `measure`、`draw` 和 `drawInRect` 遇到无效 UTF-8 或渲染失败时，抛出 Lua 错误。
---
--- 此 API 不处理双向文本、连字、复杂字形塑形、语言相关断行、字偶距或带样式文本片段。
--- 需要这些功能时请使用 `lstg.TextLayout`。
---
--- A FreeType dynamic font resource with TTF, OTF, TTC, ordered glyph fallback,
--- and direct UTF-8 code point handling.
---
--- The object handles glyph caching, measurement, immediate layout, and drawing. You pass
--- drawing options on each call, and the font object does not keep them.
--- `lstg.SetImageScale` does not affect this API. Scale 1 uses the requested pixel size
--- without an implicit 0.5 multiplier.
---
--- Only a resource pool creates a font object, for example through
--- `lstg.ResourcePool:loadDynamicFont`.
---
--- Select font variants with an explicit `path` and `faceIndex` in `sources`.
--- `FontCollection`, `FontStyle`, `FontWeight`, and `FontWidth` are used only by
--- `TextLayout` family matching.
---
--- Error conventions: `cache` returns false on invalid UTF-8 and `getGlyph` returns
--- `nil, error` when rasterization fails. Argument errors, and invalid UTF-8 or a
--- rendering failure in `measure`, `draw`, and `drawInRect`, raise a Lua error.
---
--- This API does not provide bidirectional text, ligatures, complex shaping,
--- language-aware line breaking, kerning, or styled text runs. Use `lstg.TextLayout`
--- when you need those features.
---@see lstg.ResourcePool.loadDynamicFont
---@class lstg.DynamicFont
local DynamicFont = {}

--- 返回资源名称。
---
--- Return the resource name.
---@return string
function DynamicFont:getResourceName()
end

--- 返回矢量字体对应的数值资源类型。
---
--- Return the numeric resource type for a vector font.
---@return integer
function DynamicFont:getResourceType()
end

--- 预先光栅化并上传文本使用的字形，无效 UTF-8 返回 false。
---
--- Rasterize and upload the glyphs used by `text`. Invalid UTF-8 returns false.
---@param text string @UTF-8 文本
---@return boolean success
function DynamicFont:cache(text)
end

--- 返回字体行高、上升部和下降部。
---
--- Return the font line height, ascender, and descender.
---@return lstg.DynamicFontMetrics
function DynamicFont:getMetrics()
end

--- 修改字体图集的采样状态，并返回字体对象以便链式调用。
---
--- 该操作会更新已有图集页，也会成为后续图集页的默认值，但不会重新光栅化字形。
---
--- Change the atlas sampler and return the font for chaining. Existing atlas pages and
--- pages created later use the new state. The font does not rasterize cached glyphs again.
---@param sampler lstg.DynamicFontSamplerState
---@return lstg.DynamicFont self
function DynamicFont:setSamplerState(sampler)
end

--- 返回当前字体图集的采样状态。
---
--- Return the current atlas sampler state.
---@return lstg.DynamicFontSamplerState
function DynamicFont:getSamplerState()
end

--- 返回一个 Unicode 字形的 A8 像素快照。
---
--- 参数可以是恰好一个 UTF-8 码点的字符串，也可以是 Unicode 标量整数。未缓存的字形会在
--- CPU 端光栅化并缓存，但此调用不会立即上传 GPU。
---
--- 该方法有三种结果：正常返回字形；找不到码点时返回最后一个源的 `.notdef` 字形，
--- 并将 `missing` 置为 true，而不是返回 `nil`；光栅化失败时返回 `nil, error`。
--- 参数无效时抛出 Lua 参数错误。
---
--- Return a copied A8 snapshot for one Unicode glyph. The argument may be a string
--- containing exactly one UTF-8 code point or a Unicode scalar integer. The font
--- rasterizes and caches an uncached glyph on the CPU without forcing an immediate GPU
--- upload.
---
--- There are three outcomes. A found code point returns its glyph. A missing code point
--- returns the `.notdef` glyph of the last source with `missing` set to true, rather than
--- `nil`, so check that field instead of testing for `nil`. A rasterization failure
--- returns `nil, error`, and invalid arguments raise a Lua argument error.
---@param codepoint string|integer
---@return lstg.DynamicFontGlyph? glyph
---@return string? error
function DynamicFont:getGlyph(codepoint)
end

--- 测量文本，不执行绘制。
---
--- `wrap` 为 `"word"` 或 `"character"` 时，必须提供大于 0 的 `maxWidth`。
--- 显式换行符总会保留。超出宽度的单词按 Unicode 码点换行。
--- 无效 UTF-8 会抛出 Lua 错误。
---
--- Measure text without drawing it.
---
--- Pass a positive `maxWidth` when `wrap` is `"word"` or `"character"`. The layout keeps
--- explicit newlines, and wraps oversized words by Unicode code point. Invalid UTF-8
--- raises a Lua error.
---@param text string @UTF-8 文本
---@param options lstg.DynamicFontLayoutOptions?
---@return lstg.DynamicFontMeasureResult
function DynamicFont:measure(text, options)
end

--- 以 `(x, y)` 为锚点绘制文本，返回最终笔位置。
---
--- 绘制顺序为阴影、描边、填充。
---
--- 必须在场景内调用。无效 UTF-8 或渲染失败会抛出 Lua 错误。
---
--- Draw text anchored at `(x, y)` and return the final pen position.
---
--- The font draws the shadow first, then the outline, then the fill.
---
--- Call this inside a scene. Invalid UTF-8 or a rendering failure raises a Lua error.
---@param text string @UTF-8 文本
---@param x number
---@param y number
---@param options lstg.DynamicFontDrawOptions?
---@return number final_x
---@return number final_y
function DynamicFont:draw(text, x, y, options)
end

--- 在矩形中布局并绘制文本，返回最终笔位置。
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
---@param options lstg.DynamicFontDrawOptions?
---@return number final_x
---@return number final_y
function DynamicFont:drawInRect(text, left, right, bottom, top, options)
end

--------------------------------------------------------------------------------
--- 示例
--- Examples

--- `lstg.DynamicFont` 不按 Windows 字体族名称查找字体。请传入确定的字体文件路径，
--- 并用 `faceIndex` 选择 TTC 文件中的字面。不同系统提供的 TTC 内容可能不同。
---
--- `path` 既接受操作系统的绝对路径，也接受虚拟文件系统的相对路径，同一个 `sources`
--- 列表中可以混用这两种写法。
---
--- `lstg.DynamicFont` does not resolve Windows font family names. Pass a deterministic
--- font file path and use `faceIndex` to select a face in a TTC file. TTC contents may
--- differ between systems.
---
--- `path` accepts both an absolute operating system path and a virtual file system
--- relative path, and a single `sources` list may mix the two.
---
--- local simsun, err = pool:loadDynamicFont("simsun", {
---     pixelWidth = 0,
---     pixelHeight = 32,
---     rasterMode = "grayscale",
---     hinting = "native",
---     hintingTarget = "normal",
---     alphaThreshold = 0,
---     sampler = "linear+clamp",
---     sources = {
---         { path = "C:/Windows/Fonts/simsun.ttc", faceIndex = 0 },
---         { path = "assets/fonts/NotoSansSC.otf", faceIndex = 0 },
---     },
--- })
--- simsun = assert(simsun, err)
---
--- local song = assert(simsun:getGlyph("宋"))
--- assert(song.sourceIndex == 1 and #song.pixels == song.stride * song.height)
--- simsun:setSamplerState("point+clamp")
---
--- 测量并绘制一段自动换行的文本：
---
--- Measure and draw a block of wrapped text:
---
--- local text = "宋体 fallback example"
--- simsun:cache(text)
---
--- local result = simsun:measure(text, { wrap = "word", maxWidth = 256 })
--- print(result.layoutWidth, result.layoutHeight, result.lineCount)
---
--- local final_x, final_y = simsun:draw(text, 32, 448, {
---     wrap = "word",
---     maxWidth = 256,
---     color = lstg.Color(255, 255, 255, 255),
---     horizontalAlign = "left",
---     verticalAlign = "top",
---     outlineWidth = 1,
--- })

return DynamicFont
