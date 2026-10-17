------------------
---- MONITORS ----
------------------

-- hl.monitor({
--     output   = "",
--     mode     = "preferred",
--     position = "auto",
--     scale    = "auto",
-- })
--

-- Define your primary display normally
hl.monitor({
    output = "eDP-1",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

-- Force the secondary display to mirror the primary display
hl.monitor({
    output = "HDMI-A-1",
    mode = "preferred",
    position = "auto",
    scale = 1,
    mirror = "eDP-1", -- Sets eDP-1 as the target source to clone
})
