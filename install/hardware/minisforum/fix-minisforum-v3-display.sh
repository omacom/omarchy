# Display glitches on the Minisforum V3 (Ryzen 7 8840U / Radeon 780M).
#
# At 2560x1600@165Hz, especially after resuming from S4 hibernation once the
# 2 GiB VRAM carve-out fills up, the bottom ~85% of the built-in BOE 0x0B7B
# eDP panel pulses and washes out to white while the top ~250 VBLANK-prefetched
# scanlines stay intact (#25808). The panel supports neither PSR nor Panel
# Replay; amdgpu_dm_dtn_log shows DCN 3.1.4 memory stutter self-refresh exit at
# ~34.9 us against a 13.8 us high watermark (pte_meta_urgent 0.0 us) with
# HUBP[0] underflow=3h. Disabling memory stutter (0x2) and scatter-gather GTT
# scanout stops the whiteout.

if omarchy-hw-minisforum-v3; then
  omarchy-boot-cmdline set minisforum-v3-display amdgpu.sg_display=0 amdgpu.dcdebugmask=0x2
fi
