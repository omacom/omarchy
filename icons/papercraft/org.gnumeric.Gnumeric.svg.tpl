<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Gnumeric</title>
  <desc>A sheet of cells with a pie chart.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M6 5H63L77 19V93H6Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_paper }}" d="M10 23H73V88H10Z"/>
    <path stroke="{{ icon_edge }}" stroke-width="3" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M11 37H72M11 52H72M11 67H72M27 24V87M44 24V87M61 24V87"/>
    <path fill="{{ icon_mark }}" d="M65 67H95A30 30 0 1 1 65 37Z"/>
    <path fill="url(#main)" d="M70 62V32A30 30 0 0 1 100 62Z"/>
    <use href="#base" fill="none" stroke="{{ icon_edge }}" stroke-width="2" stroke-linejoin="round"/>
  </g>
</svg>
