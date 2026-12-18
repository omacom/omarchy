<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Qt Settings</title>
  <desc>A settings panel seen from the front: a dark rounded panel with three pale slider tracks and knobs in the main color, highlight and paper, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The panel; one hard shadow, as Hype's slides. -->
    <rect x="76" y="100" width="360" height="312" rx="34" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="100" width="360" height="312" rx="34" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="4"/>
    <!-- The three sliders. -->
    <rect x="126" y="176" width="260" height="18" rx="9" fill="{{ icon_edge }}"/>
    <rect x="126" y="176" width="92" height="18" rx="9" fill="url(#main)"/>
    <circle cx="218" cy="185" r="26" fill="{{ icon_shadow }}" transform="translate(0 5)"/>
    <circle cx="218" cy="185" r="26" fill="url(#main)"/>
    <rect x="126" y="252" width="260" height="18" rx="9" fill="{{ icon_edge }}"/>
    <rect x="126" y="252" width="196" height="18" rx="9" fill="{{ icon_mark }}"/>
    <circle cx="322" cy="261" r="26" fill="{{ icon_shadow }}" transform="translate(0 5)"/>
    <circle cx="322" cy="261" r="26" fill="{{ icon_mark }}"/>
    <rect x="126" y="328" width="260" height="18" rx="9" fill="{{ icon_edge }}"/>
    <rect x="126" y="328" width="144" height="18" rx="9" fill="{{ icon_paper }}"/>
    <circle cx="270" cy="337" r="26" fill="{{ icon_shadow }}" transform="translate(0 5)"/>
    <circle cx="270" cy="337" r="26" fill="{{ icon_paper }}"/>
  </g>
</svg>
