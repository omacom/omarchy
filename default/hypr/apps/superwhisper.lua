-- Let Superwhisper animate its wave without scaling the whole overlay from the top left.
hl.layer_rule({ match = { namespace = "^superwhisper-edge-glow$" }, no_anim = true, animation = "none" })
