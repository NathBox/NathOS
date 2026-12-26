  --###############
  --## MONITORS ###
  --###############

-- Primary Monitor
hl.monitor({
    output = "DP-2",
    mode = "highrr",
    position = "2560x0",
    scale = "1.233333",
    --vrr = 1
    --bitdepth = 10,
    bitdepth = 8,
    --cm = "hdr",
    cm = "srgb",
    supports_wide_color = -1,
    --sdrbrightness = 1.3,
    --sdrsaturation = 1.1,
    --sdr_min_luminance = 0.005,
    --sdr_max_luminance = 335,
})

  -- Second Monitor
hl.monitor({
    output = "HDMI-A-1",
    mode = "1600x900@60",
    position = "auto",
    scale = "auto",
})

  -- unscale XWayland

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

