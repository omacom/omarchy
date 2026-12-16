<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Bottles</title>
  <desc>Three bottles of different heights.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M11 4H24V13L34 35V4H64V47L71 25H91L97 38V96H3V35L11 13Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_mark }}" d="M11 4H24V13L34 35V96H3V35L11 13Z"/>
    <path fill="{{ icon_paper }}" d="M39 13H60L67 38V96H32V38Z"/>
    <path fill="url(#main)" d="M36 4H63V15H36ZM32 54H67V67H32Z"/>
    <path fill="{{ icon_contrast }}" d="M9 53a8 8 0 1 0 16 0a8 8 0 1 0 -16 0Z"/>
    <path fill="{{ icon_edge }}" d="M74 19H91V28H74Z"/>
    <use href="#base" fill="none" stroke="{{ icon_edge }}" stroke-width="2" stroke-linejoin="round"/>
  </g>
</svg>
