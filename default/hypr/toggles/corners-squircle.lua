-- Squircle window corners, whatever the theme sets: Apple's continuous corner
-- (Figma's 60% "iOS" smoothing) at a 12.5px radius. Hyprland can only draw
-- |x|^n + |y|^n corners, and power 2.48 over a box 1.19 times the radius is
-- the closest one, within 0.005 of the radius. Hyprland scales rounding by
-- rounding_power / 2, so rounding 12 spans that 14.9px box.
hl.config({
  decoration = {
    rounding = 12,
    rounding_power = 2.48,
  },
})
