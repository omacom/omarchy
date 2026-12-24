# Keep Turkish collation tests working on the default English CI image.
prepare_turkish_test_locale() {
  if LC_ALL=C locale -a | grep -ixE 'tr_TR\.utf-?8' >/dev/null; then
    return 0
  fi

  export LOCPATH=$1
  mkdir -p "$LOCPATH"
  localedef -i tr_TR -f UTF-8 "$LOCPATH/tr_TR.UTF-8" ||
    fail "a private Turkish UTF-8 locale can be generated"
}
