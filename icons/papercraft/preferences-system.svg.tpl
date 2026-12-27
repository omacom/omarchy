<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Settings</title>
  <desc>A dark panel with three sliders, their tracks in the main color and one knob in the highlight, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The panel; one hard shadow, as Hype's slides. -->
    <rect x="84" y="84" width="344" height="344" rx="28" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="84" y="84" width="344" height="344" rx="28" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <g fill="none" stroke="{{ icon_edge }}" stroke-width="20" stroke-linecap="round"><path d="M136 164H376M136 256H376M136 348H376"/></g>
    <g fill="none" stroke="url(#main)" stroke-width="20" stroke-linecap="round"><path d="M136 164.5H310M136 256.5H200M136 348.5H264"/></g>
    <g fill="{{ icon_shadow }}" transform="translate(0 7)"><circle cx="310" cy="164" r="32"/><circle cx="200" cy="256" r="32"/><circle cx="264" cy="348" r="32"/></g>
    <circle cx="310" cy="164" r="32" fill="{{ icon_paper }}"/>
    <circle cx="200" cy="256" r="32" fill="{{ icon_mark }}"/>
    <circle cx="264" cy="348" r="32" fill="{{ icon_paper }}"/>
  </g>
</svg>
