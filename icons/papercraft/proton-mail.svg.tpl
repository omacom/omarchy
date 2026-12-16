<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Proton Mail</title>
  <desc>A folded envelope with a deep V.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M0 12Q0 8 4 11L44 43Q50 48 56 43L96 11Q100 8 100 12V80Q100 90 90 90H10Q0 90 0 80Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_edge }}" d="M0 12Q0 8 4 11L44 43Q50 48 56 43L70 32L43 60Q38 65 32 60L0 34Z"/>
    <path fill="{{ icon_mark }}" d="M78 25L96 11Q100 8 100 12V80Q100 90 90 90H78Z"/>
    <use href="#base" fill="none" stroke="{{ icon_edge }}" stroke-width="2" stroke-linejoin="round"/>
  </g>
</svg>
