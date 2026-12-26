<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Ryujinx</title>
  <desc>Two controller halves surrounding a hash.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M29 0V86H19Q4 86 4 70V17Q4 0 21 0Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_mark }}" d="M71 100V14H81Q96 14 96 30V83Q96 100 79 100Z"/>
    <path stroke="{{ icon_mark }}" stroke-width="5" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M47 35L39 65M61 35L53 65M36 45H66M34 56H64"/>
  </g>
</svg>
