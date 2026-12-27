<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Gmail</title>
  <desc>Gmail's logo in the theme's colors: its M-shaped envelope in the main color over a pale letter, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The logo's own drawing, on its 24 unit square. -->
    <g transform="translate(88 88) scale(14)">
      <!-- Its silhouette, as one hard shadow, as Hype's slides. -->
      <g fill="{{ icon_shadow }}" transform="translate(0 .6)">
        <path d="M24 5.457v13.909c0 .904-.732 1.636-1.636 1.636h-3.819V11.730L12 16.640l-6.545-4.910v9.273H1.636A1.636 1.636 0 0 1 0 19.366V5.457c0-2.023 2.309-3.178 3.927-1.964L5.455 4.640 12 9.548l6.545-4.910 1.528-1.145C21.690 2.280 24 3.434 24 5.457z"/>
        <path d="M5 11.400L12 16.640l7-5.240v9.602H5z"/>
      </g>
      <!-- What the logo leaves open, pale. -->
      <g fill="{{ icon_paper }}">
        <path d="M5 11.400L12 16.640l7-5.240v9.602H5z"/>
      </g>
      <!-- The logo's body. -->
      <path d="M24 5.457v13.909c0 .904-.732 1.636-1.636 1.636h-3.819V11.730L12 16.640l-6.545-4.910v9.273H1.636A1.636 1.636 0 0 1 0 19.366V5.457c0-2.023 2.309-3.178 3.927-1.964L5.455 4.640 12 9.548l6.545-4.910 1.528-1.145C21.690 2.280 24 3.434 24 5.457z" fill="url(#main)"/>
    </g>
  </g>
</svg>
