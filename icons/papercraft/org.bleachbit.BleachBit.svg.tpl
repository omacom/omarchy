<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>BleachBit</title>
  <desc>A broom sweeping across a drive.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M14 17H85L96 58V86H4V58Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_edge }}" d="M9 61H91V80H9Z"/>
    <path stroke="{{ icon_paper }}" stroke-width="5" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M67 71H81"/>
    <path stroke="{{ icon_orange }}" stroke-width="13" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M18 9L53 60"/>
    <path fill="{{ icon_mark }}" d="M32 48L51 33Q65 57 93 68Q79 92 49 96Q46 73 32 48Z"/>
    <path stroke="{{ icon_paper }}" stroke-width="8" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M29 51L53 34"/>
    <path stroke="{{ icon_contrast }}" stroke-width="3" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M50 55L68 84M60 53L80 76"/>
    <use href="#base" fill="none" stroke="{{ icon_edge }}" stroke-width="2" stroke-linejoin="round"/>
  </g>
</svg>
