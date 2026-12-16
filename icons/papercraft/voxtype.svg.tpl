<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Voxtype</title>
  <desc>A microphone in the main color with a pale capsule glint, sound-wave accents in the highlight and a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- Sound-wave accents. -->
    <g fill="none" stroke="{{ icon_mark }}" stroke-width="14" stroke-linecap="round">
      <path d="M136 148Q110 194 136 240"/>
      <path d="M376 148Q402 194 376 240"/>
      <path d="M100 126Q62 194 100 262" opacity=".65"/>
      <path d="M412 126Q450 194 412 262" opacity=".65"/>
    </g>
    <!-- The microphone; one hard shadow, as Hype's slides. -->
    <g transform="translate(0 8)" fill="{{ icon_shadow }}">
      <rect x="204" y="92" width="104" height="178" rx="52"/>
      <rect x="242" y="360" width="28" height="58" rx="10"/>
      <rect x="180" y="404" width="152" height="28" rx="14"/>
    </g>
    <path d="M160 242V282A96 96 0 0 0 352 282V242" fill="none" stroke="{{ icon_shadow }}" stroke-width="30" stroke-linecap="round" transform="translate(0 8)"/>
    <rect x="204" y="92" width="104" height="178" rx="52" fill="url(#main)"/>
    <rect x="224" y="112" width="28" height="96" rx="14" fill="{{ icon_paper }}" opacity=".55"/>
    <path d="M160 242V282A96 96 0 0 0 352 282V242" fill="none" stroke="url(#main)" stroke-width="30" stroke-linecap="round"/>
    <rect x="242" y="360" width="28" height="58" rx="10" fill="url(#main)"/>
    <rect x="180" y="404" width="152" height="28" rx="14" fill="url(#main)"/>
  </g>
</svg>
