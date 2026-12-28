# Klawiatura, mysz, touchpad

Układy klawiatury i języki wprowadzania wybiera się z menu Omarchy (`Super + Space`), w _Konfiguracja > Klawiatura_. Wszystko bardziej szczegółowe, jak szybkość powtarzania klawiszy, czułość wskaźnika, naturalne przewijanie i gesty touchpada, ustawia się w _Konfiguracja > Sprzęt > Wprowadzanie_, co otwiera Twoje ustawienia wprowadzania w Twoim edytorze. Wszystko, co tam ustawisz, zastępuje ustawienia domyślne Omarchy.

## Układy klawiatury

Wybierz układy, na których piszesz, takie jak angielski i francuski, w _Konfiguracja > Klawiatura > Układy_. Dostępne opcje są tymi samymi, które oferował instalator. Gdy masz więcej niż jeden, naciskaj `Super + I`, aby przechodzić między nimi, a `Super + Shift + I`, aby wracać, albo użyj wskaźnika klawiatury, który pojawia się po prawej stronie górnego paska.

## Dostrajanie klawiatury, myszy i touchpada

Hyprland pozwala skonfigurować wszystkie urządzenia wejściowe z dużą szczegółowością. Możesz zmienić powtarzanie klawiszy tak, by było naddźwiękowo szybkie, albo sprawić, by touchpad używał naturalnego przewijania. Oto przykład tego, co umieścić w _Konfiguracja > Sprzęt > Wprowadzanie_:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Wszystkie opcje wprowadzania możesz [zobaczyć](https://wiki.hypr.land/Configuring/Basics/Variables/#input) na wiki Hyprland.

### Klawisz compose

CapsLock działa jak zwykły Caps Lock, a `Shift + CapsLock` to klawisz compose, klawisz, który rozpoczyna [szybkie emoji](10-hotkeys.md#quick-emojis) i [inne uzupełnienia](10-hotkeys.md#quick-completions). Jeśli wolisz mieć klawisz compose gdzie indziej, zamień `omarchy:shift_caps_compose` w `kb_options`. Ten przykład przenosi na przykład klawisz compose na Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Używanie Alt jako Super

Na niektórych klawiaturach używanie klawisza Windows lub Cmd jako Super nie jest wygodne. Możesz zamienić go z Alt, wprowadzając tę zmianę:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Klawisze funkcyjne

Górny rząd klawiatury laptopa domyślnie wysyła klawisze multimedialne (głośność, jasność itd.), a przytrzymanie `Fn` daje F1-F12. `Fn + Esc` blokuje to w drugą stronę, dopóki nie naciśniesz go ponownie.

Większość klawiatur sama pamięta tę blokadę. Laptopy ASUS i klawiatury w stylu Apple zostawiają to Linuxowi, który przy każdym uruchomieniu zaczyna je od klawiszy multimedialnych. Aby zamiast tego zaczynały od F1-F12, uruchom `omarchy device keyboard toprow fnkeys` (a `omarchy device keyboard toprow mediakeys`, aby wrócić). W niektórych laptopach zmiana zaczyna obowiązywać po ponownym uruchomieniu. Komputery Mac z Apple Silicon zachowują własne ustawienie.

## Gesty touchpada

Przesuń palcami po touchpadzie, aby poruszać się po pulpicie:

| Gest | Czynność |
| --- | --- |
| Trzy palce w lewo / w prawo | Poprzedni / następny obszar roboczy, w tym puste |
| Trzy palce w górę | Przełączanie konsoli AI |
| Trzy palce w dół | Otwieranie menu Omarchy |
| Cztery palce w lewo / w prawo | Przenoszenie aktywnego okna na poprzedni / następny obszar roboczy |
| Cztery palce w dół | Przełączanie pełnego ekranu |

Aby zmienić jeden z nich, najpierw usuń go w _Konfiguracja > Sprzęt > Wprowadzanie_, zanim dodasz własny [gest touchpada](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), ponieważ Hyprland nie przyjmie dwóch gestów na te same palce i kierunek:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Aby wyłączyć wszystkie gesty Omarchy, ustaw `omarchy_default_gestures = false` niedaleko początku pliku `~/.config/hypr/hyprland.lua`, zanim wczytają się ustawienia domyślne Omarchy.

W laptopach Dell XPS z haptycznym touchpadem możesz też ustawić siłę kliknięcia na niską, średnią lub wysoką w _Trigger > Sprzęt > Haptyka touchpada_.

## Pisanie po chińsku, japońsku i koreańsku

W tych językach pisze się za pomocą metody wprowadzania: wpisujesz dźwięki lub pociągnięcia na zwykłej klawiaturze, a metoda wprowadzania zamienia je w znaki. Omarchy konfiguruje jedną za Ciebie i daje każdemu językowi te same klawisze skrótu do przełączania.

### Konfiguracja

Podczas instalacji wybierz japoński, koreański, chiński (uproszczony, Pinyin), Tajwan (Zhuyin) lub Hongkong (Cangjie), gdy instalator zapyta o Twoją klawiaturę. Omarchy automatycznie konfiguruje klawiaturę i pasującą metodę wprowadzania, także podczas konfiguracji przy pierwszym uruchomieniu w trybie offline.

| Wybór w instalatorze | Metoda wprowadzania |
| --- | --- |
| Japoński | Mozc |
| Japoński (klawiatura US) | Mozc z układem klawiatury US |
| Koreański | Standardowy dwuzestawowy Hangul |
| Chiński (uproszczony, Pinyin) | Pinyin |
| Tajwan (Zhuyin) | Chewing, w standardowym układzie Zhuyin |
| Hongkong (Cangjie) | Cangjie, z hongkońskimi formami znaków |

Po instalacji dodawaj lub usuwaj metody wprowadzania w _Konfiguracja > Klawiatura > Metody wprowadzania_. Podobnie jak _Układy_, selektor otwiera się w menu Omarchy z zaznaczonymi bieżącymi wyborami. Kliknij albo naciśnij `Enter`, aby przełączyć wybór, a każda zmiana od razu zaczyna obowiązywać. Odznaczenie metody wprowadzania usuwa ją z cyklu bez jej odinstalowywania, a układ klawiatury pozostaje dostępny.

Wybór języka wprowadzania nie zmienia języka pulpitu. I odwrotnie, wybór japońskiego, koreańskiego lub chińskiego w _Konfiguracja > Region > Język_ dodaje jego metodę wprowadzania, gdy nie masz jeszcze żadnej.

### Przełączanie podczas pisania

Pisanie zaczyna się w trybie łacińskim.

| Klawisz | Co robi |
| --- | --- |
| `Super + I` | Przechodzi do następnej metody wprowadzania lub układu klawiatury |
| `Super + Shift + I` | Przechodzi wstecz, więc mając skonfigurowane trzy, możesz poruszać się między dwoma sąsiednimi |
| Naciśnięcie samego `Shift` | Wychodzi z metody wprowadzania, takiej jak Pinyin, do liter łacińskich i wraca przy następnym naciśnięciu, tak jak działają Sogou, Microsoft Pinyin i macOS. `Shift` plus litera nadal wpisuje wielką literę. |
| 全角/半角 (klawiatury japońskie) | Przełącza wprowadzanie japońskie |
| 変換 / 無変換 (klawiatury japońskie) | Włącza / wyłącza wprowadzanie japońskie |
| 한/영 (koreański) | Włącza i wyłącza Hangul |
| 한자 (koreański) | Konwertuje na Hanja |

W przypadku koreańskiego 한/영 i 한자 działają niezależnie od tego, czy Twoja klawiatura ma dedykowane klawisze, czy wysyła za nie Right Alt i Right Ctrl, jak robi to wiele laptopów. Dlatego Right Alt i Right Ctrl nie są tam zwykłymi modyfikatorami, a dyktowanie przełącza się zamiast tego za pomocą `Alt + Space`.

Wskaźnik klawiatury pojawia się po prawej stronie górnego paska, gdy tylko masz więcej niż jeden układ klawiatury lub metodę wprowadzania. Kliknij go, aby przełączać języki wprowadzania; japoński wyświetla あ dla hiragany. Jeśli masz też wiele układów klawiatury, kliknij wskaźnik prawym przyciskiem myszy, aby przechodzić między nimi.

Aby wybrać spośród japońskich wariantów znaków, przełącz na japoński, wpisz słowo, takie jak `nihongo`, a następnie naciśnij `Space` dwa razy. Naciśnij `Enter`, aby zaakceptować swój wybór.

### Warto wiedzieć

- Klawisze Hangul, Zhuyin i Cangjie pozostają w standardowych pozycjach, nawet gdy piszesz litery łacińskie przy użyciu Dvorak, Colemak lub AZERTY. Jeśli u Ciebie tak nie jest, ponieważ Hangul lub Chewing zostały dodane w starszej wersji Omarchy, odznacz je i zaznacz ponownie w _Konfiguracja > Klawiatura > Metody wprowadzania_, aby przenieść ich klawisze w te miejsca. Omarchy zostawia w spokoju silnik, którego już używasz do pisania.
- `Ctrl + Space` pozostaje dostępne dla Tmux i Herdr, a `Shift + CapsLock` pozostaje klawiszem compose.
- `Super + I` działa obok wszystkich klawiszy przełączania Fcitx, których już używasz, a Twoje własne klawisze przełączania są zachowywane. Klawisz skrótu możesz nadpisać w _Konfiguracja > Klawiatura > Skróty klawiszowe_.
- Quick, Boshiamy i Array są w tym samym pakiecie co Cangjie i pojawiają się w selektorze _Metody wprowadzania_.
- Metody wprowadzania i klawisz compose działają w usłudze [Fcitx5](https://fcitx-im.org/), która już działa w każdej sesji. Aby uzyskać alternatywne układy silnika lub klawisze, zainstaluj jego narzędzie do ustawień za pomocą `omarchy pkg add fcitx5-configtool` i uruchom je z terminala.

### Z terminala

`omarchy setup keyboard` i `omarchy setup input` otwierają te same selektory co menu. Aby dodać jeden język bezpośrednio, użyj `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` lub `cangjie5`.
