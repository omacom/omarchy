<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Solanum</title>
  <desc>A tomato timer with a pointed dial.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M4 54a46 46 0 1 0 92 0a46 46 0 1 0 -92 0Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_mark }}" d="M24 10L43 11L35 0L56 11L71 4L63 15L78 23L55 19L52 32L43 18L26 23L36 15Z"/>
    <path fill="{{ icon_paper }}" d="M79 37L59 77A12 12 0 1 1 42 62Z"/>
    <path fill="{{ icon_contrast }}" d="M44 69a5 5 0 1 0 10 0a5 5 0 1 0 -10 0Z"/>
  </g>
</svg>
