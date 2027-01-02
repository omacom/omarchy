# Częste modyfikacje

To drobne zmiany, które użytkownicy najczęściej wprowadzają w Omarchy. Informacje o tym, gdzie znajdują się pliki konfiguracyjne i jak działają, znajdziesz w sekcji [pliki konfiguracyjne](44-dotfiles.md).

Czasami aktualizacja systemu musi przywrócić konfigurację do pierwotnego stanu. Jeśli tak się stanie, Twoje zmiany nie zostaną utracone, lecz trafią do pliku `.bak.<timestamp>` obok oryginału.

Jeśli coś zepsujesz, możesz przywrócić pojedynczą konfigurację przez _Aktualizacja > Konfiguracja_ w menu Omarchy (`Super + Space`). Jeśli *naprawdę* zepsujesz wszystko, zobacz [resetowanie do ustawień domyślnych](44-dotfiles.md#resetting-to-the-defaults).

### Pokazuj zawsze wszystkie ikony w zasobniku

Domyślnie ikony w zasobniku, takie jak Dropbox, 1Password czy Steam, są ukryte za strzałką rozwijania zasobnika na górnym pasku, która pokazuje je po najechaniu na nią. Jeśli chcesz, aby były zawsze widoczne, kliknij strzałkę rozwijania prawym przyciskiem myszy, aby otworzyć menedżera ikon zasobnika, a następnie przypnij ikony, które chcesz zachować jako widoczne. Możesz też ukryć te, których nigdy nie chcesz widzieć.

### Zaokrąglone rogi okien

Domyślny wygląd Omarchy opiera się na prostokątnych rogach, ale jeśli chcesz go nieco złagodzić, wybierz _Wygląd > Okna > Rogi > Zaokrąglone_ w menu Omarchy lub uruchom `omarchy hyprland corners rounded`. Opcja _Motyw_ przywraca ustawienie używane przez motyw.

Aby wybrać własny promień zaokrąglenia, pozostań przy opcji _Motyw_ (`omarchy hyprland corners theme`), ponieważ Zaokrąglone i Ostre wczytują się po Twojej konfiguracji i ją nadpisują. Następnie odkomentuj zaokrąglenie w `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Usuwanie przerw między oknami

Na ekranach laptopów niektórzy wolą nie marnować żadnych pikseli na przerwy między oknami (ani nawet na górny pasek, który możesz wyłączyć za pomocą `Super + Shift + Space`). Wyłącz wszystkie przerwy i obramowania przez _Wygląd > Okna > Wyłącz przerwy_ w menu Omarchy lub za pomocą `Super + Shift + Backspace`. Pozostaną wyłączone, dopóki ich ponownie nie włączysz.

### Ułatwianie widoczności

Omarchy ma kilka ustawień na wypadek, gdy ekran jest trudny do odczytania lub zbyt przeładowany:

- **Powiększ cały ekran.** `Super + Ctrl + Z` przybliża miejsce, w którym znajduje się wskaźnik, a widok podąża za wskaźnikiem podczas jego przesuwania. Naciśnij ponownie, aby przybliżyć bardziej, a `Super + Ctrl + Alt + Z`, aby wrócić do pierwotnego widoku.
- **Większy tekst wszędzie.** Panel wyświetlania na górnym pasku ma ustawienie rozmiaru tekstu, które skaluje tekst w menu i panelach Omarchy, w aplikacjach oraz w terminalach, bez powiększania wszystkiego innego. Polecenie `omarchy display text size 16` robi to z terminala, a `omarchy display text size reset` przywraca poprzednie ustawienie.
- **Wszystko większe.** `Super + /` zwiększa skalowanie ekranu, a `Super + Alt + /` je zmniejsza. Zobacz [monitory](34-monitors.md).
- **Bez ruchu.** Opcja _Wygląd > Wyłącz animacje_ w menu Omarchy wyłącza animacje, rozmycie i cienie.
- **Nieprzezroczyste okna.** Opcja _Wygląd > Okna > Krycie > Nieprzezroczyste_ sprawia, że nic nie prześwituje zza tego, co czytasz.
- **Dyktowanie zamiast pisania.** Przytrzymaj `Right Alt` i mów. Zobacz [dyktowanie](15-text-extraction-dictation.md).

Omarchy nie zawiera czytnika ekranu, klawiatury ekranowej ani klawiszy trwałych.

### Język i region

Omarchy obsługuje 50 języków, ten sam zestaw co omarchy.org, a domyślnym jest angielski. Aby go zmienić, otwórz menu Omarchy i przejdź do _Konfiguracja > Region > Język_ lub uruchom `omarchy language <code>` w terminalu (`omarchy language list` pokazuje kody). Menu, pulpit i powiadomienia Omarchy zmieniają język natychmiast, a każda aplikacja otwarta później również go przejmuje. Aplikacje, które były już otwarte, zmienią język po ich ponownym uruchomieniu.

![Menu Omarchy przełączające się między angielskim, katalońskim, greckim, polskim i syngaleskim](images/language-menu.webp)

Aby zachować język, ale zapisywać daty, godziny, liczby, kwoty, jednostki i rozmiary papieru tak, jak robi się to w innym regionie (na przykład angielski z europejskimi datami i zegarem 24-godzinnym), wybierz region w _Konfiguracja > Region > Formaty_, gdzie każda opcja pokazuje przykład, lub uruchom `omarchy region formats <code>` (`omarchy region formats list` pokazuje kody). Opcja _Takie same jak język_ przywraca formaty właściwe dla języka. Podobnie jak zmiana języka, zmiana ta dotyczy aplikacji otwieranych później.

Omarchy występuje w dwóch edycjach. Edycja chińska zawiera chińskie serwery lustrzane Omarchy (serwery, z których pobierane są aktualizacje) oraz aplikacje działające w Chinach kontynentalnych zamiast zablokowanych, wraz z ich skrótami klawiszowymi. Edycja globalna to cała reszta. Instalator wybiera edycję chińską na podstawie strefy czasowej Chin kontynentalnych.

Aby ją zmienić, wybierz _Chiny_ lub _Globalna_ w _Konfiguracja > Region > Edycja_ albo uruchom `omarchy region set cn` lub `omarchy region set global`. Spowoduje to dodanie aplikacji i skrótów klawiszowych danej edycji oraz natychmiastową aktualizację systemu z jej serwerów lustrzanych; narzędzia deweloperskie, takie jak npm, pip i Go, zostaną dostosowane po następnym ponownym uruchomieniu.
