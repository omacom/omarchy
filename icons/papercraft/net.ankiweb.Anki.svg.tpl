<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Anki</title>
  <desc>Two stars on a study card.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M22 5H78Q88 5 88 15V85Q88 95 78 95H22Q12 95 12 85V15Q12 5 22 5Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_edge }}" d="M14 36Q57 48 86 77V85Q86 93 76 93H23Q14 93 14 85Z"/>
    <path fill="{{ icon_paper }}" d="M49.9 40 52.5 56.6 68 63.1 52.9 70.7 51.5 87.5 39.7 75.5 23.3 79.4 31 64.4 22.3 50 38.9 52.7ZM70.5 14.2 73.1 23.2 81.9 26.1 74.2 31.3 74.1 40.6 66.7 34.9 57.9 37.7 61.1 28.9 55.7 21.4 65 21.7Z"/>
    <use href="#base" fill="none" stroke="{{ icon_edge }}" stroke-width="2" stroke-linejoin="round"/>
  </g>
</svg>
