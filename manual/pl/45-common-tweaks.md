# Popularne poprawki

To drobne zmiany, które ludzie najczęściej wprowadzają w wyglądzie Omarchy. Informacje o tym, gdzie znajdują się pliki konfiguracyjne i jak działają, znajdziesz w sekcji [pliki konfiguracyjne](44-dotfiles.md).

Czasami aktualizacja systemu musi przywrócić plik konfiguracyjny do pierwotnego stanu. Jeśli tak się stanie, Twoje zmiany nie przepadną, lecz trafią do pliku `.bak.<timestamp>` obok oryginału.

Jeśli coś zepsujesz, możesz przywrócić pojedynczy plik konfiguracyjny przez _Aktualizacja > Konfiguracja_ w menu Omarchy (`Super + Space`). Jeśli *naprawdę* zepsujesz wszystko, zobacz [przywracanie ustawień domyślnych](44-dotfiles.md#resetting-to-the-defaults).

### Pokazuj zawsze wszystkie ikony w zasobniku

Domyślnie ikony w zasobniku, takie jak Dropbox, 1Password czy Steam, są ukryte za strzałką rozwijania zasobnika na górnym pasku i pojawiają się po najechaniu na nią kursorem. Jeśli chcesz, aby były widoczne przez cały czas, kliknij strzałkę rozwijania prawym przyciskiem myszy, aby otworzyć menedżera ikon zasobnika, a następnie przypnij ikony, które chcesz mieć zawsze na widoku. Możesz też ukryć te, których nigdy nie chcesz widzieć.

### Zaokrąglone rogi okien

Domyślny wygląd Omarchy opiera się na prostokątnych rogach, ale jeśli chcesz go trochę złagodzić, wybierz _Wygląd > Okna > Rogi okien > Zaokrąglone rogi_ w menu Omarchy albo uruchom `omarchy hyprland corners rounded`. _Rogi motywu_ przywraca ustawienie używane przez motyw.

Aby wybrać własny promień, pozostań przy opcji _Rogi motywu_ (`omarchy hyprland corners theme`), ponieważ opcje Rounded i Sharp są wczytywane po Twojej konfiguracji i ją nadpisują. Następnie odkomentuj zaokrąglenie w `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Usuwanie przerw między oknami

Na ekranach laptopów niektórzy wolą nie marnować ani jednego piksela na przerwy między oknami (ani nawet na górny pasek, który możesz wyłączyć za pomocą `Super + Shift + Space`). Wyłącz wszystkie przerwy i obramowania przez _Wygląd > Okna > Wyłącz przerwy między oknami_ w menu Omarchy albo za pomocą `Super + Shift + Backspace`. Pozostaną wyłączone, dopóki ich z powrotem nie włączysz.

### Ułatwianie dostrzegania elementów na ekranie

Omarchy oferuje kilka ustawień na sytuacje, gdy ekran jest trudny do odczytania albo przeładowany elementami:

- **Powiększ cały ekran.** `Super + Ctrl + Z` przybliża miejsce, w którym znajduje się kursor, a widok podąża za kursorem podczas jego przesuwania. Naciśnij ponownie, aby przybliżyć bardziej, a `Super + Ctrl + Alt + Z`, aby całkowicie oddalić widok.
- **Większy tekst wszędzie.** Panel wyświetlania na górnym pasku ma ustawienie rozmiaru tekstu, które skaluje tekst w menu i panelach samego Omarchy, w aplikacjach oraz w terminalach, bez powiększania wszystkiego innego. `omarchy display text size 16` robi to z terminala, a `omarchy display text size reset` przywraca poprzednie ustawienie.
- **Większe wszystko.** `Super + /` zwiększa skalowanie ekranu o jeden krok, a `Super + Alt + /` zmniejsza je o jeden krok. Zobacz [monitory](34-monitors.md).
- **Brak ruchu.** _Wygląd > Wyłącz animacje_ w menu Omarchy wyłącza animacje, rozmycie i cienie.
- **Nieprzezroczyste okna.** _Wygląd > Okna > Krycie okien > Nieprzezroczyste okna_ sprawia, że nic nie przebija się za tym, co czytasz.
- **Dyktowanie zamiast pisania.** Przytrzymaj `Right Alt` i mów. Zobacz [dyktowanie](15-text-extraction-dictation.md).

Omarchy nie ma w zestawie czytnika ekranu, klawiatury ekranowej ani klawiszy trwałych.
