<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>scrcpy</title>
  <desc>An Android head on a monitor.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M8 5H92Q100 5 100 13V75Q100 83 92 83H74L81 96H19L26 83H8Q0 83 0 75V13Q0 5 8 5Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_body }}" d="M6 12H94V71H6Z"/>
    <path fill="url(#main)" d="M10 71A40 38 0 0 1 90 71Z"/>
    <path stroke="url(#main)" stroke-width="5" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M20 25L34 44M80 25L66 44"/>
    <path fill="{{ icon_paper }}" d="M28 54a5 5 0 1 0 10 0a5 5 0 1 0 -10 0ZM62 54a5 5 0 1 0 10 0a5 5 0 1 0 -10 0Z"/>
    <use href="#base" fill="none" stroke="{{ icon_edge }}" stroke-width="2" stroke-linejoin="round"/>
  </g>
</svg>
