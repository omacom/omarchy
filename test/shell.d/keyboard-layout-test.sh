#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const model = requireFromRoot('shell/plugins/bar/widgets/KeyboardLayoutModel.js')

const japanese = { methods: ['keyboard-us', 'mozc'], current: 'mozc', name: 'Mozc', language: 'ja' }
assertEqual(model.inputLabel(japanese, 'EN'), 'あ', 'Japanese input has a distinct active label')
assertEqual(model.inputLabel({ ...japanese, label: 'ア' }, 'EN'), 'ア', 'the live engine mode takes precedence over its default glyph')
assertEqual(model.inputLabel({ ...japanese, current: 'keyboard-us' }, 'EN'), 'EN', 'Latin input retains the keyboard label')
assertEqual(model.inputLabel({}, 'EN'), 'EN', 'a stopped input service retains the keyboard label')
assertEqual(model.inputLabel({ current: 'hangul' }, 'EN'), '한', 'Korean input has a distinct label')
assertEqual(model.inputLabel({ current: 'custom', language: 'vi' }, 'EN'), 'VI', 'other engines use their reported language')
assertEqual(model.inputTooltip(japanese, 'English (US)', false), 'Mozc · Super + I', 'input tooltip shows only its name and shortcut')
assertEqual(model.inputTooltip(japanese, 'English (US)', true), 'Mozc · Super + I', 'multiple layouts keep the input tooltip compact')
assertEqual(model.inputTooltip({ ...japanese, current: 'keyboard-us', name: 'Keyboard - English (US)' }, 'English (US)', false), 'English (US) · Super + I', 'Latin input omits the redundant keyboard prefix')
assertEqual(model.inputTooltip({ ...japanese, current: 'keyboard-us', name: 'Keyboard - English (US)' }, 'Danish', true), 'Danish · Super + I', 'direct input tooltip follows the active compositor layout')
assertEqual(model.inputTooltip({ methods: ['keyboard-fr'] }, 'French', false), 'French', 'a single layout tooltip stays compact')
assertEqual(model.showIndicator('EN', false, false), false, 'English alone stays hidden')
assertEqual(model.showIndicator('ENG', false, false), false, 'English before the brief table loads stays hidden')
assertEqual(model.showIndicator('FR', false, false), false, 'French alone stays hidden')
assertEqual(model.showIndicator('EN', false, true), true, 'Latin with another input mode stays available')
assertEqual(model.showIndicator('EN', true, false), true, 'multiple keyboard layouts stay available')
assertEqual(model.showIndicator('FR', true, false), true, 'French and English layouts stay available')
assertEqual(model.inputTooltip({ methods: ['keyboard-fr'] }, 'French', true), 'French · Super + I', 'multiple layouts advertise their switching shortcut')

// Trimmed from xkbcli list, keeping the format of every section it prints,
// including the options nested under an option group: those quote their
// description and print an empty brief, one indent deeper than a layout's.
const listing = [
  'models:',
  '- name: pc105',
  '  vendor: Generic',
  '  description: Generic 105-key PC',
  'layouts:',
  "- layout: 'us'",
  "  variant: ''",
  "  brief: 'en'",
  '  description: English (US)',
  "  iso639: ['eng']",
  "  iso3166: ['USA']",
  "- layout: 'us'",
  "  variant: 'intl'",
  "  brief: 'en'",
  '  description: English (US, intl., with dead keys)',
  "- layout: 'br'",
  "  variant: ''",
  "  brief: 'pt'",
  '  description: Portuguese (Brazil)',
  "- layout: 'epo'",
  "  variant: ''",
  "  brief: 'eo'",
  '  description: Esperanto',
  "- layout: 'latam'",
  "  variant: ''",
  "  brief: 'es'",
  '  description: Spanish (Latin American)',
  "- layout: 'mm'",
  "  variant: 'zawgyi'",
  "  brief: 'my-zwg'",
  '  description: Burmese (Zawgyi)',
  'option_groups:',
  "- name: 'grp'",
  '  description: Switching to another layout',
  '  allows_multiple: true',
  '  options:',
  "  - name: 'grp:switch'",
  "    brief: ''",
  "    description: 'Right Alt (while pressed)'",
  '    layout-specific: false',
].join('\n')

const briefs = model.layoutBriefs(listing)

assertEqual(briefs['English (US)'], 'en', 'the table reads a layout brief')
assertEqual(briefs['English (US, intl., with dead keys)'], 'en', 'the table reads a variant brief')
assertEqual(briefs['Generic 105-key PC'], undefined, 'the table skips keyboard models')
assertEqual(briefs['Switching to another layout'], undefined, 'the table skips option groups')
assertEqual(briefs["'Right Alt (while pressed)'"], undefined, 'the table skips the options under a group')
assertEqual(Object.keys(briefs).length, 6, 'the table holds nothing but the layouts')

assertEqual(model.shortLabel('English (US)', briefs), 'EN', 'the label is the language, not the country')
assertEqual(model.shortLabel('Portuguese (Brazil)', briefs), 'PT', 'a country variant keeps its language')
assertEqual(model.shortLabel('Esperanto', briefs), 'EO', 'a layout without a country still gets a code')
assertEqual(model.shortLabel('Spanish (Latin American)', briefs), 'ES', 'a layout spanning countries still gets a code')
assertEqual(model.shortLabel('Burmese (Zawgyi)', briefs), 'MY', 'a brief carrying a script drops it')
assertEqual(model.shortLabel('A user-defined custom Layout', { 'A user-defined custom Layout': 'custom' }), 'CUS', 'a brief that is a word is cut to size')

// A brief pairs with the description printed under it, so a block that prints
// one without the other must not hand its code to the block that follows.
const orphaned = model.layoutBriefs([
  'layouts:',
  "- layout: 'us'",
  "  brief: 'en'",
  "- layout: 'gr'",
  '  description: Greek',
].join('\n'))

assertEqual(orphaned['Greek'], undefined, 'a brief stops at the end of its block')

assertEqual(model.shortLabel('Elvish (Tengwar)', briefs), 'ELV', 'an unlisted layout falls back to its description')
assertEqual(model.shortLabel('English (US)', {}), 'ENG', 'the label survives an empty table')
assertEqual(model.shortLabel('constructor', {}), 'CON', 'a description naming a built-in still falls back')
assertEqual(model.shortLabel('', briefs), '', 'no keymap means no label')

// The same table keyed by the layout/variant pair, so the configured list can
// name its layouts the way hyprctl reports them.
const byPair = model.layoutDescriptionsByPair(listing)

assertEqual(byPair['us'], 'English (US)', 'the table reads a bare layout pair')
assertEqual(byPair['us:intl'], 'English (US, intl., with dead keys)', 'the table reads a variant pair')
assertEqual(byPair['br'], 'Portuguese (Brazil)', 'a second bare layout keeps its own pair')
assertEqual(byPair['mm:zawgyi'], 'Burmese (Zawgyi)', 'a variant pairs with its own layout')
assertEqual(byPair['Generic 105-key PC'], undefined, 'a model block without a layout line never enters the table')
assertEqual(byPair[''], undefined, 'a block without a layout never gets an empty pair')
assertEqual(byPair["'Right Alt (while pressed)'"], undefined, 'option descriptions stay out of the table')
assertEqual(Object.keys(byPair).length, 6, 'the pair table holds nothing but the layouts')

// The seat's configured lists are positional: layout "us,us" with variant
// ",intl" is us then us:intl.
assertEqual(model.configuredLayoutPairs('us,us', ',intl').join('|'), 'us|us:intl', 'variants pair with their layouts by position')
assertEqual(model.configuredLayoutPairs('us', '').join('|'), 'us', 'a single layout needs no variant')
assertEqual(model.configuredLayoutPairs('us,de', 'nodeadkeys').join('|'), 'us:nodeadkeys|de', 'a shorter variant list leaves the rest bare')
assertEqual(model.configuredLayoutPairs('us,,de', ',intl').join('|'), 'us|de', 'an empty layout slot consumes its variant position')
assertEqual(model.configuredLayoutPairs('us,us(intl)', '').join('|'), 'us|us:intl', 'the inline variant spelling pairs without the variant list')
assertEqual(model.configuredLayoutPairs(undefined, undefined).length, 0, 'no configured layouts means no pairs')

const configured = model.configuredDescriptions('us,us', ',intl', byPair)
assertEqual(configured[0], 'English (US)', 'the first configured layout reads its description')
assertEqual(configured[1], 'English (US, intl., with dead keys)', 'the second configured layout reads its variant description')
assertEqual(model.configuredDescriptions('us,xx', '', byPair)[1], '', 'a pair the table lacks reads as empty')

// Two configured layouts sharing a short label cannot tell the seat which one
// is typed on; GNOME subscripts the same collision en₁/en₂.
const colliding = model.subscriptedLabels(configured, briefs)
assertEqual(colliding['English (US)'], 'EN\u2081', 'the first of two colliding layouts takes the lower subscript')
assertEqual(colliding['English (US, intl., with dead keys)'], 'EN\u2082', 'the second keeps its list order')
assertEqual(model.subscriptedLabels(['English (US)'], briefs)['English (US)'], 'EN', 'a layout alone on its label stays plain')
const mixed = model.subscriptedLabels(['English (US)', 'Portuguese (Brazil)', 'English (US, intl., with dead keys)'], briefs)
assertEqual(mixed['Portuguese (Brazil)'], 'PT', 'an uncollided layout is never subscripted')
assertEqual(mixed['English (US)'], 'EN\u2081', 'a collision ignores layouts that do not share its label')
const triple = model.subscriptedLabels(['Alpha (a)', 'Beta (b)', 'Gamma (c)'], { 'Alpha (a)': 'en', 'Beta (b)': 'en', 'Gamma (c)': 'en' })
assertEqual(triple['Alpha (a)'], 'EN\u2081', 'a three-way collision subscripts its first')
assertEqual(triple['Gamma (c)'], 'EN\u2083', 'a three-way collision subscripts its last')
const fallen = model.subscriptedLabels(['Elvish (Tengwar)', 'Elvish (Other)'], briefs)
assertEqual(fallen['Elvish (Tengwar)'], 'ELV\u2081', 'fallback labels collide like any other')
assertEqual(model.subscriptedLabels(['English (US)', 'German', 'English (US)'], briefs)['English (US)'], 'EN', 'a description repeated in the list does not collide with itself')
assertEqual(model.subscriptedLabels([], briefs)['English (US)'], undefined, 'nothing configured means nothing labelled')

// The seat as hyprctl reports it, virtual keyboards already filtered out: the
// buttons libinput calls keyboards sit beside the one being typed on, and the
// main flag lands on either, or on the virtual keyboard that isn't here.
const seat = (activeIndex, main) => [
  { name: 'power-button', active_layout_index: 0, active_keymap: 'English (US)', main: main === 'power-button' },
  { name: 'at-translated-set-2-keyboard', active_layout_index: activeIndex, active_keymap: activeIndex ? 'French' : 'English (US)', main: main === 'keyboard' },
]

assertEqual(model.selectKeyboard(seat(1)).active_keymap, 'French', 'the keyboard that switched is read when nothing holds main')
assertEqual(model.selectKeyboard(seat(1, 'power-button')).active_keymap, 'French', 'the keyboard that switched outranks a button holding main')
assertEqual(model.selectKeyboard(seat(0)).active_keymap, 'English (US)', 'before a switch every keyboard reads the same layout')
assertEqual(model.selectKeyboard(seat(0), 'at-translated-set-2-keyboard').name, 'at-translated-set-2-keyboard', 'the keyboard activelayout named is kept once it switches back')
assertEqual(model.selectKeyboard([{ name: 'a' }, { name: 'b' }]).name, 'a', 'a keyboard reporting no index still gets picked')
assertEqual(model.selectKeyboard([]), undefined, 'a seat with no typed keyboard picks none')

// Two real keyboards on the layout the seat started on, so nothing but the name
// says which one is being typed on. The one that wrapped from the last layout
// back to the first sits behind the other and is still the one that switched.
const pair = (activeIndex, otherIndex) => [
  { name: 'at-translated-set-2-keyboard', active_layout_index: otherIndex, active_keymap: otherIndex ? 'German' : 'English (US)' },
  { name: 'usb-keyboard', active_layout_index: activeIndex, active_keymap: activeIndex ? 'German' : 'English (US)' },
]

assertEqual(model.selectKeyboard(pair(0, 0), 'usb-keyboard').name, 'usb-keyboard', 'the keyboard that switched is read once it is named')
assertEqual(model.selectKeyboard(pair(0, 2), 'usb-keyboard').name, 'usb-keyboard', 'a keyboard that wrapped back to the first layout is still the one that switched')
assertEqual(model.selectKeyboard(pair(0, 2), 'gone-keyboard').name, 'at-translated-set-2-keyboard', 'a name no keyboard answers to falls back to layout progress')

// Hyprland calls the ACPI buttons keyboards too, and hands them the seat's
// layout list. Reading one would describe a layout nobody typed, and switching
// one would leave the keyboard where it was.
assertEqual(model.isTypedKeyboard('at-translated-set-2-keyboard'), true, 'a real keyboard is typed on')
assertEqual(model.isTypedKeyboard('power-button'), false, 'a power button is not')
assertEqual(model.isTypedKeyboard('lid-switch'), false, 'a lid switch is not')
assertEqual(model.isTypedKeyboard('sleep-button'), false, 'a sleep button is not')
assertEqual(model.isTypedKeyboard('hl-virtual-keyboard-1'), false, 'the keyboard an input method injects through is not')
assertEqual(model.isTypedKeyboard('acer-wmi-hotkeys'), false, 'vendor WMI hotkeys are not a keyboard')
assertEqual(model.isTypedKeyboard('acer-wireless-radio-control'), false, 'vendor radio controls are not a keyboard')
assertEqual(model.isTypedKeyboard('asus-wmi-hotkeys-1'), false, 'a duplicate vendor hotkey device is not a keyboard')
assertEqual(model.isTypedKeyboard('dell-wmi'), true, 'an unrecognized device stays available')
assertEqual(model.isTypedKeyboard('logitech-k380'), true, 'an external keyboard stays available')
assertEqual(model.isTypedKeyboard(''), true, 'a keyboard reporting no name is left where it was found')

// The activelayout event names the keyboard ahead of the layout it moved to,
// and a description with a comma in it has to survive the split.
const rawEvent = data => ({ data })
const parsedEvent = data => ({ data, parse: count => data.split(',', count - 1).concat(data.split(',').slice(count - 1).join(',')) })

assertEqual(model.eventKeyboardName(rawEvent('at-translated-set-2-keyboard,French')), 'at-translated-set-2-keyboard', 'the event names its keyboard')
assertEqual(model.eventKeyboardName(parsedEvent('at-translated-set-2-keyboard,English (US, intl.)')), 'at-translated-set-2-keyboard', 'a description carrying a comma leaves the name alone')
assertEqual(model.eventKeyboardName(rawEvent('hl-virtual-keyboard,English (US)')), '', 'the keyboard an input method injects through is not typed on')
assertEqual(model.eventKeyboardName({ parse: () => { throw new Error('unsupported') }, data: 'kb,French' }), 'kb', 'a binding without parse falls back to the raw data')
assertEqual(model.eventKeyboardName({}), '', 'an event with nothing in it names no keyboard')
assertEqual(model.eventKeyboardName(rawEvent('asus-wmi-hotkeys,French')), '', 'vendor hotkeys cannot replace the last typed keyboard')
assertEqual(model.eventKeyboardName(rawEvent('asus-wireless-radio-control,English (US)')), '', 'radio events are excluded from keyboard selection')
{
  const widget = require('fs').readFileSync(path.join(root, 'shell/plugins/bar/widgets/KeyboardLayout.qml'), 'utf8')
  assert(!/Component\.onCompleted: \{[\s\S]*?briefsProc\.running = true/.test(widget), 'the xkb layout table is not read at startup')
  const load = new Function('state', 'briefsProc', widget.match(/function loadBriefs\(\) \{([\s\S]*?)\n  \}/)[1].replace(/\b(needsBriefs|briefsRequested)\b/g, 'state.$1'))
  const proc = { running: false }
  const state = { needsBriefs: false, briefsRequested: false }
  load(state, proc)
  assert(!proc.running, 'a seat with one layout and one input method never reads the table')
  state.needsBriefs = true
  load(state, proc)
  assert(proc.running, 'the table is read once a label needs it')
  proc.running = false
  load(state, proc)
  assert(!proc.running, 'the table is read only once')
  assert(widget.includes('onNeedsBriefsChanged: loadBriefs()'), 'the table loads as soon as a label is needed')

  // Drive the real keyboard reading, then the needsBriefs binding, as QML would.
  const reading = new Function('root', 'KeyboardLayoutModel', 'text',
    widget.match(/id: queryProc[\s\S]*?onStreamFinished: \{([\s\S]*?)\n      \}/)[1])
  const needs = new Function('layoutsRead', 'multipleLayouts', 'multipleInputs',
    'return ' + widget.match(/readonly property bool needsBriefs: ([^\n]+)/)[1])
  // Same trust model as the reading/needs extractions above: the body comes
  // from this repo's own QML text, never from anything untrusted.
  const labelsExpr = (w, model) => {
    const expr = new Function('root', 'KeyboardLayoutModel', 'layoutNames', 'layoutVariants',
      'descriptionByPair', 'layoutBriefs',
      'return ' + widget.match(/readonly property var configuredLabels: (.*)$/m)[1])
    return expr(w, model, w.layoutNames, w.layoutVariants, w.descriptionByPair, w.layoutBriefs)
  }
  const labelExpr = (w, model) => {
    const expr = new Function('root', 'KeyboardLayoutModel', 'configuredLabels', 'layoutFull', 'layoutBriefs',
      'return ' + widget.match(/readonly property string layoutLabel: (.*)$/m)[1])
    return expr(w, model, labelsExpr(w, model), w.layoutFull, w.layoutBriefs)
  }
  const widgetState = (layout, variant = '', keymap = 'English (US)') => {
    const w = { typedKeyboardName: '', multipleLayouts: true, layoutsRead: false,
                layoutNames: '', layoutVariants: '', layoutBriefs: briefs, descriptionByPair: byPair }
    w.typedKeyboards = keyboards => keyboards.filter(k => model.isTypedKeyboard(k.name))
    w.selectKeyboard = typed => model.selectKeyboard(typed, w.typedKeyboardName)
    reading(w, model, JSON.stringify({ keyboards: [{ name: 'at-translated-set-2-keyboard', main: true, layout, variant, active_keymap: keymap, active_layout_index: 0 }] }))
    return w
  }
  const single = widgetState('us')
  assert(single.layoutsRead && !needs(single.layoutsRead, single.multipleLayouts, false), 'a first reading of one layout needs no table')
  assert(needs(single.layoutsRead, single.multipleLayouts, true), 'several input methods on one layout need the table')
  const several = widgetState('us,dk')
  assert(needs(several.layoutsRead, several.multipleLayouts, false), 'a first reading of several layouts needs the table')
  assert(!needs(false, true, true), 'nothing is needed before the first reading')

  // Drive the reading and the configuredLabels binding as QML would, for the
  // seat the collision issue reports: us and us:intl, the second one active.
  const pairSeat = widgetState('us,us', ',intl', 'English (US, intl., with dead keys)')
  assertEqual(pairSeat.layoutNames, 'us,us', 'the reading keeps the configured layouts as they arrived')
  assertEqual(labelsExpr(pairSeat, model)['English (US)'], 'EN\u2081', 'the first of two same-language layouts takes the lower subscript')
  assertEqual(labelsExpr(pairSeat, model)['English (US, intl., with dead keys)'], 'EN\u2082', 'the active colliding layout reads its own subscript')
  assertEqual(labelsExpr(widgetState('us,us(intl)'), model)['English (US, intl., with dead keys)'], 'EN\u2082', 'the inline variant spelling labels the same way')
  assertEqual(Object.keys(labelsExpr(widgetState(undefined), model)).length, 0, 'an old Hyprland without a layout list labels nothing')
  assertEqual(labelExpr(pairSeat, model), 'EN\u2082', 'the bar label itself carries the active subscript')

  const cycle = new Function('root', 'Util', 'refreshTimer',
    widget.match(/function cycleLayout\(\) \{([\s\S]*?)\n  \}/)[1])
  const util = require('fs').readFileSync(path.join(root, 'shell/Commons/Util.qml'), 'utf8')
  const shellQuote = new Function('value', util.match(/function shellQuote\(value\) \{([\s\S]*?)\n  \}/)[1])
  let result
  cycle({
    layoutCount: 2, layoutIndex: 0, syncNames: ['--usb-keyboard'],
    bar: {
      run(command) {
        result = require('child_process').spawnSync('bash', ['-c', command], {
          // A missing socket keeps the test off the user's seat. Hyprctl
          // returns 4 if it accepts the command and then cannot connect.
          env: { ...process.env, XDG_RUNTIME_DIR: '/dev/null', HYPRLAND_INSTANCE_SIGNATURE: 'test' },
          encoding: 'utf8',
        })
      },
    },
  }, { shellQuote }, { restart() {} })
  assert(result?.status === 4, 'a dash-prefixed keyboard name reaches the compositor socket lookup',
    result?.stdout || result?.stderr || String(result?.error))
}
JS
