<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Mission Center</title>
  <desc>A system monitor seen from the front: a dark window with a sidebar of resources, one picked in the main color, a large usage graph in the main color filling the pane, and a gauge in the highlight below it, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <linearGradient id="fade" x1="0" y1="0" x2="0" y2="1">
      <stop stop-color="{{ icon_main }}" stop-opacity=".85"/>
      <stop offset="1" stop-color="{{ icon_main }}" stop-opacity=".15"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The window; one hard shadow, as Hype's slides. -->
    <rect x="68" y="100" width="376" height="312" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="68" y="100" width="376" height="312" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <!-- The sidebar of resources, the CPU picked. -->
    <g fill="{{ icon_edge }}">
      <rect x="88" y="168" width="88" height="44" rx="10" opacity=".45"/>
      <rect x="88" y="224" width="88" height="44" rx="10" opacity=".45"/>
      <rect x="88" y="280" width="88" height="44" rx="10" opacity=".45"/>
      <rect x="88" y="336" width="88" height="44" rx="10" opacity=".45"/>
    </g>
    <rect x="88" y="112" width="88" height="44" rx="10" fill="url(#main)"/>
    <rect x="100" y="128" width="48" height="12" rx="6" fill="{{ icon_shadow }}" opacity=".45"/>
    <g fill="{{ icon_edge }}">
      <rect x="100" y="184" width="56" height="12" rx="6"/>
      <rect x="100" y="240" width="40" height="12" rx="6"/>
      <rect x="100" y="296" width="52" height="12" rx="6"/>
      <rect x="100" y="352" width="36" height="12" rx="6"/>
    </g>
    <!-- The usage graph, on a pale sheet. -->
    <rect x="192" y="116" width="232" height="168" rx="14" fill="{{ icon_shadow }}" transform="translate(0 6)"/>
    <rect x="192" y="116" width="232" height="168" rx="14" fill="{{ icon_paper }}"/>
    <g stroke="{{ icon_ink }}" stroke-width="3" opacity=".2">
      <path d="M208 172H408M208 220H408"/>
      <path d="M264 132V268M320 132V268M376 132V268"/>
    </g>
    <path d="M208 268V236L236 222L260 240L288 190L314 206L340 160L366 184L392 150L408 162V268Z" fill="url(#fade)"/>
    <path d="M208 236L236 222L260 240L288 190L314 206L340 160L366 184L392 150L408 162" fill="none" stroke="{{ icon_main }}" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
    <!-- A gauge and two readouts below the graph. -->
    <g transform="translate(0 6)" fill="none" stroke="{{ icon_shadow }}" stroke-width="18" stroke-linecap="round">
      <path d="M216 384A44 44 0 0 1 304 384"/>
    </g>
    <path d="M216 384A44 44 0 0 1 304 384" fill="none" stroke="{{ icon_edge }}" stroke-width="18" stroke-linecap="round"/>
    <path d="M216 384A44 44 0 0 1 286 348" fill="none" stroke="{{ icon_mark }}" stroke-width="18" stroke-linecap="round"/>
    <g fill="{{ icon_ink }}">
      <rect x="328" y="316" width="96" height="14" rx="7"/>
      <rect x="328" y="344" width="72" height="14" rx="7" opacity=".55"/>
      <rect x="328" y="372" width="84" height="14" rx="7" opacity=".55"/>
    </g>
  </g>
</svg>
