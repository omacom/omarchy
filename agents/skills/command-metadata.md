# Command Metadata

Read this before adding or changing commands in `bin/`.

Commands in `bin/` can declare CLI metadata in comments near the top of the
file. `bin/omarchy` scans the first 80 lines, and tests expect command metadata
to remain valid.

Supported metadata keys:

- `# omarchy:group=...` - override the command group inferred from the filename
- `# omarchy:name=...` - override the command name inferred from the filename
- `# omarchy:summary=...` - short help text
- `# omarchy:args=...` - usage arguments
- `# omarchy:subcommand=<args> — <summary>` - one line per subcommand, for a command that takes subcommands (`omarchy bar use <id>`, `omarchy bar reset`, ...); listings and help show each on its own row with its own summary, and `args` is derived from them
- `# omarchy:examples=...` - examples separated with ` | `
- `# omarchy:complete=<command>` - a command printing, one per line, the values Tab completes for an open argument like `<theme-name>` (`omarchy-theme-list --folders`); bash completion and Tiny's launcher both read it through `omarchy-cmd-complete`, which also leaves hidden commands out
- `# omarchy:alias=...` / `# omarchy:aliases=...` - alternate routes
- `# omarchy:hidden=true` - hide from default command listings
- `# omarchy:requires-sudo=true` - mark commands that require sudo

Only use `omarchy:examples` where there are args that need explaining.

Prefer explicit metadata for user-facing commands. Keep routes consistent with
the filename unless there is a deliberate alias or compatibility route.

Example:

```bash
# omarchy:summary=Take a screenshot
# omarchy:args=[smart|region|windows|fullscreen] [slurp|copy]
# omarchy:examples=omarchy screenshot | omarchy capture screenshot region
```
