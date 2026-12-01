-- Superwhisper's recording glow and indicator animate themselves; a compositor
-- fade on top would hold back each one's appearance.
hl.layer_rule({ match = { namespace = "^(superwhisper-edge-glow|superwhisper-indicator)$" }, no_anim = true, animation = "none" })
