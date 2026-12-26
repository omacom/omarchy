<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>ONLYOFFICE</title>
  <desc>Three stacked diamond-shaped sheets.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M50 45L99 69L50 96L1 69Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_body }}" d="M1 55L50 31L99 55L50 80Z"/>
    <path fill="{{ icon_mark }}" d="M1 49L50 25L99 49L50 74Z"/>
    <path fill="{{ icon_body }}" d="M1 34L50 7L99 34L50 59Z"/>
    <path fill="url(#main)" d="M1 28L50 3L99 28L50 53Z"/>
  </g>
</svg>
