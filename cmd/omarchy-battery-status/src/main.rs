mod i18n;

use i18n::I18n;
use std::env;
use std::ffi::OsString;
use std::fs::{self, File};
use std::io::{self, Write};
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};
use std::time::{SystemTime, UNIX_EPOCH};

const ARROW_UP: &str = "\u{f062}\u{00a0}";
const ARROW_DOWN: &str = "\u{f063}\u{00a0}";
const NBSP_SLASH: &str = "\u{00a0}/\u{00a0}";
const DOT_SEP: &str = "  \u{00b7}  ";

struct Config {
    shell_output: bool,
    power_supply_path: PathBuf,
    sleep_run_dir: PathBuf,
    sleep_state_dir: PathBuf,
    battery_state_dir: PathBuf,
    surface_battery_dir: PathBuf,
}

#[derive(Default)]
struct UpowerInfo {
    percentage: Option<i64>,
    capacity: Option<i64>,
    energy: Option<f64>,
    energy_full: Option<f64>,
    energy_full_design: Option<f64>,
    upower_capacity: Option<f64>,
    upower_hours: Option<f64>,
    power_rate_raw: Option<f64>,
    native_path: String,
    state: String,
    threshold_start: Option<i64>,
    threshold_end: Option<i64>,
    threshold_enabled: String,
    threshold_supported: String,
}

#[derive(Default)]
struct SleepFields {
    mode: String,
    duration_s: String,
    ac_plugged: String,
    delta_pct: String,
    drain_pct_hr: String,
    drain_w: String,
    s0ix_pct: String,
}

impl SleepFields {
    fn reset(&mut self) {
        self.mode.clear();
        self.duration_s.clear();
        self.ac_plugged = String::from("0");
        self.delta_pct.clear();
        self.drain_pct_hr.clear();
        self.drain_w.clear();
        self.s0ix_pct.clear();
    }

    fn is_qualifying(&self) -> bool {
        if self.ac_plugged != "0" || self.duration_s.is_empty() {
            return false;
        }
        if !self.duration_s.bytes().all(|b| b.is_ascii_digit()) {
            return false;
        }
        self.duration_s.parse::<u64>().is_ok_and(|d| d >= 300)
    }
}

fn env_non_empty(name: &str) -> Option<OsString> {
    env::var_os(name).filter(|v| !v.is_empty())
}

fn parse_config() -> Result<Config, i32> {
    let mut args = env::args_os();
    let _bin = args.next();
    let shell_output = match args.next() {
        None => false,
        Some(a) if a.is_empty() => false,
        Some(a) if a == "--shell" => true,
        Some(_) => {
            let _ = writeln!(io::stderr(), "Usage: omarchy-battery-status [--shell]");
            return Err(2);
        }
    };

    let power_supply_path = env_non_empty("OMARCHY_POWER_SUPPLY_PATH")
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from("/sys/class/power_supply"));
    let sleep_run_dir = env_non_empty("OMARCHY_SLEEP_RUN_DIR")
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from("/run/omarchy"));
    let sleep_state_dir = env_non_empty("OMARCHY_SLEEP_STATE_DIR")
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from("/var/lib/omarchy"));
    let battery_state_dir = env_non_empty("OMARCHY_BATTERY_STATE_DIR")
        .map(PathBuf::from)
        .unwrap_or_else(|| {
            let state_home = env_non_empty("XDG_STATE_HOME")
                .map(PathBuf::from)
                .unwrap_or_else(|| {
                    let home = env::var_os("HOME").unwrap_or_default();
                    PathBuf::from(home).join(".local/state")
                });
            state_home.join("omarchy/battery")
        });
    let surface_battery_dir = env_non_empty("OMARCHY_SURFACE_BATTERY_DIR")
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from("/run/surface-pro-11-battery"));

    Ok(Config {
        shell_output,
        power_supply_path,
        sleep_run_dir,
        sleep_state_dir,
        battery_state_dir,
        surface_battery_dir,
    })
}

// Use a single UPower snapshot for a laptop with one system battery. Keep
// enumeration order for multiple devices and older versions without -b.
fn single_battery(dump: &str) -> Option<(String, UpowerInfo)> {
    let (path, body) = dump.strip_prefix("Device: ")?.split_once('\n')?;
    let id = path.strip_prefix("/org/freedesktop/UPower/devices/battery_")?;
    if id.is_empty()
        || !id.bytes().all(|b| b.is_ascii_alphanumeric() || b == b'_')
        || body.lines().any(|line| line.starts_with("Device:"))
        || !has_power_supply_yes(body)
    {
        return None;
    }
    let info = parse_upower_info(body);
    if info.native_path.is_empty() || info.state.is_empty() || info.percentage.is_none() {
        return None;
    }
    Some((path.to_owned(), info))
}

fn find_battery_upower() -> Option<(String, UpowerInfo)> {
    if let Ok(output) = Command::new("upower")
        .arg("-b")
        .env("LC_ALL", "C")
        .stderr(Stdio::null())
        .output()
    {
        if output.status.success() {
            if let Some(battery) = single_battery(&String::from_utf8_lossy(&output.stdout)) {
                return Some(battery);
            }
        }
    }

    let list_out = Command::new("upower")
        .arg("-e")
        .stderr(Stdio::null())
        .output()
        .ok()?;
    let list_str = String::from_utf8_lossy(&list_out.stdout);
    for raw_line in list_str.lines() {
        if !raw_line.contains("/battery_") {
            continue;
        }
        let candidate = raw_line.trim_matches(|c: char| c == ' ' || c == '\t');
        if candidate.is_empty() {
            continue;
        }
        let info_out = match Command::new("upower")
            .args(["-i", candidate])
            .stderr(Stdio::null())
            .output()
        {
            Ok(o) if o.status.success() => o,
            _ => continue,
        };
        let info_str = String::from_utf8_lossy(&info_out.stdout).into_owned();
        if has_power_supply_yes(&info_str) {
            return Some((candidate.to_string(), parse_upower_info(&info_str)));
        }
    }
    None
}

fn has_power_supply_yes(info: &str) -> bool {
    for line in info.lines() {
        let trimmed = line.trim_start_matches(|c: char| c.is_ascii_whitespace());
        if let Some(rest) = trimmed.strip_prefix("power supply:") {
            if !rest.is_empty() && rest.as_bytes()[0].is_ascii_whitespace() {
                let after_ws = rest.trim_start_matches(|c: char| c.is_ascii_whitespace());
                if after_ws.starts_with("yes") {
                    return true;
                }
            }
        }
    }
    false
}

/// Parses a leading floating-point prefix the way awk coerces strings to numbers.
fn parse_awk_number(s: &str) -> f64 {
    let s = s.trim_start_matches(|c: char| c.is_ascii_whitespace());
    let bytes = s.as_bytes();
    let mut i = 0;
    if i < bytes.len() && (bytes[i] == b'+' || bytes[i] == b'-') {
        i += 1;
    }
    let mut saw_digit = false;
    while i < bytes.len() && bytes[i].is_ascii_digit() {
        saw_digit = true;
        i += 1;
    }
    if i < bytes.len() && bytes[i] == b'.' {
        i += 1;
        while i < bytes.len() && bytes[i].is_ascii_digit() {
            saw_digit = true;
            i += 1;
        }
    }
    if !saw_digit {
        return 0.0;
    }
    let base_end = i;
    if i < bytes.len() && (bytes[i] == b'e' || bytes[i] == b'E') {
        let mut j = i + 1;
        if j < bytes.len() && (bytes[j] == b'+' || bytes[j] == b'-') {
            j += 1;
        }
        let exp_digits = j;
        while j < bytes.len() && bytes[j].is_ascii_digit() {
            j += 1;
        }
        if j > exp_digits {
            i = j;
        } else {
            i = base_end;
        }
    }
    s[..i].parse::<f64>().unwrap_or(0.0)
}

fn parse_upower_info(info: &str) -> UpowerInfo {
    let mut out = UpowerInfo::default();
    let mut got_native = false;
    let mut got_state = false;
    let mut got_enabled = false;
    let mut got_supported = false;

    for line in info.lines() {
        let fields: Vec<&str> = line.split_ascii_whitespace().collect();
        let f2 = fields.get(1).copied().unwrap_or("");

        if out.percentage.is_none() && line.contains("percentage") {
            out.percentage = Some(parse_awk_number(f2).trunc() as i64);
        }
        if out.capacity.is_none() && line.contains("energy-full:") {
            out.capacity = Some(parse_awk_number(f2).trunc() as i64);
            out.energy_full = Some(parse_awk_number(f2));
        }
        if out.energy.is_none() && line.trim_start_matches(' ').starts_with("energy:") {
            out.energy = Some(parse_awk_number(f2));
        }
        if out.energy_full_design.is_none() && line.contains("energy-full-design:") {
            out.energy_full_design = Some(parse_awk_number(f2));
        }
        if out.upower_capacity.is_none() && line.trim_start_matches(' ').starts_with("capacity:") {
            let cleaned = f2.replace('%', "");
            out.upower_capacity = Some(parse_awk_number(&cleaned));
        }
        if out.upower_hours.is_none()
            && (line.contains("time to empty") || line.contains("time to full"))
        {
            let f4 = fields.get(3).copied().unwrap_or("");
            let f5 = fields.get(4).copied().unwrap_or("");
            let val = parse_awk_number(f4);
            out.upower_hours = Some(if f5.starts_with("minute") {
                val / 60.0
            } else {
                val
            });
        }
        if out.power_rate_raw.is_none() && line.contains("energy-rate") {
            out.power_rate_raw = Some(parse_awk_number(f2));
        }
        if !got_native && line.contains("native-path") {
            out.native_path = f2.to_string();
            got_native = true;
        }
        if !got_state && line.contains("state") {
            out.state = f2.to_string();
            got_state = true;
        }
        if out.threshold_start.is_none() && line.contains("charge-start-threshold:") {
            let cleaned = f2.replace('%', "");
            out.threshold_start = Some(parse_awk_number(&cleaned).trunc() as i64);
        }
        if out.threshold_end.is_none() && line.contains("charge-end-threshold:") {
            let cleaned = f2.replace('%', "");
            out.threshold_end = Some(parse_awk_number(&cleaned).trunc() as i64);
        }
        if !got_enabled && line.contains("charge-threshold-enabled:") {
            out.threshold_enabled = f2.to_ascii_lowercase();
            got_enabled = true;
        }
        if !got_supported && line.contains("charge-threshold-supported:") {
            out.threshold_supported = f2.to_ascii_lowercase();
            got_supported = true;
        }
    }
    out
}

fn read_sysfs_trimmed(path: &Path) -> Option<String> {
    let content = fs::read_to_string(path).ok()?;
    Some(content.trim_end_matches('\n').to_string())
}

fn read_sysfs_number(path: &Path) -> Option<i64> {
    let s = read_sysfs_trimmed(path)?;
    if s.is_empty() {
        return None;
    }
    let bytes = s.as_bytes();
    let start = if bytes[0] == b'-' { 1 } else { 0 };
    if start == bytes.len() || !bytes[start..].iter().all(|b| b.is_ascii_digit()) {
        return None;
    }
    s.parse::<i64>().ok()
}

fn is_readable(path: &Path) -> bool {
    File::open(path).is_ok()
}

fn read_bat_glob_first_line(power_supply_path: &Path, filename: &str) -> Option<String> {
    let Ok(entries) = fs::read_dir(power_supply_path) else {
        return None;
    };
    let mut bats: Vec<PathBuf> = entries
        .filter_map(|e| e.ok())
        .filter(|e| {
            e.file_name()
                .to_str()
                .is_some_and(|n| n.starts_with("BAT"))
        })
        .map(|e| e.path())
        .collect();
    bats.sort();

    for bat in bats {
        if let Ok(content) = fs::read_to_string(bat.join(filename)) {
            if !content.is_empty() {
                let first = content.split('\n').next().unwrap_or("");
                return Some(first.to_string());
            }
        }
    }
    None
}

fn format_rate(rate: f64) -> String {
    let abs = rate.abs();
    let rounded = format!("{abs:.1}");
    rounded
        .strip_suffix(".0")
        .unwrap_or(&rounded)
        .to_string()
}

fn compute_health(full: Option<f64>, design: Option<f64>, cap: Option<f64>) -> Option<i64> {
    let pct = match (full, design) {
        (Some(f), Some(d)) if f > 0.0 && d > 0.0 => (f / d) * 100.0,
        _ => match cap {
            Some(c) if c > 0.0 => c,
            _ => return None,
        },
    };
    if pct <= 0.0 {
        return None;
    }
    let clamped = pct.min(100.0);
    Some((clamped + 0.5).trunc() as i64)
}

fn format_duration(i18n: &I18n, minutes: Option<i64>) -> String {
    let Some(m) = minutes else {
        return String::new();
    };
    if m <= 0 {
        return String::new();
    }
    if m < 60 {
        let ms = m.to_string();
        i18n.get("battery.durationMinutes", &[&ms])
    } else if m % 60 == 0 {
        let hs = (m / 60).to_string();
        i18n.get("battery.durationHours", &[&hs])
    } else {
        let hs = (m / 60).to_string();
        let ms = (m % 60).to_string();
        i18n.get("battery.durationHoursMinutes", &[&hs, &ms])
    }
}

fn detect_ac_online(power_supply_path: &Path, state: &str) -> bool {
    let Ok(entries) = fs::read_dir(power_supply_path) else {
        return false;
    };
    for entry in entries.flatten() {
        let supply = entry.path();
        let Some(supply_type) = read_sysfs_trimmed(&supply.join("type")) else {
            continue;
        };
        let Some(supply_online) = read_sysfs_trimmed(&supply.join("online")) else {
            continue;
        };
        if supply_type == "Mains" {
            if supply_online == "1" {
                return true;
            }
        } else if supply_type == "USB" || supply_type.starts_with("USB_") {
            if (supply_online == "1" || supply_online == "2") && state != "discharging" {
                let is_device = read_sysfs_trimmed(&supply.join("scope"))
                    .is_some_and(|s| s == "Device");
                if !is_device {
                    return true;
                }
            }
        } else if supply_type == "Wireless" {
            if supply_online == "1" && state != "discharging" {
                let is_device = read_sysfs_trimmed(&supply.join("scope"))
                    .is_some_and(|s| s == "Device");
                if !is_device {
                    return true;
                }
            }
        }
    }
    false
}

fn read_sleep_fields_from_kv(content: &str) -> SleepFields {
    let mut sf = SleepFields::default();
    sf.reset();
    for line in content.lines() {
        let mut parts = line.splitn(2, '\t');
        let key = parts.next().unwrap_or("");
        let val = parts.next().unwrap_or("");
        match key {
            "mode" => sf.mode = val.to_string(),
            "duration_s" => sf.duration_s = val.to_string(),
            "ac_plugged" => sf.ac_plugged = val.to_string(),
            "delta_pct" => sf.delta_pct = val.to_string(),
            "drain_pct_hr" => sf.drain_pct_hr = val.to_string(),
            "drain_w" => sf.drain_w = val.to_string(),
            "s0ix_pct" => sf.s0ix_pct = val.to_string(),
            _ => {}
        }
    }
    sf
}

fn read_sleep_fields_from_history(content: &str, now_unix: u64) -> SleepFields {
    let mut sf = SleepFields::default();
    sf.reset();
    let cutoff = now_unix.saturating_sub(7 * 86400);
    let mut last_match: Option<Vec<&str>> = None;
    for line in content.lines() {
        let fields: Vec<&str> = line.split('\t').collect();
        if fields.len() < 4 {
            continue;
        }
        let ts_ok = !fields[0].is_empty()
            && fields[0].bytes().all(|b| b.is_ascii_digit())
            && fields[0].parse::<u64>().is_ok_and(|ts| ts >= cutoff);
        let ac_ok = fields[3] == "0";
        let dur_ok = !fields[2].is_empty()
            && fields[2].bytes().all(|b| b.is_ascii_digit())
            && fields[2].parse::<u64>().is_ok_and(|d| d >= 300);
        if ts_ok && ac_ok && dur_ok {
            last_match = Some(fields);
        }
    }
    if let Some(f) = last_match {
        sf.mode = f.get(1).copied().unwrap_or("").to_string();
        sf.duration_s = f.get(2).copied().unwrap_or("").to_string();
        sf.ac_plugged = f.get(3).copied().unwrap_or("").to_string();
        sf.delta_pct = f.get(4).copied().unwrap_or("").to_string();
        sf.drain_pct_hr = f.get(6).copied().unwrap_or("").to_string();
        sf.drain_w = f.get(7).copied().unwrap_or("").to_string();
        sf.s0ix_pct = f.get(8).copied().unwrap_or("").to_string();
    }
    sf
}

fn sum_sysfs_battery_energy_uwh(power_supply_path: &Path) -> (i128, usize, usize) {
    let Ok(entries) = fs::read_dir(power_supply_path) else {
        return (0, 0, 0);
    };
    let mut total_uwh: i128 = 0;
    let mut present_count: usize = 0;
    let mut bat_count: usize = 0;

    for entry in entries.flatten() {
        let supply = entry.path();
        if read_sysfs_trimmed(&supply.join("type")).as_deref() != Some("Battery") {
            continue;
        }
        if read_sysfs_trimmed(&supply.join("present")).as_deref() == Some("0") {
            continue;
        }
        if read_sysfs_trimmed(&supply.join("scope")).as_deref() == Some("Device") {
            continue;
        }
        present_count += 1;
        if let Some(e_now) = read_sysfs_number(&supply.join("energy_now")) {
            total_uwh += e_now as i128;
            bat_count += 1;
        } else if let Some(c_now) = read_sysfs_number(&supply.join("charge_now")) {
            let v_design = read_sysfs_number(&supply.join("voltage_min_design"))
                .or_else(|| read_sysfs_number(&supply.join("voltage_now")));
            if let Some(v) = v_design {
                if v > 0 {
                    total_uwh += ((c_now as i128) * (v as i128)) / 1_000_000;
                    bat_count += 1;
                }
            }
        }
    }
    (total_uwh, bat_count, present_count)
}

fn compute_standby_hours(
    sysfs_uwh: i128,
    sysfs_count: usize,
    sysfs_present: usize,
    energy: Option<f64>,
    energy_full: Option<f64>,
    percentage: Option<i64>,
    drain_w_str: &str,
    drain_pct_hr_str: &str,
) -> Option<String> {
    let mut e = if sysfs_present > 0 && sysfs_count == sysfs_present && sysfs_uwh > 0 {
        sysfs_uwh as f64 / 1_000_000.0
    } else {
        energy.unwrap_or(0.0)
    };
    let full = energy_full.unwrap_or(0.0);
    let pct = percentage.unwrap_or(0) as f64;
    if e <= 0.0 && full > 0.0 && pct > 0.0 {
        e = full * pct / 100.0;
    }
    let drain_w = parse_awk_number(drain_w_str);
    let drain_pct_hr = parse_awk_number(drain_pct_hr_str);
    if e > 0.0 && drain_w > 0.0 {
        Some(format!("{:.1}", e / drain_w))
    } else if pct > 0.0 && drain_pct_hr > 0.0 {
        Some(format!("{:.1}", pct / drain_pct_hr))
    } else {
        None
    }
}

fn check_busctl_charge_threshold_enabled(battery_obj_path: &str) -> bool {
    let Ok(output) = Command::new("busctl")
        .args([
            "get-property",
            "org.freedesktop.UPower",
            battery_obj_path,
            "org.freedesktop.UPower.Device",
            "ChargeThresholdEnabled",
        ])
        .stderr(Stdio::null())
        .output()
    else {
        return false;
    };
    if !output.status.success() {
        return false;
    }
    String::from_utf8_lossy(&output.stdout).trim_end_matches('\n') == "b true"
}

fn render_status(
    cfg: &Config,
    i18n: &I18n,
    battery_obj_path: &str,
    info: &UpowerInfo,
    now_unix: u64,
    busctl_check: &dyn Fn(&str) -> bool,
) -> String {
    let battery_path = cfg.power_supply_path.join(&info.native_path);

    let mut power_rate_raw = info.power_rate_raw.unwrap_or(0.0);
    if let Some(mw) = read_sysfs_number(&battery_path.join("power_now")) {
        power_rate_raw = mw as f64 / 1_000_000.0;
    } else if let (Some(ma), Some(mv)) = (
        read_sysfs_number(&battery_path.join("current_now")),
        read_sysfs_number(&battery_path.join("voltage_now")),
    ) {
        power_rate_raw = (ma as f64 * mv as f64) / 1_000_000_000_000.0;
    }

    let power_rate = format_rate(power_rate_raw);
    let sysfs_threshold_end = read_sysfs_number(&battery_path.join("charge_control_end_threshold"));
    let sysfs_threshold_start =
        read_sysfs_number(&battery_path.join("charge_control_start_threshold"));

    let mut threshold_start: Option<String> = None;
    let mut threshold_end: Option<i64> = None;
    if let Some(end) = sysfs_threshold_end {
        if end > 0 && end < 100 {
            threshold_end = Some(end);
            if let Some(start) = sysfs_threshold_start {
                if start > 0 && start < end {
                    threshold_start = Some(start.to_string());
                }
            }
        }
    } else if info.threshold_enabled != "no" {
        if let Some(end) = info.threshold_end {
            if end > 0 && end < 100 {
                threshold_end = Some(end);
                threshold_start = info.threshold_start.map(|s| s.to_string());
            }
        }
    }

    // Time to full counts to this battery's own limit, never another one's.
    let charge_limit = threshold_end.unwrap_or(100);
    if sysfs_threshold_end.is_none() && info.threshold_enabled != "no" {
        if threshold_end.is_none() {
            if let Some(line) =
                read_bat_glob_first_line(&cfg.power_supply_path, "charge_control_end_threshold")
            {
                if !line.is_empty() && line.bytes().all(|b| b.is_ascii_digit()) {
                    if let Ok(val) = line.parse::<i64>() {
                        if val > 0 && val < 100 {
                            threshold_end = Some(val);
                        }
                    }
                }
            }
        }
        if threshold_start.is_none() && threshold_end.is_some() {
            if let Some(line) =
                read_bat_glob_first_line(&cfg.power_supply_path, "charge_control_start_threshold")
            {
                if !line.is_empty() {
                    threshold_start = Some(line);
                }
            }
        }
    }

    let abs_rate = power_rate_raw.abs();
    let hours = match (info.energy, info.energy_full) {
        (Some(e), Some(f)) if abs_rate > 0.2 => {
            if info.state == "charging" {
                Some((f * (charge_limit as f64) / 100.0 - e) / abs_rate)
            } else {
                Some(e / abs_rate)
            }
        }
        _ => info.upower_hours,
    };
    let minutes_remaining = hours.and_then(|h| {
        if h <= 0.0 {
            None
        } else {
            Some((h * 60.0 + 0.5).trunc() as i64)
        }
    });
    let time_remaining = format_duration(i18n, minutes_remaining);

    let ac_online = detect_ac_online(&cfg.power_supply_path, &info.state);
    let charge_idle = abs_rate <= 0.2;
    let pct_num = info.percentage.unwrap_or(0);

    let mut charge_holding = false;
    if ac_online {
        if let Some(end) = threshold_end {
            if info.state == "pending-charge"
                || (info.state == "fully-charged" && pct_num < 99)
                || (info.state == "charging" && charge_idle && end < 99 && pct_num >= end)
            {
                charge_holding = true;
            }
        }
    }

    let pct_str = info.percentage.map(|p| p.to_string()).unwrap_or_default();
    let cap_str = info.capacity.map(|c| c.to_string()).unwrap_or_default();

    if cfg.shell_output {
        let mut out = String::with_capacity(512);
        out.push_str(&format!("percentage\t{pct_str}%\n"));
        if charge_holding {
            out.push_str("state\tholding\n");
        } else {
            out.push_str(&format!("state\t{}\n", info.state));
        }
        out.push_str(&format!("rate\t{power_rate}W\n"));
        out.push_str(&format!("size\t{cap_str}Wh\n"));
        out.push_str(&format!("time\t{time_remaining}\n"));

        let mut health = compute_health(
            info.energy_full,
            info.energy_full_design,
            info.upower_capacity,
        );
        if health.is_none() {
            let sysfs_full = read_sysfs_number(&battery_path.join("energy_full"))
                .or_else(|| read_sysfs_number(&battery_path.join("charge_full")))
                .map(|v| v as f64);
            let sysfs_design = read_sysfs_number(&battery_path.join("energy_full_design"))
                .or_else(|| read_sysfs_number(&battery_path.join("charge_full_design")))
                .map(|v| v as f64);
            health = compute_health(sysfs_full, sysfs_design, None);
        }
        if let Some(h) = health {
            out.push_str(&format!("health\t{h}%\n"));
        }

        let mut cycles = read_sysfs_trimmed(&battery_path.join("cycle_count")).unwrap_or_default();
        if cycles.is_empty() {
            cycles =
                read_bat_glob_first_line(&cfg.power_supply_path, "cycle_count").unwrap_or_default();
        }
        if cycles.is_empty() || cycles == "0" {
            if let Some(sc) = read_sysfs_number(&cfg.surface_battery_dir.join("cycle-count")) {
                cycles = sc.to_string();
            }
        }
        if !cycles.is_empty() {
            out.push_str(&format!("cycles\t{cycles}\n"));
        }

        if let Some(end) = threshold_end {
            let end_str = end.to_string();
            if let Some(ref start) = threshold_start {
                if start != &end_str {
                    out.push_str(&format!("threshold\t{start}-{end}%\n"));
                } else {
                    out.push_str(&format!("threshold\t{end}%\n"));
                }
            } else {
                out.push_str(&format!("threshold\t{end}%\n"));
            }
        }

        let end_threshold_file = battery_path.join("charge_control_end_threshold");
        let end_threshold_readable = is_readable(&end_threshold_file);
        let limit_supported =
            info.threshold_supported == "yes" || end_threshold_readable;
        out.push_str(&format!(
            "limit_supported\t{}\n",
            if limit_supported { 1 } else { 0 }
        ));

        if limit_supported {
            let limit_mode = if info.threshold_supported == "yes"
                && !end_threshold_readable
                && info.threshold_end.is_none()
            {
                "firmware"
            } else {
                "threshold"
            };

            let top_up_once = cfg.battery_state_dir.join("top-up-once").is_file();
            let limit_state = if (sysfs_threshold_end.is_none() && info.threshold_enabled == "yes")
                || threshold_end.is_some_and(|e| e < 100)
            {
                "on"
            } else if limit_mode == "firmware" {
                if busctl_check(battery_obj_path) {
                    "on"
                } else if top_up_once {
                    "once"
                } else {
                    "off"
                }
            } else if top_up_once {
                "once"
            } else {
                "off"
            };

            let limit_end = info
                .threshold_end
                .or(threshold_end)
                .or_else(|| if limit_mode == "threshold" { Some(80) } else { None });

            out.push_str(&format!("limit_state\t{limit_state}\n"));
            out.push_str(&format!("limit_mode\t{limit_mode}\n"));
            if let Some(le) = limit_end {
                out.push_str(&format!("limit_end\t{le}\n"));
            }
            if let Some(ls) = info.threshold_start {
                out.push_str(&format!("limit_start\t{ls}\n"));
            }
        }

        let mut sf = SleepFields::default();
        sf.reset();
        let last_sleep_file = cfg.sleep_run_dir.join("last-sleep");
        if let Ok(content) = fs::read_to_string(&last_sleep_file) {
            sf = read_sleep_fields_from_kv(&content);
        }
        if !sf.is_qualifying() {
            let history_file = cfg.sleep_state_dir.join("sleep-history.tsv");
            if let Ok(content) = fs::read_to_string(&history_file) {
                sf = read_sleep_fields_from_history(&content, now_unix);
            }
        }

        if sf.is_qualifying() {
            let dur_s = sf.duration_s.parse::<i64>().unwrap_or(0);
            let s_minutes = (dur_s + 30) / 60;
            let s_formatted = format_duration(i18n, Some(s_minutes));
            if !s_formatted.is_empty() {
                out.push_str(&format!("sleep_duration\t{s_formatted}\n"));
                if !sf.delta_pct.is_empty() {
                    out.push_str(&format!("sleep_drain_pct\t{}%\n", sf.delta_pct));
                }
                if !sf.drain_pct_hr.is_empty() {
                    out.push_str(&format!("sleep_drain_pct_hr\t{}%/h\n", sf.drain_pct_hr));
                }
                if !sf.drain_w.is_empty() {
                    out.push_str(&format!("sleep_drain_w\t{}W\n", sf.drain_w));
                }
                if !sf.s0ix_pct.is_empty() {
                    out.push_str(&format!("sleep_s0ix\t{}%\n", sf.s0ix_pct));
                }
                if !sf.mode.is_empty() {
                    out.push_str(&format!("sleep_mode\t{}\n", sf.mode));
                }
                let (uwh, count, present) = sum_sysfs_battery_energy_uwh(&cfg.power_supply_path);
                if let Some(standby_h) = compute_standby_hours(
                    uwh,
                    count,
                    present,
                    info.energy,
                    info.energy_full,
                    info.percentage,
                    &sf.drain_w,
                    &sf.drain_pct_hr,
                ) {
                    out.push_str(&format!("sleep_standby_hours\t{standby_h}\n"));
                }
            }
        }

        return out;
    }

    let battery_full = if info.state == "fully-charged" {
        true
    } else if ac_online && pct_num >= 100 {
        info.state != "discharging" || charge_idle
    } else {
        false
    };

    let mut parts: Vec<String> = Vec::with_capacity(4);
    parts.push(i18n.get("battery.statusLabel", &[&pct_str]));

    if charge_holding {
        let end = threshold_end.unwrap();
        let end_str = end.to_string();
        let threshold_label = match threshold_start {
            Some(ref start) if start != &end_str => {
                format!("{}-{}%", i18n.number(start), i18n.number(&end_str))
            }
            _ => format!("{}%", i18n.number(&end_str)),
        };
        parts.push(i18n.get("battery.holdingAt", &[&threshold_label]));
    } else if battery_full {
        parts.push(i18n.get("battery.fullyCharged", &[]));
    } else if !time_remaining.is_empty() && info.state == "charging" {
        parts.push(i18n.get("battery.toFull", &[&time_remaining]));
    } else if !time_remaining.is_empty() {
        parts.push(i18n.get("battery.timeLeft", &[&time_remaining]));
    }

    let capacity_reading = if info.capacity.unwrap_or(0) > 0 {
        format!("{}Wh", i18n.number(&cap_str))
    } else {
        String::new()
    };

    if !charge_holding && !battery_full && !charge_idle {
        let arrow = if info.state == "charging" {
            ARROW_UP
        } else {
            ARROW_DOWN
        };
        let draw = format!("{arrow}{}W", i18n.number(&power_rate));
        if !capacity_reading.is_empty() {
            parts.push(format!("{draw}{NBSP_SLASH}{capacity_reading}"));
        } else {
            parts.push(draw);
        }
    } else if !capacity_reading.is_empty() {
        parts.push(capacity_reading);
    }

    let mut line = parts.join(DOT_SEP);
    line.push('\n');
    line
}

fn main() {
    let cfg = match parse_config() {
        Ok(c) => c,
        Err(code) => std::process::exit(code),
    };

    let Some((battery_obj_path, info)) = find_battery_upower() else {
        return;
    };

    let i18n = I18n::load();
    let now_unix = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map(|d| d.as_secs())
        .unwrap_or(0);

    let output = render_status(
        &cfg,
        &i18n,
        &battery_obj_path,
        &info,
        now_unix,
        &check_busctl_charge_threshold_enabled,
    );
    let _ = io::stdout().write_all(output.as_bytes());
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::sync::atomic::{AtomicU64, Ordering};

    static TEST_COUNTER: AtomicU64 = AtomicU64::new(0);

    fn temp_dir(label: &str) -> PathBuf {
        let id = TEST_COUNTER.fetch_add(1, Ordering::Relaxed);
        let dir = env::temp_dir().join(format!(
            "omarchy-battery-status-test-{}-{}-{id}",
            std::process::id(),
            label
        ));
        let _ = fs::remove_dir_all(&dir);
        fs::create_dir_all(&dir).unwrap();
        dir
    }

    fn write_file(path: &Path, content: &str) {
        if let Some(p) = path.parent() {
            fs::create_dir_all(p).unwrap();
        }
        fs::write(path, content).unwrap();
    }

    fn test_i18n_en(root: &Path) -> I18n {
        write_file(
            &root.join("default/i18n/locales.json"),
            r#"{"en":{"decimal":".","zeroDigit":"0"},"da":{"decimal":",","zeroDigit":"0"},"bn":{"decimal":".","zeroDigit":"০"}}"#,
        );
        write_file(
            &root.join("default/i18n/en/cli.json"),
            r#"{
              "battery.durationHours": "%1h",
              "battery.durationHoursMinutes": "%1h %2m",
              "battery.durationMinutes": "%1m",
              "battery.fullyCharged": "Fully charged",
              "battery.holdingAt": "Holding at %1",
              "battery.statusLabel": "Battery %1%",
              "battery.timeLeft": "%1 left",
              "battery.toFull": "%1 to full"
            }"#,
        );
        write_file(
            &root.join("default/i18n/da/cli.json"),
            r#"{
              "battery.durationHours": "%1 t",
              "battery.durationHoursMinutes": "%1 t %2 min",
              "battery.durationMinutes": "%1 min",
              "battery.fullyCharged": "Fuldt opladet",
              "battery.holdingAt": "Holder ved %1",
              "battery.statusLabel": "Batteri %1%",
              "battery.timeLeft": "%1 tilbage",
              "battery.toFull": "%1 til fuld"
            }"#,
        );
        I18n::load_from(Some(root), &root.join("missing-language-file"))
    }

    #[test]
    fn accepts_only_a_complete_single_system_battery() {
        let path = "/org/freedesktop/UPower/devices/battery_BAT0";
        let dump = format!(
            "Device: {path}\n  native-path: BAT0\n  power supply: yes\n  state: discharging\n  percentage: 60%\n"
        );
        let (object, info) = single_battery(&dump).unwrap();
        assert_eq!(object, path);
        assert_eq!(info.percentage, Some(60));
        assert!(single_battery(&dump.replace("supply: yes", "supply: no")).is_none());
        assert!(single_battery(&dump.replace("percentage:", "other:")).is_none());
        assert!(single_battery(&format!("{dump}\n{dump}")).is_none());
        assert!(single_battery(&dump.replace("battery_BAT0", "DisplayDevice")).is_none());
        assert!(single_battery("").is_none());
    }

    #[test]
    fn parses_multibyte_utf8_catalog_with_escapes() {
        let root = temp_dir("utf8-i18n");
        write_file(
            &root.join("default/i18n/locales.json"),
            r#"{"en":{"decimal":".","zeroDigit":"0"},"ja":{"decimal":".","zeroDigit":"0"}}"#,
        );
        write_file(
            &root.join("default/i18n/en/cli.json"),
            r#"{"battery.statusLabel":"Battery %1%"}"#,
        );
        write_file(
            &root.join("default/i18n/ja/cli.json"),
            r#"{"battery.statusLabel":"バッテリー \"%1%\" \u26a1","battery.fullyCharged":"フル充電済み"}"#,
        );
        write_file(&root.join("lang"), "ja\n");
        let i18n = I18n::load_from(Some(&root), &root.join("lang"));
        assert_eq!(
            i18n.get("battery.statusLabel", &["80"]),
            "バッテリー \"80%\" ⚡"
        );
        assert_eq!(i18n.get("battery.fullyCharged", &[]), "フル充電済み");
        let _ = fs::remove_dir_all(&root);
    }

    #[test]
    fn parses_upower_info_apple_silicon() {
        let raw = "\
  native-path:          macsmc-battery
  power supply:         yes
  state:                discharging
  energy:               28.3 Wh
  energy-full:          56.7 Wh
  energy-rate:          7.3 W
  time to empty:        2.5 hours
  percentage:           51%
";
        assert!(has_power_supply_yes(raw));
        let info = parse_upower_info(raw);
        assert_eq!(info.native_path, "macsmc-battery");
        assert_eq!(info.state, "discharging");
        assert_eq!(info.percentage, Some(51));
        assert_eq!(info.capacity, Some(56));
        assert_eq!(info.energy, Some(28.3));
        assert_eq!(info.energy_full, Some(56.7));
        assert_eq!(info.power_rate_raw, Some(7.3));
        assert_eq!(info.upower_hours, Some(2.5));
    }

    #[test]
    fn parses_time_in_minutes_and_rejects_mouse() {
        let mouse = "\
  native-path:          hidpp_battery_0
  power supply:         no
  percentage:           5%
";
        assert!(!has_power_supply_yes(mouse));

        let mins = "\
  native-path:          BAT0
  power supply:         yes
  state:                charging
  time to full:         45 minutes
  percentage:           79.5%
  capacity:             88.4%
";
        let info = parse_upower_info(mins);
        assert_eq!(info.percentage, Some(79));
        assert_eq!(info.upower_hours, Some(0.75));
        assert_eq!(info.upower_capacity, Some(88.4));
    }

    #[test]
    fn formats_rate_and_health_matching_awk() {
        assert_eq!(format_rate(-10.8), "10.8");
        assert_eq!(format_rate(10.0), "10");
        assert_eq!(format_rate(0.0), "0");
        assert_eq!(format_rate(-0.0), "0");
        assert_eq!(compute_health(Some(63.5), Some(72.6), None), Some(87));
        assert_eq!(compute_health(Some(80.0), Some(70.0), None), Some(100));
        assert_eq!(compute_health(None, None, Some(91.6)), Some(92));
        assert_eq!(compute_health(None, None, None), None);
    }

    #[test]
    fn i18n_localization_and_sentinel_substitution() {
        let dir = temp_dir("i18n");
        let en = test_i18n_en(&dir);
        assert_eq!(en.get("battery.statusLabel", &["51"]), "Battery 51%");
        assert_eq!(en.get("battery.durationHoursMinutes", &["2", "37"]), "2h 37m");
        assert_eq!(i18n::localize_number("13.1", ",", '0'), "13,1");
        assert_eq!(i18n::localize_number("56", ".", '০'), "৫৬");

        // Argument containing %2 must not be replaced by arg 2.
        assert_eq!(
            en.get("battery.durationHoursMinutes", &["%2", "30"]),
            "%2h 30m"
        );

        write_file(&dir.join("lang"), "da\n");
        let da = I18n::load_from(Some(&dir), &dir.join("lang"));
        assert_eq!(da.get("battery.statusLabel", &["40"]), "Batteri 40%");
        assert_eq!(da.number("10.8"), "10,8");
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn renders_apple_silicon_shell_and_line_outputs() {
        let dir = temp_dir("apple");
        let i18n = test_i18n_en(&dir);
        write_file(&dir.join("power/macsmc-battery/power_now"), "-10800000\n");
        write_file(
            &dir.join("power/macsmc-battery/charge_control_start_threshold"),
            "75\n",
        );
        write_file(
            &dir.join("power/macsmc-battery/charge_control_end_threshold"),
            "80\n",
        );
        write_file(&dir.join("power/macsmc-battery/cycle_count"), "212\n");

        let info = parse_upower_info(
            "\
  native-path:          macsmc-battery
  power supply:         yes
  state:                discharging
  energy:               28.3 Wh
  energy-full:          56.7 Wh
  energy-rate:          7.3 W
  time to empty:        2.5 hours
  percentage:           51%
",
        );
        let mut cfg = Config {
            shell_output: true,
            power_supply_path: dir.join("power"),
            sleep_run_dir: dir.join("sleep-run"),
            sleep_state_dir: dir.join("sleep-state"),
            battery_state_dir: dir.join("bat-state"),
            surface_battery_dir: dir.join("surface"),
        };

        let shell_out = render_status(&cfg, &i18n, "/bat", &info, 1_800_000_000, &|_| false);
        assert!(shell_out.contains("percentage\t51%\n"));
        assert!(shell_out.contains("state\tdischarging\n"));
        assert!(shell_out.contains("rate\t10.8W\n"));
        assert!(shell_out.contains("size\t56Wh\n"));
        assert!(shell_out.contains("time\t2h 37m\n"));
        assert!(shell_out.contains("cycles\t212\n"));
        assert!(shell_out.contains("threshold\t75-80%\n"));

        cfg.shell_output = false;
        let line_out = render_status(&cfg, &i18n, "/bat", &info, 1_800_000_000, &|_| false);
        assert_eq!(
            line_out,
            format!("Battery 51%{DOT_SEP}2h 37m left{DOT_SEP}{ARROW_DOWN}10.8W{NBSP_SLASH}56Wh\n")
        );
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn dual_battery_standby_and_sleep_history_cutoff() {
        let dir = temp_dir("sleep");
        let i18n = test_i18n_en(&dir);
        write_file(&dir.join("power/BAT0/type"), "Battery\n");
        write_file(&dir.join("power/BAT0/present"), "1\n");
        write_file(&dir.join("power/BAT0/energy_now"), "20000000\n");
        write_file(&dir.join("power/BAT1/type"), "Battery\n");
        write_file(&dir.join("power/BAT1/present"), "1\n");
        write_file(&dir.join("power/BAT1/energy_now"), "20000000\n");
        write_file(
            &dir.join("sleep-state/sleep-history.tsv"),
            "1000000\ts2idle\t7200\t0\t2.0\t1.40\t1.0\t0.7\t95\n1799990000\ts2idle\t3600\t0\t2.0\t1.00\t2.0\t1.0\t92\n1799995000\ts2idle\t120\t0\t0.1\t0.05\t0.5\t0.2\t90\n",
        );

        let info = parse_upower_info(
            "\
  native-path:          BAT0
  power supply:         yes
  state:                discharging
  energy:               20.0 Wh
  energy-full:          50.0 Wh
  energy-rate:          5.0 W
  percentage:           40%
",
        );
        let cfg = Config {
            shell_output: true,
            power_supply_path: dir.join("power"),
            sleep_run_dir: dir.join("sleep-run"),
            sleep_state_dir: dir.join("sleep-state"),
            battery_state_dir: dir.join("bat-state"),
            surface_battery_dir: dir.join("surface"),
        };

        let out = render_status(&cfg, &i18n, "/bat", &info, 1_800_000_000, &|_| false);
        assert!(out.contains("sleep_duration\t1h\n"), "{out}");
        assert!(out.contains("sleep_drain_w\t1.0W\n"), "{out}");
        assert!(out.contains("sleep_s0ix\t92%\n"), "{out}");
        assert!(out.contains("sleep_standby_hours\t40.0\n"), "{out}");
        let _ = fs::remove_dir_all(&dir);
    }
}
