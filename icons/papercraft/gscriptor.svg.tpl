<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Gscriptor</title>
  <desc>A smart card seen from the front: a card in the main color with its contact chip and a terminal prompt in pale marks, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The smart card; one hard shadow, as Hype's slides. -->
    <rect x="84" y="128" width="344" height="240" rx="34" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="84" y="128" width="344" height="240" rx="34" fill="url(#main)"/>
    <!-- Terminal prompt on the card. -->
    <path d="M132 204L178 246L132 288M204 288H252" fill="none" stroke="{{ icon_paper }}" stroke-width="24" stroke-linecap="round" stroke-linejoin="round"/>
    <!-- The contact chip. -->
    <rect x="302" y="176" width="86" height="64" rx="12" fill="{{ icon_mark }}"/>
    <g fill="none" stroke="{{ icon_shadow }}" stroke-width="5" opacity=".4">
      <path d="M331 176V240M359 176V240M302 198H388M302 219H388"/>
    </g>
  </g>
</svg>
