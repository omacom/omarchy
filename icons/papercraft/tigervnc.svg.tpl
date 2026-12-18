<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>TigerVNC</title>
  <desc>A tiger eye framed by stripes.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M4 12H96V96H4Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_body }}" d="M5 18Q24 4 45 10L32 27L30 16ZM46 13L39 30L57 4Q75 2 94 18L63 13L51 32ZM16 49Q37 51 54 36Q74 23 95 39Q80 40 65 56Q40 83 16 49ZM13 68Q57 96 87 61Q61 113 13 68Z"/>
    <path fill="url(#main)" d="M29 52Q48 50 57 42Q66 35 78 38Q63 45 58 54Q43 67 29 52Z"/>
    <path fill="{{ icon_body }}" d="M41 51a7 7 0 1 0 14 0a7 7 0 1 0 -14 0Z"/>
    <use href="#base" fill="none" stroke="{{ icon_edge }}" stroke-width="2" stroke-linejoin="round"/>
  </g>
</svg>
