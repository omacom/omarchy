<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Zathura</title>
  <desc>A handwritten hash on a disc.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M0 50a50 50 0 1 0 100 0a50 50 0 1 0 -100 0Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path stroke="{{ icon_body }}" stroke-width="10" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M32 24Q36 56 32 79M64 16Q60 46 65 84M21 41Q46 35 81 34M16 64Q43 61 84 60"/>
  </g>
</svg>
