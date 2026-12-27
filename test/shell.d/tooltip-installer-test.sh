#!/bin/bash
set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_command python3
python3 - "$ROOT" <<'PY'
import json, os, pathlib, subprocess, sys, tempfile
root = pathlib.Path(sys.argv[1])
with tempfile.TemporaryDirectory(prefix='tooltip-installer-test.') as temp:
  base = pathlib.Path(temp)
  def write(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text)
    path.chmod(0o755)
  source = base/'source'
  (source/'shell').mkdir(parents=True)
  (source/'default').mkdir()
  fake = base/'bin'
  def configured(path):
    return f'export OMARCHY_PATH="{path}"\n'
  write(fake/'omarchy-pkg-add' , '#!/bin/bash\nexit 0\n')
  # HOME/installed holds the installed release; an archive is the original one.
  write(fake/'pacman', '''#!/bin/bash
if [[ $1 == -Q ]]; then echo "quickshell $(cat "$HOME/installed" 2>/dev/null || echo 0.3.1-1)"; exit 0; fi
if [[ $1 == -Qp ]]; then echo 'quickshell 0.3.1-1'; exit 0; fi
if [[ $1 == -Qi ]]; then printf 'Name            : quickshell\\nArchitecture    : any\\n'; exit 0; fi
exit 99
''')
  write(fake/'sudo', '''#!/bin/bash
printf '%s\\n' "$*" >> "$TEST_LOG"
# The repository now publishes a newer release than the one installed.
if [[ $1 == pacman && $2 == -Sw ]]; then touch "$5/quickshell-0.3.1-3-any.pkg.tar.xz"; exit 0; fi
[[ $1 == pacman && $2 == -U ]] || exit 99
if [[ $* == *new.pkg.tar* && $FAULT == package* ]]; then exit 42; fi
if [[ $* == *previous.pkg.tar* && $FAULT == package-rollback ]]; then exit 43; fi
if [[ $* == *new.pkg.tar* ]]; then echo 0.3.1.tooltip2-1 > "$HOME/installed"; else echo 0.3.1-1 > "$HOME/installed"; fi
''')
  write(fake/'makepkg', '''#!/bin/bash
if [[ ${1:-} == --packagelist ]]; then printf '%s/new.pkg.tar\\n' "$PWD"; else touch new.pkg.tar; fi
''')
  write(source/'bin/omarchy-dev-link', '''#!/bin/bash
printf 'link %s\\n' "$1" >> "$TEST_LOG"
if [[ $1 == */trial/omarchy && $FAULT == link ]]; then exit 44; fi
printf 'export OMARCHY_PATH="%s"\\n' "$1" > "$TEST_SELECTION"
# Like omarchy-dev-link, the selection is written before a later step fails.
if [[ $1 != */trial/omarchy && $FAULT == restore-link ]]; then exit 45; fi
''')
  write(source/'bin/omarchy-dev-unlink', '''#!/bin/bash
printf 'unlink\\n' >> "$TEST_LOG"
printf 'export OMARCHY_PATH="/usr/share/omarchy"\\n' > "$TEST_SELECTION"
''')
  write(source/'default/tooltips/check-runtime', '#!/bin/bash\nexit 0\n')
  write(source/'default/tooltips/build-runtime', '#!/bin/bash\nmkdir -p "$TOOLTIP_BUILD_DIR/build/src"\ntouch "$TOOLTIP_BUILD_DIR/build/src/quickshell"\n')
  write(source/'default/tooltips/prepare-trial.py', '''import argparse, os
from pathlib import Path
p=argparse.ArgumentParser()
for name in ['source','installed','stock-package','output','runtime']: p.add_argument('--'+name)
a=p.parse_args(); t=Path(a.output)
open(os.environ['TEST_LOG'],'a').write('installed '+a.installed+'\\n')
for d in ['backup','package','omarchy/shell','omarchy/test/shell.d']: (t/d).mkdir(parents=True,exist_ok=True)
(t/'omarchy/test/shell.d/tooltips-test.sh').write_text('exit 0\\n')
''')
  for fault in ['none','package','link','package-rollback']:
    work=base/fault
    stock=work/'cache/omarchy/tooltips/stock/quickshell-0.3.1-1-any.pkg.tar.xz'
    stock.parent.mkdir(parents=True)
    stock.touch()
    selected=work/'selected'
    (selected/'shell').mkdir(parents=True)
    selection=work/'selection'
    selection.write_text(configured(selected))
    env={**os.environ, 'PATH':str(fake)+':'+os.environ['PATH'], 'HOME':str(work),
      'XDG_STATE_HOME':str(work/'state'), 'XDG_DATA_HOME':str(work/'data'),
      'XDG_CACHE_HOME':str(work/'cache'), 'XDG_CONFIG_HOME':str(work/'config'),
      'OMARCHY_PATH':str(source), 'TEST_SELECTION':str(selection), 'TOOLTIP_OMARCHY_CONF':str(selection), 'FAULT':fault, 'TEST_LOG':str(work/'log')}
    run=subprocess.run(['/bin/bash',str(root/'default/tooltips/install'),'--base',str(source)],env=env,capture_output=True,text=True)
    state=work/'state/omarchy/tooltip-trial.json'
    pending=state.with_name(state.name+'.pending')
    log=(work/'log').read_text()
    assert (run.returncode==0)==(fault=='none'), (fault,run.stdout,run.stderr)
    assert state.exists()==(fault=='none'), (fault,log)
    assert pending.exists()==(fault=='package-rollback'), (fault,log)
    if fault=='none':
      saved=json.loads(state.read_text())
      assert saved['previousOmarchy']==str(selected),saved
      assert pathlib.Path(saved['previousPackage']).exists()
      undone=subprocess.run(['/bin/bash',str(root/'default/tooltips/install'),'--uninstall'],env=env,capture_output=True,text=True)
      assert undone.returncode==0,(undone.stdout,undone.stderr)
      assert (work/'installed').read_text()=='0.3.1-1\n'
      assert selection.read_text()==configured(selected)
      assert not state.exists()
    else:
      assert 'previous.pkg.tar' in log, (fault,log)
      if fault=='link': assert f'link {selected}' in log, log
      if fault.startswith('package'): assert 'link ' not in log, log
    if fault=='package-rollback':
      # The unfinished record blocks a new installation, and uninstall
      # completes its recovery instead of reporting that nothing is installed.
      again=subprocess.run(['/bin/bash',str(root/'default/tooltips/install'),'--base',str(source)],env=env,capture_output=True,text=True)
      assert again.returncode!=0 and 'did not finish' in again.stderr,(again.stdout,again.stderr)
      assert pending.exists()
      recovered=subprocess.run(['/bin/bash',str(root/'default/tooltips/install'),'--uninstall'],env={**env,'FAULT':'none'},capture_output=True,text=True)
      assert recovered.returncode==0,(recovered.stdout,recovered.stderr)
      assert not pending.exists() and not state.exists()
      assert (work/'log').read_text().count('previous.pkg.tar')==2, (work/'log').read_text()
      assert selection.read_text()==configured(selected)
      print('ok - uninstall recovers an unfinished tooltip installation')
    print('ok - tooltip installer transaction: '+fault)

  # An uninstall that fails after restoring the selection can be run again.
  work=base/'interrupted-uninstall'
  stock=work/'cache/omarchy/tooltips/stock/quickshell-0.3.1-1-any.pkg.tar.xz'
  stock.parent.mkdir(parents=True)
  stock.touch()
  selected=work/'selected'
  (selected/'shell').mkdir(parents=True)
  selection=work/'selection'
  selection.write_text(configured(selected))
  env={**os.environ, 'PATH':str(fake)+':'+os.environ['PATH'], 'HOME':str(work),
    'XDG_STATE_HOME':str(work/'state'), 'XDG_DATA_HOME':str(work/'data'),
    'XDG_CACHE_HOME':str(work/'cache'), 'XDG_CONFIG_HOME':str(work/'config'),
    'OMARCHY_PATH':str(source), 'TEST_SELECTION':str(selection), 'TOOLTIP_OMARCHY_CONF':str(selection),
    'FAULT':'none', 'TEST_LOG':str(work/'log')}
  run=subprocess.run(['/bin/bash',str(root/'default/tooltips/install'),'--base',str(source)],env=env,capture_output=True,text=True)
  assert run.returncode==0,(run.stdout,run.stderr)
  state=work/'state/omarchy/tooltip-trial.json'
  pending=state.with_name(state.name+'.pending')
  failed=subprocess.run(['/bin/bash',str(root/'default/tooltips/install'),'--uninstall'],env={**env,'FAULT':'restore-link'},capture_output=True,text=True)
  assert failed.returncode!=0,(failed.stdout,failed.stderr)
  assert selection.read_text()==configured(selected) and pending.exists() and not state.exists()
  retried=subprocess.run(['/bin/bash',str(root/'default/tooltips/install'),'--uninstall'],env=env,capture_output=True,text=True)
  assert retried.returncode==0,(retried.stdout,retried.stderr)
  assert not pending.exists() and not state.exists()
  assert selection.read_text()==configured(selected)
  print('ok - an interrupted tooltip uninstall can be run again')

  def prepare(name):
    work=base/name
    stock=work/'cache/omarchy/tooltips/stock/quickshell-0.3.1-1-any.pkg.tar.xz'
    stock.parent.mkdir(parents=True)
    stock.touch()
    selection=work/'selection'
    env={**os.environ, 'PATH':str(fake)+':'+os.environ['PATH'], 'HOME':str(work),
      'XDG_STATE_HOME':str(work/'state'), 'XDG_DATA_HOME':str(work/'data'),
      'XDG_CACHE_HOME':str(work/'cache'), 'XDG_CONFIG_HOME':str(work/'config'),
      'OMARCHY_PATH':str(source), 'TEST_SELECTION':str(selection), 'TOOLTIP_OMARCHY_CONF':str(selection),
      'FAULT':'none', 'TEST_LOG':str(work/'log')}
    return work,selection,env

  # Quickshell upgraded past the trial stays; only the selection is restored.
  # A trial whose rollback archive is gone no longer needs it either.
  for upgraded,archive in [('0.3.2-1',True),('0.3.1-3',True),('0.3.2-1',False)]:
    work,selection,env=prepare(f'upgraded-{upgraded}-{archive}')
    selected=work/'selected'
    (selected/'shell').mkdir(parents=True)
    selection.write_text(configured(selected))
    run=subprocess.run(['/bin/bash',str(root/'default/tooltips/install'),'--base',str(source)],env=env,capture_output=True,text=True)
    assert run.returncode==0,(run.stdout,run.stderr)
    state=work/'state/omarchy/tooltip-trial.json'
    if not archive: pathlib.Path(json.loads(state.read_text())['previousPackage']).unlink()
    (work/'installed').write_text(upgraded+'\n')
    undone=subprocess.run(['/bin/bash',str(root/'default/tooltips/install'),'--uninstall'],env=env,capture_output=True,text=True)
    assert undone.returncode==0,(undone.stdout,undone.stderr)
    assert (work/'installed').read_text()==upgraded+'\n', (work/'log').read_text()
    assert 'kept Quickshell '+upgraded in undone.stdout, undone.stdout
    assert selection.read_text()==configured(selected)
    assert not state.exists() and not state.with_name(state.name+'.pending').exists()
  print('ok - tooltip uninstall keeps a Quickshell upgraded after the trial')

  # A selected trial without its installation record can still be replaced. Its
  # manifest, as prepare-trial.py writes it, names the package and tree to roll
  # back to; a trial built from another trial leads to that one's original tree.
  # Stock Quickshell must never be left with a trial tree.
  def existing_trial(name, chained=False):
    work,selection,env=prepare(name)
    stock_tree=work/'stock-tree'
    (stock_tree/'shell').mkdir(parents=True)
    tree=stock_tree
    for trial in ['first','second'] if chained else ['first']:
      original=work/trial/'backup/quickshell-0.3.1-1-any.pkg.tar.xz'
      original.parent.mkdir(parents=True)
      original.write_text('original package')
      selected=work/trial/'omarchy'
      (selected/'shell').mkdir(parents=True)
      (work/trial/'manifest.json').write_text(json.dumps({'baseOmarchy':str(tree),'trialOmarchy':str(selected),'originalPackage':str(original)}))
      tree=selected
    selection.write_text(configured(selected))
    (work/'installed').write_text('0.3.1.tooltip2-1\n')
    return work,selection,env,stock_tree,selected
  def installer(env, *args):
    return subprocess.run(['/bin/bash',str(root/'default/tooltips/install'),*args],env=env,capture_output=True,text=True)
  def assert_stock(work, selection, stock_tree):
    log=(work/'log').read_text()
    assert (work/'installed').read_text()=='0.3.1-1\n', log
    assert selection.read_text()==configured(stock_tree), log
    state=work/'state/omarchy/tooltip-trial.json'
    assert not state.exists() and not state.with_name(state.name+'.pending').exists(), log
  for chained in [False,True]:
    work,selection,env,stock_tree,selected=existing_trial(f'existing-trial-{chained}',chained)
    run=installer(env,'--base',str(source))
    assert run.returncode==0,(run.stdout,run.stderr)
    saved=json.loads((work/'state/omarchy/tooltip-trial.json').read_text())
    assert pathlib.Path(saved['previousPackage']).read_text()=='original package',saved
    assert saved['previousOmarchy']==str(stock_tree),saved
    undone=installer(env,'--uninstall')
    assert undone.returncode==0,(undone.stdout,undone.stderr)
    assert_stock(work,selection,stock_tree)
  print('ok - uninstall after replacing an existing trial restores stock Quickshell and its tree')
  for fault in ['package','link']:
    work,selection,env,stock_tree,selected=existing_trial('existing-trial-'+fault)
    run=installer({**env,'FAULT':fault},'--base',str(source))
    assert run.returncode!=0,(run.stdout,run.stderr)
    assert_stock(work,selection,stock_tree)
  print('ok - a failed replacement of an existing trial restores stock Quickshell and its tree')
  # Automatic restoration failed, so the earlier trial is still selected.
  work,selection,env,stock_tree,selected=existing_trial('existing-trial-package-rollback')
  run=installer({**env,'FAULT':'package-rollback'},'--base',str(source))
  assert run.returncode!=0 and selection.read_text()==configured(selected),(run.stdout,run.stderr)
  recovered=installer(env,'--uninstall')
  assert recovered.returncode==0,(recovered.stdout,recovered.stderr)
  assert_stock(work,selection,stock_tree)
  print('ok - uninstall recovers an unfinished replacement of an existing trial')
  # Without the original tree nothing is built or replaced.
  work,selection,env,stock_tree,selected=existing_trial('existing-trial-no-tree')
  (stock_tree/'shell').rmdir()
  run=installer(env,'--base',str(source))
  assert run.returncode!=0 and str(stock_tree) in run.stderr,(run.stdout,run.stderr)
  assert not (work/'log').exists() and selection.read_text()==configured(selected)
  print('ok - tooltip installer refuses to replace a trial whose original tree is missing')

  # Rollback needs the installed release, not another cached or newer one.
  work=base/'other-release'
  for name in ['quickshell-0.3.1-2-any.pkg.tar.xz','quickshell-0.3.1-1-x86_64.pkg.tar.xz']:
    cached=work/'cache/omarchy/tooltips/stock'/name
    cached.parent.mkdir(parents=True,exist_ok=True)
    cached.touch()
  selected=work/'selected'
  (selected/'shell').mkdir(parents=True)
  selection=work/'selection'
  selection.write_text(configured(selected))
  env={**os.environ, 'PATH':str(fake)+':'+os.environ['PATH'], 'HOME':str(work),
    'XDG_STATE_HOME':str(work/'state'), 'XDG_DATA_HOME':str(work/'data'),
    'XDG_CACHE_HOME':str(work/'cache'), 'XDG_CONFIG_HOME':str(work/'config'),
    'OMARCHY_PATH':str(source), 'TEST_SELECTION':str(selection), 'TOOLTIP_OMARCHY_CONF':str(selection),
    'FAULT':'none', 'TEST_LOG':str(work/'log')}
  run=subprocess.run(['/bin/bash',str(root/'default/tooltips/install'),'--base',str(source)],env=env,capture_output=True,text=True)
  assert run.returncode!=0 and 'quickshell-0.3.1-1-any' in run.stderr,(run.stdout,run.stderr)
  log=(work/'log').read_text()
  assert 'pacman -Sw' in log and 'pacman -U' not in log and 'installed ' not in log, log
  assert not (work/'state/omarchy/tooltip-trial.json').exists()
  print('ok - tooltip installer keeps only the installed release for rollback')

  # A package installation has no /etc/omarchy.conf. The caller's OMARCHY_PATH
  # must not turn the feature checkout into the copy source or rollback target.
  work=base/'unconfigured'
  stock=work/'cache/omarchy/tooltips/stock/quickshell-0.3.1-1-any.pkg.tar.xz'
  stock.parent.mkdir(parents=True)
  stock.touch()
  selection=work/'selection'
  env={**os.environ, 'PATH':str(fake)+':'+os.environ['PATH'], 'HOME':str(work),
    'XDG_STATE_HOME':str(work/'state'), 'XDG_DATA_HOME':str(work/'data'),
    'XDG_CACHE_HOME':str(work/'cache'), 'XDG_CONFIG_HOME':str(work/'config'),
    'OMARCHY_PATH':str(source), 'TEST_SELECTION':str(selection), 'TOOLTIP_OMARCHY_CONF':str(selection),
    'FAULT':'none', 'TEST_LOG':str(work/'log')}
  run=subprocess.run(['/bin/bash',str(root/'default/tooltips/install')],env=env,capture_output=True,text=True)
  if pathlib.Path('/usr/share/omarchy/shell').is_dir():
    assert run.returncode==0,(run.stdout,run.stderr)
    log=(work/'log').read_text()
    assert 'installed /usr/share/omarchy\n' in log, log
    saved=json.loads((work/'state/omarchy/tooltip-trial.json').read_text())
    assert saved['previousOmarchy']=='/usr/share/omarchy',saved
    undone=subprocess.run(['/bin/bash',str(root/'default/tooltips/install'),'--uninstall'],env=env,capture_output=True,text=True)
    assert undone.returncode==0,(undone.stdout,undone.stderr)
    assert selection.read_text()==configured('/usr/share/omarchy')
    assert 'unlink\n' in (work/'log').read_text()
  else:
    assert run.returncode!=0 and 'Invalid selected Omarchy tree: /usr/share/omarchy' in run.stderr,(run.stdout,run.stderr)
    assert not (work/'log').exists() or 'installed ' not in (work/'log').read_text()
  print('ok - tooltip installer uses the package tree without /etc/omarchy.conf')
PY
