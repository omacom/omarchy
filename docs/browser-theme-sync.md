# Browser Theme Sync

Theme Sync is a bundled Chromium extension. It gives the colors of the current Omarchy theme to the websites that the user approves. An approved page gets CSS custom properties and the read-only `window.omarchy` object.

No site gets the colors until the user approves the site. Only a click on the **Omarchy Theme Sync** button approves a site. A website cannot ask for the approval, and it cannot change or install a desktop theme.

The extension comes from [omacom/omarchy-theme-sync](https://github.com/omacom/omarchy-theme-sync). The bundled version adds the approval for each site and has no write API.

`omarchy toggle theme sync` is a different feature. It sends theme changes to the Herdr machines of the user and accepts theme changes from them. The two features share no code and no state.

## Approve a site and stop

1. Open the site.
2. Click **Omarchy Theme Sync** in the extensions menu of the browser. If you pinned the extension, click its button on the toolbar.
3. Accept the site permission prompt of the browser.

This document calls the menu entry and the toolbar button the button. The button shows **ON** while the page has a current palette. To stop, click the button again.

To stop on all sites, select **Stop sharing on all sites** in the context menu of the button. A right-click on the toolbar button opens that menu. In the extensions menu, the **More options** control next to the entry opens it. This control shows 3 dots.

The browser shows the permission prompt only for the first approval of a site. After a stop, the next click on the same site shares again with no prompt.

The prompt has the text **Read and change your data on** and the host name of the site, with no port. The browser uses this text for each site permission. The extension uses the permission only to write the colors and `window.omarchy` to the page. It sends nothing from a page to the native host or to a server.

If the button shows **!**, the extension did not save the change. Click the button again.

On a page that can get an approval, the title of the button tells what the next click does, with one exception. On a page of an approved site, the title is **Stop sharing desktop colors with this site**, also before the page has a palette. An error page of the browser and a sandboxed document of an approved site get no palette. The title there is **Share desktop colors with this site**.

The first click on an error page or a sandboxed document of an approved site shows the approval and keeps it. After that click, the next click on that tab stops the share for that site. This is the exception: the title can be the share title again then, for example after a page load. After a restart of the worker, a click on a page with the share title shows the approval again.

A click acts on the page that the tab has loaded. While the tab loads a different site, the address bar can show the new address already. A click then still acts on the earlier site.

## What an approval covers

- An approval is for one origin: the scheme, the host and the port. An approval of `https://example.com` does not cover `http://example.com`, a subdomain or a different port.
- The browser permission and the content script are for that origin. Chromium also applies them to the same host name with a dot at its end. The worker examines the exact origin before each reply. So a page at the host name with the dot gets no colors. The browser permission alone gives no colors.
- Only the top frame of a tab gets colors. The extension puts no script into a subframe.
- A document that the site puts in a sandbox gets no colors, because it has an origin of its own.
- A `file:` URL, a browser page and a private window cannot get an approval. The manifest sets `"incognito": "not_allowed"`.
- A URL with a user name or a password gets no approval and no colors. A host name with a dot at its end gets no approval.
- If the browser permission goes away, the worker deletes the approval. The approval does not return when the browser permission returns.
- An install, a migration or a refresh command does not make or change an approval.

A page that is not approved gets no property, no attribute, no event and no `window.omarchy`. It cannot detect the extension.

An approval has these limits:

- Each script and each stylesheet that an approved page loads can read the palette. A stylesheet can read it with CSS alone, also when the site allows no script. A same-origin subframe can read it from the DOM of the top frame.
- An approved site gets the colors and the mode. It can find the name of a stock theme from its colors. While a page is open, the site also sees the time of each theme change.
- The palette is the same in each browser and each browser profile of the user. If the user approves a site in 2 profiles, the site gets the same colors in each profile. For a custom theme, the site can then conclude that the 2 profiles belong to one user. The approval is a consent control and does not make the user anonymous.
- On an `http:` site, each party on the network path can change the page and read the palette. The approval stays valid on each network that the computer uses later. A party on such a network can send the browser to the site and read the palette. The user does not have to open the site. Approve an `http:` site only if its address is `localhost` or `127.0.0.1`.
- On a computer with more than one user, a different user can serve a page at an approved `localhost` port. That page gets the palette.
- A site keeps the colors that it got. The extension cannot take them back.
- If the user removes or turns off the extension, an open page keeps its last colors until the next page load.
- The browser lets no extension run on its extension store and on a site that a browser policy blocks. The extension cannot give colors to these sites.

## Data flow

```text
~/.local/state/omarchy/current/theme/colors.toml
  -> native host: bounded read, fixed keys, six-digit hex colors
  -> native messaging port
  -> worker: palette in memory only
  -> check: exact origin, top frame, not a private window
  -> content script: CSS properties and attributes on the root element
  -> page: CSS or window.omarchy
```

The worker keeps the palette in memory while the native messaging port is open. When the port closes, the worker removes the palette from each page. The extension writes no palette to disk, so a worker that starts has no old palette to give. When a worker starts, it first removes the palette from each open page. An approved page gets the palette again when the native host sends it.

The open port keeps the worker in memory. If the browser stops the worker, an open page keeps its last colors until the worker starts again.

The worker sends only a notice to a page when the palette changes. The content script then asks for the palette, and the worker examines the approval again for that document. A notice that is late cannot give colors to a page after the user stops the share.

The worker also sends a notice after each change of the approvals. If the reply has the same palette as the page, the page gets no event and no DOM change. The content script sends no other message. So the notice gives a page no signal when the user approves or stops a different site.

An approved page can measure how fast the worker answers its content script. The worker answers later while it saves a change of the approvals. So an approved page can estimate the time of such a change. It does not learn the site of the change.

The content script keeps the palette of its document in memory. A page can replace the root element or its attributes, as a client-side router does. The content script then writes the same palette again, with no event, at most one time each second. If `data-omarchy-sharing` was gone, the content script also asks the worker for the page API again.

A page event or a `postMessage` call does not go to the worker or to the native host.

## Native host

`bin/omarchy-chromium-theme-sync-host` is one Python process. One event loop owns standard input, standard output and the inotify watch. The host starts no child process and uses no lock file or temporary file. It runs with `python3 -I`, so the environment of the browser cannot change its imports.

- The host watches `~/.local/state/omarchy/current` and the `theme` directory in it. It makes the state directory if the directory is absent, and it writes nothing else.
- It sends a new palette 0.2 seconds after the last change to `colors.toml` or `light.mode`. It sends nothing if the palette is equal to the last one. A program that creates `colors.toml` and writes it for longer than 0.2 seconds can give a partial palette first. A program that closes the file between 2 writes, and waits more than 0.2 seconds between them, can do the same.
- `omarchy-theme-set` removes the theme directory and then moves the new one in. The host sends nothing while the directory or its `colors.toml` is gone. A host that starts during the switch also sends nothing. So a page keeps its colors during the switch. A new theme directory that has no `colors.toml` gives a palette with no colors.
- These rules have 2 exceptions. In each of them, the host can send one palette with no colors, and the palette of the next theme follows. First, the host waits 0.2 seconds after a new theme directory arrives. If the next theme switch starts in that wait and its removal needs more than 0.2 seconds, the host reads a directory with no `colors.toml`. Second, a theme switch can remove `colors.toml` between the check of the host for that file and its read, also when the host starts.
- If a process removes or moves the state directory, or if the event queue of the watch overflows, the host exits. The pages then lose the palette, and the worker connects again after 30 seconds.
- The host accepts `colors.toml` only if it is a regular file of 64 KiB or less. It examines the file type before the open and after it. If the file changes between the first check and the open, the open does not block, and the host refuses the file.
- The host ignores what the browser sends. It exits when the browser closes the port, and a signal stops it immediately.

The host resolves the palette as `omarchy-theme-color` does, so a page gets the colors that the desktop shows:

- The host reads `colors.toml` line by line and uses no TOML parser. A file that is not valid TOML gives the same colors as on the desktop. The parse time grows linearly with the size of the file.
- The host ignores the same lines as `omarchy-theme-color`. It ignores a line if its key or its value has a character that the command refuses. It also ignores a last line with no newline.
- The host trims a value with no quotes as a shell in a UTF-8 locale does. Omarchy uses a UTF-8 locale.
- A key takes the first value that is set among its own name and its other names, such as `bg` and `color0` for `background`. `ALIASES` in the host gives the order for each key.
- A key that is not set takes the value of a related key. For example, `bright_foreground` takes `foreground`.
- `cursor` is always `bright_foreground`.
- A shade that is not set is a mix. For example, `bright_red` is `red` with 20% white.
- The mode is the first of `mode`, `theme_type`, a `light.mode` file in the theme directory and the brightness of `background`. Only the word `light` gives the light mode. Each other value gives `dark`, as on the desktop.

The host sends only the keys of the fixed list, and only as six-digit hex colors in lower case. It sends no theme name and no other value. A key whose value on the desktop is not such a color gets no property. The host makes a shade from a base that is 6 hex digits after one optional `#`, as the desktop does. If the base is not such a value, the desktop shows a fixed dark color and the page gets no property.

## Extension permissions

- `nativeMessaging` opens the port to the native host. The worker reads from the port and sends no message.
- `storage` keeps the list of approved origins. A content script has no access to this storage.
- `activeTab` gives the URL of the tab when the user clicks the button.
- `scripting` registers the content script for the approved origins. It also puts the page API into the document that asked for it, by document id. A navigation cannot use the approval of an earlier document.
- `alarms` connects to the native host again after the port closes. The first alarm comes after 30 seconds. Each later alarm doubles the wait, up to 30 minutes. The alarms stop at the first alarm that finds a palette in the worker. If the port closes after that, the wait is 30 seconds again. A worker that starts also connects one time, for example when an approved page loads after the browser stopped the worker.
- `contextMenus` adds **Stop sharing on all sites** to the context menu of the button.
- The `http` and `https` host permissions are optional. The worker asks for the permission of one origin, with its port, when the user clicks the button. The code calls this permission the grant.

The extension has no required host permission and no static content script. It makes no network request, and it does not listen for messages from websites or from other extensions.

The worker has no navigation listener. A page load on a site that is not approved does not start the worker. The browser resets the badge and the title of a tab on each navigation to a new document. The worker sets them again when an approved page asks for the palette.

This design trusts the browser, the installed Omarchy files and the user account. A process that runs as the same user can read `colors.toml` without the extension.

## CSS API

An approved page gets one custom property on its root element for each color that the palette defines:

- `accent`, `background`, `dark_background`, `darker_background`, `lighter_background`
- `foreground`, `dark_foreground`, `light_foreground`, `bright_foreground`, `cursor`, `muted`
- `selection`, `selection_background`, `selection_foreground`
- `red`, `green`, `yellow`, `blue`, `magenta`, `cyan`, `orange`, `brown`
- `bright_red`, `bright_green`, `bright_yellow`, `bright_blue`, `bright_magenta`, `bright_cyan`

The property name is `--omarchy-` and the key, with a hyphen for each underscore. For example, `bright_green` is `--omarchy-bright-green`. Give each property a fallback, because a palette can omit a color and a page can lose its approval.

```css
.card {
  background: var(--omarchy-background, #101913);
  color: var(--omarchy-foreground, #a1af9c);
  border: 1px solid var(--omarchy-accent, #4a9a68);
}

html[data-omarchy-mode="light"] .card {
  box-shadow: 0 1px 4px #0002;
}
```

The root element also gets `data-omarchy-mode` with the value `dark` or `light`, and `data-omarchy-sharing="true"`. Each time the extension writes the palette, it removes each inline `--omarchy-*` property of the root element. When the share stops, it removes them from the root element that it wrote. It also removes them from the current root element, if that element has `data-omarchy-sharing="true"`. So put a fallback in `var()`, not in an inline property of the root element.

If a page script removes a property or one of the two attributes, the extension writes the palette again. The extension does not restyle a page, change the browser theme or set `color-scheme`.

## JavaScript API

`window.omarchy` is absent until the page has a palette. If the site has its own `window.omarchy`, the extension does not replace it.

| Member | Result |
| --- | --- |
| `mode` | `dark` or `light`, or `null` if the page has no palette |
| `colors()` | An object with the current colors and no prototype |
| `color(name)` | One color, or `null`. The name can have underscores or hyphens |
| `onChange(handler)` | Calls the handler on each `omarchythemechange` event, with a frozen object of the colors. The object is empty after a stop. The handler stays registered after the API goes. Returns a function that removes the handler |
| `theme` | Always `null`. The extension does not give the theme name |

The upstream extension also has the members `canSetTheme`, `setTheme` and `installTheme`. The bundled extension has none of them, so examine a member before you use it.

The `document` gets an `omarchythemechange` event when the API arrives, when the palette changes and when the share stops. The event has no detail. One change can send more than one event, and a listener can run before the extension removes `window.omarchy`. Read `window.omarchy` again in each listener. Then examine `mode`.

A page that calls `document.open()` removes the listeners of the API. After a stop, `window.omarchy` then stays on that page, and its `mode` is `null`.

```js
function update() {
  const api = window.omarchy;
  if (api?.mode) console.log(api.mode, api.color('accent'));
}
document.addEventListener('omarchythemechange', update);
update();
```

A page script can write these DOM values and send this event. Do not use them as proof of identity. Escape a value before you put it into HTML.

## How the extension reaches a browser

- Chromium, Brave, Brave Origin and Edge load the unpacked extension from the `--load-extension` line of their flags file. The line comes from `config/chromium-flags.conf`.
- Google Chrome ignores `--load-extension`. Its managed policy installs the signed CRX from `default/chromium/crx/`.
- `omarchy-install-chromium-theme-sync` writes the native host manifest `com.omarchy.theme.json` into the configuration directory of each supported browser. It makes the directory if the directory is absent. `install/user/chromium.sh`, `omarchy-install-browser`, `omarchy-install-browser-extensions` and `omarchy-refresh-chromium` call it.
- Migration `1797712025.sh` adds the extension to an existing install. It registers the native host, adds Theme Sync to each flags file that exists, and updates the Chrome policy if Chrome is installed. It uses `omarchy-install-browser-extensions --only theme-sync`, so a bundled extension that the user removed from a flags file stays out.

`omarchy-install-browser-extensions` reads the flags file of Chromium as the Chromium launcher of Omarchy does. That launcher drops an empty line, a line that has only whitespace, and a line whose first character that is not whitespace is a `#`. It deletes each CR and splits the rest as `xargs` does. So quotes or a backslash keep a space in a path, and a `#` at a different place is a plain character.

A backslash at the end of a line joins the next line to the word. If the switch ends in such a backslash, the command adds its paths before the backslash, with a comma after them. So the next line stays a part of the word. If the last line that the launcher keeps ends in such a backslash, the command starts its new line with a space. So the new switch is a word of its own.

For Edge, and for Brave and Brave Origin with no `--only`, the command uses one rule. A space or a tab ends a word, and a `#` that starts a word starts a comment. The launchers of these browsers have other rules. The launcher of Edge has no comment rule, so Edge also reads a switch in a comment line.

The launchers of Brave and Brave Origin pass each line that is no comment as one argument. So a path in a flags file of these 2 browsers can have a space. Only the first word of a line can be the switch, and the rest of the line is a part of its value. With `--only`, the command reads a line that way. It adds nothing to a line that has text after that word, and it prints the path to add. A run with no `--only` reads each word of a line, and it ends the switch at its first space or tab.

The browser removes whitespace at both ends of each argument, and it also reads the switch with one dash. So the command reads that switch too. It adds its paths before whitespace at the end of the switch, for example before the CR of a CRLF line end.

The browser uses only its last `--load-extension` switch. A flags file can name `--load-extension` only in a comment, or in a form that the command cannot read. With `--only`, the command adds no second switch to such a file. It prints the path to add and leaves the file as it is. A run with no `--only` adds a switch with the bundled extensions at the end of such a file.

The command has no rule for these cases:

- In a Chromium flags file, a backslash joins a switch to an earlier word. The command reads each line by itself, so it extends that switch. The browser does not read it.
- In a Chromium flags file, a quote has no partner. The launcher drops the word of that quote and each later word.
- In a Chromium flags file, a line is not valid text in the locale, or the file has a NUL byte. The launcher drops that line, and it can drop each line of a file with a NUL byte. If the command extends a switch in a file with a NUL byte, it removes each NUL byte.
- A flags file has `--load-extension` with no `=` after a switch that has paths. The browser reads it as the last switch, with no paths.

The unpacked extension has the id `ppnnomfimbfcofidkfmghapellfbgklc`, from the `key` in its manifest. The CRX has a different id, from its signing key in 1Password. `default/chromium/native-messaging-hosts/com.omarchy.theme.json` must list both ids in `allowed_origins`.

The upstream extension has the same id and the same native host name. Chromium loads the last path in `--load-extension` that has this id. On the line of the switch, the migration puts the bundled path after each other path.

If you installed a copy from the upstream repository, remove the path of that copy from `~/.config/chromium-flags.conf`. Do not run the uninstaller of that copy, because it deletes `com.omarchy.theme.json`. If the file is gone, run `omarchy-install-chromium-theme-sync` to write it again.

The extension needs Chromium 140 or later, because the worker uses `chrome.storage.local.setAccessLevel`. An older browser does not load the extension.

A browser loads the extension only when it starts. After the migration, `omarchy-update` starts the hidden browser again if the browser has no open window. If a browser window or a web app was open during the update, close all browser windows and web apps. Then run `omarchy-restart-browser`.

To change the extension:

1. Change the files in `default/chromium/extensions/theme-sync/`.
2. If the worker file or `policy.js` changed, give the worker file a new name. For example, `background-3.js` becomes `background-4.js`. The worker imports `policy.js`, and Chromium keeps the worker and its imports of an unpacked extension in a cache. A new version alone does not replace that cache.
3. If the worker file has a new name, set `background.service_worker` in `manifest.json` to that name.
4. Increase `version` in `manifest.json`. Chromium starts a worker with a new name only after a version change, and Chrome installs a CRX only if its version is higher.
5. Run `omarchy-dev-pack-chrome-extensions` to build the CRX, `updates.xml` and the Chrome policy.
6. Run `bash test/shell.d/chromium-extensions-test.sh >/tmp/chromium-extensions.log 2>&1`.
7. Read the log.

## Tests

```bash
bash test/shell.d/chromium-theme-sync-test.sh >/tmp/chromium-theme-sync.log 2>&1
bash test/shell.d/chromium-extensions-test.sh >/tmp/chromium-extensions.log 2>&1
```

`chromium-theme-sync-test.sh` runs the Node tests in `test/shell.d/fixtures/chromium-theme-sync/`. The tests load the real worker, content script and page API with a mock of the `chrome` APIs, and they start the real native host. They do not show the permission prompt of a browser.

`chromium-extensions-test.sh` examines the ids, the CRX, the Chrome policy and the native host manifests of all bundled extensions.

`./test/browser-theme-sync` is a manual tool for a check in a real browser. Only a person runs this tool, because it opens a Chromium window on the current desktop. No test runner starts it. It uses a temporary profile, a temporary native host registration and a page on `127.0.0.1`. It does not change the browser profile, the flags files or the theme of the user.

1. Run `./test/browser-theme-sync`.
2. Click the **Omarchy Theme Sync** button in the extensions menu.
3. Accept the prompt. The page shows the colors.
4. Type `light` or `dark` in the terminal.
5. Press Enter. The page follows the new palette.
6. Click the button again. The page loses the colors.
7. Close the browser, or press Ctrl+C in the terminal.

To follow the real desktop theme, run `./test/browser-theme-sync --desktop`. The native host then reads the current theme, and the tool does not write to it.
