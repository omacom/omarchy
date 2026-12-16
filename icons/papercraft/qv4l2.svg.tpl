<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Qt V4L2 test Utility</title>
  <desc>A test console seen from the front: a dark window with a pale screen of color bars and three control sliders beneath, each with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The window; one hard shadow, as Hype's slides. -->
    <rect x="72" y="92" width="368" height="328" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="72" y="92" width="368" height="328" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <!-- The test-pattern screen. -->
    <rect x="96" y="118" width="320" height="164" rx="14" fill="{{ icon_paper }}"/>
    <g>
      <rect x="112" y="136" width="42" height="128" rx="8" fill="{{ icon_main }}"/>
      <rect x="162" y="136" width="42" height="128" rx="8" fill="{{ icon_mark }}"/>
      <rect x="212" y="136" width="42" height="128" rx="8" fill="{{ icon_main }}" opacity=".6"/>
      <rect x="262" y="136" width="42" height="128" rx="8" fill="{{ icon_ink }}"/>
      <rect x="312" y="136" width="42" height="128" rx="8" fill="{{ icon_shadow }}"/>
      <rect x="362" y="136" width="38" height="128" rx="8" fill="{{ icon_main_end }}"/>
    </g>
    <!-- The control sliders. -->
    <g>
      <rect x="108" y="310" width="296" height="14" rx="7" fill="{{ icon_edge }}"/>
      <circle cx="198" cy="317" r="20" fill="{{ icon_main }}"/>
      <rect x="108" y="348" width="296" height="14" rx="7" fill="{{ icon_edge }}"/>
      <circle cx="330" cy="355" r="20" fill="{{ icon_mark }}"/>
      <rect x="108" y="386" width="296" height="14" rx="7" fill="{{ icon_edge }}"/>
      <circle cx="258" cy="393" r="20" fill="{{ icon_paper }}"/>
    </g>
  </g>
</svg>
