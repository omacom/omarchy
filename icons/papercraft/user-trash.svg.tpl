<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Trash</title>
  <desc>A bin seen from the front: a ribbed can in the main color under a lid with a handle in the highlight, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The can; one hard shadow, as Hype's slides. -->
    <path d="M120 176H392L370 408Q368 428 348 428H164Q144 428 142 408Z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M120 176H392L370 408Q368 428 348 428H164Q144 428 142 408Z" fill="url(#main)"/>
    <path d="M200 226L208 380M256 226V380M312 226L304 380" fill="none" stroke="{{ icon_shadow }}" stroke-width="18" stroke-linecap="round" opacity=".35"/>
    <!-- The lid and its handle. -->
    <path d="M206 132V108Q206 88 226 88H286Q306 88 306 108V132" fill="none" stroke="{{ icon_mark }}" stroke-width="22"/>
    <rect x="88" y="128" width="336" height="56" rx="20" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="88" y="128" width="336" height="56" rx="20" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
  </g>
</svg>
