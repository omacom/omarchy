<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>greycard</title>
  <desc>Three grey cards fanned out on a dark tile in the body color: the back one dark, the middle pale and the front muted, each with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The tile's hard shadow, then the tile. -->
    <rect x="76" y="76" width="360" height="360" rx="77" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <g transform="translate(256 256) scale(.8036) translate(-256 -256)">
      <rect x="32" y="32" width="448" height="448" rx="96" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="5"/>
      <!-- The three cards, at the original fan's centred coordinates. -->
      <g transform="translate(33.6 -73.2)">
        <!-- Back card. -->
        <g transform="rotate(-36 300 456)">
          <rect x="220" y="166" width="160" height="290" rx="14" fill="{{ icon_shadow }}" stroke="{{ icon_paper }}" stroke-opacity=".25" stroke-width="4"/>
        </g>
        <!-- Middle card, pale. -->
        <g transform="rotate(-18 300 456)">
          <rect x="220" y="166" width="160" height="290" rx="14" fill="{{ icon_shadow }}" transform="translate(0 7)"/>
          <rect x="220" y="166" width="160" height="290" rx="14" fill="{{ icon_paper }}"/>
        </g>
        <!-- Front card, muted. -->
        <rect x="220" y="166" width="160" height="290" rx="14" fill="{{ icon_shadow }}" transform="translate(0 7)"/>
        <rect x="220" y="166" width="160" height="290" rx="14" fill="{{ icon_ink }}"/>
      </g>
    </g>
  </g>
</svg>
