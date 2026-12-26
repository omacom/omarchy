<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>VSCodium</title>
  <desc>VSCodium's coral in the theme's colors, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="logo" d="M46 11C42-1 53-2 57 4Q61 10 64 16Q70 7 82 7C90 7 90 19 82 19C69 19 69 26 70 39Q72 51 66.5 65C79 63 81 55 80.5 40C80 32 92 31 93 39Q93.5 50 89 60L94 59.6C102 59.6 102 72 94 72C70 72 56 80 56 94C56 101 40 101 40 94C40 82 20 85 12 77Q0 68 0 48C0 40 12 40 12 48Q12 60 18.5 66C18 49 34 37 16 23C9 18 16 7 24 13Q41 26 36.5 42Q42 40 48 40C56 40 56 52 48 52C31 52 25 72 37 72C58 72 67 43 46 11Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#logo" fill="{{ icon_shadow }}" transform="translate(0 2.4)"/>
    <use href="#logo" fill="url(#main)"/>
  </g>
</svg>
