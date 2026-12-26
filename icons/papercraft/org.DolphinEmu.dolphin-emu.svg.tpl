<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Dolphin Emulator</title>
  <desc>A dolphin arcing above a wave.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M0 47Q12 14 58 26Q72 20 82 25L75 30Q93 42 100 76Q69 32 37 40L50 54Q36 54 29 42Q16 42 0 52Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_mark }}" d="M6 60Q54 27 84 74Q47 47 6 67Z"/>
  </g>
</svg>
