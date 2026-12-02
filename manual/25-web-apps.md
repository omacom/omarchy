# Web Apps

You can add your own web apps using _Install > Web App_ in the Omarchy menu (`Super + Space`). It'll ask you for the app name, app URL, icon (if it can't retrieve one automatically), and browser profile. You can get great PNG icons for many popular web apps on [Dashboard Icons](https://dashboardicons.com).

They'll then be accessible through the app launcher (`Super + Space`), and use the beautiful frameless web-app window.

If you wish to remove a web app, just go to _Remove > Web App_ in the Omarchy menu.

It's best if you log into all your accounts using a regular browser before using the web app shortcuts. The thin wrapper frame doesn't work well with 1password, so just easier to be logged in directly first.

All the keyboard hotkeys for these web apps can be changed in `~/.config/hypr/bindings.lua`.

When you're in a web app, you can copy the current URL to the clipboard using `Shift + Alt + L`.

## Dedicated Browser & Profiles

By default, web apps use your default browser (falling back to Chrome or Chromium if your default browser isn't Chromium-based) and share its regular profile.

If you browse daily in another browser or want web apps kept separate, pick a dedicated Chromium-based browser under _Setup > Defaults > Web App Browser_ (or run `omarchy default webapp browser <browser>`).

You can also separate accounts across web apps using profiles — for example, signing into a personal Google account in YouTube and a work Google account in Gmail. When creating a web app, choose _Default_, _Isolated (this app only)_, an existing named profile, or a new named profile, or pass `--profile=<name>` / `--isolated` on the command line:

```bash
omarchy webapp install --profile=work "Gmail Work" "https://mail.google.com/" gmail
omarchy webapp install --isolated "YouTube" "https://youtube.com/" youtube
```

Web app profiles share one lightweight browser instance per web app browser while keeping cookies, sign-ins, and site data completely separate from each other and from your main browser. Manage profiles with `omarchy webapp profile`:

- `omarchy webapp profile open <name>` — open a full browser window in that profile to sign in, use 1Password, or install extensions.
- `omarchy webapp profile list` — list profiles for the active web app browser (add `--all` to list profiles across all web app browsers).
- `omarchy webapp profile default <name|none>` — set a default isolated profile for all web apps (or `none` to return to your regular browser profile).
- `omarchy webapp profile remove <name>` — remove an unused profile (pass `--force` to remove an active or still-referenced profile).

Each Chromium-based web app browser keeps its own profile store so switching web app browsers never corrupts another browser's data.

By default, Omarchy already ships with an assortment of default apps:

## HEY

[HEY](https://www.hey.com/) is an email and calendar service that serves as a great alternative to people tired of Gmail, Outlook, or Apple Mail. It's made by [37signals](https://37signals.com/) where Omarchy originated.

You can start HEY Email using `Super + Shift + E`, jump straight to composing a new email using `Super + Shift + Alt + E`, and start HEY Calendar using `Super + Shift + C`.

## Basecamp

[Basecamp](https://basecamp.com/) is a project management service that helps small teams move faster and make more progress. Instead of patching together a mishmash of Trello, Slack, Asana, Notion, or whatever, you can have it all in one place with Basecamp. It's made by [37signals](https://37signals.com/) where Omarchy originated.

You can start Basecamp using the application launcher (`Super + Space`)

## ChatGPT

[ChatGPT](https://chatgpt.com) is the most popular AI chat bot in the world.

You can start ChatGPT using `Super + Shift + A`.

## Grok

[Grok](https://grok.com) is xAI's chat bot.

You can start Grok using `Super + Shift + Alt + A`.

## WhatsApp

[WhatsApp](https://www.whatsapp.com/) is one of the most popular messaging services in the world, and the web version is a great option for Linux.

You can start WhatsApp using `Super + Shift + Alt + G`. It opens with Omarchy's WhatsApp Slim extension, which makes it follow your theme and collapses the chat list when the window is narrow.

## Google apps

Google Messages, Google Photos, Google Maps, and Google Contacts are all included as web apps too.

You can start Google Messages using `Super + Shift + Ctrl + G`, Google Photos using `Super + Shift + P`, and Google Maps using `Super + Shift + S`. Google Contacts is available through the app launcher (`Super + Space`).

## X

X is where news break.

You can start X using `Super + Shift + X` and go straight to writing a new post with `Super + Shift + Alt + X`.

## YouTube

[YouTube](https://youtube.com/) is the most popular video platform in the world.

You can start YouTube using `Super + Shift + Y`.

## Netflix

[Netflix](https://www.netflix.com/) is included as a web app on new installs.

You start Netflix using the application launcher (`Super + Space`).

## Zoom

[Zoom](https://zoom.us/) is the most popular video chat system used in the US. Great connections across the world. And 40-minute meetings can be held without a paying account. Omarchy wraps Zoom's web client, and zoom meeting links will open straight into it.

You start Zoom using the application launcher (`Super + Space`).

## Discord

[Discord](https://discord.com/) is where most gaming and open source communities hang out, including [Omarchy's own](https://discord.gg/tXFUdasqhY).

You start Discord using the application launcher (`Super + Space`).

## Microsoft apps

Select _Install > Service > Microsoft_ to add Outlook, Word, Excel, PowerPoint, Teams, and OneDrive as web apps. Each app has its own launcher and opens directly, using the commercial Microsoft 365 URLs and your existing browser profile. They open in the same browser app windows as Omarchy's other web apps; they do not install the separate Teams for Linux client.

Remove the bundle with _Remove > Services > Microsoft_, or remove individual apps with _Remove > Web App_. You can also install just the apps you want through _Install > Web App_.

For a government or sovereign cloud, edit the URL on the `Exec=` line in the relevant launcher under `~/.local/share/applications/`, such as `Microsoft Teams.desktop`, using the URL supplied by your organization. Write any literal `%` in that line as `%%`. Changes apply on the next launch. Running the bundle installer again replaces its launchers with the default URLs.

To keep work sign-ins separate, add `--profile=work` to each launcher's `Exec=` line (or pass a custom `--user-data-dir=/path/to/profile`):

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --profile="work"
```

Use the same profile name across all six launchers to share work sign-ins between them, and run `omarchy webapp profile open work` if you want to sign in through a full browser window first. The web apps use Omarchy's selected web app browser (or default supported browser), falling back to Chrome when the default browser is unsupported.
