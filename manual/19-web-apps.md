# Web Apps

A web app is a website in its own frameless window, with its own entry in the Omarchy menu and apps grid and, if you like, its own hotkey. It feels like an app, but it's your browser underneath. Omarchy ships with a set of them, and you can add any site.

## Adding your own

Add a web app using _Install > Web App_ in the Omarchy menu (`Super + Space`). It'll ask you for the app name, the app URL, the icon URL (if it can't retrieve one automatically), and the browser profile. You can get great PNG icons for many popular web apps on [Dashboard Icons](https://dashboardicons.com).

It'll then be accessible through the Omarchy menu (`Super + Space`). To give it a hotkey, or change one of the existing ones, go to _Setup > Keyboard > Keybindings_.

If you wish to remove a web app, just go to _Remove > Web App_ in the Omarchy menu.

Two things to know:

- It's best to log into all your accounts using a regular browser before using the web apps that share the regular browser profile. The frameless window doesn't work well with 1Password, so it's easier to be logged in already. For named or isolated profiles, run `omarchy webapp profile open <name>` (or _Setup > Web App Profile > Open Profile_) to sign in through a full browser window.
- When you're in a web app, you can copy the current URL to the clipboard using `Alt + Shift + L`.

## Dedicated Browser & Profiles

By default, web apps use your default browser (falling back to Chrome, then Chromium, if your default browser isn't supported) and share its regular profile unless a default web app profile is configured.

If you browse daily in another browser or want web apps kept separate, pick a dedicated Chromium-based browser under _Setup > Defaults > Web App Browser_ (or run `omarchy default webapp browser <browser>`).

You can also separate accounts across web apps using profiles — for example, signing into a personal Google account in YouTube and a work Google account in Gmail. When creating a web app, choose the active default (shown as _Browser default_, or your configured default profile name), _Isolated (this app only)_, an existing named profile, or a new named profile, or pass `--profile=<name>` / `--isolated` on the command line:

```bash
omarchy webapp install --profile=work "Gmail Work" "https://mail.google.com/" gmail
omarchy webapp install --isolated "YouTube" "https://youtube.com/" youtube
```

Web app profiles share one lightweight browser instance per web app browser while keeping cookies, sign-ins, and site data completely separate from each other and from your main browser. Manage profiles with `omarchy webapp profile` (or under _Setup > Web App Profile_; pass `--browser=<browser>` to target a specific web app browser):

- `omarchy webapp profile create <name>` — create a new shared web app profile.
- `omarchy webapp profile open <name>` — open a full browser window in that profile to sign in, use 1Password, or install extensions.
- `omarchy webapp profile list` — list profiles for the active web app browser (add `--all` to list profiles across all web app browsers).
- `omarchy webapp profile default <name|none>` — set a default isolated profile for web apps without their own profile (or `none` to return to your regular browser profile).
- `omarchy webapp profile remove [--force] <name>` — remove an unused profile (pass `--force` to remove an active or still-referenced profile).

Each Chromium-based web app browser keeps its own profile store so switching web app browsers never corrupts another browser's data.

## The web apps that come installed

| Web app | Hotkey | What it is |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` for a new email) | An email service that's a great alternative for people tired of Gmail, Outlook, or Apple Mail. It's made by [37signals](https://37signals.com/), where Omarchy originated |
| HEY Calendar | `Super + Shift + C` | The calendar that comes with HEY |
| [Basecamp](https://basecamp.com/) | Omarchy menu | A project management service that helps small teams move faster, with everything in one place instead of a mishmash of Trello, Slack, Asana, Notion, or whatever. Also made by 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | The most popular AI chat bot in the world |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI's chat bot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | One of the most popular messaging services in the world. It opens with Omarchy's WhatsApp Slim extension, which makes it follow your theme and collapses the chat list when the window is narrow |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy menu | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` for a new post) | Where news breaks |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | The most popular video platform in the world |
| [Netflix](https://www.netflix.com/) | Omarchy menu | Included on new installs |
| [Zoom](https://zoom.us/) | Omarchy menu | The most popular video chat system used in the US. Omarchy wraps Zoom's web client, and Zoom meeting links open straight into it. 40-minute meetings can be held without a paying account |
| [Discord](https://discord.com/) | Omarchy menu | Where most gaming and open source communities hang out, including [Omarchy's own](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) is a web app too, on `Super + Shift + M`. The China edition swaps the services that don't work in mainland China for local ones; see [launching apps](10-hotkeys.md#launching-apps).

## Microsoft apps

Select _Install > Service > Microsoft_ to add Outlook, Word, Excel, PowerPoint, Teams, and OneDrive as web apps. Each app has its own launcher and opens directly, using the commercial Microsoft 365 URLs and your existing browser profile. They open in the same frameless windows as Omarchy's other web apps; they do not install the separate Teams for Linux client.

Remove the bundle with _Remove > Services > Microsoft_, or remove individual apps with _Remove > Web App_. You can also install just the apps you want through _Install > Web App_.

### Other Microsoft clouds and work profiles

For a government or sovereign cloud, edit the URL on the `Exec=` line in the relevant launcher under `~/.local/share/applications/`, such as `Microsoft Teams.desktop`, using the URL supplied by your organization. Write any literal `%` in that line as `%%`. Changes apply on the next launch. Running the bundle installer again replaces its launchers with the default URLs.

To keep work sign-ins separate, add `--profile=work` to each launcher's `Exec=` line and update its `StartupWMClass=` suffix to `-work` (replacing `-Default`) so the dock and titlebar keep matching the window, or reinstall an individual launcher with `omarchy webapp install --profile=work ...` so both lines are updated automatically. To use an arbitrary browser directory instead of a managed web app profile, add `--user-data-dir=/path/to/profile` on the launcher's `Exec=` line:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --profile="work"
StartupWMClass=chrome-teams.cloud.microsoft__-work
```

Use the same profile name across all six launchers to share work sign-ins between them, and run `omarchy webapp profile open work` if you want to sign in through a full browser window first. The web apps use Omarchy's selected web app browser (or default supported browser), falling back to Chrome, then Chromium, when the default browser is unsupported.
