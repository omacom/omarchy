<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Documents</title>
  <desc>A folder seen from the front with a pale written page on it, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- Back of the folder with its tab; one hard shadow, as Hype's slides. -->
    <path d="M84 118Q84 98 104 98H196Q206 98 212 106L226 126H408Q428 126 428 146V392Q428 412 408 412H104Q84 412 84 392Z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M84 118Q84 98 104 98H196Q206 98 212 106L226 126H408Q428 126 428 146V392Q428 412 408 412H104Q84 412 84 392Z" fill="{{ icon_mark }}"/>
    <!-- Front of the folder. -->
    <rect x="84" y="172" width="344" height="246" rx="20" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="84" y="172" width="344" height="246" rx="20" fill="url(#main)"/>
    <!-- The page on it. -->
    <rect x="192" y="204" width="128" height="172" rx="14" fill="{{ icon_shadow }}" transform="translate(0 7)"/>
    <rect x="192" y="204" width="128" height="172" rx="14" fill="{{ icon_paper }}"/>
    <rect x="214" y="230" width="60" height="16" rx="8" fill="{{ icon_mark }}"/>
    <g fill="{{ icon_ink }}">
      <rect x="214" y="264" width="84" height="13" rx="6.5"/>
      <rect x="214" y="292" width="84" height="13" rx="6.5"/>
      <rect x="214" y="320" width="52" height="13" rx="6.5"/>
    </g>
  </g>
</svg>
