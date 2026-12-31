#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export OMARCHY_PATH="$ROOT"

python3 - "$ROOT" "$test_tmp" <<'PY'
import json, os, pathlib, subprocess, sys, time
root, scratch = map(pathlib.Path, sys.argv[1:])
home = scratch / 'home'; home.mkdir()
bin_dir = scratch / 'bin'; bin_dir.mkdir()
control = bin_dir / 'control'
control.write_text('#!' + sys.executable + '\n' + r'''
import json, os, pathlib, sys, time
home = pathlib.Path(os.environ['HOME'])
name, args = pathlib.Path(sys.argv[0]).name, sys.argv[1:]
def enabled(key): return (home/key).exists()
def change(key, value):
  path = home/key
  if value: path.touch()
  else: path.unlink(missing_ok=True)
def log():
  with (home/'calls').open('a') as f: f.write(json.dumps([name, *args])+'\n')
if name == 'omarchy-notification-send': sys.exit(0)
if name == 'omarchy-toggle-idle':
  if args == ['status']: print(json.dumps({'enabled':enabled('idle')}))
  else:
    log()
    if enabled('fail-idle'): sys.exit(1)
    change('idle', args[0] == 'stay-awake')
elif name == 'omarchy-shell':
  if args[:2] == ['notifications','isDnd']:
    if enabled('fail-read-dnd'): sys.exit(1)
    print('on' if enabled('dnd') else 'off')
  elif args[:2] == ['notifications','setDnd']:
    log()
    if enabled('fail-write-dnd'): sys.exit(1)
    if enabled('hold-dnd'):
      (home/'entered').touch()
      while enabled('hold-dnd'): time.sleep(.01)
    change('dnd', args[2] == 'on')
elif name == 'pw-dump':
  print(json.dumps([{'id':n,'type':'PipeWire:Interface:Node','info':{'props':{'node.name':'mic-'+label,'media.class':'Audio/Source'}}} for n,label in ([] if os.environ.get('GONE') else [(100,'A'),(200,'B')])]))
elif name == 'wpctl':
  if args[0] == 'inspect':
    node = (home/'default').read_text().strip()
    print('id '+node+', type PipeWire:Interface:Node\n  node.name = "mic-'+('A' if node == '100' else 'B')+'"')
  elif args[0] == 'get-volume':
    print('Volume: 1.00'+(' [MUTED]' if enabled('mic-'+args[1]) else ''))
  elif args[0] == 'set-mute':
    log()
    if enabled('fail-mic'): sys.exit(1)
    change('mic-'+args[1], args[2] == '1')
''')
control.chmod(0o755)
for name in ['omarchy-toggle-idle','omarchy-shell','wpctl','pw-dump','omarchy-notification-send']:
  (bin_dir/name).symlink_to('control')
env = dict(os.environ, HOME=str(home), XDG_STATE_HOME=str(home/'state'), PATH=str(bin_dir)+':'+os.environ['PATH'])
command = str(root/'bin/omarchy-toggle-meeting')
state = home/'state/omarchy/meeting'
def run(verb, ok=True):
  result = subprocess.run([command,verb],env=env,capture_output=True,text=True)
  assert (result.returncode == 0) == ok, (verb,result.stdout,result.stderr)
  return result.stdout.strip()
def setflag(name,value):
  path=home/name
  if value: path.touch()
  else: path.unlink(missing_ok=True)
def reset(idle=False,dnd=False,mic=False):
  for p in home.iterdir():
    if p.is_file(): p.unlink()
  (home/'default').write_text('100')
  for name,value in [('idle',idle),('dnd',dnd),('mic-100',mic)]: setflag(name,value)
for bits in range(8):
  initial = [bool(bits & 1),bool(bits & 2),bool(bits & 4)]
  reset(*initial)
  assert run('on') == 'on'
  saved, calls = state.read_text(), (home/'calls').read_text()
  assert run('on') == 'on'
  assert state.read_text() == saved and (home/'calls').read_text() == calls, 'second on changed restore state or controls'
  assert run('off') == 'off'
  assert [(home/n).exists() for n in ['idle','dnd','mic-100']] == initial
  assert not state.exists()
print('ok - meeting mode preserves mixed initial states and repeated on')
reset(); run('on'); setflag('mic-200',True); (home/'default').write_text('200'); run('off')
assert not (home/'mic-100').exists() and (home/'mic-200').exists(), 'off restored the new default instead of the saved source'
print('ok - meeting mode restores the saved microphone after default changes')
reset(); setflag('fail-read-dnd',True); run('on',False)
assert not state.exists() and not (home/'calls').exists(), 'unknown reads must not save defaults or change controls'
reset(); setflag('fail-write-dnd',True); run('on',False)
assert state.exists() and run('status') == 'partial'
setflag('fail-write-dnd',False); run('on'); run('off')
assert not any((home/n).exists() for n in ['idle','dnd','mic-100'])
reset(); run('on'); setflag('fail-mic',True); run('off',False)
assert state.exists() and run('status') == 'partial'
setflag('fail-mic',False); run('off'); assert not state.exists() and not (home/'mic-100').exists()
print('ok - failed reads and partial controls remain retryable')
reset(dnd=True); run('on'); setflag('dnd',False); run('off')
assert not (home/'dnd').exists(), 'off silenced notifications the user had turned back on'
print('ok - meeting mode leaves controls it did not change alone')
reset(); run('on'); env['GONE']='1'; assert run('off') == 'off' and not state.exists(), 'a missing mic left meeting mode stuck'; del env['GONE']
print('ok - meeting mode turns off after the saved microphone is unplugged')
reset(); setflag('hold-dnd',True)
on = subprocess.Popen([command,'on'],env=env,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)
off = None
try:
  for _ in range(300):
    if (home/'entered').exists(): break
    time.sleep(.01)
  assert (home/'entered').exists(), 'on did not reach the held control'
  off = subprocess.Popen([command,'off'],env=env,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)
  time.sleep(.1)
  assert off.poll() is None and state.exists(), 'off bypassed the transaction lock'
  setflag('hold-dnd',False)
  assert on.wait(timeout=10) == 0 and off.wait(timeout=10) == 0
  assert not state.exists() and not any((home/n).exists() for n in ['idle','dnd','mic-100'])
finally:
  for proc in [on,off]:
    if proc is not None and proc.poll() is None: proc.kill(); proc.wait()
print('ok - overlapping meeting commands preserve the restore transaction')
PY
