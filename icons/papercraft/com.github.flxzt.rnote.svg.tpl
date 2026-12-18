<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Rnote</title>
  <desc>A notebook with a looping ink stroke.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M18 6H89V87L81 95H18Q9 95 9 86V15Q9 6 18 6Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_paper }}" d="M26 6H89V86H26Z"/>
    <path fill="{{ icon_mark }}" d="M31 6H35V86H31Z"/>
    <path stroke="url(#main)" stroke-width="9" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M71 25C44 15 36 55 58 45S81 53 65 58Q54 63 72 70"/>
    <use href="#base" fill="none" stroke="{{ icon_edge }}" stroke-width="2" stroke-linejoin="round"/>
  </g>
</svg>
