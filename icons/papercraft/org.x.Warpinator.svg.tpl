<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Warpinator</title>
  <desc>Five devices linked through a hub.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M21 0H79q21 0 21 21V79q0 21 -21 21H21Q0 100 0 79V21Q0 0 21 0Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path stroke="{{ icon_body }}" stroke-width="5" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M34 24L50 49M74 21L50 49M76 74L50 49M25 70L50 49M18 48L50 49"/>
    <path fill="{{ icon_body }}" d="M37 49a13 13 0 1 0 26 0a13 13 0 1 0 -26 0ZM28 24a6 6 0 1 0 12 0a6 6 0 1 0 -12 0ZM68 21a6 6 0 1 0 12 0a6 6 0 1 0 -12 0ZM70 74a6 6 0 1 0 12 0a6 6 0 1 0 -12 0ZM19 70a6 6 0 1 0 12 0a6 6 0 1 0 -12 0ZM12 48a6 6 0 1 0 12 0a6 6 0 1 0 -12 0Z"/>
    <path fill="url(#main)" d="M44 49a6 6 0 1 0 12 0a6 6 0 1 0 -12 0Z"/>
  </g>
</svg>
