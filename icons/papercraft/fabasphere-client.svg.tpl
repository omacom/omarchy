<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Fabasphere</title>
  <desc>Fabasphere's two-lobed mark in pale on a rounded tile in the main color, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The tile; one hard shadow, as Hype's slides. -->
    <rect x="86" y="86" width="340" height="340" rx="74" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="86" y="86" width="340" height="340" rx="74" fill="url(#main)"/>
    <!-- The two-lobed mark. -->
    <g fill="{{ icon_paper }}">
      <circle cx="208" cy="256" r="60"/>
      <circle cx="304" cy="256" r="60"/>
      <rect x="208" y="196" width="96" height="120"/>
    </g>
  </g>
</svg>
