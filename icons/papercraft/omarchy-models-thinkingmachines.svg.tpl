<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Thinking Machines</title>
  <desc>Thinking Machines' mark in a terminal window, as the coding agents, with hard shadows.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="logo" d="M27 2H32V3H34V4H36V5H37V6H38V8H39V10H40V16H41V18H43V19H49V20H51V21H53V22H54V23H55V25H56V27H57V32H56V34H55V36H54V37H53V38H51V39H49V40H43V41H41V43H40V49H39V51H38V53H37V54H36V55H34V56H32V57H27V56H25V55H23V54H22V53H21V51H20V49H19V43H18V41H16V40H10V39H8V38H6V37H5V36H4V34H3V32H2V27H3V25H4V23H5V22H6V21H8V20H10V19H15V20H17V21H19V22H20V23H21V25H22V27H23V33H24V35H26V36H33V35H35V33H36V26H35V24H33V23H27V22H25V21H23V20H22V19H21V17H20V15H19V10H20V8H21V6H22V5H23V4H25V3H27Z"/>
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
