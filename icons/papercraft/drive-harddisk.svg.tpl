<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Hard Disk</title>
  <desc>A drive lying flat, seen from a little above: a face in the main color over a dark front with a status light, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The front; one hard shadow, as Hype's slides. -->
    <rect x="72" y="244" width="368" height="136" rx="24" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <!-- The top, running away from it. -->
    <path d="M132 132H380Q394 132 400 145L440 268H72L112 145Q118 132 132 132Z" fill="url(#main)"/>
    <path d="M164 166H348" stroke="{{ icon_shadow }}" stroke-width="14" stroke-linecap="round" opacity=".35"/>
    <rect x="72" y="244" width="368" height="136" rx="24" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <rect x="108" y="284" width="136" height="16" rx="8" fill="{{ icon_ink }}"/>
    <rect x="108" y="320" width="88" height="16" rx="8" fill="{{ icon_ink }}" opacity=".55"/>
    <circle cx="384" cy="312" r="20" fill="{{ icon_shadow }}" transform="translate(0 5)"/>
    <circle cx="384" cy="312" r="20" fill="{{ icon_mark }}"/>
  </g>
</svg>
