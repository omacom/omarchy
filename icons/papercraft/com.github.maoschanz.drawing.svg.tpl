<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Drawing</title>
  <desc>A crayon leaving a line on a drawing pad.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M3 25H89V88H3Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_paper }}" d="M3 34H89V88H3Z"/>
    <path stroke="{{ icon_mark }}" stroke-width="4" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M18 55Q33 56 24 68T44 72"/>
    <path fill="url(#main)" d="M37 78L43 58L86 15L100 29L57 72Z"/>
    <path fill="{{ icon_contrast }}" d="M37 78L40 68L47 75ZM76 25L80 21L94 35L90 39Z"/>
    <use href="#base" fill="none" stroke="{{ icon_edge }}" stroke-width="2" stroke-linejoin="round"/>
  </g>
</svg>
