<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Snes9x</title>
  <desc>Four round controller buttons.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M35 17a15 15 0 1 0 30 0a15 15 0 1 0 -30 0ZM2 50a15 15 0 1 0 30 0a15 15 0 1 0 -30 0ZM68 50a15 15 0 1 0 30 0a15 15 0 1 0 -30 0ZM35 83a15 15 0 1 0 30 0a15 15 0 1 0 -30 0Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_mark }}" d="M68 50a15 15 0 1 0 30 0a15 15 0 1 0 -30 0ZM35 83a15 15 0 1 0 30 0a15 15 0 1 0 -30 0Z"/>
    <path fill="{{ icon_paper }}" d="M42 12a4 4 0 1 0 8 0a4 4 0 1 0 -8 0ZM9 45a4 4 0 1 0 8 0a4 4 0 1 0 -8 0ZM75 45a4 4 0 1 0 8 0a4 4 0 1 0 -8 0ZM42 78a4 4 0 1 0 8 0a4 4 0 1 0 -8 0Z"/>
  </g>
</svg>
