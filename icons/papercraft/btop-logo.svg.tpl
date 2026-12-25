<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Activity Monitor</title>
  <desc>An activity pulse with a live highlight dot on its own, for the titlebar of Activity Monitor.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <path d="M82 262H144L204 118L274 394L328 262H344" fill="none" stroke="url(#main)" stroke-width="56" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="426" cy="262" r="32" fill="{{ icon_mark }}"/>
</svg>
