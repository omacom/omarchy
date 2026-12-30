# Najczęstsze modyfikacje

To są drobne zmiany, które ludzie najczęściej wprowadzają w wyglądzie Omarchy. Informacje o tym, gdzie znajdują się pliki konfiguracyjne i jak działają, znajdziesz w sekcji [pliki konfiguracyjne](44-dotfiles.md).

Od czasu do czasu aktualizacja systemu musi przywrócić konfigurację do jej pierwotnego stanu. Jeśli tak się stanie, Twoje zmiany nie przepadną, lecz trafią do pliku `.bak.<timestamp>` obok oryginału.

Jeśli coś schrzanisz, możesz przywrócić pojedynczą konfigurację przez _Update > Config_ w menu Omarchy (`Super + Space`). Jeśli _naprawdę_ schrzanisz wszystko, zobacz [resetowanie do ustawień domyślnych](44-dotfiles.md#resetting-to-the-defaults).

### Pokazuj zawsze wszystkie ikony zasobnika

Domyślnie ikony zasobnika, takie jak Dropbox, 1Password czy Steam, są ukryte za strzałką rozwijania zasobnika na górnym pasku, która odsłania je po najechaniu na nią. Jeśli chcesz, aby były widoczne przez cały czas, kliknij strzałkę rozwijania prawym przyciskiem myszy, aby otworzyć menedżera ikon zasobnika, a następnie przypnij ikony, które chcesz zawsze widzieć. Możesz też ukryć te, których nigdy nie chcesz widzieć.

### Zaokrąglone rogi okien

Domyślny wygląd Omarchy opiera się na prostokątnych rogach, ale jeśli chcesz go trochę zmiękczyć, wybierz _Appearance > Windows > Corners > Rounded_ w menu Omarchy lub uruchom `omarchy hyprland corners rounded`. Opcja _Theme_ wraca do tego, czego używa motyw.

Aby ustawić własny promień, pozostań przy _Theme_ (`omarchy hyprland corners theme`), ponieważ Rounded i Sharp wczytują się po Twojej konfiguracji i ją nadpisują. Następnie odkomentuj rounding w `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Usuwanie odstępów między oknami

Na ekranach laptopów niektórzy wolą nie marnować ani jednego piksela na odstępy między oknami (ani nawet na górny pasek, który możesz wyłączyć za pomocą `Super + Shift + Space`). Wyłącz wszystkie odstępy i obramowania za pomocą _Appearance > Windows > Gaps Off_ w menu Omarchy lub `Super + Shift + Backspace`. Pozostaną wyłączone, dopóki ich z powrotem nie włączysz.

### Ułatwianie oglądania

Omarchy ma kilka ustawień na sytuacje, gdy ekran jest trudno czytelny lub zbyt przeładowany:

- **Powiększ cały ekran.** `Super + Ctrl + Z` przybliża miejsce, w którym znajduje się wskaźnik, a widok podąża za wskaźnikiem, gdy nim poruszasz. Naciśnij ponownie, aby przybliżyć bardziej, a `Super + Ctrl + Alt + Z`, aby oddalić całkowicie.
- **Większy tekst wszędzie.** Panel wyświetlania na górnym pasku ma ustawienie rozmiaru tekstu, które skaluje tekst we własnych menu i panelach Omarchy, w aplikacjach i w terminalach, bez powiększania wszystkiego innego. `omarchy display text size 16` robi to z terminala, a `omarchy display text size reset` przywraca poprzedni stan.
- **Większe wszystko.** `Super + /` zwiększa skalowanie ekranu krok po kroku, a `Super + Alt + /` je zmniejsza. Zobacz [monitory](34-monitors.md).
- **Brak ruchu.** _Appearance > Animations Off_ w menu Omarchy wyłącza animacje, rozmycie i cienie.
- **Nieprzezroczyste okna.** _Appearance > Windows > Opacity > Opaque_ sprawia, że nic nie przebija zza tego, co czytasz.
- **Dyktowanie zamiast pisania.** Przytrzymaj `Right Alt` i mów. Zobacz [dyktowanie](15-text-extraction-dictation.md).

Omarchy nie zawiera czytnika ekranu, klawiatury ekranowej ani klawiszy trwałych.
