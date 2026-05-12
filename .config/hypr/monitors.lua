------------------
---- MONITORS ----
------------------
hl.monitor({
    output   = "HDMI-A-2",
    mode     = "1920x1080@144",
    position = "0x0",
    scale    = "1",
})

hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1920x1080@60",
    position = "5360x0",
    scale    = "1",
})

hl.monitor({
  output = "DP-1",
  mode = "3440x1440@180",
  position = "1920x0",
  scale = "1",
  bitdepth = 10,
  sdr_min_luminance = 0.005,
  sdr_max_luminance = 400,
  min_luminance = 0,
  max_luminance = 400,
  supports_hdr = true,
  sdrbrightness = 1.1,
  sdrsaturation = 1.2,
})
