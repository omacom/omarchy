# Configuration Files (Dotfiles)

Nearly everything about Omarchy is set in plain text files, and changing your setup means editing one of them. On Linux these are called dotfiles, because they live in hidden folders whose names start with a dot. There are two places to know:

- `~/.config` holds your files, for your changes. Updates leave them alone, except on the rare occasion an update has to restore a config to its original, and then your version is kept next to it as a `.bak.<timestamp>` file.
- `/usr/share/omarchy` holds Omarchy's own defaults. Don't edit these: they belong to the Omarchy package, so your changes are simply overwritten on the next update. To change a default, override its value in `~/.config` instead.

The easiest way in is the Omarchy menu (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_, and _Setup > Config > [file]_ open the key configs in your editor (Plain on new installs, Neovim on machines installed before 4.6; change it under _Setup > Defaults > Editor_). When you edit a file this way, anything that needs restarting is restarted for you when you close the editor.

### The key files

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | The main Hyprland config. Loads the Omarchy defaults plus your override files below. [Learn more about Hyprland configs](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Your own hotkeys and overrides of the defaults. |
| `~/.config/hypr/monitors.lua` | Monitor settings the monitor panel doesn't cover, like rotation, extra modes, or keeping a monitor off. |
| `~/.config/hypr/input.lua` | Controls your keyboard layout, mouse, and trackpad settings. |
| `~/.config/hypr/looknfeel.lua` | Controls gaps, borders, animations, and the rest of the look. |
| `~/.config/hypr/autostart.lua` | Controls extra processes started with the session. |
| `~/.config/omarchy/shell.json` | Controls the Omarchy shell: bar position, layout, and widgets, plus screensaver, lock, and idle timings. |
| `~/.config/foot/foot.ini` | Controls your terminal (foot is the default). |
| `~/.XCompose` | Defines your quick-access emoji and name/email autocomplete. Make sure to run `omarchy restart xcompose` after making changes. |

If you end up making a lot of changes to tweak your own setup, it's a good idea to back up all these dotfiles. [Stow is a great way to do that](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Going back to an earlier version

Omarchy saves the history of these files, along with `~/.bashrc`, your terminal configs, `~/.config/omarchy/hooks`, and a few more, every time you change them. You keep editing them where they are; [mise](https://mise.jdx.dev/dotfiles.html) saves each version in the background.

If an edit, an agent, or an update made a mess, go to _Setup > Dots > Restore File_, pick the file, and pick the version to go back to. Restoring saves the current version first, so you can change your mind again. _Setup > Dots > Last Change_ shows exactly what the last update or config reset changed in your files.

From the terminal, that's `omarchy dots restore`, `omarchy dots diff`, and `omarchy dots log` to list the saved versions.

### Using the same setup on several machines

Your tweaks can follow you to another machine through a private Git repository. On the machine you've set up the way you like, go to _Setup > Dots > Push_ (or run `omarchy dots push`). The first time, it creates a private GitHub repository for you if you're signed in with `gh auth login`, or takes the URL of any private Git repository.

On the other machine, go to _Setup > Dots > Pull_ (or run `omarchy dots pull <url>`) and give it the same repository. It lists the files it will write before changing anything. For each file that's different on this machine, you choose: use the repository's version, or keep this machine's. A kept version goes to your other machines the next time you push. A replaced version is saved first, so _Restore File_ brings it back if you change your mind. Pulling later works the same way: you see what's coming in, and choose for each file you changed on both machines. After that, push and pull whenever you want to bring the machines in line. Nothing is shared until you push.

Each machine keeps its own `~/.config/hypr/monitors.lua`, since your laptop's screen layout has no business on your desktop. Keeping this machine's version of another file during a pull doesn't make it per-machine like that: your next push shares it.

Every saved version is pushed, so keep secrets like API keys out of these files (`~/.bashrc` and your hooks are the usual culprits). Dots refuses to push a version that looks like it holds a token or key, and tells you which file and line. Removing a secret from a file doesn't remove it from earlier versions, so rotate it and clear that history first. When Omarchy creates the repository for you, it also runs `gh auth setup-git`, which makes `gh` your git credential helper for github.com. If you already manage your dotfiles with Stow, chezmoi, or yadm, Omarchy leaves dots off; turn them on anyway with `omarchy dots enable --force`, or off with `omarchy dots disable`.

### Resetting to the defaults

If you make a mess of your configuration, there are three levels of undo, from mild to drastic:

| What | How | What it does |
| --- | --- | --- |
| One config | _Update > Config_ in the Omarchy menu | Resets the config you pick to Omarchy's default |
| All configs | `omarchy reinstall configs` | Resets every config to the default |
| Configs and packages | `omarchy reinstall` | Reinstalls all the default Omarchy packages, puts you on the stable channel (edge on Apple Silicon), downgrades any packages that are too new, and resets all the configuration files |

All three overwrite your own changes to the configs they reset. With dots on, Omarchy saves your version of the files dots tracks first (`omarchy dots status --verbose` lists them), and _Update > Config > Restore Previous_ takes one of those back. Other configs, like `~/.config/tmux/tmux.conf`, aren't saved, so copy any you changed before resetting. Without dots, copy anything you want to keep first.

If the problem came from an update rather than your own edits, [roll back to a snapshot](48-system-snapshots.md) instead.

### Changing a hotkey

You can change just about every default from `~/.config`, like the default hotkeys. Edit `~/.config/hypr/bindings.lua` to, say, replace [Obsidian](https://obsidian.md/) with [Joplin](https://joplinapp.org/) (install with `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` removes the existing binding before adding its replacement. It takes the same arguments as `o.bind`, including launch helpers and binding options. Use `o.bind` to add a binding, or `hl.unbind` to remove one without replacing it.

### Starting your own apps with the session

If you want something to run every time you log in, like a sync daemon, a chat app, or your own script, put it in `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

That starts the command as part of the session, so it's properly cleaned up when you log out again.

### Adding your own shell exports, functions, and aliases

Omarchy ships with a bunch of ergonomic aliases and helpful functions, but it's very common to want to add your own. Add aliases, functions, and exports in `~/.bashrc`. This file will not be overwritten on updates. If you want to change any of the Omarchy defaults, you can also safely do it here.

### Setting environment variables for the desktop

Variables that the whole desktop should see, including graphical apps, belong in files under `~/.config/uwsm/env.d/`. The Omarchy session helper reads these Bash files before starting Hyprland. Keep a working terminal open while editing them. To disable an override, move it out of `env.d`. See [login recovery](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) if a change prevents login.

### Adding your own menu entries

The Omarchy menu (`Super + Space`) can be extended with your own rows by editing `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Entries are keyed by a dotted id, and the id is what places them in the tree, so `personal` shows up on the root menu and `personal.notes` shows up inside it:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Reuse an existing id and you override that row instead of adding a new one. The file ships with all the available fields documented as comments.

### Running scripts on system events

Omarchy fires hooks at a handful of moments, and you can hang your own scripts off them. They live in `~/.config/omarchy/hooks/<event>.d/`, one directory per event, and every file in there that doesn't end in `.sample` runs with bash, as your user, when the event happens:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Right after the desktop has started |
| `post-update` | Near the end of `omarchy update`, after packages, migrations, and service restarts, before mise tools are updated |
| `pre-refresh-pacman` | After `omarchy refresh pacman` re-syncs the package config, before it updates packages; a channel switch runs it during that same refresh step |
| `theme-set` | After a theme change (theme name in `$1`) |
| `font-set` | After a font change (font name in `$1`) |
| `battery-low` | When the battery gets low (percentage in `$1`) |

Each of those directories already holds a `.sample` file showing the shape of a hook. Drop the `.sample` from the name to put it to work. To install a script you've written elsewhere, use `omarchy hook install post-boot ~/my-hook`, which copies it in and makes it executable.

Two notes for the package hooks:

- `pre-refresh-pacman` is where custom repositories or `IgnorePkg` lines belong, since it runs before the package transaction.
- A hook that uses `sudo` won't ask for your password again: `post-update` runs while `omarchy update`'s sudo authorization is still fresh, and `pre-refresh-pacman` runs right after `omarchy refresh pacman` has used sudo itself.

### Hacking on Omarchy itself

Look, this is your computer. You can do whatever you want with it. But if you insist on changing the internal Omarchy files, don't edit `/usr/share/omarchy`. Switch to the dev channel via _Update > Channel > Dev_ instead. That links Omarchy to a git checkout of the source code in `~/omarchy`, which you're free to change to your heart's content. Ain't nobody here to tell you what to do!
