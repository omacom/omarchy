#!/bin/bash

turkish_collation_active() {
  LC_ALL=tr_TR.UTF-8 bash -c '[[ ! "i" =~ ^[a-z]$ ]]' 2>/dev/null
}

# Prepare a Turkish UTF-8 locale when absent so Turkish collation tests run on
# default English CI images, and skip cleanly if glibc i18n sources are missing.
prepare_turkish_test_locale() {
  if turkish_collation_active; then
    return 0
  fi

  local loc_dir=$1 rc=0
  mkdir -p "$loc_dir"
  # localedef exits 1 on warnings even when it writes a usable locale, so
  # verify the generated locale actually enforces Turkish collation in a child.
  localedef -i tr_TR -f UTF-8 "$loc_dir/tr_TR.UTF-8" >/dev/null 2>&1 || rc=$?
  if (( rc <= 1 )) && LOCPATH=$loc_dir turkish_collation_active; then
    export LOCPATH=$loc_dir
    return 0
  fi
  return 1
}
