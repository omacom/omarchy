<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Plugins</title>
  <desc>Omarchy's plugins mark in the theme's colors: two plugs joined by a looping lead in the main color on a dark tile in the body color, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The tile; one hard shadow, as Hype's slides. -->
    <rect x="76" y="76" width="360" height="360" rx="76" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="76" width="360" height="360" rx="76" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="4"/>
    <!-- The mark, centered in the tile. -->
    <g transform="translate(-27 -12.5)">
      <!-- The looping lead joining the two plugs. -->
      <path d="M182 246V316C182 352 204 374 236 374C268 374 292 350 292 314V202C292 168 316 146 348 146C374 146 392 166 392 196V292" fill="none" stroke="url(#main)" stroke-width="26" stroke-linecap="round" stroke-linejoin="round"/>
      <!-- Left plug, prongs up. -->
      <rect x="130" y="176" width="104" height="84" rx="24" fill="url(#main)"/>
      <rect x="154" y="140" width="24" height="52" rx="10" fill="url(#main)"/>
      <rect x="194" y="140" width="24" height="52" rx="10" fill="url(#main)"/>
      <rect x="162" y="200" width="40" height="28" rx="9" fill="{{ icon_body }}"/>
      <!-- Right plug, prongs down. -->
      <rect x="352" y="292" width="84" height="80" rx="24" fill="url(#main)"/>
      <rect x="372" y="362" width="22" height="42" rx="10" fill="url(#main)"/>
      <rect x="396" y="362" width="22" height="42" rx="10" fill="url(#main)"/>
      <rect x="374" y="314" width="38" height="26" rx="9" fill="{{ icon_body }}"/>
    </g>
  </g>
</svg>
