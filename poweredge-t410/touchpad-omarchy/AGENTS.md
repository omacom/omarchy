# TouchPad Omarchy development

Work from the directory containing this file. Inside the Omarchy fork, that is `poweredge-t410/touchpad-omarchy/`. The tools below index this directory explicitly.

## Local code context

Install the development tools once with `.agents/setup-context`, then run `.agents/context check`. Setup downloads locked packages, verifies the npm and Archify archives, and builds the Kotlin grammar that Graft loads. The tested host is x86-64 Linux with Node 26, matching Node headers, Python 3, a C/C++ toolchain, curl, tar, sha256sum and Git. The setup uses its own ignored npm cache and requires no npm installation on the host.

| Task | Command |
| --- | --- |
| Orient to the host code | `.agents/context map --max-dirs 4` |
| Locate a definition | `.agents/context ask 'session' -n 2 --source` |
| Find references | `.agents/context callers session` |
| Inspect signatures | `.agents/context skeleton host/panel.py` |
| Refresh after edits | `.agents/context build` |
| Render the transport diagram | `.agents/context diagram` |

Use a narrow query, then inspect its source span. The graph covers recognized extensions, including Python and Lua. Read the extensionless installers, host controller, webOS handlers, and Upstart files directly with `rg`. A missing graph hit for one of these files says nothing about its callers.

Graft 0.18.0 runs its local structural index and retrieval with telemetry disabled and an isolated environment. Archify 2.16.0 validates or renders the transport diagram from `.agents/architecture.json`. Generated cards and HTML stay under ignored paths. Both top-level tools use the MIT license. Their packages retain the third-party notices. [Graft 0.18.0](https://www.npmjs.com/package/@nanonets/graft/v/0.18.0) · [Archify 2.16.0](https://github.com/tt-a1i/archify/tree/v2.16.0)

## Coder and reviewer handoff

The coder traces the relevant desktop, transport or device path, makes the change, and records which checks exercised it. Keep local certificates, addresses, Wi-Fi settings, and device identities outside the checkout.

An independent reviewer inspects the diff, verifies that the named source paths support the claims, and checks pairing, account boundaries, and recovery where relevant. Record observation separately for host simulation, tablet decoder logs, and the physical display.

Run `.agents/context check` from this directory for the project-local CI check. It checks shell, Python and tablet controller syntax, builds the graph, checks a known source lookup, and validates the architecture diagram. Hardware acceptance and functional tests remain separate. Update the diagram when the desktop transport topology changes. The parent fork can call this same command in its own CI after setup.

Claude Code can load the project-local MCP configuration, skills, and agent roles when started in this directory. From a client configured at the fork root, register `.agents/context mcp` using this project's full path. The command speaks MCP over stdio.
