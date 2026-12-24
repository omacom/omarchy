# Klawiatura, mysz i touchpad

Układy klawiatury i języki wprowadzania wybierasz z menu Omarchy (`Super + Space`), w sekcji _Setup > Keyboard_. Wszystko bardziej szczegółowe, takie jak szybkość powtarzania klawiszy, czułość wskaźnika, naturalne przewijanie i gesty touchpada, ustawisz w _Setup > Input_, które otwiera ustawienia wprowadzania w Twoim edytorze. Wszystko, co tam ustawisz, zastępuje ustawienia domyślne Omarchy.

## Układy klawiatury

Wybierz układy, na których piszesz, takie jak angielski i francuski, w _Setup > Keyboard > Keyboard Inputs_. Dostępne opcje są takie same jak te oferowane przez instalator. Jeśli masz więcej niż jeden, naciśnij `Super + I`, aby przechodzić między nimi, a `Super + Shift + I`, aby wracać, albo użyj wskaźnika klawiatury, który pojawia się po prawej stronie górnego paska.

## Dostrajanie klawiatury, myszy i touchpada

Hyprland pozwala szczegółowo skonfigurować wszystkie urządzenia wejściowe. Możesz ustawić powtarzanie klawiszy na naddźwiękowo szybkie albo sprawić, by touchpad używał naturalnego przewijania. Oto przykład tego, co wpisać w _Setup > Input_:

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

Możesz [zobaczyć wszystkie opcje wprowadzania](https://wiki.hypr.land/Configuring/Basics/Variables/#input) na wiki Hyprland.

### Klawisz compose

CapsLock działa jak zwykły Caps Lock, a `Shift + CapsLock` to klawisz compose, klawisz rozpoczynający [szybkie emoji](10-hotkeys.md#quick-emojis) i [inne uzupełnienia](10-hotkeys.md#quick-completions). Jeśli wolisz mieć klawisz compose gdzie indziej, zastąp `omarchy:shift_caps_compose` w `kb_options`. Na przykład poniższy kod przenosi klawisz compose na Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Używanie Alt jako Super

Na niektórych klawiaturach używanie klawisza Windows lub Cmd jako Super nie jest wygodne. Możesz zamienić go z Alt, wprowadzając następującą zmianę:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Klawisze funkcyjne

Górny rząd klawiatury laptopa domyślnie wysyła klawisze multimedialne (głośność, jasność itd.), a przytrzymanie `Fn` daje F1-F12. `Fn + Esc` blokuje to odwrotnie, dopóki ponownie go nie naciśniesz.

Większość klawiatur sama pamięta tę blokadę. Laptopy ASUS i klawiatury w stylu Apple zostawiają to Linuksowi, który przy każdym uruchomieniu ustawia je na klawisze multimedialne. Aby zamiast tego uruchamiały się na F1-F12, uruchom `omarchy device keyboard toprow fnkeys` (a `omarchy device keyboard toprow mediakeys`, aby wrócić). Na niektórych laptopach zmiana zaczyna obowiązywać po ponownym uruchomieniu. Komputery Mac z Apple Silicon zachowują własne ustawienie.

## Gesty touchpada

Przeciągnij palcem po touchpadzie, aby poruszać się po pulpicie:

| Gest | Czynność |
| --- | --- |
| Trzy palce w lewo / w prawo | Poprzedni / następny obszar roboczy, w tym puste |
| Trzy palce w górę | Przełącz konsolę AI |
| Trzy palce w dół | Otwórz menu Omarchy |
| Cztery palce w lewo / w prawo | Przenieś aktywne okno na poprzedni / następny obszar roboczy |
| Cztery palce w dół | Przełącz tryb pełnoekranowy |

Aby zmienić jeden z nich, wyłącz go w _Setup > Input_, zanim dodasz własny [gest touchpada](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), ponieważ Hyprland nie przyjmie dwóch gestów dla tych samych palców i tego samego kierunku:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Aby wyłączyć wszystkie gesty Omarchy, ustaw `omarchy_default_gestures = false` na górze pliku `~/.config/hypr/hyprland.lua`, zanim załadują się ustawienia domyślne Omarchy.

Na laptopach Dell XPS z haptycznym touchpadem możesz także ustawić siłę kliknięcia na niską, średnią lub wysoką w _Trigger > Hardware > Touchpad Haptics_.

## Pisanie po chińsku, japońsku i koreańsku

Te języki pisze się za pomocą metody wprowadzania: wpisujesz dźwięki lub kreski na zwykłej klawiaturze, a metoda wprowadzania zamienia je w znaki. Omarchy konfiguruje ją za Ciebie i zapewnia wszystkim językom te same skróty klawiszowe do przełączania.

### Konfiguracja

Podczas instalacji, gdy instalator zapyta o klawiaturę, wybierz japoński, koreański, chiński (uproszczony, Pinyin), tajwański (Zhuyin) lub hongkoński (Cangjie). Omarchy automatycznie konfiguruje klawiaturę i pasującą metodę wprowadzania, także podczas konfiguracji offline przy pierwszym uruchomieniu.

| Wybór w instalatorze | Metoda wprowadzania |
| --- | --- |
| Japoński | Mozc |
| Japoński (klawiatura US) | Mozc z układem klawiatury US |
| Koreański | Standardowy dwuzestawowy Hangul |
| Chiński (uproszczony, Pinyin) | Pinyin |
| Tajwański (Zhuyin) | Chewing, w standardowym układzie Zhuyin |
| Hongkoński (Cangjie) | Cangjie, z hongkońskimi formami znaków |

Po instalacji dodawaj lub usuwaj metody wprowadzania w _Setup > Keyboard > Input Methods_. Podobnie jak _Keyboard Inputs_, selektor otwiera się w menu Omarchy z zaznaczonymi bieżącymi wyborami. Kliknij lub naciśnij `Enter`, aby przełączyć wybór, a każda zmiana obowiązuje natychmiast. Odznaczenie metody wprowadzania usuwa ją z cyklu bez jej odinstalowywania, a układ klawiatury pozostaje dostępny.

Wybranie języka wprowadzania nie zmienia języka pulpitu. I odwrotnie, wybranie japońskiego, koreańskiego lub chińskiego w _Setup > Region > Language_ dodaje jego metodę wprowadzania, gdy nie masz jeszcze żadnej.

### Przełączanie podczas pisania

Pisanie zaczyna się w trybie łacińskim.

| Klawisz | Co robi |
| --- | --- |
| `Super + I` | Przechodzi do następnej metody wprowadzania lub układu klawiatury |
| `Super + Shift + I` | Przechodzi wstecz, więc przy trzech skonfigurowanych możesz poruszać się między dwoma sąsiadami |
| Naciśnięcie samego `Shift` | Wychodzi z metody wprowadzania, takiej jak Pinyin, do liter łacińskich i wraca przy następnym naciśnięciu, tak jak działają Sogou, Microsoft Pinyin i macOS. `Shift` plus litera nadal wpisuje wielką literę. |
| 全角/半角 (klawiatury japońskie) | Przełącza wprowadzanie japońskie |
| 変換 / 無変換 (klawiatury japońskie) | Włącza / wyłącza wprowadzanie japońskie |
| 한/영 (koreański) | Włącza i wyłącza Hangul |
| 한자 (koreański) | Konwertuje na Hanja |

W przypadku koreańskiego 한/영 i 한자 działają niezależnie od tego, czy Twoja klawiatura ma dedykowane klawisze, czy wysyła za nie Right Alt i Right Ctrl, jak robi to wiele laptopów. Dlatego Right Alt i Right Ctrl nie są tam zwykłymi modyfikatorami, a dyktowanie przełącza się zamiast tego za pomocą `Alt + Space`.

Wskaźnik klawiatury pojawia się po prawej stronie górnego paska, gdy masz więcej niż jeden układ klawiatury lub metodę wprowadzania. Kliknij go, aby przełączać języki wprowadzania; japoński wyświetla あ dla hiragany. Jeśli masz także wiele układów klawiatury, kliknij wskaźnik prawym przyciskiem myszy, aby przechodzić między nimi.

Aby wybrać spośród japońskich wariantów znaków, przełącz na japoński, wpisz słowo takie jak `nihongo`, a następnie naciśnij dwukrotnie `Space`. Naciśnij `Enter`, aby zaakceptować wybór.

### Warto wiedzieć

- Klawisze Hangul, Zhuyin i Cangjie pozostają w standardowych pozycjach, nawet gdy piszesz litery łacińskie w układzie Dvorak, Colemak lub AZERTY. Jeśli Twoje tak nie działają, ponieważ dodałeś Hangul lub Chewing w starszej wersji Omarchy, odznacz i ponownie zaznacz je w _Setup > Keyboard > Input Methods_, aby przenieść ich klawisze w to miejsce. Omarchy zostawia w spokoju silnik, na którym już piszesz.
- `Ctrl + Space` pozostaje dostępne dla Tmux i Herdr, a `Shift + CapsLock` pozostaje klawiszem compose.
- `Super + I` działa obok wszystkich klawiszy przełączania Fcitx, których już używasz, a Twoje niestandardowe klawisze przełączania są zachowywane. Możesz zmienić skrót w _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy i Array są dostarczane w tym samym pakiecie co Cangjie i pojawiają się w selektorze _Input Methods_.
- Metody wprowadzania i klawisz compose działają w usłudze [Fcitx5](https://fcitx-im.org/) już uruchomionej w każdej sesji. Aby uzyskać alternatywne układy silnika lub klawisze, zainstaluj jego narzędzie ustawień poleceniem `omarchy pkg add fcitx5-configtool` i uruchom je z terminala.

### Z terminala

`omarchy setup keyboard` i `omarchy setup input` otwierają te same selektory co menu. Aby dodać jeden język bezpośrednio, użyj `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` lub `cangjie5`.
