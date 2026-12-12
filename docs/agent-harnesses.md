# Coding-agent harnesses

A coding agent Omarchy does not ship is delivered through the existing plugin system: install the integration with `omarchy plugin add`, update it with `omarchy plugin update`, and remove it with `omarchy plugin remove`. The integration declares its harness, and from that Omarchy knows what to install, what to run, how to open it with a project and a prompt, and how to clear it when the integration goes.

An integration describes how its harness *launches*, because only the integration knows that. How an Omarchy harness launches stays in `omarchy-agent`, next to the code that reads it: those flags are not uniform — a session to resume, a prompt on stdin, a window title, a permission spelling — and upstream adds to them as harnesses grow new ones. A harness Omarchy ships therefore declares only who it is and how it installs, which keeps that file from becoming a second place to edit every time an agent changes its flags.

A harness is not a new plugin kind. It is optional `agentHarness` metadata on a normal plugin manifest. A plugin that declares `agentHarness` may use `"kinds": []` and `"entryPoints": {}` when it has no Quickshell UI; the registry treats it as installed metadata and never tries to load it. Ordinary plugins still need at least one supported `kind` and matching `entryPoint`. The harness is available whenever its plugin is installed; enabling applies only to any Quickshell entry points the plugin also declares.

Built-in harnesses are named in `default/agents/harnesses.json`, which is the catalog's list of identities and install steps: their ids and aliases are reserved against an integration claiming the same name. A third-party plugin can expose one from its root `manifest.json`; this example is a harness-only plugin, so it deliberately has no QML entry point:

```json
{
  "schemaVersion": 1,
  "id": "acme.agent-integration",
  "name": "Acme agent integration",
  "version": "1.0.0",
  "description": "Adds the Acme coding-agent harness",
  "kinds": [],
  "entryPoints": {},
  "agentHarness": {
    "id": "acme-agent",
    "name": "Acme Agent",
    "aliases": ["acme"],
    "icon": "󰚩",
    "install": {
      "type": "manual",
      "command": "acme-agent"
    },
    "launch": {
      "mode": "terminal",
      "command": ["acme-agent", "--accept"],
      "promptCommand": ["acme-agent", "--accept", "--prompt", "{prompt}"]
    }
  }
}
```

Install and select it normally:

```bash
omarchy plugin add https://github.com/acme/omarchy-acme-agent.git
omarchy default agent acme-agent
```

A third-party harness declares `install.type` as `manual`: Omarchy launches the command it names and never installs it, so the user's own install is what the harness runs. A built-in harness instead declares `package`, which `omarchy-install-ai-cli` installs, `installer` with the name of an `omarchy-install-*` script that answers `--check` and `--now`, or `none` for one that already ships with the base install. `command` and `promptCommand` are argv arrays, not shell snippets. The only substitutions are `{project}` and `{prompt}`; other brace-delimited placeholders are rejected. A launch mode is either `terminal`, which opens Omarchy's standard agent terminal, or `browser`, which runs directly for browser-first harnesses. A declared harness opens a new session: `--session` and `--continue` are refused, because only the integration knows how its own agent resumes and the declaration carries no such form. Optional `launch.windowTitle` names the window, with control characters refused so a title cannot carry a terminal escape, and `launch.homeEnv` names the variable that holds the harness's config directory, which must be an environment variable name. A harness-only plugin is available as soon as it is installed and cannot be enabled because it has no shell component. Removing its plugin clears it as the default harness if it was selected; updating it clears the selection when its harness identity changes or is removed. Harness IDs and aliases cannot conflict with another integration when adding or updating; existing legacy conflicts remain deterministic but emit a warning so they can be repaired. Plugin installation already requires explicit trust and rejects unsafe manifests and symlinks; harness metadata adds no arbitrary installation hook.

An agent that takes no prompt argument, such as a browser UI, sets `launch.promptViaClipboard` to its display name: a prompted launch then opens the agent and puts the prompt on the clipboard instead of dropping it. An agent that reads its first message from standard input sets `launch.promptStdin` to `true`, and the prompt is piped in.
