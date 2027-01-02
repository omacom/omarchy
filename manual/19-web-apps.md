# Web Apps

A web app is a website in its own frameless window, with its own entry in the Omarchy menu and apps grid and, if you like, its own hotkey. It feels like an app, but it's your browser underneath. Omarchy ships with a set of them, and you can add any site.

## Adding your own

Add a web app using _Install > Web App_ in the Omarchy menu (`Super + Space`). It'll ask you for the app name, the app URL, and the icon URL, if it can't retrieve the icon from the site itself. You can get great PNG icons for many popular web apps on [Dashboard Icons](https://dashboardicons.com).

It'll then be accessible through the Omarchy menu (`Super + Space`). To give it a hotkey, or change one of the existing ones, go to _Setup > Keyboard > Keybindings_.

If you wish to remove a web app, just go to _Remove > Web App_ in the Omarchy menu.

Two things to know:

- It's best to log into all your accounts using a regular browser before using the web apps. The frameless window doesn't work well with 1Password, so it's easier to be logged in already.
- When you're in a web app, you can copy the current URL to the clipboard using `Alt + Shift + L`.

## The web apps that come installed

| Web app | Hotkey | What it is |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` for a new email) | An email service that's a great alternative for people tired of Gmail, Outlook, or Apple Mail. It's made by [37signals](https://37signals.com/), where Omarchy originated |
| HEY Calendar | `Super + Shift + C` | The calendar that comes with HEY |
| [Basecamp](https://basecamp.com/) | Omarchy menu | A project management service that helps small teams move faster, with everything in one place instead of a mishmash of Trello, Slack, Asana, Notion, or whatever. Also made by 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | The most popular AI chat bot in the world |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI's chat bot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | One of the most popular messaging services in the world. It opens with Omarchy's WhatsApp Slim extension, which makes it follow your theme and collapses the chat list when the window is narrow |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` for a new post) | Where news breaks |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | The most popular video platform in the world |
| [Netflix](https://www.netflix.com/) | Omarchy menu | Included on new installs |
| [Zoom](https://zoom.us/) | Omarchy menu | The most popular video chat system used in the US. Omarchy wraps Zoom's web client, and Zoom meeting links open straight into it. 40-minute meetings can be held without a paying account |
| [Discord](https://discord.com/) | Omarchy menu | Where most gaming and open source communities hang out, including [Omarchy's own](https://discord.gg/tXFUdasqhY) |
| [Podcaster](https://podcaster.scivx.net/) | Omarchy menu | A podcast player with no account and no backend — subscriptions, progress, and offline downloads stay on your machine. Open source (MIT), OPML import/export, Podcasting 2.0 chapters/transcripts/live shows |

[Spotify](22-commercial-apps-services.md#spotify) is a web app too, on `Super + Shift + M`. The China edition swaps the services that don't work in mainland China for local ones; see [launching apps](10-hotkeys.md#launching-apps).

## Google apps

New installs come with a _Google Services_ launcher in the Omarchy menu. Open it and it's replaced by the web apps below.

Select _Install > Service > Google_ to add Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets, and Slides as web apps. Remove the bundle with _Remove > Service > Google_, or remove individual apps with _Remove > Web App_. _Remove > Preinstalls_ leaves the bundle in place.

Two of them have hotkeys, which open the site whether or not you've installed the bundle: `Super + Shift + Ctrl + G` for Messages and `Super + Shift + P` for Photos.

## Microsoft apps

Select _Install > Service > Microsoft_ to add Outlook, Word, Excel, PowerPoint, Teams, and OneDrive as web apps. Each app has its own launcher and opens directly, using the commercial Microsoft 365 URLs and your existing browser profile. They open in the same frameless windows as Omarchy's other web apps; they do not install the separate Teams for Linux client.

Remove the bundle with _Remove > Service > Microsoft_, or remove individual apps with _Remove > Web App_. You can also install just the apps you want through _Install > Web App_.

### Other Microsoft clouds and work profiles

For a government or sovereign cloud, edit the URL on the `Exec=` line in the relevant launcher under `~/.local/share/applications/`, such as `Microsoft Teams.desktop`, using the URL supplied by your organization. Write any literal `%` in that line as `%%`. Changes apply on the next launch. Running the bundle installer again replaces its launchers with the default URLs.

To keep work sign-ins separate, append a browser data directory to each launcher's `Exec=` line:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Replace the example directory with an absolute path of your choice and use the same path for all six launchers to share work sign-ins between them. The web apps use Omarchy's selected supported browser, falling back to Chrome, then Chromium, when the default browser is unsupported.
