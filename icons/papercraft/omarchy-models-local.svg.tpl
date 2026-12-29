<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Local Model</title>
  <desc>A processor chip in a terminal window, as the coding agents, with hard shadows.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="logo" fill-rule="evenodd" d="M24 4h4v8h-4zM36 4h4v8h-4zM24 52h4v8h-4zM36 52h4v8h-4zM4 24h8v4H4zM4 36h8v4H4zM52 24h8v4h-8zM52 36h8v4h-8zM18 12h28a6 6 0 0 1 6 6v28a6 6 0 0 1-6 6H18a6 6 0 0 1-6-6V18a6 6 0 0 1 6-6zM22 22v20h20V22z"/>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The window; one hard shadow, as Hype's slides. -->
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <g transform="translate(123.4286 123.4286) scale(4.1429)">
      <use href="#logo" fill="{{ icon_shadow }}" transform="translate(0 1.931)"/>
      <use href="#logo" fill="url(#main)"/>
    </g>
  </g>
</svg>
