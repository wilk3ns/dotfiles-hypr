-- HDR + 360 Hz monitor (survives dotfiles updates; overrides default "preferred" mode)
hl.monitor({
    output = "DP-2",
    mode = "2560x1440@359.98",
    position = "0x0",
    scale = 1.0,
    bitdepth = 10,
    cm = "hdr",
    supports_wide_color = 1,
    supports_hdr = 1,
    sdrbrightness = 1.0,
    sdrsaturation = 1.0,
    sdr_min_luminance = 0.005,
    sdr_max_luminance = 200,
    vrr = 1,
})

hl.config({
    general = {
        gaps_in = 1,
        gaps_out = 0,
        border_size = 0,
        snap = {
            window_gap = 1,
            monitor_gap = 0,
        },
    },

    input = {
        kb_layout = "us,ru,az",
        kb_options = "grp:alt_shift_toggle",
    },

    misc = {
        vrr = 1,
    },

    ["render.cm_enabled"] = true,
    -- cm_auto_hdr + high sdrbrightness can make SDR desktop look yellow/warm
    ["render.cm_auto_hdr"] = 0,
    ["render.send_content_type"] = true,
    ["quirks.prefer_hdr"] = false,
})
