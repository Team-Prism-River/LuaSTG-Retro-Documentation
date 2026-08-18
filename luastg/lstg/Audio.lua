---@diagnostic disable: missing-return, unused-local

--------------------------------------------------------------------------------
--- miniaudio 0.11.25 音频系统
--- miniaudio 0.11.25 audio system
--------------------------------------------------------------------------------

--- 音频资源是不可变对象。每次播放都会返回独立的语音句柄，因此同一个音效可以重叠播放。
--- 音效在加载时解码，音乐使用异步流式播放。
---
--- Audio resources are immutable objects. Each playback returns a separate audio handle, 
--- so the same sound effect can be played back concurrently.
--- 
--- 引擎以 48 kHz、双声道、32 位浮点格式混音，并提供主音量、音效和音乐总线。
--- 项目文件和资源包文件通过只读 VFS 交给 miniaudio。支持 WAV、FLAC 和 Ogg Vorbis，
--- 不支持 MP3。播放设备不可用时，音频系统会进入静音模式并继续更新时间轴。
--- 
--- The engine mixes at 48 kHz in stereo, 32-bit floating-point format, and provides master volume, sound effects, and music buses.
--- Project files and resource package files are delivered to miniaudio via a read-only VFS. WAV, FLAC, and Ogg Vorbis are supported,
--- but MP3 is not supported. When the playback device is unavailable, the audio system enters mute mode and continues to update the timeline.
--- 
---@class lstg.Audio
local M = {}

---@alias lstg.Audio.Bus
---| '"master"' # 主总线
---| '"sound_effect"' # 音效总线
---| '"music"' # 音乐总线

---@alias lstg.Audio.State
---| '"pending"' # 流式音频正在准备
---| '"playing"' # 正在播放
---| '"paused"' # 已暂停
---| '"stopped"' # 已停止或句柄已经失效
---| '"ended"' # 已播放到结尾
---| '"failed"' # 播放失败

--- 播放中的独立语音句柄。
---
--- 引擎复用内部语音槽位时，旧句柄会失效。对失效句柄执行控制操作会返回 false，
--- `getState` 会返回 `"stopped"`。
---@class lstg.Audio.Voice
local Voice = {}

---@class lstg.Audio.Device
---@field id string @本次设备枚举有效的设备 ID
---@field name string @可读设备名称
---@field default boolean @是否为系统默认播放设备

--- 音乐资源的循环范围，使用 PCM 帧位置。
---@class lstg.Audio.LoopRange
---@field start_frame integer? @循环起点，包含该帧，默认为 0
---@field end_frame integer? @循环终点，不包含该帧；0 或省略表示资源结尾

---@class lstg.Audio.PlayOptions
---@field volume number? @语音音量，默认为 1.0，最小值为 0.0
---@field pan number? @声像，范围为 -1.0 到 1.0，默认为 0.0
---@field pitch number? @播放速度和音调倍率，必须大于 0，默认为 1.0
---@field priority integer? @抢占优先级，范围为 0 到 255，默认为 128
---@field loop boolean? @是否循环；音效默认为 false，音乐默认为 true
---@field analyzer boolean? @是否启用 256 频段分析器，默认为 false
---@field loop_start_frame integer? @循环起点，包含该帧，默认为 0
---@field loop_end_frame integer? @循环终点，不包含该帧；0 或省略表示资源结尾

---@class lstg.Audio.MusicOptions: lstg.Audio.PlayOptions
---@field start_frame integer? @开始播放的 PCM 帧位置，默认为 0

--------------------------------------------------------------------------------
--- 播放设备
--- Playback devices
--------------------------------------------------------------------------------

--- 返回可用的播放设备。
---@param refresh boolean? @为 true 时先重新枚举设备
---@return lstg.Audio.Device[]
function M.listDevices(refresh)
end

--- 切换播放设备。省略 ID 或传入空字符串时使用系统默认设备。
---
--- 切换设备不会重新创建音频资源或正在播放的语音。打开设备失败时进入静音模式。
---@param id string?
---@return boolean
function M.setDevice(id)
end

--- 返回当前播放设备的可读名称。静音模式下返回空字符串。
---@return string
function M.getCurrentDevice()
end

--- 返回音频系统当前是否处于静音模式。
---@return boolean
function M.isSilent()
end

--------------------------------------------------------------------------------
--- 播放和语音控制
--- Playback and voice control
--------------------------------------------------------------------------------

--- 播放音效资源并返回独立语音句柄。
---@param sound_name string
---@param options lstg.Audio.PlayOptions?
---@return lstg.Audio.Voice
function M.playSound(sound_name, options)
end

--- 播放音乐资源并返回独立语音句柄。
---
--- 未指定循环范围时使用音乐资源保存的循环范围。
---@param music_name string
---@param options lstg.Audio.MusicOptions?
---@return lstg.Audio.Voice
function M.playMusic(music_name, options)
end

---@param voice lstg.Audio.Voice
---@return boolean
function M.pause(voice)
end

---@param voice lstg.Audio.Voice
---@return boolean
function M.resume(voice)
end

---@param voice lstg.Audio.Voice
---@return boolean
function M.stop(voice)
end

--- 跳转到指定 PCM 帧。
---@param voice lstg.Audio.Voice
---@param frame integer
---@return boolean
function M.seek(voice, frame)
end

--- 设置循环范围。结束位置为 0 时使用资源结尾。
---@param voice lstg.Audio.Voice
---@param start_frame integer @包含该帧
---@param end_frame integer @不包含该帧
---@return boolean
function M.setLoopRange(voice, start_frame, end_frame)
end

---@param voice lstg.Audio.Voice
---@param enabled boolean
---@return boolean
function M.setLooping(voice, enabled)
end

---@param voice lstg.Audio.Voice
---@param volume number
---@return boolean
function M.setVolume(voice, volume)
end

---@param voice lstg.Audio.Voice
---@param pan number @范围为 -1.0 到 1.0
---@return boolean
function M.setPan(voice, pan)
end

---@param voice lstg.Audio.Voice
---@param pitch number @必须大于 0
---@return boolean
function M.setPitch(voice, pitch)
end

---@param voice lstg.Audio.Voice
---@return lstg.Audio.State
function M.getState(voice)
end

--- 返回当前 PCM 帧位置。
---@param voice lstg.Audio.Voice
---@return integer
function M.getCursor(voice)
end

--- 返回音频资源的 PCM 帧数。
---@param voice lstg.Audio.Voice
---@return integer
function M.getLength(voice)
end

--- 返回 256 个频谱值。播放时必须通过 `analyzer = true` 启用分析器。
---
--- 传入数组时会复用该数组，否则创建新数组。未启用分析器或句柄失效时不会写入频谱值；
--- 新建的数组为空，传入的数组保持原样。
---@param voice lstg.Audio.Voice
---@param output number[]?
---@return number[]
function M.getSpectrum(voice, output)
end

--------------------------------------------------------------------------------
--- 总线和语音限制
--- Buses and voice limits
--------------------------------------------------------------------------------

--- 设置总线音量。值会限制到 0.0 至 1.0。
---@param bus lstg.Audio.Bus
---@param volume number
function M.setBusVolume(bus, volume)
end

---@param bus lstg.Audio.Bus
---@return number
function M.getBusVolume(bus)
end

--- 设置同时播放的音效语音上限。
---
--- 达到上限时，引擎只考虑优先级不高于新语音的音效，并抢占其中优先级最低、
--- 开始时间最早的语音。
---@param count integer @范围为 1 到 256
function M.setMaxVoices(count)
end

---@return integer
function M.getMaxVoices()
end

return M
