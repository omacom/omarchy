<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>OpenCode</title>
  <desc>OpenCode's mark on its own, as ChatGPT's knot, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="logo" d="M16.195 5.695H7.805V18.305H16.195ZM20.391 22.5H3.609V1.5H20.391Z"/>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <g transform="translate(69.7143 69.7143) scale(15.5238)">
      <use href="#logo" fill="{{ icon_shadow }}" transform="translate(0 0.5153)"/>
      <use href="#logo" fill="url(#main)"/>
    </g>
  </g>
</svg>
