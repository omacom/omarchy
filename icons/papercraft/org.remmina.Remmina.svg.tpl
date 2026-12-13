<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Remmina</title>
  <desc>A remote desktop seen from the front: a dark monitor on its stand, its screen in the main color showing the far machine's pale window, and a pointer in the highlight reaching in from outside, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The stand; one hard shadow per piece, as Hype's slides. -->
    <path d="M224 352H288L300 404H212Z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M224 352H288L300 404H212Z" fill="{{ icon_edge }}"/>
    <rect x="168" y="396" width="176" height="20" rx="10" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="168" y="396" width="176" height="20" rx="10" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <!-- The monitor, its screen showing the remote desktop. -->
    <rect x="68" y="96" width="376" height="264" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="68" y="96" width="376" height="264" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <rect x="88" y="116" width="336" height="224" rx="12" fill="url(#main)"/>
    <!-- The far machine's window. -->
    <rect x="124" y="148" width="208" height="148" rx="12" fill="{{ icon_shadow }}" transform="translate(0 6)"/>
    <rect x="124" y="148" width="208" height="148" rx="12" fill="{{ icon_paper }}"/>
    <rect x="124" y="148" width="208" height="28" rx="12" fill="{{ icon_edge }}"/>
    <rect x="124" y="164" width="208" height="12" fill="{{ icon_edge }}"/>
    <g fill="{{ icon_ink }}">
      <rect x="148" y="196" width="112" height="14" rx="7"/>
      <rect x="148" y="224" width="152" height="14" rx="7" opacity=".55"/>
      <rect x="148" y="252" width="88" height="14" rx="7" opacity=".55"/>
    </g>
    <!-- The pointer, reaching in from the local side. -->
    <path d="M348 236L348 336L372 312L390 352L410 343L392 304L426 302Z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M348 236L348 336L372 312L390 352L410 343L392 304L426 302Z" fill="{{ icon_mark }}" stroke="{{ icon_shadow }}" stroke-width="6" stroke-linejoin="round"/>
  </g>
</svg>
