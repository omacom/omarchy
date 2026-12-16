<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Certilia</title>
  <desc>A certificate seen from the front: a pale page with a title bar in the main color, muted lines, and a highlighted seal with its ribbon, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The certificate page; one hard shadow, as Hype's slides. -->
    <rect x="110" y="68" width="292" height="368" rx="24" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="110" y="68" width="292" height="368" rx="24" fill="{{ icon_paper }}"/>
    <!-- Title and lines. -->
    <rect x="148" y="108" width="152" height="28" rx="14" fill="url(#main)"/>
    <g fill="{{ icon_ink }}">
      <rect x="148" y="164" width="212" height="14" rx="7"/>
      <rect x="148" y="194" width="172" height="14" rx="7" opacity=".65"/>
      <rect x="148" y="224" width="196" height="14" rx="7" opacity=".65"/>
    </g>
    <!-- The ribbon. -->
    <path d="M290 338L272 412L310 390L334 414L332 342Z" fill="{{ icon_mark }}" transform="translate(0 6)"/>
    <path d="M290 332L272 406L310 384L334 408L332 336Z" fill="{{ icon_mark }}"/>
    <!-- The seal. -->
    <circle cx="318" cy="306" r="54" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <circle cx="318" cy="306" r="54" fill="url(#main)"/>
    <path d="M294 306L310 322L342 288" fill="none" stroke="{{ icon_paper }}" stroke-width="16" stroke-linecap="round" stroke-linejoin="round"/>
  </g>
</svg>
