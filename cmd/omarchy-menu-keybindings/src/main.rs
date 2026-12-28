mod json;
mod pipeline;
mod sha256;

use std::collections::HashMap;
use std::env;
use std::fs;
use std::io::{self, Write};
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};

use pipeline::{
    build_keycode_table, dedupe_records, has_keycode_reference, parse_binding_records,
    parse_dynamic_bindings, parse_hyprctl_str_option, parse_key_names, prioritize_entries,
    resolve_keycodes, static_bindings, translate_records, LuaBindCache,
};
use sha256::Sha256;

const LUA_SCAN_SCRIPT: &str = r##"local modifiers = { SHIFT = 1, CTRL = 4, CONTROL = 4, ALT = 8, SUPER = 64 }

local function split_keys(keys)
  local modmask = 0
  local key = ""

  for part in string.gmatch(tostring(keys or ""), "[^+]+") do
    local value = part:gsub("^%s+", ""):gsub("%s+$", "")
    local modifier = modifiers[string.upper(value)]

    if modifier then
      modmask = modmask + modifier
    else
      key = value
    end
  end

  return modmask, key
end

local function lua_literal(value)
  local value_type = type(value)

  if value_type == "string" then
    return string.format("%q", value)
  elseif value_type == "number" or value_type == "boolean" then
    return tostring(value)
  elseif value_type == "table" then
    local parts = {}
    local keys = {}
    local array_length = #value

    for index = 1, array_length do
      parts[#parts + 1] = lua_literal(value[index])
    end

    for key in pairs(value) do
      if not (type(key) == "number" and key >= 1 and key <= array_length and math.floor(key) == key) then
        keys[#keys + 1] = key
      end
    end

    table.sort(keys, function(left, right)
      return tostring(left) < tostring(right)
    end)

    for _, key in ipairs(keys) do
      local key_prefix
      if type(key) == "string" and key:match("^[%a_][%w_]*$") then
        key_prefix = key .. " = "
      else
        key_prefix = "[" .. lua_literal(key) .. "] = "
      end

      parts[#parts + 1] = key_prefix .. lua_literal(value[key])
    end

    return "{ " .. table.concat(parts, ", ") .. " }"
  elseif value_type == "nil" then
    return "nil"
  else
    return "nil"
  end
end

local function call_expression(path, ...)
  local args = {}

  for index = 1, select("#", ...) do
    args[index] = lua_literal(select(index, ...))
  end

  return path .. "(" .. table.concat(args, ", ") .. ")"
end

local function dispatcher(kind, arg, expr)
  return {
    __omarchy_dispatcher = true,
    kind = kind or "",
    arg = arg or "",
    expr = expr or "",
  }
end

local function dsp_proxy(path)
  return setmetatable({ path = path }, {
    __index = function(self, key)
      return dsp_proxy(self.path .. "." .. tostring(key))
    end,
    __call = function(self, ...)
      local first_arg = ...
      local expr = call_expression(self.path, ...)

      if self.path == "hl.dsp.exec_cmd" and type(first_arg) == "string" then
        return dispatcher("exec", first_arg, expr)
      end

      return dispatcher("lua", expr, expr)
    end,
  })
end

local noop
noop = setmetatable({}, {
  __index = function(_, key)
    if type(key) == "number" and key ~= 1 and key ~= 0 then
      return nil
    end

    return noop
  end,
  __call = function()
    return noop
  end,
  __len = function()
    return 0
  end,
  __lt = function()
    return false
  end,
  __le = function()
    return false
  end,
  __unm = function()
    return 0
  end,
  __add = function()
    return 0
  end,
  __sub = function()
    return 0
  end,
  __mul = function()
    return 0
  end,
  __div = function()
    return 0
  end,
  __mod = function()
    return 0
  end,
  __idiv = function()
    return 0
  end,
  __pow = function()
    return 0
  end,
  __concat = function(left, right)
    if rawequal(left, noop) then
      return tostring(right)
    end

    return tostring(left)
  end,
  __tostring = function()
    return ""
  end,
})

local raw_ipairs = ipairs
function ipairs(list)
  if rawequal(list, noop) then
    return function() end, list, 0
  end

  return raw_ipairs(list)
end

hl = setmetatable({
  dsp = dsp_proxy("hl.dsp"),
  bind = function(keys, bind_dispatcher, opts)
    opts = opts or {}

    if opts.description and opts.description ~= "" then
      local modmask, key = split_keys(keys)
      local kind = ""
      local arg = ""

      if type(bind_dispatcher) == "table" and bind_dispatcher.__omarchy_dispatcher then
        kind = bind_dispatcher.kind or ""
        arg = bind_dispatcher.arg or bind_dispatcher.expr or ""
      elseif type(bind_dispatcher) == "string" and bind_dispatcher ~= "" then
        kind = "exec"
        arg = bind_dispatcher
      elseif o and o.bind_commands and o.bind_commands[bind_dispatcher] then
        kind = "exec"
        arg = o.bind_commands[bind_dispatcher]
      elseif o and o.bind_expressions and o.bind_expressions[bind_dispatcher] then
        kind = "lua"
        arg = o.bind_expressions[bind_dispatcher]
      end

      print(table.concat({ tostring(modmask), opts.description, key, kind, arg }, "\t"))
    end

    return noop
  end,
  get_config = function()
    return nil
  end,
}, {
  __index = function()
    return noop
  end,
})

local config = os.getenv("HOME") .. "/.config/hypr/hyprland.lua"
local file = io.open(config, "r")

if file then
  file:close()
  debug.sethook(function()
    error("instruction limit exceeded")
  end, "", 50000000)
  local ok, err = pcall(dofile, config)
  debug.sethook()
  if not ok and os.getenv("DEBUG") == "1" then
    io.stderr:write("[DEBUG] lua bind scan failed: " .. tostring(err) .. "\n")
  end
end
"##;

#[derive(Copy, Clone, Debug, PartialEq, Eq)]
enum Mode {
    Print,
    Records,
}

fn exit_code_for_mode(mode: Mode, has_dynamic: bool) -> i32 {
    match (mode, has_dynamic) {
        (Mode::Records, false) => 1,
        _ => 0,
    }
}

fn main() {
    let mut mode = Mode::Records;
    let mut key_names_file = PathBuf::from("/usr/share/omarchy-platform/key-names");

    let mut args = env::args_os().skip(1);
    while let Some(arg) = args.next() {
        match arg.to_str() {
            Some("--print" | "-p") => mode = Mode::Print,
            Some("--records") => mode = Mode::Records,
            Some("--key-names") => {
                if let Some(p) = args.next() {
                    key_names_file = PathBuf::from(p);
                } else {
                    eprintln!("Error: --key-names requires a path");
                    std::process::exit(2);
                }
            }
            _ => {
                eprintln!("Usage: omarchy-menu-keybindings-core [--key-names <path>] (--print|--records)");
                std::process::exit(2);
            }
        }
    }

    let exit_code = run(mode, &key_names_file);
    std::process::exit(exit_code);
}

fn run(mode: Mode, key_names_file: &Path) -> i32 {
    let home = env::var_os("HOME").map(PathBuf::from).unwrap_or_default();
    let omarchy_path = env::var_os("OMARCHY_PATH")
        .map(PathBuf::from)
        .unwrap_or_default();
    let cache_dir = env::var_os("XDG_CACHE_HOME")
        .filter(|v| !v.is_empty())
        .map(PathBuf::from)
        .unwrap_or_else(|| home.join(".cache"))
        .join("omarchy");

    let lang = resolve_language(&home, &omarchy_path);
    let cache_hash = compute_cache_key(&home, &omarchy_path, &lang, key_names_file);
    let cache_name = format!("keybindings-{cache_hash}.records");
    let cache_file = cache_dir.join(&cache_name);

    if let Ok(meta) = fs::metadata(&cache_file) {
        if meta.len() > 0 {
            if let Ok(bytes) = fs::read(&cache_file) {
                write_output(&bytes, mode);
                return 0;
            }
        }
    }

    let (records_bytes, has_dynamic) =
        generate_uncached(&home, &omarchy_path, &lang, key_names_file);

    if has_dynamic {
        if fs::create_dir_all(&cache_dir).is_ok() {
            let tmp_name = format!("keybindings.{}.tmp", std::process::id());
            let tmp_file = cache_dir.join(tmp_name);
            if fs::write(&tmp_file, &records_bytes).is_ok() {
                if fs::rename(&tmp_file, &cache_file).is_ok() {
                    cleanup_old_caches(&cache_dir, &cache_name);
                } else {
                    let _ = fs::remove_file(&tmp_file);
                }
            }
        }
    }

    write_output(&records_bytes, mode);
    exit_code_for_mode(mode, has_dynamic)
}

fn write_output(records_bytes: &[u8], mode: Mode) {
    let stdout = io::stdout();
    let mut handle = io::BufWriter::new(stdout.lock());
    match mode {
        Mode::Records => {
            let _ = handle.write_all(records_bytes);
        }
        Mode::Print => {
            for line in records_bytes.split(|&b| b == b'\n') {
                if line.is_empty() {
                    continue;
                }
                let col1 = match line.iter().position(|&b| b == b'\t') {
                    Some(tab) => &line[..tab],
                    None => line,
                };
                let _ = handle.write_all(col1);
                let _ = handle.write_all(b"\n");
            }
        }
    }
    let _ = handle.flush();
}

fn cleanup_old_caches(cache_dir: &Path, keep_name: &str) {
    let Ok(entries) = fs::read_dir(cache_dir) else {
        return;
    };
    for entry in entries.flatten() {
        let Ok(ft) = entry.file_type() else {
            continue;
        };
        if !ft.is_file() {
            continue;
        }
        let name = entry.file_name();
        let Some(name_str) = name.to_str() else {
            continue;
        };
        if name_str.starts_with("keybindings-")
            && name_str.ends_with(".records")
            && name_str != keep_name
        {
            let _ = fs::remove_file(entry.path());
        }
    }
}

fn resolve_language(home: &Path, omarchy_path: &Path) -> String {
    let locales_json = env::var_os("OMARCHY_LOCALES_JSON")
        .filter(|v| !v.is_empty())
        .map(PathBuf::from)
        .unwrap_or_else(|| omarchy_path.join("default/i18n/locales.json"));

    let language_file = env::var_os("OMARCHY_LANGUAGE_FILE")
        .filter(|v| !v.is_empty())
        .map(PathBuf::from)
        .unwrap_or_else(|| {
            let xdg_cfg = env::var_os("XDG_CONFIG_HOME")
                .filter(|v| !v.is_empty())
                .map(PathBuf::from)
                .unwrap_or_else(|| home.join(".config"));
            xdg_cfg.join("omarchy/language")
        });

    let Ok(raw_lang) = fs::read_to_string(&language_file) else {
        return "en".to_string();
    };
    let first_line = raw_lang.lines().next().unwrap_or("");
    let code: String = first_line.chars().filter(|c| !c.is_whitespace()).collect();
    if code.is_empty() {
        return "en".to_string();
    }

    if let Ok(locales_content) = fs::read_to_string(&locales_json) {
        if json::object_has_key(&locales_content, &code) {
            return code;
        }
    }

    "en".to_string()
}

fn compute_cache_key(
    home: &Path,
    omarchy_path: &Path,
    lang: &str,
    key_names_file: &Path,
) -> String {
    let mut hasher = Sha256::new();
    hasher.update(b"v23\n");
    hasher.update(lang.as_bytes());
    hasher.update(b"\n");

    if !lang.is_empty() {
        let catalog_path = omarchy_path
            .join("default/i18n")
            .join(lang)
            .join("keybindings.json");
        if let Ok(bytes) = fs::read(&catalog_path) {
            hasher.update(&bytes);
        }
    }

    if let Ok(bytes) = fs::read(key_names_file) {
        hasher.update(&bytes);
    }

    let mut lua_files = Vec::new();
    collect_lua_files(&home.join(".config/hypr"), &mut lua_files);
    lua_files.sort();
    for path in &lua_files {
        hash_lua_file(&mut hasher, path);
    }

    let default_bindings = omarchy_path.join("default/hypr/bindings.lua");
    if default_bindings.is_file() {
        hash_lua_file(&mut hasher, &default_bindings);
    }

    let mut default_sub_lua = Vec::new();
    collect_lua_files(&omarchy_path.join("default/hypr/bindings"), &mut default_sub_lua);
    default_sub_lua.sort();
    for path in &default_sub_lua {
        hash_lua_file(&mut hasher, path);
    }

    let batch = run_command_stdout(
        "hyprctl",
        &[
            "--batch",
            "j/getoption input:kb_layout ; j/getoption input:kb_variant ; devices ; binds",
        ],
    );
    let batch_trimmed = batch.trim_end_matches('\n');
    if !batch_trimmed.is_empty() {
        hasher.update(batch_trimmed.as_bytes());
        hasher.update(b"\n");
    } else {
        let (layout, variant) = leading_keyboard();
        hasher.update(layout.as_bytes());
        hasher.update(b"\n");
        hasher.update(variant.as_bytes());
        hasher.update(b"\n");

        let devices = run_command_stdout("hyprctl", &["devices"]);
        for line in devices.lines() {
            if line.contains("active keymap:") {
                hasher.update(line.as_bytes());
                hasher.update(b"\n");
            }
        }

        let binds = run_command_stdout("hyprctl", &["binds"]);
        hasher.update(binds.as_bytes());
    }

    hasher.finalize_hex()
}

fn collect_lua_files(dir: &Path, out: &mut Vec<PathBuf>) {
    let Ok(entries) = fs::read_dir(dir) else {
        return;
    };
    for entry in entries.flatten() {
        let path = entry.path();
        if path.is_dir() {
            collect_lua_files(&path, out);
        } else if path.is_file() && path.extension().and_then(|e| e.to_str()) == Some("lua") {
            out.push(path);
        }
    }
}

fn hash_lua_file(hasher: &mut Sha256, path: &Path) {
    if let Ok(bytes) = fs::read(path) {
        hasher.update(b"lua:");
        hasher.update(path.as_os_str().as_encoded_bytes());
        hasher.update(b"\n");
        hasher.update(&bytes);
    }
}

fn generate_uncached(
    home: &Path,
    omarchy_path: &Path,
    lang: &str,
    key_names_file: &Path,
) -> (Vec<u8>, bool) {
    let lua_cache = build_lua_bind_cache(home);
    let raw_binds = run_command_stdout("hyprctl", &["binds"]);
    let dynamic = parse_dynamic_bindings(&raw_binds, &lua_cache);
    let has_dynamic = !dynamic.is_empty();

    let mut combined = Vec::with_capacity(dynamic.len() + 2);
    combined.extend(dynamic);
    combined.extend(static_bindings());

    let deduped = dedupe_records(combined);

    let key_names = fs::read_to_string(key_names_file)
        .map(|s| parse_key_names(&s))
        .unwrap_or_default();

    let xkb_keymap = if has_keycode_reference(&deduped) {
        let (layout, variant) = leading_keyboard();
        compile_xkb_keymap(&layout, &variant)
    } else {
        None
    };

    let keycode_table = build_keycode_table(xkb_keymap.as_deref());
    let resolved = resolve_keycodes(deduped, &keycode_table, &key_names);
    let formatted = parse_binding_records(&resolved);
    let prioritized = prioritize_entries(formatted);

    let translated = if lang != "en" && !lang.is_empty() {
        let catalog_path = omarchy_path
            .join("default/i18n")
            .join(lang)
            .join("keybindings.json");
        let catalog: HashMap<String, String> = fs::read_to_string(&catalog_path)
            .ok()
            .and_then(|raw| json::parse_string_catalog(&raw))
            .unwrap_or_default();
        translate_records(prioritized, &catalog)
    } else {
        prioritized
    };

    let mut out = Vec::new();
    for line in translated {
        out.extend_from_slice(line.as_bytes());
        out.push(b'\n');
    }

    (out, has_dynamic)
}

fn build_lua_bind_cache(home: &Path) -> LuaBindCache {
    let config = home.join(".config/hypr/hyprland.lua");
    if !config.is_file() {
        return LuaBindCache::default();
    }

    let child = Command::new("timeout")
        .args(["10", "lua", "-E", "-"])
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .stderr(Stdio::null())
        .spawn()
        .or_else(|_| {
            Command::new("lua")
                .args(["-E", "-"])
                .stdin(Stdio::piped())
                .stdout(Stdio::piped())
                .stderr(Stdio::null())
                .spawn()
        });

    let Ok(mut child) = child else {
        return LuaBindCache::default();
    };

    if let Some(mut stdin) = child.stdin.take() {
        let _ = stdin.write_all(LUA_SCAN_SCRIPT.as_bytes());
    }

    match child.wait_with_output() {
        Ok(out) => {
            let text = String::from_utf8_lossy(&out.stdout);
            LuaBindCache::parse(&text)
        }
        Err(_) => LuaBindCache::default(),
    }
}

fn leading_keyboard() -> (String, String) {
    let raw_layout = run_command_stdout("hyprctl", &["-j", "getoption", "input:kb_layout"]);
    let raw_variant = run_command_stdout("hyprctl", &["-j", "getoption", "input:kb_variant"]);
    (
        parse_hyprctl_str_option(&raw_layout),
        parse_hyprctl_str_option(&raw_variant),
    )
}

fn compile_xkb_keymap(layout: &str, variant: &str) -> Option<String> {
    let mut cmd = Command::new("xkbcli");
    cmd.arg("compile-keymap");
    if !layout.is_empty() {
        cmd.arg("--layout").arg(layout);
        if !variant.is_empty() {
            cmd.arg("--variant").arg(variant);
        }
    }
    let output = cmd
        .stdin(Stdio::null())
        .stdout(Stdio::piped())
        .stderr(Stdio::null())
        .output()
        .ok()?;
    Some(String::from_utf8_lossy(&output.stdout).into_owned())
}

fn run_command_stdout(program: &str, args: &[&str]) -> String {
    match Command::new(program)
        .args(args)
        .stdin(Stdio::null())
        .stdout(Stdio::piped())
        .stderr(Stdio::null())
        .output()
    {
        Ok(out) => String::from_utf8_lossy(&out.stdout).into_owned(),
        Err(_) => String::new(),
    }
}

#[cfg(test)]
mod tests {
    use super::{exit_code_for_mode, Mode};

    #[test]
    fn exit_code_matches_bash_for_missing_dynamic_binds() {
        assert_eq!(exit_code_for_mode(Mode::Print, false), 0);
        assert_eq!(exit_code_for_mode(Mode::Records, false), 1);
        assert_eq!(exit_code_for_mode(Mode::Print, true), 0);
        assert_eq!(exit_code_for_mode(Mode::Records, true), 0);
    }
}
