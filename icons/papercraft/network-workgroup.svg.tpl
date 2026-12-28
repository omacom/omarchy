<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Network</title>
  <desc>Three machines joined by lines: one in the main color above two dark ones, each with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <path d="M256 200V272M150 330V272H362V330" fill="none" stroke="{{ icon_mark }}" stroke-width="20" stroke-linejoin="round"/>
    <!-- One hard shadow each, as Hype's slides. -->
    <g fill="{{ icon_shadow }}" transform="translate(0 8)">
      <rect x="172" y="84" width="168" height="128" rx="20"/>
      <rect x="72" y="306" width="156" height="118" rx="20"/>
      <rect x="284" y="306" width="156" height="118" rx="20"/>
    </g>
    <rect x="172" y="84" width="168" height="128" rx="20" fill="url(#main)"/>
    <rect x="196" y="110" width="84" height="14" rx="7" fill="{{ icon_shadow }}" opacity=".35"/>
    <rect x="196" y="138" width="52" height="14" rx="7" fill="{{ icon_shadow }}" opacity=".35"/>
    <g fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3">
      <rect x="72" y="306" width="156" height="118" rx="20"/>
      <rect x="284" y="306" width="156" height="118" rx="20"/>
    </g>
    <g fill="{{ icon_ink }}">
      <rect x="96" y="334" width="76" height="14" rx="7"/>
      <rect x="308" y="334" width="76" height="14" rx="7"/>
      <rect x="96" y="362" width="48" height="14" rx="7" opacity=".55"/>
      <rect x="308" y="362" width="48" height="14" rx="7" opacity=".55"/>
    </g>
  </g>
</svg>
