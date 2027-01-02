#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

mkdir -p "$TMPDIR/bin" "$TMPDIR/pylib" "$TMPDIR/home"
BACKEND_LOG="$TMPDIR/backends.log"
ARGS_LOG="$TMPDIR/args.log"
GLX_TRACE_LOG="$TMPDIR/glx-trace.log"

cat >"$TMPDIR/bin/magick" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$TMPDIR/bin/fake-app" <<'SH'
#!/bin/bash
printf '%s\n' "${QT_QUICK_BACKEND:-}" >>"$BACKEND_LOG"
printf '%s\n' "$*" >"$ARGS_LOG"
if [[ ${FAIL_RHI:-0} == "1" && ${QT_QUICK_BACKEND:-} == "rhi" ]]; then
  exit 1
fi
printf 'png\n' >"$OMARCHY_LOOK_SCREENSHOT"
SH

cat >"$TMPDIR/pylib/sitecustomize.py" <<'PY'
import ctypes
import os

_MODE = os.environ.get("FAKE_GLX_MODE", "")
_TRACE_LOG = os.environ.get("GLX_TRACE_LOG", "")

if _MODE:
  _UNSET = object()
  _ORIG_CDLL = ctypes.CDLL
  _ALLOCATIONS = []

  def _trace(event):
    if _TRACE_LOG:
      with open(_TRACE_LOG, "a", encoding="utf-8") as fh:
        fh.write(f"{event}\n")

  def _attr_pairs(arr):
    pairs = {}
    i = 0
    while i < len(arr):
      key = arr[i]
      if key == 0:
        break
      pairs[key] = arr[i + 1]
      i += 2
    return pairs

  class _MockFunc:
    def __init__(self, name, impl, expected_argc):
      self._name = name
      self._impl = impl
      self._expected_argc = expected_argc
      self.argtypes = None
      self.restype = _UNSET

    def __call__(self, *args):
      if self.argtypes is None or len(self.argtypes) != self._expected_argc:
        raise AssertionError(f"{self._name}: argtypes not configured")
      if self.restype is _UNSET:
        raise AssertionError(f"{self._name}: restype not configured")
      if len(args) != self._expected_argc:
        raise TypeError(f"{self._name}: expected {self._expected_argc} args, got {len(args)}")
      return self._impl(*args)

  class _MockLib:
    def __init__(self, funcs):
      for name, func in funcs.items():
        setattr(self, name, func)

  _DPY = 0x1001
  _FB_CONFIG = 0x2002
  _CTX = 0x3003
  _PBUF = 0x4004

  def _x_open_display(name):
    assert name is None, f"unexpected display name: {name!r}"
    _trace("XOpenDisplay")
    return _DPY

  def _x_default_screen(dpy):
    assert dpy == _DPY
    _trace("XDefaultScreen")
    return 0

  def _x_free(ptr):
    addr = ptr.value if isinstance(ptr, ctypes.c_void_p) else ptr
    assert addr, "XFree called with null pointer"
    _trace("XFree")
    return 1

  def _x_close_display(dpy):
    assert dpy == _DPY
    _trace("XCloseDisplay")
    return 0

  def _glx_query_extension(dpy, err_ptr, evt_ptr):
    assert dpy == _DPY
    assert err_ptr is not None and evt_ptr is not None
    _trace("glXQueryExtension")
    return 1

  def _glx_choose_fb_config(dpy, screen, fb_attrs, nitems_ptr):
    assert dpy == _DPY and screen == 0
    attrs = _attr_pairs(fb_attrs)
    assert attrs.get(0x8010) == 0x00000004, f"missing GLX_PBUFFER_BIT: {attrs!r}"
    assert attrs.get(0x8011) == 0x00000001, f"missing GLX_RGBA_BIT: {attrs!r}"
    target = getattr(nitems_ptr, "_obj", None)
    if target is not None:
      target.value = 1
    elif hasattr(nitems_ptr, "contents"):
      nitems_ptr.contents.value = 1
    else:
      raise TypeError("nitems must be a ctypes pointer or byref")
    _trace("glXChooseFBConfig")
    arr = (ctypes.c_void_p * 1)(_FB_CONFIG)
    _ALLOCATIONS.append(arr)
    return ctypes.cast(arr, ctypes.POINTER(ctypes.c_void_p))

  def _glx_create_new_context(dpy, fb_config, render_type, share_list, direct):
    assert dpy == _DPY and fb_config == _FB_CONFIG
    assert render_type == 0x8014 and share_list is None and direct == 1
    _trace("glXCreateNewContext")
    if _MODE == "fail_context":
      return None
    return _CTX

  def _glx_create_pbuffer(dpy, fb_config, pb_attrs):
    assert dpy == _DPY and fb_config == _FB_CONFIG
    attrs = _attr_pairs(pb_attrs)
    assert attrs.get(0x8041) == 1 and attrs.get(0x8040) == 1, f"unexpected pbuffer attrs: {attrs!r}"
    _trace("glXCreatePbuffer")
    return _PBUF

  def _glx_make_context_current(dpy, draw, read, ctx):
    assert dpy == _DPY
    if draw == 0 and read == 0 and ctx is None:
      _trace("glXMakeContextCurrent:unbind")
      return 1
    assert draw == _PBUF and read == _PBUF and ctx == _CTX
    _trace("glXMakeContextCurrent:bind")
    if _MODE == "fail_make_current":
      return 0
    return 1

  def _glx_destroy_pbuffer(dpy, pbuf):
    assert dpy == _DPY and pbuf == _PBUF
    _trace("glXDestroyPbuffer")

  def _glx_destroy_context(dpy, ctx):
    assert dpy == _DPY and ctx == _CTX
    _trace("glXDestroyContext")

  _MOCK_X11 = _MockLib({
    "XOpenDisplay": _MockFunc("XOpenDisplay", _x_open_display, 1),
    "XDefaultScreen": _MockFunc("XDefaultScreen", _x_default_screen, 1),
    "XFree": _MockFunc("XFree", _x_free, 1),
    "XCloseDisplay": _MockFunc("XCloseDisplay", _x_close_display, 1),
  })

  _MOCK_GLX = _MockLib({
    "glXQueryExtension": _MockFunc("glXQueryExtension", _glx_query_extension, 3),
    "glXChooseFBConfig": _MockFunc("glXChooseFBConfig", _glx_choose_fb_config, 4),
    "glXCreateNewContext": _MockFunc("glXCreateNewContext", _glx_create_new_context, 5),
    "glXCreatePbuffer": _MockFunc("glXCreatePbuffer", _glx_create_pbuffer, 3),
    "glXMakeContextCurrent": _MockFunc("glXMakeContextCurrent", _glx_make_context_current, 4),
    "glXDestroyPbuffer": _MockFunc("glXDestroyPbuffer", _glx_destroy_pbuffer, 2),
    "glXDestroyContext": _MockFunc("glXDestroyContext", _glx_destroy_context, 2),
  })

  def _intercept_cdll(name, *args, **kwargs):
    if name == "libX11.so.6":
      return _MOCK_X11
    if name == "libGLX.so.0":
      return _MOCK_GLX
    return _ORIG_CDLL(name, *args, **kwargs)

  ctypes.CDLL = _intercept_cdll
PY

chmod +x "$TMPDIR/bin/magick" "$TMPDIR/bin/fake-app"

run_look() {
  local glx_mode="$1" display_val="$2" no_glx="$3" qt_backend="$4" fail_rhi="$5"
  shift 5
  local out="$TMPDIR/shot.png"
  local pythonpath=""
  [[ -n $glx_mode ]] && pythonpath="$TMPDIR/pylib"

  rm -f "$out" "$BACKEND_LOG" "$ARGS_LOG" "$GLX_TRACE_LOG"
  PYTHONPATH="$pythonpath" \
  FAKE_GLX_MODE="$glx_mode" \
  GLX_TRACE_LOG="$GLX_TRACE_LOG" \
  DISPLAY="$display_val" \
  QT_QPA_OFFSCREEN_NO_GLX="$no_glx" \
  QT_QUICK_BACKEND="$qt_backend" \
  FAIL_RHI="$fail_rhi" \
  BACKEND_LOG="$BACKEND_LOG" \
  ARGS_LOG="$ARGS_LOG" \
  HOME="$TMPDIR/home" \
  PATH="$TMPDIR/bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-agent-look-app" --after 0 --out "$out" "$@" >/dev/null
}

assert_trace() {
  local expected="$1" description="$2"
  local actual=""
  [[ -f $GLX_TRACE_LOG ]] && actual=$(cat "$GLX_TRACE_LOG")
  [[ $actual == "$expected" ]] ||
    fail "$description" "$(printf 'expected trace:\n%s\nactual trace:\n%s' "$expected" "$actual")"
}

# Guards skip the probe altogether before launching Python.
run_look "ok" "" "" "" 0 -- "$TMPDIR/bin/fake-app"
[[ $(cat "$BACKEND_LOG") == "software" ]] ||
  fail "empty DISPLAY skips rhi and runs software once" "backends: $(cat "$BACKEND_LOG")"
[[ ! -s $GLX_TRACE_LOG ]] ||
  fail "empty DISPLAY does not launch the GLX probe" "trace: $(cat "$GLX_TRACE_LOG")"
pass "empty DISPLAY skips rhi and does not launch the GLX probe"

run_look "ok" ":0" "1" "" 0 -- "$TMPDIR/bin/fake-app"
[[ $(cat "$BACKEND_LOG") == "software" ]] ||
  fail "QT_QPA_OFFSCREEN_NO_GLX=1 skips rhi and runs software once" "backends: $(cat "$BACKEND_LOG")"
[[ ! -s $GLX_TRACE_LOG ]] ||
  fail "QT_QPA_OFFSCREEN_NO_GLX=1 does not launch the GLX probe" "trace: $(cat "$GLX_TRACE_LOG")"
pass "QT_QPA_OFFSCREEN_NO_GLX=1 skips rhi and does not launch the GLX probe"

run_look "ok" ":0" "" "" 0 --software -- "$TMPDIR/bin/fake-app" --flag value
[[ $(cat "$BACKEND_LOG") == "software" ]] ||
  fail "--software skips rhi and runs software once" "backends: $(cat "$BACKEND_LOG")"
[[ $(cat "$ARGS_LOG") == "--flag value" ]] ||
  fail "--software preserves program arguments after --" "args: $(cat "$ARGS_LOG")"
[[ ! -s $GLX_TRACE_LOG ]] ||
  fail "--software does not launch the GLX probe" "trace: $(cat "$GLX_TRACE_LOG")"
pass "--software skips rhi, passes arguments after --, and does not launch the GLX probe"

run_look "ok" ":0" "" "software" 0 -- "$TMPDIR/bin/fake-app"
[[ $(cat "$BACKEND_LOG") == "software" ]] ||
  fail "QT_QUICK_BACKEND=software skips rhi and runs software once" "backends: $(cat "$BACKEND_LOG")"
[[ ! -s $GLX_TRACE_LOG ]] ||
  fail "QT_QUICK_BACKEND=software does not launch the GLX probe" "trace: $(cat "$GLX_TRACE_LOG")"
pass "QT_QUICK_BACKEND=software skips rhi and does not launch the GLX probe"

# Real embedded Python probe succeeds against mocked libX11/libGLX: exercises every
# ctypes symbol and cleanup call, then chooses rhi (with software fallback on failure).
expected_ok_trace=$'XOpenDisplay\nglXQueryExtension\nXDefaultScreen\nglXChooseFBConfig\nglXCreateNewContext\nglXCreatePbuffer\nglXMakeContextCurrent:bind\nglXMakeContextCurrent:unbind\nglXDestroyPbuffer\nglXDestroyContext\nXFree\nXCloseDisplay'
run_look "ok" ":0" "" "" 0 -- "$TMPDIR/bin/fake-app"
[[ $(cat "$BACKEND_LOG") == "rhi" ]] ||
  fail "real GLX probe success uses rhi first" "backends: $(cat "$BACKEND_LOG")"
assert_trace "$expected_ok_trace" "real GLX probe executes full lifecycle and cleanup"

run_look "ok" ":0" "" "" 1 -- "$TMPDIR/bin/fake-app"
[[ $(cat "$BACKEND_LOG") == $'rhi\nsoftware' ]] ||
  fail "failed rhi falls back to software" "backends: $(cat "$BACKEND_LOG")"
assert_trace "$expected_ok_trace" "real GLX probe runs cleanly before rhi fallback"
pass "real GLX probe exercises full ctypes lifecycle, uses rhi first, and falls back to software"

# Real embedded Python probe handles GLX context creation failure cleanly.
expected_fail_ctx_trace=$'XOpenDisplay\nglXQueryExtension\nXDefaultScreen\nglXChooseFBConfig\nglXCreateNewContext\nXFree\nXCloseDisplay'
run_look "fail_context" ":0" "" "" 0 -- "$TMPDIR/bin/fake-app"
[[ $(cat "$BACKEND_LOG") == "software" ]] ||
  fail "GLX context failure skips rhi and runs software once" "backends: $(cat "$BACKEND_LOG")"
assert_trace "$expected_fail_ctx_trace" "GLX context failure frees FBConfigs and closes display"
pass "GLX context failure cleans up and falls back to software"

# Real embedded Python probe handles glXMakeContextCurrent failure cleanly and destroys pbuffer + context.
expected_fail_mc_trace=$'XOpenDisplay\nglXQueryExtension\nXDefaultScreen\nglXChooseFBConfig\nglXCreateNewContext\nglXCreatePbuffer\nglXMakeContextCurrent:bind\nglXDestroyPbuffer\nglXDestroyContext\nXFree\nXCloseDisplay'
run_look "fail_make_current" ":0" "" "" 0 -- "$TMPDIR/bin/fake-app"
[[ $(cat "$BACKEND_LOG") == "software" ]] ||
  fail "glXMakeContextCurrent failure skips rhi and runs software once" "backends: $(cat "$BACKEND_LOG")"
assert_trace "$expected_fail_mc_trace" "glXMakeContextCurrent failure destroys pbuffer, context, FBConfigs, and display"
pass "glXMakeContextCurrent failure cleans up pbuffer, context, and display before falling back to software"

# Unmocked real libraries against an unreachable display fail cleanly without crashing.
run_look "" ":99999" "" "" 0 -- "$TMPDIR/bin/fake-app"
[[ $(cat "$BACKEND_LOG") == "software" ]] ||
  fail "unreachable DISPLAY fails the real GLX probe cleanly and runs software once" "backends: $(cat "$BACKEND_LOG")"
pass "unreachable DISPLAY fails the real GLX probe cleanly and runs software once"

status=0
HOME="$TMPDIR/home" PATH="$TMPDIR/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-agent-look-app" --unknown-flag -- "$TMPDIR/bin/fake-app" >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "unknown option exits 2" "actual status: $status"
pass "unknown option exits 2"
