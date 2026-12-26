<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Solaar</title>
  <desc>A six-spoke sun on a rounded tile.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M21 0H79q21 0 21 21V79q0 21 -21 21H21Q0 100 0 79V21Q0 0 21 0Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path stroke="{{ icon_body }}" stroke-width="13" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M16 50H84M33 20L67 80M33 80L67 20"/>
    <path fill="{{ icon_body }}" d="M27 50a23 23 0 1 0 46 0a23 23 0 1 0 -46 0Z"/>
    <path fill="url(#main)" d="M38 50a12 12 0 1 0 24 0a12 12 0 1 0 -24 0Z"/>
  </g>
</svg>
