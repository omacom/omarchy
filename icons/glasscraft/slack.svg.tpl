<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Slack</title>
  <desc>Slack on a theme-adaptive frosted glass squircle tile.</desc>
  <defs>
    <path id="g_squircle" d="M470.00 250.00C470.00 279.43 469.74 318.48 469.20 338.29C468.67 358.11 467.87 360.13 466.80 368.90C465.72 377.68 464.39 384.37 462.76 390.94C461.13 397.51 459.23 403.06 457.03 408.32C454.82 413.57 452.34 418.17 449.51 422.46C446.68 426.75 443.57 430.56 440.07 434.07C436.56 437.57 432.75 440.68 428.46 443.51C424.17 446.34 419.57 448.82 414.32 451.03C409.06 453.23 403.51 455.13 396.94 456.76C390.37 458.39 383.68 459.72 374.90 460.80C366.13 461.87 364.11 462.67 344.29 463.20C324.48 463.74 285.43 464.00 256.00 464.00C226.57 464.00 187.52 463.74 167.71 463.20C147.89 462.67 145.87 461.87 137.10 460.80C128.32 459.72 121.63 458.39 115.06 456.76C108.49 455.13 102.94 453.23 97.68 451.03C92.43 448.82 87.83 446.34 83.54 443.51C79.25 440.68 75.44 437.57 71.93 434.07C68.43 430.56 65.32 426.75 62.49 422.46C59.66 418.17 57.18 413.57 54.97 408.32C52.77 403.06 50.87 397.51 49.24 390.94C47.61 384.37 46.28 377.68 45.20 368.90C44.13 360.13 43.33 358.11 42.80 338.29C42.26 318.48 42.00 279.43 42.00 250.00C42.00 220.57 42.26 181.52 42.80 161.71C43.33 141.89 44.13 139.87 45.20 131.10C46.28 122.32 47.61 115.63 49.24 109.06C50.87 102.49 52.77 96.94 54.97 91.68C57.18 86.43 59.66 81.83 62.49 77.54C65.32 73.25 68.43 69.44 71.93 65.93C75.44 62.43 79.25 59.32 83.54 56.49C87.83 53.66 92.43 51.18 97.68 48.97C102.94 46.77 108.49 44.87 115.06 43.24C121.63 41.61 128.32 40.28 137.10 39.20C145.87 38.13 147.89 37.33 167.71 36.80C187.52 36.26 226.57 36.00 256.00 36.00C285.43 36.00 324.48 36.26 344.29 36.80C364.11 37.33 366.13 38.13 374.90 39.20C383.68 40.28 390.37 41.61 396.94 43.24C403.51 44.87 409.06 46.77 414.32 48.97C419.57 51.18 424.17 53.66 428.46 56.49C432.75 59.32 436.56 62.43 440.07 65.93C443.57 69.44 446.68 73.25 449.51 77.54C452.34 81.83 454.82 86.43 457.03 91.68C459.23 96.94 461.13 102.49 462.76 109.06C464.39 115.63 465.72 122.32 466.80 131.10C467.87 139.87 468.67 141.89 469.20 161.71C469.74 181.52 470.00 220.57 470.00 250.00Z"/>
    <clipPath id="g_clip">
      <use href="#g_squircle"/>
    </clipPath>

    <!-- Frosted glass body gradient -->
    <linearGradient id="g_base" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%" stop-color="{{ icon_body }}" stop-opacity="0.90"/>
      <stop offset="55%" stop-color="{{ icon_body }}" stop-opacity="0.88"/>
      <stop offset="100%" stop-color="{{ icon_shadow }}" stop-opacity="0.94"/>
    </linearGradient>

    <!-- Elevated frosted surface mist so tile lifts crisply off dark and light backgrounds -->
    <linearGradient id="g_frost" x1="0.1" y1="0" x2="0.9" y2="1">
      <stop offset="0%" stop-color="{{ icon_paper }}" stop-opacity="0.20"/>
      <stop offset="32%" stop-color="{{ icon_edge }}" stop-opacity="0.32"/>
      <stop offset="72%" stop-color="{{ icon_edge }}" stop-opacity="0.16"/>
      <stop offset="100%" stop-color="{{ icon_mark }}" stop-opacity="0.18"/>
    </linearGradient>

    <!-- Luminous inner backlight halo behind the centered glyph -->
    <radialGradient id="g_glow" cx="50%" cy="49%" r="48%">
      <stop offset="0%" stop-color="{{ icon_main }}" stop-opacity="0.36"/>
      <stop offset="46%" stop-color="{{ icon_main_end }}" stop-opacity="0.16"/>
      <stop offset="78%" stop-color="{{ icon_mark }}" stop-opacity="0.06"/>
      <stop offset="100%" stop-color="{{ icon_main }}" stop-opacity="0"/>
    </radialGradient>

    <!-- Curved top glass sheen -->
    <linearGradient id="g_sheen" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="{{ icon_paper }}" stop-opacity="0.28"/>
      <stop offset="55%" stop-color="{{ icon_paper }}" stop-opacity="0.06"/>
      <stop offset="100%" stop-color="{{ icon_paper }}" stop-opacity="0"/>
    </linearGradient>

    <!-- Diagonal glass reflection band -->
    <linearGradient id="g_diag" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%" stop-color="{{ icon_paper }}" stop-opacity="0.14"/>
      <stop offset="48%" stop-color="{{ icon_paper }}" stop-opacity="0.03"/>
      <stop offset="52%" stop-color="{{ icon_paper }}" stop-opacity="0"/>
      <stop offset="100%" stop-color="{{ icon_paper }}" stop-opacity="0"/>
    </linearGradient>

    <!-- Subtle bottom-right chromatic caustic -->
    <radialGradient id="g_caustic" cx="80%" cy="88%" r="46%">
      <stop offset="0%" stop-color="{{ icon_mark }}" stop-opacity="0.21"/>
      <stop offset="55%" stop-color="{{ icon_main }}" stop-opacity="0.07"/>
      <stop offset="100%" stop-color="{{ icon_mark }}" stop-opacity="0"/>
    </radialGradient>

    <!-- Outer specular glass rim -->
    <linearGradient id="g_rim" x1="0.15" y1="0" x2="0.85" y2="1">
      <stop offset="0%" stop-color="{{ icon_paper }}" stop-opacity="0.76"/>
      <stop offset="28%" stop-color="{{ icon_main_end }}" stop-opacity="0.44"/>
      <stop offset="68%" stop-color="{{ icon_edge }}" stop-opacity="0.44"/>
      <stop offset="100%" stop-color="{{ icon_mark }}" stop-opacity="0.48"/>
    </linearGradient>

    <!-- Razor-sharp top inner specular lip -->
    <linearGradient id="g_top_lip" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="{{ icon_paper }}" stop-opacity="0.52"/>
      <stop offset="22%" stop-color="{{ icon_paper }}" stop-opacity="0.12"/>
      <stop offset="40%" stop-color="{{ icon_paper }}" stop-opacity="0"/>
      <stop offset="100%" stop-color="{{ icon_paper }}" stop-opacity="0"/>
    </linearGradient>

    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}" />
      <stop offset="1" stop-color="{{ icon_main_end }}" />
    </linearGradient>
  
  </defs>

  <!-- Grounded soft ambient shadow (pure layered vector, no SVG filters) -->
  <use href="#g_squircle" fill="{{ icon_shadow }}" fill-opacity="0.16" transform="translate(0 18)"/>
  <use href="#g_squircle" fill="{{ icon_shadow }}" fill-opacity="0.24" transform="translate(0 12)"/>
  <use href="#g_squircle" fill="{{ icon_shadow }}" fill-opacity="0.36" transform="translate(0 6)"/>

  <!-- Frosted glass squircle body -->
  <g clip-path="url(#g_clip)">
    <rect x="30" y="24" width="452" height="452" fill="url(#g_base)"/>
    <rect x="30" y="24" width="452" height="452" fill="url(#g_frost)"/>
    <rect x="30" y="24" width="452" height="452" fill="url(#g_diag)"/>
    <circle cx="256" cy="248" r="224" fill="url(#g_glow)"/>
    <ellipse cx="256" cy="96" rx="236" ry="126" fill="url(#g_sheen)"/>
    <rect x="30" y="24" width="452" height="452" fill="url(#g_caustic)"/>
  </g>

  <!-- Crisp machined glass bevel rims -->
  <use href="#g_squircle" fill="none" stroke="url(#g_rim)" stroke-width="3.5"/>
  <path d="M466.00 250.00C466.00 278.88 465.74 317.20 465.22 336.64C464.69 356.09 463.91 358.07 462.86 366.68C461.80 375.29 460.49 381.86 458.89 388.31C457.30 394.75 455.44 400.20 453.27 405.36C451.10 410.51 448.67 415.03 445.89 419.24C443.12 423.45 440.07 427.18 436.63 430.63C433.18 434.07 429.45 437.12 425.24 439.89C421.03 442.67 416.51 445.10 411.36 447.27C406.20 449.44 400.75 451.30 394.31 452.89C387.86 454.49 381.29 455.80 372.68 456.86C364.07 457.91 362.09 458.69 342.64 459.22C323.20 459.74 284.88 460.00 256.00 460.00C227.12 460.00 188.80 459.74 169.36 459.22C149.91 458.69 147.93 457.91 139.32 456.86C130.71 455.80 124.14 454.49 117.69 452.89C111.25 451.30 105.80 449.44 100.64 447.27C95.49 445.10 90.97 442.67 86.76 439.89C82.55 437.12 78.82 434.07 75.37 430.63C71.93 427.18 68.88 423.45 66.11 419.24C63.33 415.03 60.90 410.51 58.73 405.36C56.56 400.20 54.70 394.75 53.11 388.31C51.51 381.86 50.20 375.29 49.14 366.68C48.09 358.07 47.31 356.09 46.78 336.64C46.26 317.20 46.00 278.88 46.00 250.00C46.00 221.12 46.26 182.80 46.78 163.36C47.31 143.91 48.09 141.93 49.14 133.32C50.20 124.71 51.51 118.14 53.11 111.69C54.70 105.25 56.56 99.80 58.73 94.64C60.90 89.49 63.33 84.97 66.11 80.76C68.88 76.55 71.93 72.82 75.37 69.37C78.82 65.93 82.55 62.88 86.76 60.11C90.97 57.33 95.49 54.90 100.64 52.73C105.80 50.56 111.25 48.70 117.69 47.11C124.14 45.51 130.71 44.20 139.32 43.14C147.93 42.09 149.91 41.31 169.36 40.78C188.80 40.26 227.12 40.00 256.00 40.00C284.88 40.00 323.20 40.26 342.64 40.78C362.09 41.31 364.07 42.09 372.68 43.14C381.29 44.20 387.86 45.51 394.31 47.11C400.75 48.70 406.20 50.56 411.36 52.73C416.51 54.90 421.03 57.33 425.24 60.11C429.45 62.88 433.18 65.93 436.63 69.37C440.07 72.82 443.12 76.55 445.89 80.76C448.67 84.97 451.10 89.49 453.27 94.64C455.44 99.80 457.30 105.25 458.89 111.69C460.49 118.14 461.80 124.71 462.86 133.32C463.91 141.93 464.69 143.91 465.22 163.36C465.74 182.80 466.00 221.12 466.00 250.00Z" fill="none" stroke="url(#g_top_lip)" stroke-width="2.5"/>

  <!-- Centered glowing app glyph -->
  <g transform="translate(256 250) scale(0.600) translate(-256 -256)">
    <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    
    <g transform="translate(88 88) scale(14)">
      
      <g fill="{{ icon_shadow }}" transform="translate(0 .6)">
        <path d="M5.042 15.165a2.528 2.528 0 0 1 -2.52 2.523A2.528 2.528 0 0 1 0 15.165a2.527 2.527 0 0 1 2.522 -2.52h2.52v2.52z" />
        <path d="M6.313 15.165a2.527 2.527 0 0 1 2.521 -2.52a2.527 2.527 0 0 1 2.521 2.52v6.313A2.528 2.528 0 0 1 8.834 24a2.528 2.528 0 0 1 -2.521 -2.522v-6.313z" />
        <path d="M8.834 5.042a2.528 2.528 0 0 1 -2.521 -2.52A2.528 2.528 0 0 1 8.834 0a2.528 2.528 0 0 1 2.521 2.522v2.52H8.834z" />
        <path d="M8.834 6.313a2.528 2.528 0 0 1 2.521 2.521a2.528 2.528 0 0 1 -2.521 2.521H2.522A2.528 2.528 0 0 1 0 8.834a2.528 2.528 0 0 1 2.522 -2.521h6.312z" />
        <path d="M18.956 8.834a2.528 2.528 0 0 1 2.522 -2.521A2.528 2.528 0 0 1 24 8.834a2.528 2.528 0 0 1 -2.522 2.521h-2.522V8.834z" />
        <path d="M17.688 8.834a2.528 2.528 0 0 1 -2.523 2.521a2.527 2.527 0 0 1 -2.52 -2.521V2.522A2.527 2.527 0 0 1 15.165 0a2.528 2.528 0 0 1 2.523 2.522v6.312z" />
        <path d="M15.165 18.956a2.528 2.528 0 0 1 2.523 2.522A2.528 2.528 0 0 1 15.165 24a2.527 2.527 0 0 1 -2.52 -2.522v-2.522h2.52z" />
        <path d="M15.165 17.688a2.527 2.527 0 0 1 -2.52 -2.523a2.526 2.526 0 0 1 2.52 -2.52h6.313A2.527 2.527 0 0 1 24 15.165a2.528 2.528 0 0 1 -2.522 2.523h-6.313z" />
      </g>
      
      <path d="M5.042 15.165a2.528 2.528 0 0 1 -2.52 2.523A2.528 2.528 0 0 1 0 15.165a2.527 2.527 0 0 1 2.522 -2.52h2.52v2.52z" fill="url(#main)" />
      <path d="M6.313 15.165a2.527 2.527 0 0 1 2.521 -2.52a2.527 2.527 0 0 1 2.521 2.52v6.313A2.528 2.528 0 0 1 8.834 24a2.528 2.528 0 0 1 -2.521 -2.522v-6.313z" fill="url(#main)" />
      <path d="M18.956 8.834a2.528 2.528 0 0 1 2.522 -2.521A2.528 2.528 0 0 1 24 8.834a2.528 2.528 0 0 1 -2.522 2.521h-2.522V8.834z" fill="url(#main)" />
      <path d="M17.688 8.834a2.528 2.528 0 0 1 -2.523 2.521a2.527 2.527 0 0 1 -2.52 -2.521V2.522A2.527 2.527 0 0 1 15.165 0a2.528 2.528 0 0 1 2.523 2.522v6.312z" fill="url(#main)" />
      
      <g fill="{{ icon_paper }}">
        <path d="M8.834 5.042a2.528 2.528 0 0 1 -2.521 -2.52A2.528 2.528 0 0 1 8.834 0a2.528 2.528 0 0 1 2.521 2.522v2.52H8.834z" />
        <path d="M8.834 6.313a2.528 2.528 0 0 1 2.521 2.521a2.528 2.528 0 0 1 -2.521 2.521H2.522A2.528 2.528 0 0 1 0 8.834a2.528 2.528 0 0 1 2.522 -2.521h6.312z" />
        <path d="M15.165 18.956a2.528 2.528 0 0 1 2.523 2.522A2.528 2.528 0 0 1 15.165 24a2.527 2.527 0 0 1 -2.52 -2.522v-2.522h2.52z" />
        <path d="M15.165 17.688a2.527 2.527 0 0 1 -2.52 -2.523a2.526 2.526 0 0 1 2.52 -2.52h6.313A2.527 2.527 0 0 1 24 15.165a2.528 2.528 0 0 1 -2.522 2.523h-6.313z" />
      </g>
    </g>
  </g>

  </g>
</svg>
