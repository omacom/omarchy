<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Helium</title>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <rect id="tile" x="52" y="48" width="408" height="408" rx="78"/>
  </defs>
  <use href="#tile" fill="{{ icon_shadow }}" transform="translate(0 10)"/>
  <use href="#tile" fill="url(#main)"/>
  <path fill="{{ icon_paper }}" d="M256 99l29 21-12 104 83-63 33 14-4 36-95 41 95 41 4 36-33 14-83-63 12 104-29 21-29-21 12-104-83 63-33-14 4-36 95-41-95-41-4-36 33-14 83 63-12-104z"/>
</svg>
