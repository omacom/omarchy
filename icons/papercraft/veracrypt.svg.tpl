<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>VeraCrypt</title>
  <desc>VeraCrypt's hexagon badge in the main color carrying a pale VC monogram, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The hexagon; one hard shadow, as Hype's slides. -->
    <path d="M256 56L428 156V356L256 456L84 356V156Z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M256 56L428 156V356L256 456L84 356V156Z" fill="url(#main)"/>
    <!-- The VC monogram. -->
    <path d="M170 194L218 322L266 194" fill="none" stroke="{{ icon_paper }}" stroke-width="28" stroke-linecap="round" stroke-linejoin="round"/>
    <path d="M356 210C330 180 294 198 294 258C294 318 330 336 356 306" fill="none" stroke="{{ icon_paper }}" stroke-width="28" stroke-linecap="round"/>
  </g>
</svg>
