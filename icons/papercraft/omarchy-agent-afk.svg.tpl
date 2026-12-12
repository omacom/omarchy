<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>AFK</title>
  <desc>AFK's tile with its prompt cut out, in the accent over a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <!-- The tile; one hard shadow, as Hype's slides. -->
  <g transform="translate(0 10)" fill="{{ icon_shadow }}">
    <path d="M174.00 110.00 H338.00 C373.35 110.00 402.00 138.65 402.00 174.00 V338.00 C402.00 373.35 373.35 402.00 338.00 402.00 H174.00 C138.65 402.00 110.00 373.35 110.00 338.00 V174.00 C110.00 138.65 138.65 110.00 174.00 110.00 Z"/>
  </g>
  <path d="M174.00 110.00 H338.00 C373.35 110.00 402.00 138.65 402.00 174.00 V338.00 C402.00 373.35 373.35 402.00 338.00 402.00 H174.00 C138.65 402.00 110.00 373.35 110.00 338.00 V174.00 C110.00 138.65 138.65 110.00 174.00 110.00 Z" fill="url(#main)"/>
  <!-- The prompt, in the neutral the set draws windows in, so it reads on the accent. -->
  <g fill="{{ icon_body }}">
    <path d="M166.36 188.14 L216.82 256.00 L166.36 323.86 L193.64 344.14 L259.18 256.00 L193.64 167.86 Z"/>
    <path d="M272.00 317.00 H330.00 V351.00 H272.00 Z"/>
  </g>
</svg>
