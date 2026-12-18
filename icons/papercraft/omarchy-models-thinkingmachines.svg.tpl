<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Thinking Machines</title>
  <desc>Thinking Machines' mark in a terminal window, as the coding agents, with hard shadows.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="logo" d="M29.5 2A10.5 10.5 0 0 1 40 12.5V15A4 4 0 0 0 44 19H46.5A10.5 10.5 0 0 1 46.5 40H44A4 4 0 0 0 40 44V46.5A10.5 10.5 0 0 1 19 46.5V44A4 4 0 0 0 15 40H12.5A10.5 10.5 0 1 1 23 29.5V32A4 4 0 0 0 27 36H32A4 4 0 0 0 36 32V27A4 4 0 0 0 32 23H29.5A10.5 10.5 0 1 1 29.5 2Z"/>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The window; one hard shadow, as Hype's slides. -->
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <g transform="translate(131.749 131.749) scale(4.2119)">
      <use href="#logo" fill="{{ icon_shadow }}" transform="translate(0 1.8994)"/>
      <use href="#logo" fill="url(#main)"/>
    </g>
  </g>
</svg>
