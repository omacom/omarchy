<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Music</title>
  <desc>A pair of eighth notes cut from paper in pixels, joined by a beam, in the main color with a hard shadow, on a transparent background.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -252)">
    <!-- The notes on a grid of 30 unit pixels, with the shadow 8 units below them. A thin round stroke softens the corners of the paper. -->
    <g transform="translate(16 31) scale(30)" stroke-width="0.25" stroke-linejoin="round">
      <path d="M6 3h7v1h-7zM6 4h7v1h-7zM6 5h1v1h-1zM12 5h1v1h-1zM6 6h1v1h-1zM12 6h1v1h-1zM6 7h1v1h-1zM12 7h1v1h-1zM6 8h1v1h-1zM9 8h4v1h-4zM3 9h4v1h-4zM9 9h4v1h-4zM3 10h4v1h-4zM9 10h4v1h-4zM3 11h4v1h-4z" fill="{{ icon_shadow }}" stroke="{{ icon_shadow }}"/>
    </g>
    <g transform="translate(16 23) scale(30)" stroke-width="0.25" stroke-linejoin="round">
      <path d="M6 3h7v1h-7zM6 4h7v1h-7zM6 5h1v1h-1zM12 5h1v1h-1zM6 6h1v1h-1zM12 6h1v1h-1zM6 7h1v1h-1zM12 7h1v1h-1zM6 8h1v1h-1zM9 8h4v1h-4zM3 9h4v1h-4zM9 9h4v1h-4zM3 10h4v1h-4zM9 10h4v1h-4zM3 11h4v1h-4z" fill="url(#main)" stroke="url(#main)"/>
    </g>
  </g>
</svg>
