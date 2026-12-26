<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>FreeCAD</title>
  <desc>An angular F against a partial gear.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M8 18L24 2H91V35L80 45L92 55L88 69H75L68 76L69 87L57 96L47 87L32 99H8Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_mark }}" d="M8 18L24 2H91L8 88Z"/>
    <path fill="{{ icon_paper }}" d="M24 19H75L62 35H40V48H59V63H40V83L24 98Z"/>
  </g>
</svg>
