<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>LINE</title>
  <desc>A speech bubble enclosing the LINE wordmark.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M50 4C22 4 0 21 0 42C0 62 18 77 42 80Q47 81 43 92Q42 98 50 94C78 77 100 62 100 42C100 21 78 4 50 4Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path stroke="{{ icon_body }}" stroke-width="5" stroke-linecap="round" stroke-linejoin="round" fill="none" d="M18 33V51H28M36 33V51M46 51V33L60 51V33M81 33H70V51H81M70 42H79"/>
  </g>
</svg>
