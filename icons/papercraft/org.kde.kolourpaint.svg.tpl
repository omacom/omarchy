<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>KolourPaint</title>
  <desc>A brush above three drops of paint.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M2 4Q36 2 33 24L49 35Q106 81 92 91Q81 101 34 47L23 31Q10 31 2 4Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_mark }}" d="M2 4Q36 2 33 24L23 31Q10 31 2 4Z"/>
    <path fill="{{ icon_mark }}" d="M23 31L33 24L48 36L35 49Z"/>
    <path fill="{{ icon_mark }}" d="M11 63q19 30 0 30q-19 0 0-30Z"/>
    <path fill="url(#main)" d="M36 63q19 30 0 30q-19 0 0-30Z"/>
    <path fill="{{ icon_red }}" d="M61 63q19 30 0 30q-19 0 0-30Z"/>
  </g>
</svg>
