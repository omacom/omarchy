<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Break Timer</title>
  <desc>A clock face on a short stand.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M0 50a50 50 0 1 0 100 0a50 50 0 1 0 -100 0Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_body }}" d="M6 50a44 44 0 1 0 88 0a44 44 0 1 0 -88 0Z"/>
    <path stroke="url(#main)" stroke-width="9" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M50 50L74 26"/>
    <path stroke="url(#main)" stroke-width="4" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M14 50H20M80 50H86M50 80V86M24 98H76"/>
    <path stroke="{{ icon_red }}" stroke-width="4" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M50 14V20"/>
    <use href="#base" fill="none" stroke="{{ icon_edge }}" stroke-width="2" stroke-linejoin="round"/>
  </g>
</svg>
