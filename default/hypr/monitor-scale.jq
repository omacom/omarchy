# Some hyprctl versions round scales to two places. Recover the closest
# 1/120 step that fits the mode, so 1920 at 0.83 still spans 2304 pixels.
# The closest step can miss (0.88 may be 105/120), so try both neighbours
# within half a hundredth, allowing for floating-point error.
def monitor_scale:
  if .scale > 0 and .width > 0 and .height > 0 then
    . as $m
    | first(
        (.scale * 120 | round, floor, ceil)
        | select(. > 0 and ((. / 120 - $m.scale) | fabs) < 0.005001)
        | select(($m.width * 120) % . == 0 and ($m.height * 120) % . == 0)
        | . / 120
      ) // .scale
  else .scale end;
