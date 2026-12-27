use crate::json::escape_json_string;
use std::collections::{BTreeMap, BTreeSet, HashMap, HashSet};
use std::env;
use std::ffi::{OsStr, OsString};
use std::fs::{self, File};
use std::io::{BufRead, BufReader};
use std::os::unix::fs::{MetadataExt, PermissionsExt};
use std::os::unix::process::CommandExt;
use std::path::{Path, PathBuf};
use std::process::Command;

const METADATA_SCAN_LIMIT: usize = 80;

const FALLBACK_GROUP_DESCRIPTIONS: &[(&str, &str)] = &[
    ("agent", "AI coding agents, their accounts, usage, and desktop tools"),
    ("ascii", "Text drawn as ASCII art"),
    ("audio", "Audio input and output controls"),
    ("authenticated", "Checks for the accounts this computer is signed in to"),
    ("bar", "Omarchy shell bar layout and settings"),
    ("battery", "Battery status helpers"),
    ("bluetooth", "Bluetooth device controls"),
    ("boot", "Boot loader, boot images and snapshot boot entries"),
    ("branding", "About and screensaver branding"),
    ("brightness", "Display and keyboard brightness"),
    ("camera", "Webcam relay and image tuning"),
    ("capture", "Screenshots and screen recording"),
    ("channel", "Omarchy release channel management"),
    ("cmd", "Command and shortcut helpers"),
    ("crash", "Crash notification controls"),
    ("cursors", "Mouse cursor set management"),
    ("default", "Default application selection"),
    ("dev", "Omarchy development tools"),
    ("device", "Hardware controls and settings"),
    ("dictation", "Dictation recording"),
    ("disk", "Disk performance helpers"),
    ("display", "Display and text scaling"),
    ("dns", "DNS resolver configuration"),
    ("dock", "Dock shown on floating workspaces"),
    ("drive", "Drive mounting, selection, and encryption"),
    ("file", "File selection helpers"),
    ("font", "Font management"),
    ("games", "Game launchers and helpers"),
    ("hibernation", "Hibernation setup and removal"),
    ("hook", "User hook runner"),
    ("hw", "Hardware detection"),
    ("hyprland", "Hyprland window, monitor, and toggle controls"),
    ("icons", "App icon set management"),
    ("install", "Optional software installers"),
    ("kernel", "Default boot kernel selection"),
    ("language", "Display language and system locale"),
    ("launch", "Application launchers"),
    ("media", "Image and video upscaling, transcoding, and conversion"),
    ("menu", "Omarchy menu commands"),
    ("migrate", "Migration runner"),
    ("models", "Open models running on this machine and the tailnet"),
    ("monitor", "Monitor status helpers"),
    ("network", "Network, Wi-Fi, and Ethernet controls"),
    ("notification", "Notification helpers"),
    ("openclaw", "OpenClaw agent platform setup"),
    ("osd", "On-screen display status helpers"),
    ("pkg", "Package management helpers"),
    ("plugin", "Omarchy shell plugin and bar widget management"),
    ("power", "Power supply detection"),
    ("powerprofiles", "Power profile management"),
    ("refresh", "Reset config to defaults"),
    ("region", "The region this machine was installed for, and how dates, times, numbers and units are written"),
    ("reinstall", "Reinstall and reset workflows"),
    ("reminder", "Desktop notification reminders"),
    ("remove", "Removal workflows"),
    ("restart", "Restart Omarchy components"),
    ("rollcall", "Hardware roll call: what answers, what is there but broken, what is absent"),
    ("screensaver", "Screensaver selection, installation, and removal"),
    ("security", "Passwords, login, sudo, remote access, and Secure Boot"),
    ("setup", "Interactive setup wizards"),
    ("shell", "Omarchy shell IPC helpers"),
    ("snapshot", "System snapshots"),
    ("studio", "Studios for making themes and games with an agent"),
    ("sudo", "Sudo configuration helpers"),
    ("system", "System status, suspend, hibernate, reboot, shutdown, logout, and lock"),
    ("tailscale", "Tailscale helpers"),
    ("theme", "Theme management"),
    ("toggle", "Toggle Omarchy features"),
    ("tui", "Terminal UI launchers"),
    ("update", "Omarchy and system updates"),
    ("version", "Version and channel information"),
    ("voice", "Talk to Omarchy and hear it talk back"),
    ("voxtype", "Voxtype dictation"),
    ("weather", "Weather status"),
    ("webapp", "Web app launchers"),
    ("windows", "Windows VM management"),
];

pub fn parse_group_descriptions(content: &str) -> BTreeMap<String, String> {
    let mut map = BTreeMap::new();
    for raw_line in content.lines() {
        let line = raw_line.trim_start();
        let Some(rest) = line.strip_prefix("GROUP_DESCRIPTIONS[") else {
            continue;
        };
        let Some((raw_key, raw_val)) = rest.split_once("]=") else {
            continue;
        };
        let key = raw_key
            .trim()
            .trim_matches(|c| c == '"' || c == '\'');
        if key.is_empty() {
            continue;
        }
        let val_trimmed = raw_val.trim_end_matches('\r').trim();
        let val = if let Some(inner) = val_trimmed
            .strip_prefix('"')
            .and_then(|s| s.strip_suffix('"'))
        {
            unescape_bash_double_quoted(inner)
        } else if let Some(inner) = val_trimmed
            .strip_prefix('\'')
            .and_then(|s| s.strip_suffix('\''))
        {
            inner.to_string()
        } else {
            val_trimmed.to_string()
        };
        map.insert(key.to_string(), val);
    }
    map
}

fn unescape_bash_double_quoted(s: &str) -> String {
    let mut out = String::with_capacity(s.len());
    let mut chars = s.chars();
    while let Some(ch) = chars.next() {
        if ch == '\\' {
            match chars.next() {
                Some(next @ ('"' | '\\' | '$' | '`')) => out.push(next),
                Some(other) => {
                    out.push('\\');
                    out.push(other);
                }
                None => out.push('\\'),
            }
        } else {
            out.push(ch);
        }
    }
    out
}

pub fn load_group_descriptions(bin_dir: &Path) -> BTreeMap<String, String> {
    if let Ok(content) = fs::read_to_string(bin_dir.join("omarchy")) {
        let parsed = parse_group_descriptions(&content);
        if !parsed.is_empty() {
            return parsed;
        }
    }
    FALLBACK_GROUP_DESCRIPTIONS
        .iter()
        .map(|&(g, d)| (g.to_string(), d.to_string()))
        .collect()
}

#[derive(Debug, Clone)]
pub struct CommandMeta {
    pub route: String,
    pub fallback_route: String,
    pub binary: String,
    pub group: String,
    pub name: String,
    pub summary: String,
    pub usage: String,
    pub args: String,
    pub subcommands: Vec<(String, String)>,
    pub examples: String,
    pub aliases: Vec<String>,
    pub requires_sudo: bool,
    pub hidden: bool,
    pub has_summary: bool,
    pub metadata_errors: Vec<String>,
}

pub struct Router {
    pub bin_dir: PathBuf,
    pub bin_dirs: Vec<PathBuf>,
    pub packaged_bin_dir: PathBuf,
    pub command_keys: Vec<String>,
    pub commands: HashMap<String, CommandMeta>,
    pub route_to_key: BTreeMap<String, String>,
    pub route_is_alias: BTreeSet<String>,
    pub route_collisions: Vec<String>,
}

impl Router {
    pub fn from_env() -> Self {
        let bin_dir = resolve_bin_dir();
        let system_bin_dir = match env::var("OMARCHY_SYSTEM_BIN_DIR") {
            Ok(v) => v,
            Err(_) => "/usr/bin".to_string(),
        };
        let packaged_bin_dir = match env::var("OMARCHY_PACKAGED_BIN_DIR") {
            Ok(v) if !v.is_empty() => PathBuf::from(v),
            _ => PathBuf::from("/usr/share/omarchy/bin"),
        };

        Self::new(bin_dir, system_bin_dir, packaged_bin_dir)
    }

    pub fn new(bin_dir: PathBuf, system_bin_dir: String, packaged_bin_dir: PathBuf) -> Self {
        let mut bin_dirs = vec![bin_dir.clone()];
        if !system_bin_dir.is_empty() {
            let sys_path = PathBuf::from(&system_bin_dir);
            if sys_path.is_dir() && !same_file(&sys_path, &bin_dir) {
                let resolved = fs::canonicalize(&sys_path).unwrap_or(sys_path);
                bin_dirs.push(resolved);
            }
        }
        Self {
            bin_dir,
            bin_dirs,
            packaged_bin_dir,
            command_keys: Vec::new(),
            commands: HashMap::new(),
            route_to_key: BTreeMap::new(),
            route_is_alias: BTreeSet::new(),
            route_collisions: Vec::new(),
        }
    }

    pub fn reset_commands(&mut self) {
        self.command_keys.clear();
        self.commands.clear();
        self.route_to_key.clear();
        self.route_is_alias.clear();
        self.route_collisions.clear();
    }

    pub fn command_file_usable(&self, dir: &Path, file: &Path) -> bool {
        let Ok(meta) = fs::metadata(file) else {
            return false;
        };
        if !meta.is_file() || (meta.permissions().mode() & 0o111) == 0 {
            return false;
        }
        let Some(name) = file.file_name().and_then(|n| n.to_str()) else {
            return false;
        };
        if name.starts_with("omarchy-") && name.ends_with("-core") {
            return false;
        }
        if dir != self.bin_dir {
            let packaged = self.packaged_bin_dir.join(name);
            if same_file(&packaged, file) {
                return false;
            }
        }
        true
    }

    pub fn resolve_binary_path(&self, binary: &str) -> Option<PathBuf> {
        for dir in &self.bin_dirs {
            let candidate = dir.join(binary);
            if self.command_file_usable(dir, &candidate) {
                return Some(candidate);
            }
        }
        None
    }

    pub fn collect_command_files(&self, prefix: &str) -> Vec<PathBuf> {
        let mut collected = Vec::new();
        let mut seen = HashSet::new();

        for dir in &self.bin_dirs {
            let Ok(entries) = fs::read_dir(dir) else {
                continue;
            };
            let mut dir_files: Vec<(String, PathBuf)> = Vec::new();
            for entry in entries.flatten() {
                let name = entry.file_name();
                let Some(name_str) = name.to_str() else {
                    continue;
                };
                if !name_str.starts_with(prefix) {
                    continue;
                }
                let path = entry.path();
                if self.command_file_usable(dir, &path) {
                    dir_files.push((name_str.to_string(), path));
                }
            }
            dir_files.sort_by(|a, b| a.0.cmp(&b.0));
            for (name, path) in dir_files {
                if seen.insert(name) {
                    collected.push(path);
                }
            }
        }
        collected
    }

    pub fn register_route(&mut self, route: &str, key: &str, is_alias: bool) {
        if route.is_empty() || key.is_empty() {
            return;
        }
        if let Some(existing) = self.route_to_key.get(route) {
            if existing != key {
                self.route_collisions
                    .push(format!("{route} -> {existing} conflicts with {key}"));
                return;
            }
        }
        self.route_to_key
            .insert(route.to_string(), key.to_string());
        if is_alias {
            self.route_is_alias.insert(route.to_string());
        }
    }

    pub fn register_command(&mut self, file: &Path) {
        let Some(file_binary) = file.file_name().and_then(|n| n.to_str()) else {
            return;
        };
        let meta = parse_command_file(file, file_binary);
        let key = meta.binary.clone();
        let route = meta.route.clone();
        let fallback_route = meta.fallback_route.clone();
        let aliases = meta.aliases.clone();

        self.command_keys.push(key.clone());
        self.commands.insert(key.clone(), meta);

        self.register_route(&route, &key, false);
        if fallback_route != route {
            self.register_route(&fallback_route, &key, false);
        }
        for alias in &aliases {
            self.register_route(alias, &key, true);
        }
    }

    pub fn register_command_files(&mut self, files: &[PathBuf]) {
        for file in files {
            self.register_command(file);
        }
    }

    pub fn load_commands(&mut self) {
        let files = self.collect_command_files("omarchy-");
        self.register_command_files(&files);
    }

    pub fn load_command_by_binary(&mut self, binary: &str) -> bool {
        if let Some(path) = self.resolve_binary_path(binary) {
            self.register_command(&path);
            true
        } else {
            false
        }
    }

    pub fn load_child_commands_by_binary(&mut self, binary: &str) {
        let files = self.collect_command_files(&format!("{binary}-"));
        self.register_command_files(&files);
    }

    pub fn group_has_child_commands(&self, group: &str) -> bool {
        let prefix = format!("omarchy-{group}-");
        for dir in &self.bin_dirs {
            let Ok(entries) = fs::read_dir(dir) else {
                continue;
            };
            for entry in entries.flatten() {
                let name = entry.file_name();
                if let Some(name_str) = name.to_str() {
                    if name_str.starts_with(&prefix) && self.command_file_usable(dir, &entry.path())
                    {
                        return true;
                    }
                }
            }
        }
        false
    }

    pub fn group_has_binary_commands(&self, group: &str) -> bool {
        self.resolve_binary_path(&format!("omarchy-{group}")).is_some()
            || self.group_has_child_commands(group)
    }

    pub fn load_group_commands(&mut self, group: &str) {
        let mut files = Vec::new();
        if let Some(root_bin) = self.resolve_binary_path(&format!("omarchy-{group}")) {
            files.push(root_bin);
        }
        files.extend(self.collect_command_files(&format!("omarchy-{group}-")));
        self.register_command_files(&files);
    }

    pub fn load_route_candidates(&mut self, first: &str) -> bool {
        if !is_valid_first_word(first) {
            return false;
        }
        let all_files = self.collect_command_files("omarchy-");
        let prefix = format!("omarchy-{first}-");
        let group_needle = format!("omarchy:group={first}");
        let mut candidates = Vec::new();

        for file in &all_files {
            let name = file.file_name().and_then(|n| n.to_str()).unwrap_or("");
            if name.starts_with(&prefix) {
                candidates.push(file.clone());
                continue;
            }
            if file_header_matches_candidate(file, &group_needle, first) {
                candidates.push(file.clone());
            }
        }

        self.register_command_files(&candidates);
        true
    }

    fn resolve_direct_route(&self, args: &[OsString]) -> Option<(String, PathBuf, usize, String)> {
        let max_prefix = utf8_prefix_len(args);
        for prefix_count in (1..=max_prefix).rev() {
            let route = format!("omarchy {}", join_utf8_prefix(args, prefix_count, " "));
            let binary = format!("omarchy-{}", join_utf8_prefix(args, prefix_count, "-"));
            if let Some(path) = self.resolve_binary_path(&binary) {
                return Some((binary, path, prefix_count, route));
            }
        }
        None
    }

    fn resolve_route(&self, args: &[OsString]) -> Option<(String, usize, String)> {
        let max_prefix = utf8_prefix_len(args);
        for prefix_count in (1..=max_prefix).rev() {
            let route = format!("omarchy {}", join_utf8_prefix(args, prefix_count, " "));
            if let Some(key) = self.route_to_key.get(&route) {
                return Some((key.clone(), prefix_count, route));
            }
        }
        None
    }

    fn sorted_keys(&self, include_all: bool) -> Vec<String> {
        let mut pairs: Vec<(&str, &str)> = self
            .command_keys
            .iter()
            .filter_map(|k| {
                let meta = self.commands.get(k)?;
                if !include_all && meta.hidden {
                    return None;
                }
                Some((meta.route.as_str(), k.as_str()))
            })
            .collect();
        pairs.sort_unstable();
        pairs.dedup();
        pairs.into_iter().map(|(_, k)| k.to_string()).collect()
    }

    fn sorted_group_keys(&self, group: &str, include_all: bool) -> Vec<String> {
        let mut pairs: Vec<(String, String)> = self
            .command_keys
            .iter()
            .filter_map(|k| {
                let meta = self.commands.get(k)?;
                if !include_all && meta.hidden {
                    return None;
                }
                let fb_group = fallback_group_for_meta(meta);
                if meta.group != group && fb_group != group {
                    return None;
                }
                let route = command_route_for_group(meta, group).to_string();
                Some((route, k.clone()))
            })
            .collect();
        pairs.sort();
        pairs.dedup();
        pairs.into_iter().map(|(_, k)| k).collect()
    }

    fn group_exists(&self, group: &str) -> bool {
        self.command_keys.iter().any(|k| {
            self.commands
                .get(k)
                .map(|m| m.group == group && !m.name.is_empty())
                .unwrap_or(false)
        })
    }

    fn show_commands(&self, include_all: bool) {
        if include_all {
            println!("Omarchy commands (all):");
        } else {
            println!("Omarchy commands:");
        }

        let mut rows: Vec<(String, String)> = Vec::new();
        for key in self.sorted_keys(include_all) {
            if let Some(meta) = self.commands.get(&key) {
                append_command_rows(&mut rows, meta, &meta.route);
            }
        }
        print_command_table(&rows);

        let mut alias_rows: Vec<(String, String)> = Vec::new();
        for route in &self.route_is_alias {
            if let Some(key) = self.route_to_key.get(route) {
                if let Some(meta) = self.commands.get(key) {
                    if !include_all && meta.hidden {
                        continue;
                    }
                    alias_rows.push((route.clone(), meta.route.clone()));
                }
            }
        }
        alias_rows.sort();
        if !alias_rows.is_empty() {
            println!();
            println!("Aliases:");
            print_command_table(&alias_rows);
        }
    }

    fn show_commands_markdown(&self, include_all: bool) {
        println!("| Command | Binary | Summary |");
        println!("| --- | --- | --- |");
        for key in self.sorted_keys(include_all) {
            if let Some(meta) = self.commands.get(&key) {
                let mut rows = Vec::new();
                append_command_rows(&mut rows, meta, &meta.route);
                for (usage, summary) in rows {
                    println!(
                        "| `{}` | `{}` | {} |",
                        markdown_escape(&usage),
                        markdown_escape(&meta.binary),
                        markdown_escape(&summary)
                    );
                }
            }
        }
    }

    fn show_commands_json(&self, include_all: bool) {
        let keys = self.sorted_keys(include_all);
        println!("{{");
        println!("  \"ok\": true,");
        if keys.is_empty() {
            println!("  \"commands\": []");
        } else {
            println!("  \"commands\": [");
            for (idx, key) in keys.iter().enumerate() {
                if let Some(meta) = self.commands.get(key) {
                    let comma = if idx + 1 < keys.len() { "," } else { "" };
                    print_command_json_object(meta, "    ", comma);
                }
            }
            println!("  ]");
        }
        println!("}}");
    }

    fn show_command_json(&self, key: &str) {
        if let Some(meta) = self.commands.get(key) {
            println!("{{");
            println!("  \"ok\": true,");
            println!("  \"command\": {{");
            print_command_json_fields(meta, "    ");
            println!("  }}");
            println!("}}");
        }
    }

    pub fn show_commands_check(&self) -> i32 {
        let mut failures = 0;

        for collision in &self.route_collisions {
            eprintln!("Route collision: {collision}");
            failures += 1;
        }

        for key in &self.command_keys {
            let Some(meta) = self.commands.get(key) else {
                continue;
            };
            if !meta.has_summary {
                eprintln!("Missing metadata summary: {}", meta.binary);
                failures += 1;
            }
            for err in &meta.metadata_errors {
                if !err.is_empty() {
                    eprintln!("Invalid metadata in {}: {err}", meta.binary);
                    failures += 1;
                }
            }
            if self.resolve_binary_path(&meta.binary).is_none() {
                eprintln!("Missing binary: {}", meta.binary);
                failures += 1;
            }
        }

        if failures > 0 {
            eprintln!("Command metadata check failed ({failures} issues)");
            return 1;
        }

        println!(
            "Command metadata check passed ({} commands)",
            self.command_keys.len()
        );
        0
    }

    fn show_group_help(&self, group: &str, include_all: bool) {
        let capitalized = capitalize_first(group);
        let descriptions = load_group_descriptions(&self.bin_dir);
        if let Some(title) = descriptions.get(group) {
            println!("{capitalized} commands — {title}:");
        } else {
            println!("{capitalized} commands:");
        }

        let mut rows = Vec::new();
        for key in self.sorted_group_keys(group, include_all) {
            if let Some(meta) = self.commands.get(&key) {
                let route = command_route_for_group(meta, group);
                append_command_rows(&mut rows, meta, route);
            }
        }

        if !rows.is_empty() {
            print_command_table(&rows);
        } else {
            println!("  No documented commands found. Try: omarchy commands --all");
        }
    }

    fn show_prefix_help(&self, prefix: &str) -> bool {
        let prefix_with_space = format!("{prefix} ");
        let mut rows = Vec::new();
        for key in self.sorted_keys(false) {
            if let Some(meta) = self.commands.get(&key) {
                if meta.usage.starts_with(&prefix_with_space) {
                    append_command_rows(&mut rows, meta, &meta.route);
                }
            }
        }
        if rows.is_empty() {
            return false;
        }
        let heading = prefix.strip_prefix("omarchy ").unwrap_or(prefix);
        println!("{heading} commands:");
        print_command_table(&rows);
        true
    }

    fn show_related_commands(&self, key: &str) {
        let Some(meta) = self.commands.get(key) else {
            return;
        };
        if !meta.name.is_empty() {
            return;
        }
        let group = meta.group.clone();
        let mut rows = Vec::new();
        for child_key in self.sorted_group_keys(&group, false) {
            if child_key == key {
                continue;
            }
            if let Some(child_meta) = self.commands.get(&child_key) {
                let route = command_route_for_group(child_meta, &group);
                append_command_rows(&mut rows, child_meta, route);
            }
        }
        if !rows.is_empty() {
            println!();
            println!("Related commands:");
            print_command_table(&rows);
        }
    }

    fn show_command_help(&self, key: &str) {
        let Some(meta) = self.commands.get(key) else {
            return;
        };
        println!("Usage:");
        if !meta.subcommands.is_empty() {
            let mut rows = Vec::new();
            append_command_rows(&mut rows, meta, &meta.route);
            print_command_table(&rows);
        } else {
            println!("  {}", meta.usage);
        }
        println!();
        println!("{}", meta.summary);

        if meta.subcommands.is_empty() && !meta.args.is_empty() {
            println!();
            println!("Arguments:");
            println!("  {}", meta.args);
        }

        if !meta.examples.is_empty() {
            let examples = pipe_values(&meta.examples);
            if !examples.is_empty() {
                println!();
                println!("Examples:");
                for ex in examples {
                    println!("  {ex}");
                }
            }
        }

        if !meta.aliases.is_empty() {
            println!();
            println!("Aliases:");
            for alias in &meta.aliases {
                println!("  {alias}");
            }
        }

        println!();
        println!("Binary:");
        println!("  {}", meta.binary);

        if meta.fallback_route != meta.route {
            println!();
            println!("Filename route:");
            println!("  {}", meta.fallback_route);
        }

        self.show_related_commands(key);
    }

    fn suggest_command(&self, first: &str) -> Option<String> {
        for route in self.route_to_key.keys() {
            let candidate = route.strip_prefix("omarchy ").unwrap_or(route);
            if candidate.starts_with(first) {
                let word = candidate.split(' ').next().unwrap_or(candidate);
                return Some(word.to_string());
            }
        }
        None
    }

    fn parse_commands_args(&mut self, args: &[OsString]) -> i32 {
        let mut include_all = false;
        let mut json = false;
        let mut markdown = false;
        let mut check = false;

        for arg in &args[1..] {
            match arg.to_str() {
                Some("--all") => include_all = true,
                Some("--json") => json = true,
                Some("--markdown") => markdown = true,
                Some("--check") => check = true,
                Some("--help") | Some("-h") => {
                    show_commands_help();
                    return 0;
                }
                _ => {
                    eprintln!(
                        "Unknown option for omarchy commands: {}",
                        arg.to_string_lossy()
                    );
                    eprint!("{}", COMMANDS_HELP_TEXT);
                    return 2;
                }
            }
        }

        if check {
            self.bin_dirs = vec![self.bin_dir.clone()];
        }
        self.load_commands();

        if check {
            self.show_commands_check()
        } else if json {
            self.show_commands_json(include_all);
            0
        } else if markdown {
            self.show_commands_markdown(include_all);
            0
        } else {
            self.show_commands(include_all);
            0
        }
    }

    fn dispatch_fast_or_help(&mut self, args: &[OsString]) -> i32 {
        if let Some((direct_binary, binary_path, prefix_count, direct_route)) =
            self.resolve_direct_route(args)
        {
            let remaining = &args[prefix_count..];

            if (remaining.len() == 1 || remaining.len() == 2)
                && (remaining.len() == 1 || remaining_has_help_flag(&remaining[1..2]))
            {
                if let Some(first_rem) = remaining[0].to_str() {
                    if !first_rem.starts_with('-') {
                        let stem = direct_binary
                            .strip_prefix("omarchy-")
                            .unwrap_or(&direct_binary);
                        let child_group = format!("{stem}-{first_rem}");
                        if self.group_has_child_commands(&child_group) {
                            self.load_command_by_binary(&direct_binary);
                            if let Some(meta) = self.commands.get(&direct_binary) {
                                if command_takes_only_flags(&meta.args) {
                                    self.reset_commands();
                                    self.load_commands();
                                    if self.show_prefix_help(&format!("{direct_route} {first_rem}"))
                                    {
                                        return 0;
                                    }
                                }
                            }
                        }
                    }
                }
            }

            if remaining_has_help_flag(remaining) {
                if !self.load_command_by_binary(&direct_binary) {
                    eprintln!("Binary is missing or not executable: {direct_binary}");
                    return 127;
                }
                if prefix_count == 1 {
                    self.load_child_commands_by_binary(&direct_binary);
                }
                if remaining_has_json_flag(remaining) {
                    self.show_command_json(&direct_binary);
                } else {
                    self.show_command_help(&direct_binary);
                }
                return 0;
            }

            if remaining.is_empty() {
                self.load_command_by_binary(&direct_binary);
                if let Some(meta) = self.commands.get(&direct_binary) {
                    if command_requires_args(&meta.args) {
                        if prefix_count == 1 {
                            if let Some(first) = args[0].to_str() {
                                if self.group_has_child_commands(first) {
                                    self.reset_commands();
                                    self.load_group_commands(first);
                                    self.show_group_help(first, false);
                                    return 0;
                                }
                            }
                        }
                        self.show_command_help(&direct_binary);
                        return 1;
                    }
                }
            }

            return exec_binary(&binary_path, remaining);
        }

        if let Some(first) = args[0].to_str() {
            if args.len() == 1 && self.group_has_binary_commands(first) {
                self.load_group_commands(first);
                self.show_group_help(first, false);
                return 0;
            }

            if args.len() >= 2
                && (args[1] == "--help" || args[1] == "-h")
                && self.group_has_binary_commands(first)
            {
                self.load_group_commands(first);
                self.show_group_help(first, false);
                return 0;
            }

            if !remaining_has_help_flag(args) && self.load_route_candidates(first) {
                if let Some((key, resolved_count, _)) = self.resolve_route(args) {
                    let needs_args = self
                        .commands
                        .get(&key)
                        .map(|m| command_requires_args(&m.args))
                        .unwrap_or(false);
                    if !(resolved_count == args.len() && needs_args) {
                        return self.dispatch_or_help(args);
                    }
                }
            }
        }

        self.reset_commands();
        self.load_commands();
        self.dispatch_or_help(args)
    }

    fn dispatch_or_help(&self, args: &[OsString]) -> i32 {
        if let Some((key, resolved_count, _)) = self.resolve_route(args) {
            let remaining = &args[resolved_count..];

            if remaining_has_help_flag(remaining) {
                if remaining_has_json_flag(remaining) {
                    self.show_command_json(&key);
                } else {
                    self.show_command_help(&key);
                }
                return 0;
            }

            let binary_name = match self.commands.get(&key) {
                Some(m) => m.binary.as_str(),
                None => {
                    eprintln!("Binary is missing or not executable: {key}");
                    return 127;
                }
            };
            let Some(binary_path) = self.resolve_binary_path(binary_name) else {
                eprintln!("Binary is missing or not executable: {binary_name}");
                return 127;
            };

            if remaining.is_empty() {
                if let Some(meta) = self.commands.get(&key) {
                    if command_requires_args(&meta.args) {
                        if resolved_count == 1 {
                            if let Some(first) = args[0].to_str() {
                                if self.group_exists(first) {
                                    self.show_group_help(first, false);
                                    return 0;
                                }
                            }
                        }
                        self.show_command_help(&key);
                        return 1;
                    }
                }
            }

            return exec_binary(&binary_path, remaining);
        }

        if let Some(first) = args[0].to_str() {
            if args.len() == 1 && self.group_exists(first) {
                self.show_group_help(first, false);
                return 0;
            }

            if args.len() >= 2
                && (args[1] == "--help" || args[1] == "-h")
                && self.group_exists(first)
            {
                self.show_group_help(first, false);
                return 0;
            }
        }

        let prefix_args: &[OsString] = if args.len() > 1
            && (args.last().map(OsString::as_os_str) == Some(OsStr::new("--help"))
                || args.last().map(OsString::as_os_str) == Some(OsStr::new("-h")))
        {
            &args[..args.len() - 1]
        } else {
            args
        };

        if self.show_prefix_help(&format!("omarchy {}", format_args_lossy(prefix_args))) {
            return 0;
        }

        eprintln!("Unknown Omarchy command: omarchy {}", format_args_lossy(args));
        if let Some(first) = args[0].to_str() {
            if let Some(suggestion) = self.suggest_command(first) {
                eprintln!("Did you mean: omarchy {suggestion} ?");
            }
        }
        eprintln!("Run 'omarchy commands --all' to discover available commands.");
        127
    }
}

pub fn run(args: &[OsString]) -> i32 {
    if args.is_empty() {
        show_main_help(&resolve_bin_dir());
        return 0;
    }

    match args[0].to_str() {
        Some("--help") | Some("-h") => {
            show_main_help(&resolve_bin_dir());
            0
        }
        Some("suspend") | Some("hibernate") | Some("logout") | Some("reboot")
        | Some("shutdown") => {
            let mut forwarded = Vec::with_capacity(args.len() + 1);
            forwarded.push(OsString::from("system"));
            forwarded.extend_from_slice(args);
            let mut router = Router::from_env();
            router.dispatch_fast_or_help(&forwarded)
        }
        Some("commands") => {
            let mut router = Router::from_env();
            router.parse_commands_args(args)
        }
        _ => {
            let mut router = Router::from_env();
            router.dispatch_fast_or_help(args)
        }
    }
}

fn utf8_prefix_len(args: &[OsString]) -> usize {
    args.iter().take_while(|a| a.to_str().is_some()).count()
}

fn join_utf8_prefix(args: &[OsString], count: usize, sep: &str) -> String {
    let mut out = String::new();
    for (i, arg) in args[..count].iter().enumerate() {
        if i > 0 {
            out.push_str(sep);
        }
        if let Some(s) = arg.to_str() {
            out.push_str(s);
        }
    }
    out
}

fn format_args_lossy(args: &[OsString]) -> String {
    args.iter()
        .map(|a| a.to_string_lossy())
        .collect::<Vec<_>>()
        .join(" ")
}

fn resolve_bin_dir() -> PathBuf {
    if let Ok(dir) = env::var("OMARCHY_BIN_DIR") {
        if !dir.is_empty() {
            return PathBuf::from(dir);
        }
    }
    if let Ok(path) = env::var("OMARCHY_PATH") {
        if !path.is_empty() {
            return Path::new(&path).join("bin");
        }
    }
    env::current_exe()
        .ok()
        .and_then(|p| p.parent().map(|d| d.to_path_buf()))
        .unwrap_or_else(|| PathBuf::from("/usr/bin"))
}

fn same_file(a: &Path, b: &Path) -> bool {
    match (fs::metadata(a), fs::metadata(b)) {
        (Ok(ma), Ok(mb)) => ma.dev() == mb.dev() && ma.ino() == mb.ino(),
        _ => false,
    }
}

fn exec_binary(binary_path: &Path, remaining: &[OsString]) -> i32 {
    let err = Command::new(binary_path).args(remaining).exec();
    eprintln!("omarchy: {}: {err}", binary_path.display());
    127
}

pub fn remaining_has_help_flag(tokens: &[OsString]) -> bool {
    for token in tokens {
        if token == "--" {
            break;
        }
        if token == "--help" || token == "-h" {
            return true;
        }
    }
    false
}

pub fn remaining_has_json_flag(tokens: &[OsString]) -> bool {
    for token in tokens {
        if token == "--" {
            break;
        }
        if token == "--json" {
            return true;
        }
    }
    false
}

fn is_valid_first_word(s: &str) -> bool {
    let mut chars = s.chars();
    let Some(first) = chars.next() else {
        return false;
    };
    if !first.is_ascii_alphanumeric() {
        return false;
    }
    chars.all(|c| c.is_ascii_alphanumeric() || c == '_' || c == '-')
}

fn file_header_matches_candidate(file: &Path, group_needle: &str, first: &str) -> bool {
    let Ok(f) = File::open(file) else {
        return false;
    };
    let mut reader = BufReader::new(f);
    let mut buf = Vec::new();
    for line_no in 1..=METADATA_SCAN_LIMIT {
        buf.clear();
        let Ok(n) = reader.read_until(b'\n', &mut buf) else {
            return false;
        };
        if n == 0 {
            break;
        }
        if buf.contains(&0) {
            return false;
        }
        let line = String::from_utf8_lossy(&buf);
        let line = line.trim_end_matches(&['\r', '\n'][..]);
        if line_no == 1 && line.starts_with("#!") {
            continue;
        }
        if line.trim().is_empty() {
            continue;
        }
        let trimmed = line.trim_start();
        if !trimmed.starts_with('#') {
            break;
        }
        if let Some(pos) = line.find(group_needle) {
            let after = &line[pos + group_needle.len()..];
            let next_ok = match after.chars().next() {
                None => true,
                Some(c) => !(c.is_ascii_alphanumeric() || c == '_' || c == '-'),
            };
            if next_ok {
                return true;
            }
        }
        if let Some(alias_pos) = line
            .find("omarchy:aliases=")
            .or_else(|| line.find("omarchy:alias="))
        {
            let rest = &line[alias_pos..];
            if alias_line_mentions_first(rest, first) {
                return true;
            }
        }
    }
    false
}

fn alias_line_mentions_first(rest: &str, first: &str) -> bool {
    let mut slice = rest;
    while let Some(pos) = slice.find("omarchy") {
        let after_omarchy = &slice[pos + "omarchy".len()..];
        let trimmed = after_omarchy.trim_start_matches(|c: char| c == ' ' || c == '\t');
        if trimmed.len() < after_omarchy.len() && trimmed.starts_with(first) {
            let after_first = &trimmed[first.len()..];
            let boundary_ok = match after_first.chars().next() {
                None => true,
                Some(c) => c == ' ' || c == '\t' || c == '|' || c == '\r',
            };
            if boundary_ok {
                return true;
            }
        }
        slice = &slice[pos + 1..];
    }
    false
}

pub fn parse_command_file(file: &Path, file_binary: &str) -> CommandMeta {
    let f = match File::open(file) {
        Ok(f) => f,
        Err(err) => {
            eprintln!("omarchy: {}: {err}", file.display());
            return build_command_meta(
                file_binary,
                String::new(),
                String::new(),
                false,
                String::new(),
                false,
                String::new(),
                String::new(),
                Vec::new(),
                String::new(),
                String::new(),
                String::new(),
                String::new(),
                Vec::new(),
            );
        }
    };

    let reader = BufReader::new(f);
    parse_command_header(reader, file_binary)
}

pub fn parse_command_header<R: BufRead>(mut reader: R, file_binary: &str) -> CommandMeta {
    let mut group = String::new();
    let mut name = String::new();
    let mut name_seen = false;
    let mut summary = String::new();
    let mut has_summary = false;
    let mut fallback_summary = String::new();
    let mut args = String::new();
    let mut subcommands: Vec<(String, String)> = Vec::new();
    let mut examples = String::new();
    let mut aliases = String::new();
    let mut requires_sudo = String::new();
    let mut hidden = String::new();
    let mut metadata_errors: Vec<String> = Vec::new();

    let mut buf = Vec::new();
    for line_count in 1..=METADATA_SCAN_LIMIT {
        buf.clear();
        let n = match reader.read_until(b'\n', &mut buf) {
            Ok(n) => n,
            Err(_) => break,
        };
        if n == 0 {
            break;
        }
        let line = String::from_utf8_lossy(&buf);
        let line = line.trim_end_matches('\n');

        if line_count == 1 && line.starts_with("#!") {
            continue;
        }
        if line.trim().is_empty() {
            continue;
        }
        let trimmed = line.trim_start();
        if !trimmed.starts_with('#') {
            break;
        }

        let after_hash = trimmed[1..].trim_start();
        if let Some((k, raw_v)) = parse_metadata_kv(after_hash) {
            let v = raw_v.trim_end_matches('\r').replace('\t', " ");
            match k {
                "group" => group = v,
                "name" => {
                    name = v;
                    name_seen = true;
                }
                "summary" => {
                    if !v.is_empty() {
                        has_summary = true;
                    }
                    summary = v;
                }
                "args" => args = v,
                "subcommand" => {
                    if let Some((sa, ss)) = v.split_once(" \u{2014} ") {
                        subcommands.push((sa.to_string(), ss.to_string()));
                    } else {
                        metadata_errors
                            .push("subcommand must be '<args> \u{2014} <summary>'".to_string());
                    }
                }
                "examples" => examples = v,
                "alias" | "aliases" => aliases = v,
                "requires-sudo" => {
                    if v != "true" {
                        metadata_errors
                            .push("requires-sudo must be omitted or true".to_string());
                    }
                    requires_sudo = v;
                }
                "hidden" => {
                    if v != "true" {
                        metadata_errors.push("hidden must be omitted or true".to_string());
                    }
                    hidden = v;
                }
                _ => {}
            }
        } else if fallback_summary.is_empty() {
            let v = after_hash.trim_end_matches('\r').replace('\t', " ");
            if !v.is_empty() && !v.starts_with("omarchy:") {
                fallback_summary = v;
            }
        }
    }

    build_command_meta(
        file_binary,
        group,
        name,
        name_seen,
        summary,
        has_summary,
        fallback_summary,
        args,
        subcommands,
        examples,
        aliases,
        requires_sudo,
        hidden,
        metadata_errors,
    )
}

fn parse_metadata_kv(after_hash: &str) -> Option<(&str, &str)> {
    let rest = after_hash.strip_prefix("omarchy:")?;
    let eq = rest.find('=')?;
    let key = &rest[..eq];
    if key.is_empty()
        || !key
            .bytes()
            .all(|b| b.is_ascii_alphanumeric() || b == b'_' || b == b'-')
    {
        return None;
    }
    Some((key, &rest[eq + 1..]))
}

#[allow(clippy::too_many_arguments)]
fn build_command_meta(
    file_binary: &str,
    mut group: String,
    mut name: String,
    name_seen: bool,
    mut summary: String,
    has_summary: bool,
    fallback_summary: String,
    mut args: String,
    subcommands: Vec<(String, String)>,
    examples: String,
    aliases_raw: String,
    requires_sudo: String,
    hidden: String,
    metadata_errors: Vec<String>,
) -> CommandMeta {
    let stem = file_binary.strip_prefix("omarchy-").unwrap_or(file_binary);
    let fallback_route = format!("omarchy {}", stem.replace('-', " "));
    let (fallback_group, fallback_name) = match stem.find('-') {
        Some(pos) => (stem[..pos].to_string(), stem[pos + 1..].replace('-', " ")),
        None => (stem.to_string(), String::new()),
    };

    if group.is_empty() {
        group = fallback_group;
    }
    if !name_seen {
        name = fallback_name;
    }
    if summary.is_empty() && !fallback_summary.is_empty() {
        summary = fallback_summary;
    }
    if summary.is_empty() {
        summary = format!("Run the {} command", stem.replace('-', " "));
    }

    let route = if name.is_empty() {
        format!("omarchy {group}")
    } else {
        format!("omarchy {group} {name}")
    };

    if args.is_empty() && !subcommands.is_empty() {
        args = subcommands
            .iter()
            .map(|(sa, _)| sa.as_str())
            .collect::<Vec<_>>()
            .join(" | ");
    }

    let usage = if args.is_empty() {
        route.clone()
    } else {
        format!("{route} {args}")
    };

    let mut aliases = Vec::new();
    if !aliases_raw.is_empty() {
        for part in aliases_raw.split('|') {
            let a = part.strip_prefix(' ').unwrap_or(part);
            let a = a.strip_suffix(' ').unwrap_or(a);
            if a.is_empty() || a == route {
                continue;
            }
            aliases.push(a.to_string());
        }
    }

    CommandMeta {
        route,
        fallback_route,
        binary: file_binary.to_string(),
        group,
        name,
        summary,
        usage,
        args,
        subcommands,
        examples,
        aliases,
        requires_sudo: requires_sudo == "true",
        hidden: hidden == "true",
        has_summary,
        metadata_errors,
    }
}

pub fn command_requires_args(args: &str) -> bool {
    let mut segments: Vec<String> = Vec::new();
    let mut segment = String::new();
    let mut depth: usize = 0;

    for ch in args.chars() {
        match ch {
            '[' | '(' | '<' => {
                depth += 1;
                segment.push(ch);
            }
            ']' | ')' | '>' => {
                depth = depth.saturating_sub(1);
                segment.push(ch);
            }
            '|' if depth == 0 => {
                segments.push(std::mem::take(&mut segment));
            }
            _ => segment.push(ch),
        }
    }
    segments.push(segment);

    for seg in segments {
        let stripped = strip_bracketed_optionals(&seg);
        let non_ws: String = stripped.chars().filter(|c| !c.is_whitespace()).collect();
        if non_ws.is_empty() {
            return false;
        }
    }
    true
}

fn strip_bracketed_optionals(s: &str) -> String {
    let mut current = s.to_string();
    loop {
        let mut found = None;
        let bytes = current.as_bytes();
        let mut open_idx = None;
        for (i, &b) in bytes.iter().enumerate() {
            if b == b'[' {
                open_idx = Some(i);
            } else if b == b']' {
                if let Some(start) = open_idx {
                    let mut end = i + 1;
                    if current[end..].starts_with("...") {
                        end += 3;
                    }
                    found = Some((start, end));
                    break;
                }
            }
        }
        match found {
            Some((start, end)) => {
                current.replace_range(start..end, "");
            }
            None => break,
        }
    }
    current
}

pub fn command_takes_only_flags(args: &str) -> bool {
    if args.is_empty() {
        return false;
    }
    let mut in_option = false;
    for token in args.split_whitespace() {
        if token.starts_with('-') || token.starts_with("[-") {
            in_option = token.starts_with("[-") && !token.ends_with(']');
        } else if in_option {
            if token.ends_with(']') {
                in_option = false;
            }
        } else {
            return false;
        }
    }
    true
}

fn fallback_group_for_meta(meta: &CommandMeta) -> &str {
    let rest = meta
        .fallback_route
        .strip_prefix("omarchy ")
        .unwrap_or(&meta.fallback_route);
    rest.split(' ').next().unwrap_or(rest)
}

fn command_route_for_group<'a>(meta: &'a CommandMeta, group: &str) -> &'a str {
    if fallback_group_for_meta(meta) == group && meta.group != group {
        &meta.fallback_route
    } else {
        &meta.route
    }
}

fn append_command_rows(rows: &mut Vec<(String, String)>, meta: &CommandMeta, route: &str) {
    if !meta.subcommands.is_empty() {
        for (sa, ss) in &meta.subcommands {
            rows.push((format!("{route} {sa}"), ss.clone()));
        }
    } else if meta.args.is_empty() {
        rows.push((route.to_string(), meta.summary.clone()));
    } else {
        rows.push((format!("{route} {}", meta.args), meta.summary.clone()));
    }
}

fn print_command_table(rows: &[(String, String)]) {
    let mut max_width = 0usize;
    for (cmd, _) in rows {
        if cmd.is_empty() {
            continue;
        }
        let w = cmd.chars().count();
        if w > max_width {
            max_width = w;
        }
    }
    if max_width > 48 {
        max_width = 48;
    }
    for (cmd, rest) in rows {
        if cmd.is_empty() {
            continue;
        }
        println!("  {cmd:<max_width$}  {rest}");
    }
}

fn pipe_values(values: &str) -> Vec<String> {
    values
        .split('|')
        .map(|s| s.trim_matches(' ').to_string())
        .filter(|s| !s.is_empty())
        .collect()
}

fn markdown_escape(s: &str) -> String {
    s.replace('|', "\\|")
}

fn capitalize_first(s: &str) -> String {
    let mut chars = s.chars();
    match chars.next() {
        Some(c) => c.to_uppercase().collect::<String>() + chars.as_str(),
        None => String::new(),
    }
}

fn print_command_json_object(meta: &CommandMeta, indent: &str, trailing_comma: &str) {
    println!("{indent}{{");
    let field_indent = format!("{indent}  ");
    print_command_json_fields(meta, &field_indent);
    println!("{indent}}}{trailing_comma}");
}

fn print_command_json_fields(meta: &CommandMeta, indent: &str) {
    let examples = pipe_values(&meta.examples);
    let mut routes: BTreeSet<&str> = BTreeSet::new();
    routes.insert(&meta.route);
    routes.insert(&meta.fallback_route);
    for a in &meta.aliases {
        routes.insert(a.as_str());
    }
    let routes_vec: Vec<String> = routes.into_iter().map(|s| s.to_string()).collect();

    println!("{indent}\"route\": {},", escape_json_string(&meta.route));
    println!("{indent}\"binary\": {},", escape_json_string(&meta.binary));
    println!("{indent}\"group\": {},", escape_json_string(&meta.group));
    println!("{indent}\"name\": {},", escape_json_string(&meta.name));
    println!(
        "{indent}\"summary\": {},",
        escape_json_string(&meta.summary)
    );
    println!("{indent}\"requires_sudo\": {},", meta.requires_sudo);
    println!("{indent}\"hidden\": {},", meta.hidden);
    println!("{indent}\"args\": {},", escape_json_string(&meta.args));
    print_json_string_array("examples", &examples, indent, ",");
    print_json_string_array("aliases", &meta.aliases, indent, ",");
    println!(
        "{indent}\"filename_route\": {},",
        escape_json_string(&meta.fallback_route)
    );
    print_json_string_array("routes", &routes_vec, indent, "");
}

fn print_json_string_array(key: &str, items: &[String], indent: &str, trailing_comma: &str) {
    if items.is_empty() {
        println!("{indent}\"{key}\": []{trailing_comma}");
        return;
    }
    println!("{indent}\"{key}\": [");
    for (i, item) in items.iter().enumerate() {
        let comma = if i + 1 < items.len() { "," } else { "" };
        println!("{indent}  {}{comma}", escape_json_string(item));
    }
    println!("{indent}]{trailing_comma}");
}

const COMMANDS_HELP_TEXT: &str = "\
Usage:
  omarchy commands [--all] [--json] [--markdown] [--check]

List commands known to the Omarchy command center.

Options:
  --all       Include commands explicitly marked hidden
  --json      Emit machine-readable JSON
  --markdown  Emit a Markdown command table
  --check     Validate command metadata and route collisions
";

fn show_commands_help() {
    print!("{COMMANDS_HELP_TEXT}");
}

fn show_main_help(bin_dir: &Path) {
    print!(
        "\
Omarchy command center

Usage:
  omarchy <command> [args...]
  omarchy commands [--all] [--json] [--check]
  omarchy <group> --help
  omarchy <group> <command> --help

Common commands:
  omarchy update              Update Omarchy and system packages
  omarchy theme list          List available themes
  omarchy theme set <name>    Apply a theme
  omarchy font list           List available fonts
  omarchy screenshot          Take a screenshot
  omarchy-debug               Print debugging information

Groups:
"
    );
    for (group, desc) in load_group_descriptions(bin_dir) {
        println!("  {group:<14} {desc}");
    }
    print!(
        "
Discovery:
  omarchy commands            List all commands
  omarchy commands --all      Include commands explicitly marked hidden
  omarchy commands --json     Machine-readable command list
  omarchy commands --check    Validate command metadata and routes
"
    );
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::io::Cursor;
    use std::os::unix::ffi::OsStrExt;

    #[test]
    fn group_descriptions_are_sorted() {
        for pair in FALLBACK_GROUP_DESCRIPTIONS.windows(2) {
            assert!(
                pair[0].0 < pair[1].0,
                "FALLBACK_GROUP_DESCRIPTIONS out of order: {} >= {}",
                pair[0].0,
                pair[1].0
            );
        }
    }

    #[test]
    fn parses_group_descriptions_from_bin_omarchy_source() {
        let sample = r#"
#!/bin/bash
declare -A GROUP_DESCRIPTIONS
# GROUP_DESCRIPTIONS[commented]="Should be ignored"
GROUP_DESCRIPTIONS[alpha]="First group with \"quotes\" and \\backslash"
GROUP_DESCRIPTIONS[beta]='Single quoted group'
GROUP_DESCRIPTIONS["gamma"]="Quoted key group"
echo "${GROUP_DESCRIPTIONS[$group]}"
"#;
        let parsed = parse_group_descriptions(sample);
        assert_eq!(parsed.len(), 3);
        assert_eq!(
            parsed.get("alpha").map(String::as_str),
            Some("First group with \"quotes\" and \\backslash")
        );
        assert_eq!(
            parsed.get("beta").map(String::as_str),
            Some("Single quoted group")
        );
        assert_eq!(
            parsed.get("gamma").map(String::as_str),
            Some("Quoted key group")
        );
        assert!(!parsed.contains_key("commented"));
    }

    #[test]
    fn loads_new_group_descriptions_from_bin_omarchy_without_rebuild() {
        let tmp = env::temp_dir().join(format!(
            "omarchy-router-groups-test-{}",
            std::process::id()
        ));
        let _ = fs::remove_dir_all(&tmp);
        fs::create_dir_all(&tmp).unwrap();
        fs::write(
            tmp.join("omarchy"),
            "#!/bin/bash\ndeclare -A GROUP_DESCRIPTIONS\nGROUP_DESCRIPTIONS[newgroup]=\"Brand new command group\"\n",
        )
        .unwrap();

        let loaded = load_group_descriptions(&tmp);
        assert_eq!(
            loaded.get("newgroup").map(String::as_str),
            Some("Brand new command group")
        );
        assert_eq!(loaded.len(), 1);

        let _ = fs::remove_dir_all(&tmp);
    }

    #[test]
    fn non_utf8_trailing_args_resolve_route_without_panicking() {
        let tmp = env::temp_dir().join(format!(
            "omarchy-router-nonutf8-test-{}",
            std::process::id()
        ));
        let _ = fs::remove_dir_all(&tmp);
        fs::create_dir_all(&tmp).unwrap();
        let share_bin = tmp.join("omarchy-menu-share");
        fs::write(
            &share_bin,
            "#!/bin/bash\n# omarchy:group=share\n# omarchy:name=\n# omarchy:summary=Share files\n",
        )
        .unwrap();
        fs::set_permissions(&share_bin, fs::Permissions::from_mode(0o755)).unwrap();

        let mut router = Router::new(tmp.clone(), String::new(), PathBuf::from("/nonexistent"));
        assert!(router.load_route_candidates("share"));

        let non_utf8 = OsStr::from_bytes(b"/tmp/legacy-\xff\xfe-name.txt").to_os_string();
        let args = vec![
            OsString::from("share"),
            OsString::from("file"),
            non_utf8.clone(),
        ];

        assert!(!remaining_has_help_flag(&args));
        assert!(!remaining_has_json_flag(&args));

        let (key, count, route) = router.resolve_route(&args).expect("should resolve omarchy share");
        assert_eq!(key, "omarchy-menu-share");
        assert_eq!(count, 1);
        assert_eq!(route, "omarchy share");
        assert_eq!(&args[count..], &[OsString::from("file"), non_utf8]);

        let _ = fs::remove_dir_all(&tmp);
    }

    #[test]
    fn parses_metadata_headers_and_stops_at_body() {
        let script = "\
#!/bin/bash

# ordinary comment
# omarchy:malformed
# omarchy:group=share
# omarchy:name=
# omarchy:summary=Share clipboard, file, or folder
# omarchy:args=<clipboard|file|folder> [path...]
# omarchy:aliases=omarchy send | omarchy drop
# omarchy:requires-sudo=true
# omarchy:hidden=true
# omarchy:complete=custom
echo body
# omarchy:group=wrong
";
        let meta = parse_command_header(Cursor::new(script), "omarchy-menu-share");
        assert_eq!(meta.group, "share");
        assert_eq!(meta.name, "");
        assert_eq!(meta.route, "omarchy share");
        assert_eq!(meta.fallback_route, "omarchy menu share");
        assert_eq!(meta.summary, "Share clipboard, file, or folder");
        assert_eq!(meta.args, "<clipboard|file|folder> [path...]");
        assert_eq!(meta.aliases, vec!["omarchy send", "omarchy drop"]);
        assert!(meta.requires_sudo);
        assert!(meta.hidden);
        assert!(meta.has_summary);
        assert!(meta.metadata_errors.is_empty());
    }

    #[test]
    fn detects_invalid_booleans_and_subcommands() {
        let script = "\
#!/bin/bash
# omarchy:summary=Bad metadata
# omarchy:hidden=false
# omarchy:requires-sudo=false
# omarchy:subcommand=badformat
";
        let meta = parse_command_header(Cursor::new(script), "omarchy-foo-bar");
        assert_eq!(meta.metadata_errors.len(), 3);
        assert!(!meta.hidden);
        assert!(!meta.requires_sudo);
    }

    #[test]
    fn subcommands_populate_args() {
        let script = "\
#!/bin/bash
# omarchy:summary=Manage accounts
# omarchy:subcommand=use <id> \u{2014} Use an account
# omarchy:subcommand=reset \u{2014} Reset account
";
        let meta = parse_command_header(Cursor::new(script), "omarchy-acct");
        assert_eq!(meta.args, "use <id> | reset");
        assert_eq!(meta.subcommands.len(), 2);
        assert!(command_requires_args(&meta.args));
    }

    #[test]
    fn args_requirement_checking() {
        assert!(!command_requires_args(""));
        assert!(!command_requires_args("[--check] [--yes] | status | revert"));
        assert!(!command_requires_args("[--item VAL]... [NAME...] | --other"));
        assert!(command_requires_args("status | set <name>"));
        assert!(command_requires_args(
            "[--file <path>] (--all | <key> [fallback])"
        ));
        assert!(command_requires_args("<clipboard|file|folder> [path...]"));
        assert!(!command_requires_args("[--inline] [--pick]"));
    }

    #[test]
    fn flags_only_detection() {
        assert!(command_takes_only_flags("[--inline] [--pick]"));
        assert!(command_takes_only_flags("[--model <name>] --verbose"));
        assert!(!command_takes_only_flags(""));
        assert!(!command_takes_only_flags("[--flag] <target>"));
    }

    #[test]
    fn help_and_json_flag_scanning_stops_at_double_dash() {
        let v = |s: &[&str]| s.iter().map(OsString::from).collect::<Vec<_>>();
        assert!(remaining_has_help_flag(&v(&["bogus", "--help"])));
        assert!(remaining_has_help_flag(&v(&["-h"])));
        assert!(!remaining_has_help_flag(&v(&["run", "--", "--help"])));
        assert!(!remaining_has_help_flag(&v(&["--helpme"])));
        assert!(remaining_has_json_flag(&v(&["--json", "--help"])));
        assert!(!remaining_has_json_flag(&v(&["explain --json", "--help"])));
        assert!(!remaining_has_json_flag(&v(&["--", "--json"])));
    }

    #[test]
    fn collision_detection_and_check() {
        let tmp = env::temp_dir().join(format!("omarchy-router-test-{}", std::process::id()));
        let _ = fs::remove_dir_all(&tmp);
        fs::create_dir_all(&tmp).unwrap();

        let write_exec = |name: &str, body: &str| {
            let p = tmp.join(name);
            fs::write(&p, body).unwrap();
            fs::set_permissions(&p, fs::Permissions::from_mode(0o755)).unwrap();
        };

        write_exec(
            "omarchy-a-one",
            "#!/bin/bash\n# omarchy:summary=First\n# omarchy:alias=omarchy dup\n",
        );
        write_exec(
            "omarchy-b-two",
            "#!/bin/bash\n# omarchy:summary=Second\n# omarchy:alias=omarchy dup\n",
        );

        let mut router = Router::new(tmp.clone(), String::new(), PathBuf::from("/nonexistent"));
        router.load_commands();
        assert_eq!(router.route_collisions.len(), 1);
        assert!(router.route_collisions[0].contains("omarchy dup"));
        assert_eq!(router.show_commands_check(), 1);

        let _ = fs::remove_dir_all(&tmp);
    }
}
