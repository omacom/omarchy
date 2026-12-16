<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Bottles</title>
  <desc>Bottles' three bottles seen from the front: a broad juice bottle, a milk bottle and a ketchup bottle in the main color with pale labels and caps, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- Left juice bottle. -->
    <g transform="translate(0 8)" fill="{{ icon_shadow }}">
      <rect x="84" y="150" width="112" height="246" rx="38"/>
      <rect x="116" y="104" width="48" height="56" rx="10"/>
      <rect x="108" y="80" width="64" height="26" rx="9"/>
    </g>
    <rect x="84" y="150" width="112" height="246" rx="38" fill="url(#main)"/>
    <rect x="116" y="104" width="48" height="56" rx="10" fill="url(#main)"/>
    <rect x="108" y="80" width="64" height="26" rx="9" fill="{{ icon_paper }}"/>
    <rect x="104" y="220" width="72" height="78" rx="14" fill="{{ icon_paper }}"/>
    <circle cx="140" cy="254" r="13" fill="{{ icon_mark }}"/>
    <!-- Middle milk bottle. -->
    <g transform="translate(0 8)" fill="{{ icon_shadow }}">
      <rect x="206" y="140" width="104" height="256" rx="28"/>
      <rect x="232" y="100" width="52" height="44" rx="10"/>
      <rect x="226" y="76" width="64" height="26" rx="9"/>
    </g>
    <rect x="206" y="140" width="104" height="256" rx="28" fill="url(#main)"/>
    <rect x="232" y="100" width="52" height="44" rx="10" fill="url(#main)"/>
    <rect x="226" y="76" width="64" height="26" rx="9" fill="{{ icon_paper }}"/>
    <rect x="206" y="214" width="104" height="74" fill="{{ icon_paper }}"/>
    <circle cx="258" cy="238" r="12" fill="{{ icon_main }}"/>
    <!-- Right ketchup bottle. -->
    <g transform="translate(0 8)" fill="{{ icon_shadow }}">
      <rect x="322" y="176" width="100" height="220" rx="32"/>
      <rect x="350" y="112" width="44" height="70" rx="12"/>
      <rect x="346" y="86" width="52" height="28" rx="9"/>
    </g>
    <rect x="322" y="176" width="100" height="220" rx="32" fill="url(#main)"/>
    <rect x="350" y="112" width="44" height="70" rx="12" fill="url(#main)"/>
    <rect x="346" y="86" width="52" height="28" rx="9" fill="{{ icon_paper }}"/>
    <rect x="340" y="240" width="64" height="66" rx="12" fill="{{ icon_paper }}"/>
    <rect x="354" y="258" width="36" height="12" rx="6" fill="{{ icon_mark }}"/>
  </g>
</svg>
