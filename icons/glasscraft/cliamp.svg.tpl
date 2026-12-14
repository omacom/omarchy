<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>cliamp</title>
  <desc>cliamp on a theme-adaptive frosted glass squircle tile.</desc>
  <defs>
    <path id="g_squircle" d="M470.00 250.00C470.00 279.43 469.74 318.48 469.20 338.29C468.67 358.11 467.87 360.13 466.80 368.90C465.72 377.68 464.39 384.37 462.76 390.94C461.13 397.51 459.23 403.06 457.03 408.32C454.82 413.57 452.34 418.17 449.51 422.46C446.68 426.75 443.57 430.56 440.07 434.07C436.56 437.57 432.75 440.68 428.46 443.51C424.17 446.34 419.57 448.82 414.32 451.03C409.06 453.23 403.51 455.13 396.94 456.76C390.37 458.39 383.68 459.72 374.90 460.80C366.13 461.87 364.11 462.67 344.29 463.20C324.48 463.74 285.43 464.00 256.00 464.00C226.57 464.00 187.52 463.74 167.71 463.20C147.89 462.67 145.87 461.87 137.10 460.80C128.32 459.72 121.63 458.39 115.06 456.76C108.49 455.13 102.94 453.23 97.68 451.03C92.43 448.82 87.83 446.34 83.54 443.51C79.25 440.68 75.44 437.57 71.93 434.07C68.43 430.56 65.32 426.75 62.49 422.46C59.66 418.17 57.18 413.57 54.97 408.32C52.77 403.06 50.87 397.51 49.24 390.94C47.61 384.37 46.28 377.68 45.20 368.90C44.13 360.13 43.33 358.11 42.80 338.29C42.26 318.48 42.00 279.43 42.00 250.00C42.00 220.57 42.26 181.52 42.80 161.71C43.33 141.89 44.13 139.87 45.20 131.10C46.28 122.32 47.61 115.63 49.24 109.06C50.87 102.49 52.77 96.94 54.97 91.68C57.18 86.43 59.66 81.83 62.49 77.54C65.32 73.25 68.43 69.44 71.93 65.93C75.44 62.43 79.25 59.32 83.54 56.49C87.83 53.66 92.43 51.18 97.68 48.97C102.94 46.77 108.49 44.87 115.06 43.24C121.63 41.61 128.32 40.28 137.10 39.20C145.87 38.13 147.89 37.33 167.71 36.80C187.52 36.26 226.57 36.00 256.00 36.00C285.43 36.00 324.48 36.26 344.29 36.80C364.11 37.33 366.13 38.13 374.90 39.20C383.68 40.28 390.37 41.61 396.94 43.24C403.51 44.87 409.06 46.77 414.32 48.97C419.57 51.18 424.17 53.66 428.46 56.49C432.75 59.32 436.56 62.43 440.07 65.93C443.57 69.44 446.68 73.25 449.51 77.54C452.34 81.83 454.82 86.43 457.03 91.68C459.23 96.94 461.13 102.49 462.76 109.06C464.39 115.63 465.72 122.32 466.80 131.10C467.87 139.87 468.67 141.89 469.20 161.71C469.74 181.52 470.00 220.57 470.00 250.00Z"/>
    <clipPath id="g_clip">
      <use href="#g_squircle"/>
    </clipPath>

    <!-- Frosted glass body gradient -->
    <linearGradient id="g_base" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%" stop-color="{{ icon_body }}" stop-opacity="0.95"/>
      <stop offset="55%" stop-color="{{ icon_body }}" stop-opacity="0.88"/>
      <stop offset="100%" stop-color="{{ icon_shadow }}" stop-opacity="0.94"/>
    </linearGradient>

    <!-- Elevated frosted surface mist so tile lifts crisply off dark and light backgrounds -->
    <linearGradient id="g_frost" x1="0.1" y1="0" x2="0.9" y2="1">
      <stop offset="0%" stop-color="{{ icon_paper }}" stop-opacity="0.15"/>
      <stop offset="32%" stop-color="{{ icon_edge }}" stop-opacity="0.32"/>
      <stop offset="72%" stop-color="{{ icon_edge }}" stop-opacity="0.16"/>
      <stop offset="100%" stop-color="{{ icon_mark }}" stop-opacity="0.18"/>
    </linearGradient>

    <!-- Luminous inner backlight halo behind the centered glyph -->
    <radialGradient id="g_glow" cx="50%" cy="49%" r="48%">
      <stop offset="0%" stop-color="{{ icon_main }}" stop-opacity="0.42"/>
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
    <path d="M454.00 250.00C454.00 277.23 453.76 313.36 453.26 331.69C452.77 350.03 452.03 351.90 451.04 360.01C450.04 368.13 448.81 374.33 447.30 380.40C445.79 386.48 444.04 391.62 442.00 396.48C439.95 401.34 437.66 405.60 435.04 409.57C432.43 413.54 429.55 417.06 426.30 420.30C423.06 423.55 419.54 426.43 415.57 429.04C411.60 431.66 407.34 433.95 402.48 436.00C397.62 438.04 392.48 439.79 386.40 441.30C380.33 442.81 374.13 444.04 366.01 445.04C357.90 446.03 356.03 446.77 337.69 447.26C319.36 447.76 283.23 448.00 256.00 448.00C228.77 448.00 192.64 447.76 174.31 447.26C155.97 446.77 154.10 446.03 145.99 445.04C137.87 444.04 131.67 442.81 125.60 441.30C119.52 439.79 114.38 438.04 109.52 436.00C104.66 433.95 100.40 431.66 96.43 429.04C92.46 426.43 88.94 423.55 85.70 420.30C82.45 417.06 79.57 413.54 76.96 409.57C74.34 405.60 72.05 401.34 70.00 396.48C67.96 391.62 66.21 386.48 64.70 380.40C63.19 374.33 61.96 368.13 60.96 360.01C59.97 351.90 59.23 350.03 58.74 331.69C58.24 313.36 58.00 277.23 58.00 250.00C58.00 222.77 58.24 186.64 58.74 168.31C59.23 149.97 59.97 148.10 60.96 139.99C61.96 131.87 63.19 125.67 64.70 119.60C66.21 113.52 67.96 108.38 70.00 103.52C72.05 98.66 74.34 94.40 76.96 90.43C79.57 86.46 82.45 82.94 85.70 79.70C88.94 76.45 92.46 73.57 96.43 70.96C100.40 68.34 104.66 66.05 109.52 64.00C114.38 61.96 119.52 60.21 125.60 58.70C131.67 57.19 137.87 55.96 145.99 54.96C154.10 53.97 155.97 53.23 174.31 52.74C192.64 52.24 228.77 52.00 256.00 52.00C283.23 52.00 319.36 52.24 337.69 52.74C356.03 53.23 357.90 53.97 366.01 54.96C374.13 55.96 380.33 57.19 386.40 58.70C392.48 60.21 397.62 61.96 402.48 64.00C407.34 66.05 411.60 68.34 415.57 70.96C419.54 73.57 423.06 76.45 426.30 79.70C429.55 82.94 432.43 86.46 435.04 90.43C437.66 94.40 439.95 98.66 442.00 103.52C444.04 108.38 445.79 113.52 447.30 119.60C448.81 125.67 450.04 131.87 451.04 139.99C452.03 148.10 452.77 149.97 453.26 168.31C453.76 186.64 454.00 222.77 454.00 250.00Z" fill="{{ icon_shadow }}" fill-opacity="0.28" stroke="{{ icon_edge }}" stroke-opacity="0.22" stroke-width="1.5"/>
    <circle cx="256" cy="248" r="224" fill="url(#g_glow)"/>
    <ellipse cx="256" cy="96" rx="236" ry="126" fill="url(#g_sheen)"/>
    <rect x="30" y="24" width="452" height="452" fill="url(#g_caustic)"/>
  </g>

  <!-- Crisp machined glass bevel rims -->
  <use href="#g_squircle" fill="none" stroke="url(#g_rim)" stroke-width="3.5"/>
  <path d="M466.00 250.00C466.00 278.88 465.74 317.20 465.22 336.64C464.69 356.09 463.91 358.07 462.86 366.68C461.80 375.29 460.49 381.86 458.89 388.31C457.30 394.75 455.44 400.20 453.27 405.36C451.10 410.51 448.67 415.03 445.89 419.24C443.12 423.45 440.07 427.18 436.63 430.63C433.18 434.07 429.45 437.12 425.24 439.89C421.03 442.67 416.51 445.10 411.36 447.27C406.20 449.44 400.75 451.30 394.31 452.89C387.86 454.49 381.29 455.80 372.68 456.86C364.07 457.91 362.09 458.69 342.64 459.22C323.20 459.74 284.88 460.00 256.00 460.00C227.12 460.00 188.80 459.74 169.36 459.22C149.91 458.69 147.93 457.91 139.32 456.86C130.71 455.80 124.14 454.49 117.69 452.89C111.25 451.30 105.80 449.44 100.64 447.27C95.49 445.10 90.97 442.67 86.76 439.89C82.55 437.12 78.82 434.07 75.37 430.63C71.93 427.18 68.88 423.45 66.11 419.24C63.33 415.03 60.90 410.51 58.73 405.36C56.56 400.20 54.70 394.75 53.11 388.31C51.51 381.86 50.20 375.29 49.14 366.68C48.09 358.07 47.31 356.09 46.78 336.64C46.26 317.20 46.00 278.88 46.00 250.00C46.00 221.12 46.26 182.80 46.78 163.36C47.31 143.91 48.09 141.93 49.14 133.32C50.20 124.71 51.51 118.14 53.11 111.69C54.70 105.25 56.56 99.80 58.73 94.64C60.90 89.49 63.33 84.97 66.11 80.76C68.88 76.55 71.93 72.82 75.37 69.37C78.82 65.93 82.55 62.88 86.76 60.11C90.97 57.33 95.49 54.90 100.64 52.73C105.80 50.56 111.25 48.70 117.69 47.11C124.14 45.51 130.71 44.20 139.32 43.14C147.93 42.09 149.91 41.31 169.36 40.78C188.80 40.26 227.12 40.00 256.00 40.00C284.88 40.00 323.20 40.26 342.64 40.78C362.09 41.31 364.07 42.09 372.68 43.14C381.29 44.20 387.86 45.51 394.31 47.11C400.75 48.70 406.20 50.56 411.36 52.73C416.51 54.90 421.03 57.33 425.24 60.11C429.45 62.88 433.18 65.93 436.63 69.37C440.07 72.82 443.12 76.55 445.89 80.76C448.67 84.97 451.10 89.49 453.27 94.64C455.44 99.80 457.30 105.25 458.89 111.69C460.49 118.14 461.80 124.71 462.86 133.32C463.91 141.93 464.69 143.91 465.22 163.36C465.74 182.80 466.00 221.12 466.00 250.00Z" fill="none" stroke="url(#g_top_lip)" stroke-width="2.5"/>

  <!-- Centered glowing app glyph -->
  <g transform="translate(256 252) scale(0.840) translate(-256 -256)">
    <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    
    <g transform="translate(0 -33)">
      <rect x="104" y="372" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="104" y="352" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="104" y="332" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="104" y="312" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="138" y="372" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="138" y="352" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="138" y="332" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="138" y="312" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="138" y="292" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="138" y="272" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="138" y="252" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="172" y="372" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="172" y="352" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="172" y="332" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="172" y="312" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="172" y="292" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="172" y="272" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="172" y="252" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="172" y="232" width="26" height="14" rx="4" fill="{{ icon_mark }}" />
      <rect x="172" y="212" width="26" height="14" rx="4" fill="{{ icon_mark }}" />
      <rect x="172" y="192" width="26" height="14" rx="4" fill="{{ icon_mark }}" />
      <rect x="206" y="372" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="206" y="352" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="206" y="332" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="206" y="312" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="206" y="292" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="206" y="272" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="240" y="372" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="240" y="352" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="240" y="332" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="240" y="312" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="240" y="292" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="240" y="272" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="240" y="252" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="240" y="232" width="26" height="14" rx="4" fill="{{ icon_mark }}" />
      <rect x="240" y="212" width="26" height="14" rx="4" fill="{{ icon_mark }}" />
      <rect x="274" y="372" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="274" y="352" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="274" y="332" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="274" y="312" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="274" y="292" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="308" y="372" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="308" y="352" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="308" y="332" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="308" y="312" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="308" y="292" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="308" y="272" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="308" y="252" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="308" y="232" width="26" height="14" rx="4" fill="{{ icon_mark }}" />
      <rect x="342" y="372" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="342" y="352" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="342" y="332" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="376" y="372" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="376" y="352" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="376" y="332" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="376" y="312" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="376" y="292" width="26" height="14" rx="4" fill="{{ icon_main }}" />
      <rect x="376" y="272" width="26" height="14" rx="4" fill="{{ icon_main }}" />
    </g>
  </g>

  </g>
</svg>
