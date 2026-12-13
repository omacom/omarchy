<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>LibreOffice Math</title>
  <desc>A pale document page with a radical sign in the main color and a variable and formula bar in the highlight, each piece with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The page; one hard shadow, as Hype's slides. -->
    <rect x="100" y="76" width="312" height="360" rx="20" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="100" y="76" width="312" height="360" rx="20" fill="{{ icon_paper }}"/>
    <!-- Square-root radical. -->
    <path d="M140 246L176 246L208 326L252 162H366" fill="none" stroke="{{ icon_shadow }}" stroke-width="28" stroke-linecap="round" stroke-linejoin="round" transform="translate(0 7)"/>
    <path d="M140 246L176 246L208 326L252 162H366" fill="none" stroke="url(#main)" stroke-width="28" stroke-linecap="round" stroke-linejoin="round"/>
    <!-- x inside the radical, in the highlight. -->
    <path d="M276 226L346 312M346 226L276 312" fill="none" stroke="{{ icon_shadow }}" stroke-width="26" stroke-linecap="round" transform="translate(0 7)"/>
    <path d="M276 226L346 312M346 226L276 312" fill="none" stroke="{{ icon_mark }}" stroke-width="26" stroke-linecap="round"/>
    <!-- Formula bars below. -->
    <rect x="148" y="366" width="216" height="16" rx="8" fill="{{ icon_ink }}" opacity=".55"/>
  </g>
</svg>
