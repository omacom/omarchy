<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>uuctl</title>
  <desc>A system gear in the main color with a dark hub and highlighted teeth, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The gear; one hard shadow, as Hype's slides. -->
    <g transform="translate(0 8)" fill="{{ icon_shadow }}">
      <circle cx="256" cy="256" r="138"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(0 256 256)"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(45 256 256)"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(90 256 256)"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(135 256 256)"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(180 256 256)"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(225 256 256)"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(270 256 256)"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(315 256 256)"/>
    </g>
    <g fill="url(#main)">
      <circle cx="256" cy="256" r="138"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(0 256 256)"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(45 256 256)"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(90 256 256)"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(135 256 256)"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(180 256 256)"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(225 256 256)"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(270 256 256)"/>
      <rect x="230" y="54" width="52" height="78" rx="16" transform="rotate(315 256 256)"/>
    </g>
    <circle cx="256" cy="256" r="58" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="4"/>
    <circle cx="256" cy="256" r="22" fill="{{ icon_mark }}"/>
  </g>
</svg>
