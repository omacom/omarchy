# Plan: Circle — a trusted ring of your machines (Circle Transit + SSH)

Revision 3. Rev 3 sets **Circle Transit (`omacom/circle` `circled` + `circle0`)** as the **default** always-reachable underlay (no `.local` hostnames that break at a coffee shop, no Tailscale account required, and **no exit nodes**), while keeping **SSH + per-machine TPM keys** (PR #22435) as the unified access and capability layer on top — alongside optional **Tailscale** and **Direct SSH** peers (like `nyc-a2` or company tailnet model sharing). Preserves all security and reliability hardening from the Codex (`gpt-6.2-sol`) and Claude Opus 5.5 reviews.

## Problem

Omarchy users with more than one machine — a laptop, a desktop workstation, a GPU/Spark box, a cloud build server like `nyc-a2`, or an Omarchy Server in a closet — currently hit a wall of disconnected multi-machine plumbing. Every feature invents its own way to find, trust, and talk to your other boxes:

- **Theme sync** (`omarchy-theme-set-herdr-machines`) queries `herdr machine list` and stops working if you don't run Herdr.
- **Local models** (`omarchy models pair <host>`) keeps its own pairing list over Tailscale or Circle.
- **Agent logins** (`omarchy agent account copy <ssh-host>`) takes a raw hostname one box at a time.
- **File handoff** splits across `omarchy tailscale send`, `circle drop`, SFTP in Folio, and Dropbox.
- **Desktop continuity** (`omacom/reach`, `omacom/gliff`) each expect their own peer addresses and network setup.
- **Remote builds** (compiling C++/Qt, Go, or Rust on a 32-core build box and shipping binaries back to a laptop) have no built-in workflow at all — every coding agent session has to be taught ad-hoc `rsync`/`ssh`/`scp` commands from scratch.

At the same time, relying on LAN-only `.local` hostnames breaks the moment you take your laptop to a coffee shop, and requiring a third-party Tailscale account for personal machines breaks Omarchy's self-contained ethos. Conversely, turning `omacom/circle` into a full internet VPN with exit nodes (`#21` nftables/Docker `FORWARD` routing) and a custom per-machine HTTPS CA (`#23`) adds massive networking and security complexity nobody needs for personal machine-to-machine workflows.

The ask: make **Circle** a first-class Omarchy concept built from **two clean, orthogonal layers**:

1. **Transit (always-works-anywhere reachability)**: **Circle Transit (`omacom/circle` `circled` + `circle0`) by default** — accountless peer-to-peer WireGuard mesh with CPace+ML-KEM pairing (`ABCD-2345`), STUN/TURN NAT traversal, and stable peer addresses that automatically go direct over LAN at home and roam seamlessly over WAN/TURN at a coffee shop. **No exit nodes.** Optional **Tailscale** and **Direct SSH** peers slot into the same peer list for cloud boxes (`nyc-a2`) or company tailnets.
2. **SSH + Capabilities (unified trust & features on top)**: **SSH + per-machine TPM SSH keys** (PR #22435) governs access, scopes, and every capability (remote builds, `~/Circle` sync, Gliff, Reach, Dots, Theme, Drop, Models, Backup), plus a simple **Guests / Shared** bucket so family and coworkers can drop files or use your AI models without ever getting shell access.

## Threat model

Stated up front so Circle never overpromises:

- **Defends against**: unauthorized access from machines outside your Circle (even other nodes on the same LAN or Tailscale tailnet — your tailnet is not your Circle); stolen SSH key files via hardware-bound TPM keys (PR #22435); MITM during initial pairing via `omacom/circle`'s CPace + ML-KEM code exchange and SSH `HostKeyAlias`-pinned host keys; lateral shell escalation from lower-trust peers or guests via one-way-by-default inbound trust and OpenSSH `restrict,command=` / `permitopen` enforcement; untrusted repo `.omarchy-build` persistence via hash-pinned user approval and `~/.local/bin` path containment.
- **Does not defend against**: a local process running as your user asking the live `ssh-tpm-agent` to sign or reusing an open `ControlMaster` socket (TPM binding prevents exfiltrating the private key file off disk, not live same-user misuse); a compromised `build` peer returning malicious compiled binaries that you execute locally (only grant `build` to machines you control); a peer explicitly granted `+shell` or `accounts` abusing that access; a removed peer retaining SSH access via a separate `github:<user>` key line until revoked there too.
- **No exit-node / internet VPN claim**: Circle Transit routes *only* traffic between Circle peers (`circle0`). It never routes default internet traffic, never touches `FORWARD` / Docker nftables rules, and never installs a system CA. If you want an exit node on hotel Wi-Fi, install Tailscale (`omarchy install service tailscale`) and control it from the Tailscale panel.
- **Privilege honesty**: `circled` runs as a tightly scoped root systemd service solely to manage the `circle0` WireGuard interface (the same privilege boundary as `tailscaled` or `NetworkManager`). All Circle CLI commands, SSH client operations, builds, `~/Circle` Syncthing, and panel controls run unprivileged as your user. Accepting inbound SSH uses `omarchy security sshd` (`ufw limit 22/tcp` or restricted to `circle0`/Tailscale, key-only).

## Shape

Two clean layers behind one peer registry (`~/.config/omarchy/circle.json`, mode `0600`, managed with `jq`), one CLI group (`omarchy circle <verb>`), and one bar panel (`shell/plugins/panels/circle/`):

- **Layer 1 — Always-reachable transit (no `.local` breakage)**:
  1. **Circle Transit (`circled` / `circle0`) — DEFAULT**: accountless WireGuard mesh (`omacom/circle`), `omarchy circle start` / `pair` (`ABCD-2345`), automatic LAN direct path at home and WAN/TURN roaming at a coffee shop on one stable peer address.
  2. **Direct SSH (optional per-peer)**: any public cloud box or VPS (`nyc-a2`) reachable everywhere by DNS/IP without installing `circled`.
  3. **Tailscale (optional per-peer & company sharing)**: for users who already run Tailscale instead of `circled`, or for zero-pairing company tailnet model sharing (`omarchy circle models share --tailnet`).
- **Layer 2 — Two simple trust buckets over SSH (no RBAC matrix)**:
  1. **My Machines** — your own boxes. Explicit `outbound` and `inbound` grants, one-way-by-default inbound SSH (`nyc-a2` gets `inbound: []`), and OpenSSH `restrict,command="omarchy-circle-serve <peer>"` on inbound keys unless `+shell` is explicitly granted.
  2. **Guests / Shared** — family and coworkers. **No shell login, ever.** Only two capabilities: **File Drop** (`restrict,command="omarchy-circle-receive drop"`) and **AI Models** (`restrict,permitopen="127.0.0.1:11431",command="/usr/bin/false"` for individual guests, or `omarchy circle models share --tailnet` for company tailnet model sharing).
- **Every capability degrades cleanly to local mode** when no peer is configured or reachable.

## Rejected approaches

- **Relying on `.local` (mDNS) hostnames**: stops working the moment you walk into a coffee shop or hotel. Circle Transit (`circled`) gives you direct LAN speed at home *and* transparent NAT traversal away from home on the exact same stable address — without requiring a Tailscale account.
- **Exit nodes (`omacom/circle#21`) and per-machine HTTPS CAs (`omacom/circle#23`)**: exit nodes require invasive nftables/Docker `FORWARD` routing and turn Circle into a full VPN; per-machine CAs require injecting trust anchors into the OS and browsers. Keep `circled` strictly focused on P2P reachability.
- **Auto-trusting an entire Tailscale tailnet for personal machines**: a tailnet commonly includes work servers, shared boxes, phones, and teammates. Personal Circle membership stays explicit and opt-in (only opt-in `--tailnet` model sharing opens port `11431` on `tailscale0`).
- **Unrestricted reciprocal SSH for every peer**: giving a cloud build box a full shell back into your laptop defeats per-machine scopes and turns one compromised build server into total lateral compromise. Inbound keys are opt-in and restricted by default.
- **`omacom/circle` generating its own unencrypted `~/.ssh/id_circle_ed25519` key**: duplicates PR #22435 and leaves a passphrase-less private key file on disk. Reusing PR #22435's per-machine TPM key (`~/.ssh/id_tpm`, ed25519 fallback on non-TPM VMs) keeps private keys hardware-bound.
- **`rsync --delete` into the same real checkout path on the build server**: if the build server is your desktop with the same `~/Work/...` layout, `--delete` wipes uncommitted work there, and different usernames break it. Use a dedicated mirror root with a sentinel marker and `bwrap --bind` for matching paths.
- **Putting a bare `.omarchy-dots.git` inside `~/Circle` (Syncthing)** or **symlinking `~/Circle/dots` (as in `omacom/circle#13`)**: Syncthing replicates git refs/packs as raw files, corrupting live bare repos on concurrent writes and letting any `sync`-only peer inject git hooks or `.bashrc` commands. `omarchy circle dots` uses real hermetic Git over SSH only.
- **TOML in bash**: bash has no built-in TOML parser. Use JSON + `jq`, which Omarchy already ships and tests everywhere.

## Design

### Transit integration (`circled` default + optional Tailscale / Direct SSH)

Circle Transit (`circled` from `omacom/circle`) is the default underlay on Omarchy:

- **Starting & pairing (`omarchy circle start`, `omarchy circle pair`, `omarchy circle join <code>`)**: wraps `circle create` / `circle auth` / `circle join` so new users get an accountless, coffee-shop-proof mesh in 10 seconds with a one-time `ABCD-2345` code (CPace + ML-KEM).
- **One stable address everywhere**: `circled` assigns each member a stable `circle0` address and maintains its roster over gossip + broker presence. At home, disco pings automatically find the direct LAN path (< 1 ms); away from home, `circled` seamlessly switches to direct WAN or TURN relay without changing the peer's address or dropping the identity pin.
- **Mixed-transit support**: a user can run `circled` for their personal Omarchy machines *and* also add a standalone cloud build box (`omarchy circle add nyc-a2` over direct SSH) or Tailscale peer (`omarchy circle add spark --via tailscale`) in the exact same `circle.json` registry.
- **Zero `.local` fallback**: Circle never relies on mDNS `.local` hostnames that silently break off-LAN. Every peer has a durable, off-LAN-capable address (`circle_ip`, `tailscale_ip`, or public `ssh_host`).

### Peer manifest and state

Each machine stores its Circle overlay metadata (scopes, hardware facts, guests, direct/Tailscale peers, defaults, shared models) in `~/.config/omarchy/circle.json` (mode `0600`), while `circled` owns its WireGuard mesh roster in `/var/lib/circle/network.json`. Ephemeral runtime state (`ControlMaster` sockets, locks, status cache) lives in `$XDG_RUNTIME_DIR/omarchy-circle/` (mode `0700`). Both `~/.config/omarchy/circle.json` and `~/.config/omarchy/circle/` are **explicitly excluded** from `plans/dots.md` so syncing dotfiles never clones `[self]` or injects SSH configs onto another machine.

```json
{
  "version": 1,
  "transit": "circle",
  "self": {
    "name": "cph-laptop",
    "user": "dhh",
    "arch": "x86_64",
    "edition": "desktop",
    "ssh_pubkey": "ssh-ed25519 AAAA...",
    "syncthing_id": "ABCDEFG-..."
  },
  "defaults": {
    "build_peer": "nyc-a2"
  },
  "peers": {
    "omarchy-desktop": {
      "kind": "machine",
      "via": "circle",
      "circle_ip": "100.120.0.2",
      "ssh_user": "dhh",
      "ssh_port": 22,
      "arch": "x86_64",
      "cores": 24,
      "ram_gb": 128,
      "gpu": "RTX 5090",
      "edition": "desktop",
      "ssh_pubkey": "ssh-ed25519 AAAA...",
      "ssh_key_fp": "SHA256:...",
      "syncthing_id": "DEFGHIJ-...",
      "outbound": ["sync", "dots", "theme", "gliff", "reach", "models", "drop"],
      "inbound": ["drop", "theme", "dots", "models"]
    },
    "nyc-a2": {
      "kind": "machine",
      "via": "ssh",
      "ssh_host": "nyc-a2",
      "ssh_user": "dhh",
      "ssh_port": 22,
      "arch": "x86_64",
      "cores": 32,
      "ram_gb": 64,
      "gpu": "",
      "edition": "desktop",
      "ssh_pubkey": "ssh-ed25519 AAAA...",
      "ssh_key_fp": "SHA256:...",
      "outbound": ["build", "drop"],
      "inbound": []
    },
    "sarah": {
      "kind": "guest",
      "via": "circle",
      "circle_ip": "100.120.0.5",
      "ssh_user": "sarah",
      "ssh_pubkey": "ssh-ed25519 AAAA...",
      "ssh_key_fp": "SHA256:...",
      "outbound": ["drop"],
      "inbound": ["drop", "models"]
    }
  },
  "shared_models": [
    {
      "name": "office-spark",
      "url": "http://100.84.12.40:11431",
      "via": "tailnet"
    }
  ]
}
```

- **Strict validation on every field**: peer slugs (`^[a-z0-9][a-z0-9._-]{0,62}$`), usernames (`^[a-z_][a-z0-9_-]{0,31}$`), ports (`1..65535`), hostnames/IPs, pubkeys (`^(ssh-ed25519|ecdsa-sha2-nistp256|sk-ssh-ed25519@openssh\.com) [A-Za-z0-9+/=]+$`), and Syncthing IDs are validated against strict regexes before writing `circle.json` or generating `ssh_config`. Probed display fields (`gpu`, `edition`) never reach `ssh_config`.
- **Distinct peer identity**: peers store explicit `via` (`circle` | `tailscale` | `ssh`), `ssh_user`, `ssh_port`, and `ssh_key_fp`, so two users on one machine or a reinstalled host never silently collide.
- **Separate `outbound` and `inbound` grants**:
  - `outbound`: what *this* machine is allowed to initiate against that peer (`build`, `sync`, `dots`, `theme`, `gliff`, `reach`, `models`, `drop`, `backup`, `accounts`).
  - `inbound`: what *that peer* is allowed to initiate against *this* machine (`drop`, `models`, `theme`, `dots`, `shell`). Adding a build server like `nyc-a2` gives it `inbound: []` by default — your laptop talks to `nyc-a2`, `nyc-a2` cannot SSH back into your laptop.

### SSH identity, locking, and PR #22435 integration

Circle replaces `omacom/circle`'s unencrypted SSH key with PR #22435's hardware-bound TPM key (`omarchy security ssh`) and hardens the shared `authorized_keys` boundary:

- **Single locked `authorized_keys` writer**: PR #22435's `omarchy-security-ssh-sync` currently renames without `flock` and `omarchy-security-sshd --key` appends directly (`>>`). Step 1 introduces one shared helper (`omarchy-security-ssh-authorize`) that resolves symlinks, takes `flock` on a lock file beside the real target, writes atomically via temp file + `mv`, and updates both `sync` and `sshd` to use it.
- **Consistent tagging**: Circle owns lines whose third-field comment is `circle:<peer>` (own machines) or `circle-guest:<name>` (guests), matching `omarchy-security-ssh-sync`'s `github:<user>` format with zero parser drift. Circle never touches `github:` or hand-added keys.
- **Deterministic isolated SSH config (`~/.config/omarchy/circle/ssh_config`)**: Circle's own commands invoke `ssh -F ~/.config/omarchy/circle/ssh_config` (and for Gliff/Folio, an `Include` placed at the *top* of `~/.ssh/config` so it wins before `Host *`). Every generated `Host` block pins:
  - `IdentityAgent $XDG_RUNTIME_DIR/ssh-tpm-agent.sock` (when TPM key is active — overrides 1Password or stale/forwarded `SSH_AUTH_SOCK` deterministically, whereas `IdentitiesOnly yes` alone does not!)
  - `IdentityFile ~/.ssh/id_tpm.pub` (or `~/.ssh/id_ed25519.pub` on non-TPM hosts) + `IdentitiesOnly yes` + `ForwardAgent no`
  - `HostKeyAlias <peer>` + `UserKnownHostsFile ~/.config/omarchy/circle/known_hosts` + `StrictHostKeyChecking yes` (one stable host-key pin immune to IP changes)
  - `ControlMaster auto`, `ControlPath $XDG_RUNTIME_DIR/omarchy-circle/cm-%C`, `ControlPersist 10m`, `ServerAliveInterval 5`, `ServerAliveCountMax 2` (plus `ssh -O check` before reuse and tearing down masters on NetworkManager route change / resume so roaming never hangs)
- **Receiving-side scope enforcement**:
  - Inbound peer keys without `+shell` are written as `restrict,command="omarchy-circle-serve <peer>" <pubkey> circle:<peer>`. The dispatcher reads the allowed `inbound` verbs from local `circle.json` and rejects anything else.
  - Guest keys are written with `restrict,command="omarchy-circle-receive drop"` (for `drop`) and/or `restrict,permitopen="127.0.0.1:11431",command="/usr/bin/false"` (for `models`) — zero shell, zero PTY, zero agent forwarding, zero arbitrary commands.
  - Full shell login requires explicit `omarchy circle trust <peer> +shell` on the receiving machine.
- **Tailscale SSH guard**: for `via: "tailscale"` peers, inspect `tailscale status --json` to detect if Tailscale SSH is active on the target (which bypasses `authorized_keys` and presents its own host key); warn clearly and refuse to pretend Circle revocation governs that path.
- **Honest revocation and `rekey`**:
  - `omarchy circle remove <name>` removes the peer from `circled` (if `via: "circle"`) and `circle.json`, strips its `circle:<name>` / `circle-guest:<name>` line under the shared lock, removes its Syncthing device ID, closes any open `ControlMaster` (`ssh -O exit`), and checks whether the same key fingerprint is still authorized under `github:<user>` or another line — warning loudly if residual access remains.
  - `omarchy circle rekey` regenerates/re-reads `omarchy security ssh key` after an AMD fTPM reset or BIOS update and updates reachable Circle peers cleanly.

### Guests and company Tailnet sharing (family & coworkers, zero ACL bloat)

Circle stays simple by separating **My Machines** from **Guests / Shared** instead of inventing an enterprise ACL system:

1. **Family / individual coworker (`omarchy circle guest add <name> [--drop] [--models]`)**:
   - Can pair over Circle Transit (zero Tailscale needed) or Tailscale/SSH — exchanging just the guest's public key, with **no full shell, no `~/Circle` sync, no `dots`, no `build`**.
   - **File Drop**: guest runs `omarchy circle drop <host> <file>` → hits `restrict,command="omarchy-circle-receive drop"` → streams bounded files safely into `~/Downloads` (sanitized basename, no overwrites, desktop notification).
   - **AI Models**: guest runs `omarchy circle models use <host>` → opens a locked-down `permitopen="127.0.0.1:11431"` SSH tunnel to the host's local model proxy (`omarchy models`).
   - Revoking is one command (`omarchy circle remove <name>`), deleting the single `circle-guest:<name>` line (and removing the guest from `circled` if paired there).

2. **Company Tailnet model sharing (`omarchy circle models share --tailnet`)**:
   - For a shared office/company GPU box (e.g. a Spark on a 37signals tailnet) where pairing 30 coworkers individually makes no sense:
   - On the GPU box: `omarchy circle models share --tailnet` exposes `11431/tcp` on `tailscale0` (building on `omarchy models share` / `#18733`) with zero per-person SSH key exchange — Tailscale itself is the company access boundary.
   - On any coworker's machine: `omarchy circle models use <host>` (or one-click discovery under **Shared** in the Circle panel) adds an entry to `shared_models` in `circle.json` and wires it into Omarchy's model selector. No SSH login, no shell, just one unified place where all model sharing lives.

### Reachability and presence

Distinguish real reachability states instead of collapsing everything into "offline":

- `online` — `circled` disco path active (`direct` or `relay` + RTT) or active `ControlMaster` / authenticated SSH check against the pinned host key.
- `reachable` — `tailscale status --json` reports peer online (not yet SSH-verified; never shown as hard-failed on a 1 s DERP cold start).
- `auth_failed` / `host_key_changed` / `offline` — surfaced distinctly in `omarchy circle status` and the panel so a broken key or MITM warning is never disguised as "machine asleep".

### Capabilities on top of Circle

#### 1. Remote builds (`omarchy circle build`)

Offloads heavy compiles and test suites (C++/Qt, Go, Rust, Rails) to `[defaults].build_peer` (e.g. `nyc-a2` over direct SSH, or a home workstation over Circle Transit):

- **Contained mirror root (never overwrites real checkouts)**: mirrors to `~/.cache/omarchy/circle-build/<client-slug>/<repo-slug>/` on the build host and writes a `.omarchy-build-mirror` sentinel file. Circle refuses `--delete` unless that sentinel exists, refuses source paths outside `$HOME`, and rejects empty/`/` sources.
- **Matching diagnostic paths via `bwrap`**: when `bubblewrap` is available on the build host, the remote build runs inside an unprivileged mount namespace (`bwrap --bind <mirror> <local-abspath>`) so compiler diagnostics, test locations, and debug info match your laptop's paths without ever touching a real checkout on the build server or breaking when usernames differ.
- **Secret exclusion & cache preservation**: excludes gitignored files by default (`--filter=':- .gitignore'`) so `.env`, Rails `config/master.key`, and local credentials are never uploaded to a cloud box. Build output directories are both excluded from upload and protected on the remote (`- /build/` + `P /build/`, `- /target/` + `P /target/`) so local builds never clobber the remote incremental cache. Version metadata (`GIT_COMMIT` / `GIT_DESCRIBE`) is passed explicitly rather than blindly shipping `.git`; opt-in `--with-git` covers builds that strictly inspect git history.
- **Full-lifecycle remote `flock`**: holds a per-mirror `flock` across `rsync` + build + `--pull` so parallel coding-agent sessions or two laptops targeting `nyc-a2` never interleave.
- **Safe argv & non-interactive toolchains**: builds remote commands with `printf %q` and `rsync -s` (`--protect-args`), and prepends `~/.local/share/mise/shims` and `~/.local/bin` on the remote shell.
- **Untrusted `.omarchy-build` protection**: `.omarchy-build` is treated as untrusted repo input. `pull` sources must resolve inside the repo (no `..`, `--no-links`), `--install` destinations are restricted to `~/.local/bin/`, and installing from `.omarchy-build` requires one-time per-repo approval tied to the file's SHA-256 hash (like `direnv allow`). Installs stage a temp file in `~/.local/bin/` and atomically `mv` it into place so running binaries are replaced cleanly without `ETXTBSY`.
- **Real ABI parity check**: for dynamically linked pulled binaries, inspect `DT_NEEDED` via `readelf` + `pacman -Qo` on remote vs local and warn when the remote's linked library package (e.g. `glibc`, `qt6-base`) is newer than local or architectures mismatch (without blocking valid Go/Rust cross-compiles).
- **Explicit pre-flight local fallback**: if the build peer is unreachable *before* the remote run starts, fall back to running locally with a clear notice; never silently re-run locally after a remote build has already started or failed.

#### 2. Continuous folder sync (`omarchy circle sync` — `~/Circle`)

Adopts the Dropbox/Syncthing core from `omacom/circle#13`:

- Isolated Syncthing 2 user service (`omarchy-circle-sync.service`, config in `~/.local/state/omarchy/circle-syncthing/`, loopback-only authenticated API).
- Global discovery, relays, and NAT traversal disabled in Syncthing itself (Circle Transit or Tailscale already handles NAT traversal cleanly!); peers connect **only** to explicitly pinned `syncthing_id` devices from `circle.json` (`sync` scope) using their stable `circle_ip` (or `tailscale_ip`) on a per-UID port. Introducers and auto-accept stay off.
- 30-day trash/versioning in `~/Circle/.stversions` (honestly documented as incoming-change versioning, not a substitute for `omarchy backup`).
- Folio pins `~/Circle` alongside peer SFTP bookmarks.

#### 3. Dotfiles (`omarchy circle dots`)

Connects directly to `plans/dots.md` — **never** via a bare repo inside Syncthing:

- `omarchy circle dots push/pull` runs `plans/dots.md`'s hermetic git (`GIT_CONFIG_GLOBAL=/dev/null`, hooks disabled, audited manifest, `local`-tier exclusions, pre-pull snapshots) directly over SSH to a `dots`-scoped peer's bare repo (via the restricted dispatcher), preserving divergent-push protection and keeping `sync`-only peers isolated from executable dotfiles.

#### 4. Gliff, Reach, Models, Theme, Accounts, Drop, and Backup

- **Gliff**: `omarchy circle gliff <peer> [--headless]` launches Gliff using Circle's isolated TPM SSH config over `circle0` (or Tailscale/SSH) — works at home and on the road.
- **Reach**: rides `circle0` (where `circled` automatically uses the direct < 1 ms LAN path when both machines are at the same desk and WireGuard already authenticates the peer cryptographically!) — gated by direct path + `< 15 ms` RTT, plus key verification for non-`circle0` peers.
- **Models**: unifies personal GPU peers (`omarchy circle models`, over `circle0` or SSH tunnel), individual guest forwarding (`permitopen`), and company tailnet model sharing (`--tailnet`).
- **Theme sync**: pushes `omarchy theme set` through the restricted inbound dispatcher to `theme`-scoped desktops and Omarchy Server BBS boxes (decoupling from Herdr).
- **Backup (`plans/backup.md`)**: peers with `backup` scope appear as candidate SFTP destinations inside `omarchy backup`'s own setup/recovery wizard (honestly flagging same-premises non-off-site trade-offs).
- **Accounts**: deferred until `omarchy-agent-account-copy` OAuth refresh-token rotation behavior across concurrent machines is verified; always explicit opt-in (`+accounts`).

### Bar panel (`shell/plugins/panels/circle/`)

One keyboard-driven `KeyboardPanel` (~392 px wide, live Omarchy theme tokens, refined from Claude Fable's mockup without exit-node/VPN clutter):

- **PanelHero**: Circle ring icon, this machine's name, concise status (`4 of 5 online · Circle Transit`), and master `circled` toggle (`up`/`down`).
- **Service rows**: `~/Circle` (Syncthing status + Folio button + switch) and `Build` (active build server + core count, click to pick or switch to Local), plus compact capability chips (`Dots`, `Theme`, `Reach`, `Models`).
- **Contextual Reach desk strip**: shown *only* when a verified nearby `reach` desktop has a direct `< 15 ms` path.
- **My Machines**: online/reachable/attention dot, machine name, concise hardware/role meta (`32c x86_64 · build`), path (`Direct · 1 ms` / `Relay · 38 ms` / `SSH · 19 ms`); cursor/hover reveals `PanelActionButton`s (**Drop**, **Gliff** mirror/headless, **Folio / Copy**, **More** for inline grants, host fingerprint, and two-click Remove).
- **Shared** (hidden when empty): family/coworker guests (`sarah · drop, models`) and company tailnet shared model hosts (`office-spark · models via tailnet`).
- **Inline `+ Add`**: one-click **Show pairing code (`ABCD-2345`)** / **Join with code** (Circle Transit default), plus tabs for **Direct SSH / Tailscale** (`nyc-a2`) and **Guest invite** (`--drop` / `--models`).

## User-facing CLI surface

A new `circle` group in `bin/omarchy` (`GROUP_DESCRIPTIONS`), invoked as `omarchy circle <verb>`:

- `omarchy circle start | up | down` — create, start, or pause Circle Transit (`circled`)
- `omarchy circle pair [--yes]` / `omarchy circle join <code>` — pair a new machine into Circle Transit with a one-time `ABCD-2345` code (CPace + ML-KEM) and exchange TPM SSH keys
- `omarchy circle add <ssh-host> [--via ssh|tailscale] [--name <slug>] [--inbound <verbs>]` — add a standalone Direct SSH (`nyc-a2`) or Tailscale peer alongside Circle Transit
- `omarchy circle status [--refresh] [--json]` — show transit state, peers, path (`direct`/`relay`/`ssh`/`tailscale`), latency, hardware facts, and active roles
- `omarchy circle remove <name>` — remove peer/guest from `circled` and `circle.json`, revoke its `authorized_keys` line, drop Syncthing peer, close active ControlMaster, warn on residual `github:` access
- `omarchy circle trust <name> [+<scope>|-<scope>...] [--inbound +<verb>|-<verb>...]` — inspect or update outbound/inbound grants
- `omarchy circle rekey` — rotate/re-publish this machine's TPM SSH key after a TPM reset
- `omarchy circle build [set <name>|unset|status|clean|allow] [--pull <path>...] [--install <src:dst>...] [--with-git] -- <cmd...>` — offload builds/tests to the build server with contained mirror, `bwrap`, and pre-flight local fallback
- `omarchy circle guest add <name> [--drop] [--models]` — add a zero-shell family/coworker guest
- `omarchy circle models [share --tailnet|--off|use <host>|list|status]` — manage personal, guest, and company-tailnet AI model sharing
- `omarchy circle drop <name> <file...>` — send files to a machine or guest into `~/Downloads`
- `omarchy circle sync [on|off|status|open]` — manage `~/Circle` Syncthing folder sync
- `omarchy circle gliff <name> [--headless]` — open a Gliff mirror or private virtual screen
- `omarchy circle reach [on|off|arrange <names...>|status]` — manage nearby desk keyboard/mouse/clipboard sharing
- `omarchy circle dots [push|pull|status]` — sync `omarchy dots` over SSH to a `dots`-scoped peer
- `omarchy circle theme [on|off]` — mirror theme changes to `theme`-scoped peers

*(Note: `omarchy circle exec all` is deliberately omitted from v1 — bulk non-TTY `sudo` hangs/fails and conflicts with `plans/server.md`'s BBS greeter.)*

## Building-block roadmap

Build strictly one self-contained, immediately useful layer at a time. **Build order**: start with **Tailscale + Direct SSH** as the live transit first (working immediately on existing machines like `nyc-a2` and `cph-spark1`), keeping `via` (`tailscale` | `ssh` | `circle`) cleanly abstracted from Day 1, and plug **Circle Transit (`circled`)** in as the default transit backend once the stateless broker + TURN service is deployed. Each step ships with its own `test/shell.d/` coverage, `omarchy commands --check`, and real multi-machine verification against `nyc-a2` before moving to the next:

### Step 1 — Shared SSH lock + Circle peer registry (Tailscale & Direct SSH first)
- Extract `bin/omarchy-security-ssh-authorize` with `flock` + atomic rename + symlink resolution; migrate `omarchy-security-ssh-sync` and `omarchy-security-sshd` onto it.
- Implement `~/.config/omarchy/circle.json` (`jq` + strict field validation), isolated `~/.config/omarchy/circle/ssh_config` (`IdentityAgent`, `HostKeyAlias`, `StrictHostKeyChecking`, `ForwardAgent no`, roaming-safe `ControlMaster`), and `known_hosts`.
- Implement `omarchy circle add <host>` (auto-detecting Tailscale MagicDNS/IP vs Direct SSH, verifying host-key fingerprint, probing hardware facts, warning on Tailscale SSH), `status` (`--json`, `--refresh`), `remove` (with residual `github:` key check + `ssh -O exit`), `trust`, and `rekey`.
- Keep the `via` (`tailscale` | `ssh` | `circle`) transit seam clean so Circle Transit (`circled`) slots in without changing any consumer.
- Exclude `circle.json` and `circle/` from `plans/dots.md`'s manifest.
- **Payoff**: verified SSH inventory for your laptop + `nyc-a2` + `cph-spark1` + desktop over Tailscale & Direct SSH today, with instant `ControlMaster` reuse.

### Step 2 — Remote build server (`omarchy circle build`)
- Contained remote mirror (`~/.cache/omarchy/circle-build/<client>/<repo>/` + `.omarchy-build-mirror` sentinel) with `bwrap --bind` for local-matching diagnostic paths.
- `.gitignore`-filtered `rsync` (no secret leaks), `- /build/` + `P /build/` cache preservation, full-lifecycle remote `flock` (sync + build + pull), non-interactive `mise` PATH, `printf %q` + `rsync -s`.
- `readelf` + `pacman -Qo` ABI parity check, `.omarchy-build` hash-approval (`omarchy circle build allow`), atomic staging+rename into `~/.local/bin/`, explicit pre-flight offline local fallback.
- Wire into Omarchy's shared agent skills (`default/agents/`) so Claude, Codex, Antigravity, and Pi automatically offload builds on `nyc-a2`.
- **Payoff**: solves our daily `hey-qt` and `hey-cli` build workflow on `nyc-a2` (or any Circle machine) for you and every coding agent immediately.

### Step 3 — Restricted inbound dispatcher + Guests + Drop + Unified Model Sharing
- Implement `omarchy-circle-serve` and `omarchy-circle-receive` (`restrict,command=...` in `authorized_keys`) so inbound peers and guests never get a shell unless `+shell` is explicitly granted.
- Implement `omarchy circle drop <peer|guest> <files...>` (bounded safe write to `~/Downloads` + desktop notification).
- Implement `omarchy circle guest add <name> --drop --models` (`restrict,permitopen="127.0.0.1:11431",command="/usr/bin/false"`).
- Unify model sharing under `omarchy circle models`: personal GPU boxes (over `circle0` or SSH tunnel), individual guest forwarding, and `omarchy circle models share --tailnet` + `use <host>` for zero-pairing company tailnet model sharing.
- **Payoff**: family and coworkers can drop files and use your Spark/GPU AI models safely with zero shell access and zero ACL complexity.

### Step 4 — `~/Circle` folder sync (`omarchy circle sync`) + Folio
- Ship `omarchy-circle-sync.service` (isolated Syncthing 2 user service, loopback authenticated API, per-UID port, explicit device IDs + static `circle_ip` / `tailscale_ip` addresses, zero Syncthing global discovery/relays, 30-day `.stversions`).
- Sync `circle.json` `sync`-scoped peers automatically into Syncthing config on `pair`/`join`/`add`/`remove`/`trust`.
- Add `~/Circle` and Circle SFTP peer bookmarks in Folio.
- **Payoff**: self-hosted Dropbox replacement that works anywhere (home or coffee shop) with zero third-party cloud.

### Step 5 — Circle bar panel (`shell/plugins/panels/circle/`)
- Build the keyboard-driven `KeyboardPanel` (refining Claude Fable's design without exit-node/VPN chrome): `PanelHero` with Circle Transit toggle, `~/Circle` row, `Build` row, compact capability chips, `MY MACHINES` list with path/latency (`Direct`/`Relay`/`SSH`) and inline actions & trust scopes, contextual `SHARED` section (guests + tailnet models), and inline `+ Add` (`Show code` / `Join code` default + Direct SSH / Guest tabs).
- Visual verification via `omarchy agent look plugin` across all states (empty, everyday, syncing, building, guest/shared, error, light & dark themes).
- **Payoff**: one calm bar panel controlling your whole personal ring.

### Step 6 — Desktop continuity and config consumers (`gliff`, `reach`, `dots`, `theme`, `backup`, `accounts`)
- Wire `omarchy circle gliff <peer> [--headless]` using Circle's isolated TPM SSH config.
- Wire `omarchy circle reach` (direct `< 15 ms` path + verified peer key) and the panel's contextual nearby desk strip.
- Connect `omarchy circle dots` to `plans/dots.md` over SSH (via the restricted dispatcher), `omarchy circle theme` (decoupled from Herdr), `plans/backup.md` SFTP peer candidates, Herdr machine reading, and (after verifying OAuth refresh-token rotation) `omarchy circle accounts sync`.
- **Payoff**: all multi-machine Omarchy features converge on one peer list and one panel.

### Step 7 — Plug in Circle Transit (`omacom/circle` `circled` + `circle-server`) as the default transit
- Once `circle-server` (stateless broker + Cloudflare TURN) is deployed and `circle` / `circled` are packaged in `omarchy-pkgs`: wire `omarchy circle start | up | down | pair | join <code>` to `circled` as the default `via: "circle"` backend (zero Tailscale account needed, direct LAN at home + P2P/TURN at coffee shops, no exit nodes).
- Because Steps 1–6 already address peers through `circle.json` + `via`, every feature (`build`, `drop`, `models`, `sync`, `gliff`, `reach`, `dots`, `theme`, panel) works over Circle Transit automatically with zero rewrites.

## Open questions

1. **Packaging `omacom/circle` (`circled` + `circle`)**: should `omarchy-pkgs` ship `circle` + `circled` preinstalled on Omarchy (with `circled.service` off until the user clicks Start / runs `omarchy circle start`), or install it on demand on first `omarchy circle start`? Leaning: ship in `omarchy-pkgs` with `circled.service` disabled by default until opted in — zero background overhead if unused, instant 1-second setup when clicked.
2. **Guest reachability without Tailscale**: if a family member or coworker is on Omarchy and wants to drop files or use your models from a coffee shop without Tailscale, they can either join Circle Transit with a guest flag (so `circled` only routes them to *your* machine, not your whole mesh — or they only get restricted SSH keys on your host) or connect over a shared Tailnet. Worth confirming whether `circled` should support a guest/leaf peer flag or keep Circle Transit strictly for **My Machines** (with guests using Tailscale / direct SSH or an isolated guest hop).
3. **`bwrap` fallback on minimal non-Omarchy build boxes**: when a remote build host lacks `bubblewrap`, run directly inside `~/.cache/omarchy/circle-build/<client>/<repo>/`, and automatically use `bwrap --bind` whenever `bwrap` is present.
4. **Accounts sync (`omarchy circle accounts sync`)**: Claude and Codex rotate OAuth refresh tokens, so copying one login to multiple machines can trigger reuse detection and log one out. Keep `accounts` out until `omarchy-agent-account-copy`'s multi-machine token behavior is verified.
