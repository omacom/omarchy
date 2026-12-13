<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>LibreOffice</title>
  <desc>A pale document page with a folded corner in the main color and a four-tile suite grid inside, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The page; one hard shadow, as Hype's slides. -->
    <path d="M120 76H326L412 162V416A20 20 0 0 1 392 436H120A20 20 0 0 1 100 416V96A20 20 0 0 1 120 76Z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M120 76H326L412 162V416A20 20 0 0 1 392 436H120A20 20 0 0 1 100 416V96A20 20 0 0 1 120 76Z" fill="{{ icon_paper }}"/>
    <!-- Folded corner. -->
    <path d="M326 76L412 162H346A20 20 0 0 1 326 142Z" fill="url(#main)"/>
    <!-- Suite tiles. -->
    <g fill="{{ icon_shadow }}" transform="translate(0 6)">
      <rect x="142" y="188" width="100" height="96" rx="16"/>
      <rect x="262" y="188" width="100" height="96" rx="16"/>
      <rect x="142" y="302" width="100" height="96" rx="16"/>
      <rect x="262" y="302" width="100" height="96" rx="16"/>
    </g>
    <rect x="142" y="188" width="100" height="96" rx="16" fill="url(#main)"/>
    <rect x="262" y="188" width="100" height="96" rx="16" fill="{{ icon_mark }}"/>
    <rect x="142" y="302" width="100" height="96" rx="16" fill="{{ icon_body }}"/>
    <rect x="262" y="302" width="100" height="96" rx="16" fill="{{ icon_ink }}"/>
  </g>
</svg>
