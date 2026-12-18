<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>ZapZap</title>
  <desc>ZapZap's speech bubble in the main color with a pale lightning Z and a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The speech bubble; one hard shadow, as Hype's slides. -->
    <path d="M256 70C154 70 72 142 72 234C72 282 96 324 134 352L112 432L202 392C219 397 237 400 256 400C358 400 440 328 440 234S358 70 256 70Z" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <path d="M256 70C154 70 72 142 72 234C72 282 96 324 134 352L112 432L202 392C219 397 237 400 256 400C358 400 440 328 440 234S358 70 256 70Z" fill="url(#main)"/>
    <!-- The lightning Z. -->
    <path d="M304 132L178 258H244L210 356L338 220H270Z" fill="{{ icon_paper }}" stroke="{{ icon_paper }}" stroke-width="8" stroke-linejoin="round"/>
  </g>
</svg>
