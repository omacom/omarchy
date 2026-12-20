"""Set a terminal app's theme without replacing dotfile links or unrelated settings."""
import datetime
import json
import math
from pathlib import Path
import sys
import tempfile
import tomllib


def statements(source):
    """Yield complete statements, including multiline values and quoted keys."""
    start = index = depth = 0
    quote = None
    comment = False
    while index < len(source):
        char = source[index]
        if comment:
            if char == "\n":
                comment = False
        elif quote:
            if quote[0] == '"' and char == "\\":
                index += 2
                continue
            if source.startswith(quote, index):
                index += len(quote)
                if len(quote) == 3:
                    # TOML permits one or two literal quotes before this delimiter.
                    while index < len(source) and source[index] == quote[0]:
                        index += 1
                quote = None
                continue
        elif char == "#":
            comment = True
        elif char in "\"'":
            quote = char * 3 if source.startswith(char * 3, index) else char
            index += len(quote)
            continue
        elif char in "[{":
            depth += 1
        elif char in "]}":
            depth -= 1
        if char == "\n" and not quote and depth == 0:
            yield start, index + 1, source[start:index + 1]
            start = index + 1
        index += 1
    if start < len(source):
        yield start, len(source), source[start:]


def key_path(document):
    result = []
    while isinstance(document, dict) and len(document) == 1:
        key, document = next(iter(document.items()))
        result.append(key)
    return tuple(result)


def assignment_path(statement):
    """Read just the key, so a dotted assignment cannot look like an inline table."""
    index = 0
    quote = None
    while index < len(statement):
        char = statement[index]
        if quote:
            if quote == '"' and char == "\\":
                index += 2
                continue
            if char == quote:
                quote = None
        elif char in "\"'":
            quote = char
        elif char == "=":
            return key_path(tomllib.loads(statement[:index] + "= 0"))
        index += 1
    raise ValueError("assignment has no value")


def header_path(document):
    result = []
    while document:
        if isinstance(document, list):
            document = document[-1]
        else:
            key, document = next(iter(document.items()))
            result.append(key)
    return tuple(result)


def inline(value):
    if isinstance(value, str):
        return json.dumps(value, ensure_ascii=False)
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, dict):
        return "{ " + ", ".join(f"{inline(key)} = {inline(item)}" for key, item in value.items()) + " }"
    if isinstance(value, list):
        return "[" + ", ".join(map(inline, value)) + "]"
    if isinstance(value, (datetime.date, datetime.time)):
        return value.isoformat()
    return str(value)


def equivalent(left, right):
    if isinstance(left, dict) and isinstance(right, dict):
        return left.keys() == right.keys() and all(equivalent(left[key], right[key]) for key in left)
    if isinstance(left, list) and isinstance(right, list):
        return len(left) == len(right) and all(equivalent(a, b) for a, b in zip(left, right))
    if isinstance(left, float) and isinstance(right, float) and math.isnan(left) and math.isnan(right):
        return True
    return left == right


def edit_toml(source, expected, table, setting_key):
    section = expected[table]
    theme = section[setting_key]
    context = ()
    insertion = 0
    replacement = None
    for start, end, statement in statements(source):
        stripped = statement.lstrip()
        parsed = tomllib.loads(statement)
        if stripped.startswith("["):
            context = header_path(parsed)
            if context == (table,):
                insertion = end
        elif parsed:
            keys = assignment_path(statement)
            if context + keys == (table, setting_key):
                prefix = setting_key if context else f"{table}.{setting_key}"
                replacement = (start, end, f"{prefix} = {inline(theme)}\n")
            elif not context and keys == (table,) and isinstance(parsed[table], dict):
                # An inline table cannot be extended by a dotted assignment.
                replacement = (start, end, f"{inline(table)} = {inline(section)}\n")
    if replacement:
        start, end, value = replacement
        candidate = source[:start] + value + source[end:]
    else:
        key = setting_key if insertion else f"{table}.{setting_key}"
        separator = "" if insertion == 0 or source[:insertion].endswith("\n") else "\n"
        candidate = source[:insertion] + separator + f"{key} = {inline(theme)}\n" + source[insertion:]
    if not equivalent(tomllib.loads(candidate), expected):
        raise ValueError("candidate would change unrelated TOML settings")
    return candidate


def unique_object(pairs):
    # JSON parsers normally discard earlier values for duplicate keys. Do not
    # normalize an ambiguous settings file just to add a theme.
    obj = dict(pairs)
    if len(obj) != len(pairs):
        raise ValueError("duplicate JSON key")
    return obj


def activate(mode, path, theme, table=None, key="theme"):
    if mode not in ("--default", "--activate"):
        raise ValueError("expected --default or --activate")
    if path.is_symlink():
        path = path.resolve(strict=True)
    if path.exists() and not path.is_file():
        raise ValueError("not a regular file")
    source = path.read_text(encoding="utf-8") if path.exists() else ""
    if table:
        document = tomllib.loads(source)
        section = document.setdefault(table, {})
    else:
        section = json.loads(source, object_pairs_hook=unique_object) if source.strip() else {}
    if not isinstance(section, dict):
        raise ValueError("expected a settings object")
    if key in section:
        if not isinstance(section[key], str):
            raise ValueError(f"expected a string for {key}")
        if mode == "--default" or section[key] == theme:
            return

    section[key] = theme
    if table:
        candidate = edit_toml(source, document, table, key)
    else:
        candidate = json.dumps(section, indent=2, ensure_ascii=False, allow_nan=False) + "\n"

    # Stage beside the resolved target: a failed write cannot truncate settings
    # and the final rename never detaches a symlink from its dotfiles repository.
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", dir=path.parent, delete=False)
    staged = Path(tmp.name)
    try:
        with tmp:
            tmp.write(candidate)
        if path.exists():
            staged.chmod(path.stat().st_mode)
        staged.replace(path)
    finally:
        staged.unlink(missing_ok=True)


if __name__ == "__main__":
    try:
        activate(sys.argv[1], Path(sys.argv[2]), *sys.argv[3:])
    except (OSError, ValueError) as error:
        sys.exit(f"Could not set theme in {sys.argv[2]}: {error}")
