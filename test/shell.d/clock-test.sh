#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const dir = path.join(root, 'shell/plugins/panels/clock')

// Load a QML JS library the way QML does: `.pragma library` dropped, each
// `.import "X.js" as Alias` resolved to that file's scope.
function loadQmlJs(name) {
  const scope = {}
  const code = fs.readFileSync(path.join(dir, name), 'utf8')
    .replace(/^\.pragma.*$/mg, '')
    .replace(/^\.import "([^"]+)" as (\w+)$/mg, (_, file, alias) => { scope[alias] = loadQmlJs(file); return '' })
  vm.createContext(scope)
  vm.runInContext(code, scope)
  return scope
}

const C = loadQmlJs('Calendars.js')
const Model = requireFromRoot('shell/plugins/panels/clock/Model.js')
const DAY_MS = 86400000
const from = C.toDays('gregorian', 1900, 1, 1, C.normalizedOptions())
const to = C.toDays('gregorian', 2100, 12, 31, C.normalizedOptions())

// 1. Every calendar agrees with ICU (node's Intl, and what browsers and phones
//    use) on both ends of every month from 1900 to 2100. Within a month the
//    days only count up, so the edges are where an error shows.
const hebrewNames = {
  tishri: 'Tishri', heshvan: 'Heshvan', kislev: 'Kislev', tevet: 'Tevet', shevat: 'Shevat',
  adar: 'Adar', adar1: 'Adar I', adar2: 'Adar II', nisan: 'Nisan', iyar: 'Iyar',
  sivan: 'Sivan', tamuz: 'Tamuz', av: 'Av', elul: 'Elul'
}
const icuCalendars = ['gregory', 'islamic-umalqura', 'islamic-civil', 'persian', 'hebrew']
const icuHas = (cal) => new Intl.DateTimeFormat('en-u-ca-' + cal).resolvedOptions().calendar === cal

function checkAgainstIcu(id, options, cal) {
  const label = `clock ${id}${id === 'hijri' ? ' (' + options.hijriMethod + ')' : ''} calendar matches ICU from 1900 to 2100`
  const format = new Intl.DateTimeFormat('en-u-nu-latn-ca-' + cal, {
    timeZone: 'UTC', day: 'numeric', year: 'numeric', month: id === 'hebrew' ? 'long' : 'numeric'
  })
  const icu = (n) => {
    const parts = {}
    for (const part of format.formatToParts(new Date(n * DAY_MS))) parts[part.type] = part.value
    return parts
  }
  const monthLabel = (y, m) => id === 'hebrew' ? hebrewNames[C.hebrewMonthKey(y, m)] : String(m)

  const start = C.fromDays(id, from, options)
  let year = start.year, month = start.month
  for (;;) {
    const first = C.monthStart(id, year, month, options)
    if (first > to) break
    const length = C.monthLength(id, year, month, options)
    for (const [n, day] of [[first, 1], [first + length - 1, length]]) {
      const theirs = icu(n)
      const ours = C.fromDays(id, n, options)
      if (parseInt(theirs.year) !== year || theirs.month !== monthLabel(year, month) || Number(theirs.day) !== day ||
          ours.year !== year || ours.month !== month || ours.day !== day) {
        fail(label, `day ${n}: expected ${year}/${month}/${day}, read back ${ours.year}/${ours.month}/${ours.day}, ICU says ${theirs.year}/${theirs.month}/${theirs.day}`)
      }
    }
    const next = C.addMonths(id, year, month, 1)
    year = next.year
    month = next.month
  }
  pass(label)
}

if (icuCalendars.every(icuHas)) {
  checkAgainstIcu('gregorian', C.normalizedOptions(), 'gregory')
  checkAgainstIcu('hijri', C.normalizedOptions('umalqura', 0), 'islamic-umalqura')
  checkAgainstIcu('hijri', C.normalizedOptions('civil', 0), 'islamic-civil')
  checkAgainstIcu('persian', C.normalizedOptions(), 'persian')
  checkAgainstIcu('hebrew', C.normalizedOptions(), 'hebrew')
} else {
  console.log('ok - clock calendars match ICU # SKIP node was built without ICU calendar data')
}

// 2. The Hijri adjustment moves the whole calendar by whole days, both ways,
//    and a date still turns back into the day it came from.
const base = C.normalizedOptions('umalqura', 0)
for (const adjust of [-2, -1, 1, 2]) {
  const shifted = C.normalizedOptions('umalqura', adjust)
  for (let n = from; n <= to; n += 97) {
    const ours = C.fromDays('hijri', n, shifted)
    const expected = C.fromDays('hijri', n + adjust, base)
    if (ours.year !== expected.year || ours.month !== expected.month || ours.day !== expected.day ||
        C.toDays('hijri', ours.year, ours.month, ours.day, shifted) !== n) {
      fail('clock Hijri adjustment shifts dates by whole days', `adjust ${adjust}, day ${n}`)
    }
  }
}
pass('clock Hijri adjustment shifts dates by whole days')

// 3. A month grid is 42 days in a row from the week start, holds each day of
//    the month once, and numbers each row by the ISO week of its Thursday.
for (const id of C.IDS) {
  for (const weekStart of [0, 1, 6]) {
    let year = C.fromDays(id, C.toDays('gregorian', 2020, 1, 1, base), base).year, month = 1
    for (let i = 0; i < 150; i++) {
      const weeks = C.monthGrid(id, year, month, weekStart, -1, 'hijri', base)
      const cells = [].concat(...Array.from(weeks, (w) => Array.from(w.days)))
      const inMonth = cells.filter((cell) => cell.inMonth).map((cell) => cell.day)
      const length = C.monthLength(id, year, month, base)
      const where = `${id} ${year}/${month}, week start ${weekStart}`
      if (cells.length !== 42 || cells[0].weekday !== weekStart || cells.some((cell, j) => j > 0 && cell.key !== cells[j - 1].key + 1))
        fail('clock month grids lay out every month', `${where}: not 42 consecutive days from the week start`)
      if (inMonth.length !== length || inMonth.some((day, j) => day !== j + 1))
        fail('clock month grids lay out every month', `${where}: month days ${inMonth.join(',')}`)
      for (const week of Array.from(weeks)) {
        const thursday = Array.from(week.days).find((cell) => cell.weekday === 4)
        const date = new Date(thursday.key * DAY_MS)
        if (week.week !== Model.isoWeek(date.getUTCFullYear(), date.getUTCMonth(), date.getUTCDate()))
          fail('clock month grids lay out every month', `${where}: week ${week.week}`)
      }
      const next = C.addMonths(id, year, month, 1)
      year = next.year
      month = next.month
    }
  }
}
pass('clock month grids lay out every month')

// 4. Stepping a Hebrew year keeps the month by name, across leap years.
assertDeepEqual(
  [C.sameMonthInYear('hebrew', 5784, 8, 5785), C.sameMonthInYear('hebrew', 5785, 6, 5784), C.sameMonthInYear('hebrew', 5784, 6, 5785)],
  [7, 7, 6],
  'clock keeps Nisan and Adar by name when stepping Hebrew years'
)
JS
