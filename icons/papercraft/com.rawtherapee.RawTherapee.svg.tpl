<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>RawTherapee</title>
  <desc>A segmented color wheel.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="base" d="M0 50a50 50 0 1 0 100 0a50 50 0 1 0 -100 0Z"/>
  </defs>
  <g transform="translate(56 52) scale(4)">
    <use href="#base" fill="{{ icon_shadow }}" transform="translate(0 2.5)"/>
    <use href="#base" fill="url(#main)"/>
    <path fill="{{ icon_edge }}" d="M85.4 85.4A50 50 0 0 1 69.1 96.2L59.6 73.1A25 25 0 0 0 67.7 67.7Z"/>
    <path fill="{{ icon_edge }}" d="M69.1 96.2A50 50 0 0 1 50.0 100.0L50.0 75.0A25 25 0 0 0 59.6 73.1Z"/>
    <path fill="{{ icon_mark }}" d="M50.0 100.0A50 50 0 0 1 30.9 96.2L40.4 73.1A25 25 0 0 0 50.0 75.0Z"/>
    <path fill="{{ icon_mark }}" d="M30.9 96.2A50 50 0 0 1 14.6 85.4L32.3 67.7A25 25 0 0 0 40.4 73.1Z"/>
    <path fill="{{ icon_red }}" d="M14.6 85.4A50 50 0 0 1 3.8 69.1L26.9 59.6A25 25 0 0 0 32.3 67.7Z"/>
    <path fill="{{ icon_red }}" d="M3.8 69.1A50 50 0 0 1 0.0 50.0L25.0 50.0A25 25 0 0 0 26.9 59.6Z"/>
    <path fill="{{ icon_orange }}" d="M0.0 50.0A50 50 0 0 1 3.8 30.9L26.9 40.4A25 25 0 0 0 25.0 50.0Z"/>
    <path fill="{{ icon_orange }}" d="M3.8 30.9A50 50 0 0 1 14.6 14.6L32.3 32.3A25 25 0 0 0 26.9 40.4Z"/>
    <path fill="{{ icon_mark }}" d="M50.0 0.0A50 50 0 0 1 69.1 3.8L59.6 26.9A25 25 0 0 0 50.0 25.0Z"/>
    <path fill="{{ icon_mark }}" d="M69.1 3.8A50 50 0 0 1 85.4 14.6L67.7 32.3A25 25 0 0 0 59.6 26.9Z"/>
    <path fill="{{ icon_edge }}" d="M85.4 14.6A50 50 0 0 1 96.2 30.9L73.1 40.4A25 25 0 0 0 67.7 32.3Z"/>
    <path fill="{{ icon_edge }}" d="M96.2 30.9A50 50 0 0 1 100.0 50.0L75.0 50.0A25 25 0 0 0 73.1 40.4Z"/>
    <path fill="{{ icon_body }}" d="M25 50a25 25 0 1 0 50 0a25 25 0 1 0 -50 0Z"/>
    <use href="#base" fill="none" stroke="{{ icon_edge }}" stroke-width="2" stroke-linejoin="round"/>
  </g>
</svg>
