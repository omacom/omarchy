-- The shell moves a browser's video to full screen and back itself, so Hyprland's
-- window animation stays out of it: the page changes size at once, and only its
-- edges would move. Every other browser animation is untouched.
o.window({ class = o.chromium_browsers, fullscreen_state_internal = 2 }, { no_anim = true })

-- That rule is gone when the window starts to shrink. The tag stays until it has landed.
o.window({ class = o.chromium_browsers, tag = "leaving-fullscreen" }, { no_anim = true })

hl.on("window.fullscreen", function(window)
  if not window then return end

  if (window.fullscreen or 0) == 2 then
    hl.dispatch(hl.dsp.window.tag({ tag = "+leaving-fullscreen", window = window }))
  else
    hl.timer(function()
      if window.address and (window.fullscreen or 0) ~= 2 then
        hl.dispatch(hl.dsp.window.tag({ tag = "-leaving-fullscreen", window = window }))
      end
    end, { type = "oneshot", timeout = 500 })
  end
end)
