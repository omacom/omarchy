<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>NordVPN mountain mark</title>
  <desc>NordVPN's blue circular mark with the white mountain cut into its lower edge, on a transparent background with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The roundel; one hard shadow. -->
    <circle cx="256" cy="256" r="168" fill="{{ icon_shadow }}" transform="translate(0 10)"/>
    <circle cx="256" cy="256" r="168" fill="url(#main)"/>
    <!-- The paper-colored mountain cutout follows the roundel's lower edge. -->
    <path d="M114 344 201 219 229 257 255 176 311 260 322 219 399 344C390 374 355 401 322 413 300 422 277 424 256 424 235 424 212 422 190 413 157 401 123 374 114 344Z" fill="{{ icon_paper }}"/>
  </g>
</svg>
