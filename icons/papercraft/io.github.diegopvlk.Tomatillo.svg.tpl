<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Tomatillo</title>
  <desc>A kitchen timer with a triangular pointer.</desc>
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
    <path fill="{{ icon_edge }}" d="M1 39Q50 51 99 39V47Q50 59 1 47Z"/>
    <path fill="{{ icon_body }}" d="M34 24H66L50 40Z"/>
    <path stroke="{{ icon_body }}" stroke-width="5" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M18 57V61M34 59V65M50 60V72M66 59V65M82 57V61"/>
  </g>
</svg>
