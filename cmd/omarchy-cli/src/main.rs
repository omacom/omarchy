mod i18n;
mod json;
mod router;

use std::env;
use std::ffi::OsString;
use std::process;

fn main() {
    let mut args: Vec<OsString> = env::args_os().skip(1).collect();
    if args.is_empty() {
        eprintln!("Usage: omarchy-cli-core <router|i18n> [args...]");
        process::exit(2);
    }

    let mode = args.remove(0);
    let code = match mode.to_str() {
        Some("router") => router::run(&args),
        Some("i18n") => i18n::run(&args),
        _ => {
            eprintln!("Unknown omarchy-cli-core subcommand: {}", mode.to_string_lossy());
            2
        }
    };

    process::exit(code);
}
