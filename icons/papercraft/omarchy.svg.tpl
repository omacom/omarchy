<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Omarchy</title>
  <desc>Omarchy's square maze mark in the theme's main color, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <g transform="translate(88 88) scale(22.4)">
      <path d="M0 0H15V15H9V14H14V1H8V3H3V12H12V3H11V2H13V13H8V15H0ZM1 1V7H2V2H7V1ZM2 8H1V14H7V13H2Z" fill="{{ icon_shadow }}" transform="translate(0 .38)"/>
      <path d="M0 0H15V15H9V14H14V1H8V3H3V12H12V3H11V2H13V13H8V15H0ZM1 1V7H2V2H7V1ZM2 8H1V14H7V13H2Z" fill="url(#main)"/>
    </g>
  </g>
</svg>
