<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Computer</title>
  <desc>A monitor on a stand seen from the front, its screen in the main color with a window in the highlight, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The stand. -->
    <path d="M222 350H290L302 416H210Z" fill="{{ icon_edge }}"/>
    <rect x="164" y="402" width="184" height="26" rx="13" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="164" y="402" width="184" height="26" rx="13" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <!-- The case; one hard shadow, as Hype's slides. -->
    <rect x="72" y="88" width="368" height="272" rx="24" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="72" y="88" width="368" height="272" rx="24" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <!-- The screen, and a window on it. -->
    <rect x="98" y="114" width="316" height="204" rx="12" fill="url(#main)"/>
    <rect x="132" y="146" width="168" height="116" rx="12" fill="{{ icon_shadow }}" transform="translate(0 7)"/>
    <rect x="132" y="146" width="168" height="116" rx="12" fill="{{ icon_paper }}"/>
    <rect x="132" y="146" width="168" height="30" rx="12" fill="{{ icon_mark }}"/>
    <rect x="152" y="196" width="104" height="14" rx="7" fill="{{ icon_ink }}"/>
    <rect x="152" y="224" width="72" height="14" rx="7" fill="{{ icon_ink }}" opacity=".55"/>
    <circle cx="256" cy="339" r="7" fill="{{ icon_mark }}"/>
  </g>
</svg>
