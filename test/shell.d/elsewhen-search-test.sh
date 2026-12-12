#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')

const Model = {}
vm.runInNewContext(
  fs.readFileSync(root + '/shell/plugins/panels/elsewhen/Model.js', 'utf8').replace(/^\.pragma.*$/mg, ''),
  Model
)

const catalog = [
  'Africa/Cairo',
  'America/Anchorage',
  'America/Chicago',
  'America/Denver',
  'America/Los_Angeles',
  'America/New_York',
  'America/Phoenix',
  'America/Sao_Paulo',
  'America/Toronto',
  'America/Vancouver',
  'Asia/Jerusalem',
  'Asia/Kolkata',
  'Asia/Tokyo',
  'Europe/Berlin',
  'Europe/Dublin',
  'Europe/Istanbul',
  'Europe/London',
  'Europe/Warsaw',
  'Indian/Antananarivo',
  'Indian/Chagos',
  'Indian/Christmas',
  'Indian/Cocos',
  'Indian/Comoro',
  'Indian/Kerguelen',
  'Pacific/Auckland',
  'Pacific/Honolulu',
].join('\n')

const options = Model.zoneOptions(catalog, [])

// Country search ranks Asia/Kolkata first, ahead of Indian/* ocean zones.
const india = Model.searchZones(options, 'India', 6)
assertEqual(india[0].value, 'Asia/Kolkata', 'searching India puts Asia/Kolkata first')
assertEqual(india[0].label, 'Kolkata', 'searching India prefers the canonical zone city')

// Merged with an ambiguous geocoder hit (e.g. India, Moldova), Asia/Kolkata still wins #1.
const mergedIndia = Model.mergePlaces(
  india,
  [{ value: 'Europe/Chisinau', label: 'India', lat: 47.04618, lon: 29.3869, region: 'MD' }],
  [],
  10
)
assertEqual(mergedIndia[0].value, 'Asia/Kolkata', 'offline India match stays ahead of geocoder village')

// When Kolkata is already tracked, searching India still finds Asia/Kolkata via an alias.
const withoutKolkata = Model.zoneOptions(catalog, [{ id: 'Asia/Kolkata', label: 'Kolkata' }])
const indiaFallback = Model.searchZones(withoutKolkata, 'india', 6)
assertEqual(indiaFallback[0].value, 'Asia/Kolkata', 'searching India falls back to an Asia/Kolkata alias when Kolkata is already added')

// Other country names and multi-word / case / whitespace queries resolve offline.
assertEqual(Model.searchZones(options, 'Japan', 6)[0].value, 'Asia/Tokyo', 'searching Japan finds Tokyo')
assertEqual(Model.searchZones(options, 'Germany', 6)[0].value, 'Europe/Berlin', 'searching Germany finds Berlin')
assertEqual(Model.searchZones(options, 'Poland', 6)[0].value, 'Europe/Warsaw', 'searching Poland finds Warsaw')
assertEqual(Model.searchZones(options, 'UK', 6)[0].value, 'Europe/London', 'searching UK finds London')
assertEqual(Model.searchZones(options, '  NEW   ZEALAND ', 6)[0].value, 'Pacific/Auckland', 'multi-word country query normalizes whitespace and case')
assertEqual(Model.searchZones(options, 'Brazil', 6)[0].value, 'America/Sao_Paulo', 'searching Brazil finds Sao Paulo')

// Multi-zone country deduplicates to one representative city per zone instead of flooding one zone's aliases.
const usa = Model.searchZones(options, 'USA', 6)
const usaZones = new Set(usa.map(o => o.value))
assertEqual(usaZones.size, usa.length, 'multi-zone country search returns at most one entry per zone')
assert(usaZones.has('America/New_York') && usaZones.has('America/Los_Angeles'), 'USA search spans multiple US zones')

// Timezone abbreviations resolve offline.
assertEqual(Model.searchZones(options, 'PST', 6)[0].value, 'America/Los_Angeles', 'searching PST finds Los Angeles')
assertEqual(Model.searchZones(options, 'EST', 6)[0].value, 'America/New_York', 'searching EST finds New York')
assertEqual(Model.searchZones(options, 'JST', 6)[0].value, 'Asia/Tokyo', 'searching JST finds Tokyo')

// City-name prefix matches still beat keyword matches, preserving existing muscle memory.
const ist = Model.searchZones(options, 'ist', 6)
assertEqual(ist[0].label, 'Istanbul', 'city-name prefix Istanbul stays first for ist')
assert(ist.some(o => o.value === 'Asia/Kolkata'), 'IST abbreviation still surfaces Asia/Kolkata after city-name prefixes')
assertEqual(Model.searchZones(options, 'lon', 6)[0].label, 'London', 'three-letter city prefix lon still picks London')
assertEqual(Model.searchZones(options, 'tok', 6)[0].label, 'Tokyo', 'three-letter city prefix tok still picks Tokyo')

// Empty query returns the first `limit` options unchanged.
assertEqual(Model.searchZones(options, '', 4).length, 4, 'empty query respects limit')

// No duplicate (label, value) entries appear in results.
const keys = india.map(o => o.label + '\0' + o.value)
assertEqual(new Set(keys).size, keys.length, 'search results contain no duplicates')
JS
