<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Todoist</title>
  <desc>Todoist's logo in the theme's colors: a rounded tile in the main color with three pale stacked checkmarks entering from the left edge, with a hard shadow.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The tile; one hard shadow, as Hype's slides. -->
    <rect x="84" y="84" width="344" height="344" rx="54" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="84" y="84" width="344" height="344" rx="54" fill="url(#main)"/>
    <!-- Three stacked checkmarks, pale. -->
    <g fill="{{ icon_paper }}">
      <path d="M84 184L142 217.5Q150 222.1 158 217.5L267 154.6Q276 149.4 285 154.6L293.2 159.3Q300.2 163.4 293.2 167.4L163 242.6Q150 250.1 137 242.6L84 212Z"/>
      <path d="M84 240L142 273.5Q150 278.1 158 273.5L267 210.6Q276 205.4 285 210.6L293.2 215.3Q300.2 219.4 293.2 223.4L163 298.6Q150 306.1 137 298.6L84 268Z"/>
      <path d="M84 296L142 329.5Q150 334.1 158 329.5L267 266.6Q276 261.4 285 266.6L293.2 271.3Q300.2 275.4 293.2 279.4L163 354.6Q150 362.1 137 354.6L84 324Z"/>
    </g>
  </g>
</svg>
