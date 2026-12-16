<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Arduino IDE</title>
  <desc>The Arduino infinity loop with a minus and a plus.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M50 40C18-1-22 55 14 74Q33 83 50 60Q69 83 86 74C122 55 82-1 50 40Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path stroke="{{ icon_body }}" stroke-width="20" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M50 50C34 24 8 27 8 50S34 76 50 50S92 27 92 50S66 76 50 50Z"/>
    <path stroke="url(#main)" stroke-width="10" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M50 50C34 24 8 27 8 50S34 76 50 50S92 27 92 50S66 76 50 50Z"/>
    <path stroke="url(#main)" stroke-width="5" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M19 50H33M67 50H81M74 43V57"/>
  </g>
</svg>
