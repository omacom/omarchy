#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

skill="$ROOT/default/agents/skills/omarchy-diagnose-crash/SKILL.md"
contribute="$ROOT/default/agents/skills/omarchy-contribute/SKILL.md"

grep -Fq 'gh search prs --repo omacom/omarchy' "$skill" ||
  fail "the diagnosis never searches pull requests, so a pending fix is reported again as a new issue"
pass "the diagnosis searches Omarchy pull requests"

grep -Fq 'gh pr list --repo omacom/omarchy --state all' "$contribute" ||
  fail "the contribute skill searches only issues, missing open and merged pull requests"
pass "the contribute skill searches open and closed pull requests"

grep -Fq 'omarchy-version' "$skill" && grep -Fq 'omarchy-channel-current' "$skill" ||
  fail "the diagnosis does not record the installed version and channel"
pass "the diagnosis records the installed version and channel"

grep -Fq 'gh auth status' "$skill" && grep -Fq 'https://github.com/omacom/omarchy/issues?q=' "$skill" ||
  fail "the diagnosis has no fallback when gh is missing or logged out"
pass "the diagnosis falls back to search links without gh"

! grep -q 'basecamp/omarchy' "$skill" "$contribute" ||
  fail "a skill searches basecamp/omarchy, which gh search cannot search"
pass "the skills search the canonical repository"

grep -Fq 'pacman -Sl omarchy' "$skill" && grep -Fq 'gh search issues --repo omacom/omarchy-pkgs' "$skill" &&
  grep -Fq 'gh search prs --repo omacom/omarchy-pkgs' "$skill" && grep -Fq 'gh search commits --repo omacom/omarchy-pkgs' "$skill" ||
  fail "a crash in an Omarchy-built package is never searched for in omarchy-pkgs, where its recipe and fixes live"
pass "Omarchy-built packages are searched in omarchy-pkgs"

grep -Fq 'under `omacom/omarchy-pkgs`' "$skill" ||
  fail "the no-gh fallback gives no omarchy-pkgs search links"
pass "the no-gh fallback covers omarchy-pkgs"

[[ ! -e $ROOT/default/agents/skills/diagnose-crash && ! -e $ROOT/default/agents/skills/omarchy-diagnose-crash/reporting.md ]] ||
  fail "the old diagnose-crash skill or reporting.md is back"
pass "the guidance lives in the renamed skill"
