<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Hoocode</title>
  <desc>Hoocode's Hoo mark in a terminal window, as Herdr's ram, with hard shadows.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="logo" d="M4.596,8.344 A4.44,4.44 0 0 0 4.596,15.656 L5.004,15.064 A3.72,3.72 0 0 1 5.004,8.936 Z M4.8,8.64 m-0.36,0 a0.36,0.36 0 1,0 0.72,0 a0.36,0.36 0 1,0 -0.72,0 M4.8,15.36 m-0.36,0 a0.36,0.36 0 1,0 0.72,0 a0.36,0.36 0 1,0 -0.72,0 M19.404,8.344 A4.44,4.44 0 0 1 19.404,15.656 L18.996,15.064 A3.72,3.72 0 0 0 18.996,8.936 Z M19.2,8.64 m-0.36,0 a0.36,0.36 0 1,0 0.72,0 a0.36,0.36 0 1,0 -0.72,0 M19.2,15.36 m-0.36,0 a0.36,0.36 0 1,0 0.72,0 a0.36,0.36 0 1,0 -0.72,0 M4.26,12 A4.14,4.14 0 1 1 12.54,12 A4.14,4.14 0 1 1 4.26,12 M5.34,12 A3.06,3.06 0 1 0 11.46,12 A3.06,3.06 0 1 0 5.34,12 M11.46,12 A4.14,4.14 0 1 1 19.74,12 A4.14,4.14 0 1 1 11.46,12 M12.54,12 A3.06,3.06 0 1 0 18.66,12 A3.06,3.06 0 1 0 12.54,12 M12,10.68 L13.32,12 L12,13.32 L10.68,12 Z"/>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The window; one hard shadow, as Hype's slides. -->
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <g transform="translate(124 124) scale(11)">
      <use href="#logo" fill="{{ icon_shadow }}" transform="translate(0 0.7273)"/>
      <use href="#logo" fill="url(#main)"/>
    </g>
  </g>
</svg>
