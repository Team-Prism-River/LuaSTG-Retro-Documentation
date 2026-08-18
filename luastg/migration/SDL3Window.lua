-- Migration notes for the SDL3 window and display backend
--
-- Window sizes are now explicit:
--   window:getSize() returns the logical size used by window and mouse APIs.
--   window:getPixelSize() returns the drawable pixel size used by the renderer.
--
-- getClientAreaSize() was removed because its unit was ambiguous.
-- Window layer states were replaced by setAlwaysOnTop(enabled) and raise().
-- Window.Visibility was removed; use isVisible() and setVisible(visible).
-- lstg.Window.Windows11Extension and its custom title bar controls were removed.
-- Window and display positions follow SDL's desktop coordinate system.

return {}
