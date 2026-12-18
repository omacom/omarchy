<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Komikku</title>
  <desc>A rolled comic page with inset panels.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M6 4H84Q95 4 95 16V96H14Q6 96 6 88Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_paper }}" d="M13 9H80V84H13Z"/>
    <path fill="{{ icon_mark }}" d="M18 14H42V33H18ZM18 60L75 70V79H18Z"/>
    <path fill="url(#main)" d="M47 14H75V33H47ZM18 38H75V64L18 54Z"/>
    <path fill="{{ icon_contrast }}" d="M80 7Q95 0 95 16V96Q95 84 80 84Z"/>
  </g>
</svg>
