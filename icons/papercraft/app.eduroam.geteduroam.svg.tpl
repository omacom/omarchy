<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>geteduroam</title>
  <desc>A heart formed by wireless signals.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M50 95L9 55C-17 28 18-12 50 16C82-12 117 28 91 55Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path stroke="{{ icon_body }}" stroke-width="6" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M12 44Q28 20 50 37Q72 20 88 44M24 56Q36 41 50 52Q64 41 76 56M37 70Q50 59 63 70"/>
    <path fill="{{ icon_paper }}" d="M45 79a5 5 0 1 0 10 0a5 5 0 1 0 -10 0Z"/>
  </g>
</svg>
