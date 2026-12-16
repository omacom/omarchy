<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Boxes</title>
  <desc>A wireframe cube with eight corner nodes.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M8 8H92V92H8Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_body }}" d="M15 15H85V85H15Z"/>
    <path stroke="url(#main)" stroke-width="6" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M12 12L88 88M88 12L12 88"/>
    <path stroke="{{ icon_mark }}" stroke-width="7" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M32 32H68V68H32Z"/>
    <path fill="url(#main)" d="M36 36H64V64H36Z"/>
    <path fill="{{ icon_mark }}" d="M0 10a10 10 0 1 0 20 0a10 10 0 1 0 -20 0ZM0 90a10 10 0 1 0 20 0a10 10 0 1 0 -20 0ZM80 10a10 10 0 1 0 20 0a10 10 0 1 0 -20 0ZM80 90a10 10 0 1 0 20 0a10 10 0 1 0 -20 0Z"/>
    <use href="#base" fill="none" stroke="{{ icon_edge }}" stroke-width="2" stroke-linejoin="round"/>
  </g>
</svg>
