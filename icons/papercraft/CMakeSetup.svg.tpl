<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>CMake</title>
  <desc>Three triangular faces around a small opening.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M50 2L99 94H1Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_mark }}" d="M50 2L99 94L57 76Z"/>
    <path fill="{{ icon_edge }}" d="M1 94L33 65L99 94Z"/>
    <path fill="{{ icon_paper }}" d="M34 65L53 48L57 76Z"/>
  </g>
</svg>
