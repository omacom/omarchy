{
  "contract": 1,
  "name": {{ material_name_json }},
  "mode": "{{ material_mode }}",
  "glass": {
    "base": "{{ glass_base }}",
    "raised": "{{ glass_raised }}",
    "sunken": "{{ glass_sunken }}",
    "deep": "{{ glass_deep }}",
    "amount": {{ glass_amount }}
  },
  "surface": {
    "base": "{{ surface_base }}",
    "hover": "{{ surface_hover }}",
    "selected": "{{ surface_selected }}",
    "muted": "{{ surface_muted }}",
    "overlay": "{{ surface_overlay }}"
  },
  "text": {
    "base": "{{ text_base }}",
    "muted": "{{ text_muted }}",
    "accent": "{{ text_accent }}",
    "onAccent": "{{ text_on_accent }}"
  },
  "accent": {
    "fill": "{{ accent_fill }}",
    "soft": "{{ accent_soft }}",
    "hover": "{{ accent_hover }}"
  },
  "focus": "{{ focus }}",
  "line": {
    "base": "{{ line_base }}",
    "control": "{{ line_control }}",
    "selected": "{{ line_selected }}",
    "width": {{ line_width }}
  },
  "status": {
    "error": "{{ status_error }}",
    "errorSurface": "{{ status_error_surface }}",
    "warning": "{{ status_warning }}",
    "warningSurface": "{{ status_warning_surface }}",
    "success": "{{ status_success }}",
    "successSurface": "{{ status_success_surface }}"
  },
  "syntax": {
    "red": "{{ syntax_red }}",
    "orange": "{{ syntax_orange }}",
    "yellow": "{{ syntax_yellow }}",
    "green": "{{ syntax_green }}",
    "cyan": "{{ syntax_cyan }}",
    "blue": "{{ syntax_blue }}",
    "magenta": "{{ syntax_magenta }}"
  },
  "shape": {
    "radius": {{ radius }},
    "control": {{ control_radius }},
    "controlShape": "{{ control_shape }}"
  },
  "elevation": {
    "style": "{{ elevation_style }}",
    "raised": "{{ elev_raised }}",
    "overlay": "{{ elev_overlay }}",
    "fill": "{{ fill_raised }}"
  },
  "label": {
    "font": "{{ label_font_key }}",
    "case": "{{ label_case_key }}",
    "tracking": {{ label_tracking_num }},
    "weight": {{ label_weight }}
  },
  "motion": {
    "style": "{{ motion_style }}",
    "reduced": {{ motion_reduced }},
    "scale": {{ motion_scale }},
    "curve": {{ motion_curve_json }},
    "windowOpen": "{{ motion_window_open }}",
    "workspace": "{{ motion_workspace }}",
    "fast": {{ motion_fast_ms }},
    "normal": {{ motion_normal_ms }},
    "slow": {{ motion_slow_ms }},
    "easeStandard": "{{ ease_standard }}",
    "easeEnter": "{{ ease_enter }}",
    "easeExit": "{{ ease_exit }}"
  },
  "world": {
    "backdrop": {{ world_backdrop }}
  }
}
