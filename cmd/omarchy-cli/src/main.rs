mod i18n;
mod json;
mod router;

use std::env;
use std::process;

fn main() {
    let mut args: Vec<String> = env::args().skip(1).collect();
    if args.is_empty() {
        eprintln!("Usage: omarchy-cli-core <router|i18n> [args...]");
        process::exit(2);
    }

    let mode = args.remove(0);
    let code = match mode.as_str() {
        "router" => router::run(&args),
        "i18n" => i18n::run(&args),
        _ => {
            eprintln!("Unknown omarchy-cli-core subcommand: {mode}");
            2
        }
    };

    process::exit(code);
}
