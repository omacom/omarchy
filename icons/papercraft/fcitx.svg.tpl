<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Fcitx 5 Configuration</title>
  <desc>A compact keyboard seen from the front: a dark frame with pale keycaps, a wide spacebar in the main color, and a language key in the highlight, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The keyboard; one hard shadow, as Hype's slides. -->
    <rect x="68" y="128" width="376" height="256" rx="28" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="68" y="128" width="376" height="256" rx="28" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <!-- Top and middle key rows. -->
    <g fill="{{ icon_shadow }}" transform="translate(0 5)">
      <rect x="102" y="164" width="52" height="48" rx="11"/>
      <rect x="168" y="164" width="52" height="48" rx="11"/>
      <rect x="234" y="164" width="52" height="48" rx="11"/>
      <rect x="300" y="164" width="52" height="48" rx="11"/>
      <rect x="366" y="164" width="44" height="48" rx="11"/>
      <rect x="102" y="226" width="66" height="48" rx="11"/>
      <rect x="182" y="226" width="52" height="48" rx="11"/>
      <rect x="248" y="226" width="52" height="48" rx="11"/>
      <rect x="314" y="226" width="96" height="48" rx="11"/>
      <rect x="102" y="290" width="66" height="48" rx="11"/>
      <rect x="182" y="290" width="148" height="48" rx="11"/>
      <rect x="344" y="290" width="66" height="48" rx="11"/>
    </g>
    <g fill="{{ icon_paper }}">
      <rect x="102" y="164" width="52" height="48" rx="11"/>
      <rect x="168" y="164" width="52" height="48" rx="11"/>
      <rect x="234" y="164" width="52" height="48" rx="11"/>
      <rect x="300" y="164" width="52" height="48" rx="11"/>
      <rect x="366" y="164" width="44" height="48" rx="11"/>
      <rect x="102" y="226" width="66" height="48" rx="11"/>
      <rect x="182" y="226" width="52" height="48" rx="11"/>
      <rect x="248" y="226" width="52" height="48" rx="11"/>
      <rect x="314" y="226" width="96" height="48" rx="11"/>
      <rect x="344" y="290" width="66" height="48" rx="11"/>
    </g>
    <!-- Language switcher key in highlight, spacebar in main color. -->
    <rect x="102" y="290" width="66" height="48" rx="11" fill="{{ icon_mark }}"/>
    <rect x="182" y="290" width="148" height="48" rx="11" fill="url(#main)"/>
  </g>
</svg>
