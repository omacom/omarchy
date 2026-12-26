<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Limine Snapper Restore</title>
  <desc>A dark snapshot plate with a counter-clockwise restore arrow in the main color and a clock hand in the highlight, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The plate; one hard shadow, as Hype's slides. -->
    <rect x="84" y="84" width="344" height="344" rx="54" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="84" y="84" width="344" height="344" rx="54" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <!-- Restore arc and arrowhead. -->
    <g fill="none" stroke="{{ icon_shadow }}" stroke-width="34" stroke-linecap="round" stroke-linejoin="round" transform="translate(0 8)">
      <path d="M164 218A102 102 0 1 1 174 316"/>
      <path d="M148 156V224H216"/>
    </g>
    <g fill="none" stroke="url(#main)" stroke-width="34" stroke-linecap="round" stroke-linejoin="round">
      <path d="M164 218A102 102 0 1 1 174 316"/>
      <path d="M148 156V224H216"/>
    </g>
    <!-- Clock hands in highlight. -->
    <path d="M256 204V260L298 286" fill="none" stroke="{{ icon_shadow }}" stroke-width="26" stroke-linecap="round" stroke-linejoin="round" transform="translate(0 6)"/>
    <path d="M256 204V260L298 286" fill="none" stroke="{{ icon_mark }}" stroke-width="26" stroke-linecap="round" stroke-linejoin="round"/>
  </g>
</svg>
