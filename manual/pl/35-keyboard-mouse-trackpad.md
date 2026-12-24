# Klawiatura, mysz, trackpad

Układy klawiatury i języki wprowadzania wybierasz w menu Omarchy (`Super + Space`), w sekcji _Setup > Keyboard_. Wszystko bardziej szczegółowe, jak szybkość powtarzania klawiszy, czułość wskaźnika, naturalne przewijanie i gesty trackpada, ustawisz w sekcji _Setup > Input_, która otwiera ustawienia wprowadzania w Twoim edytorze. Wszystko, co tam ustawisz, zastępuje ustawienia domyślne Omarchy.

## Układy klawiatury

Wybierz układy, na których piszesz, na przykład angielski i francuski, w sekcji _Setup > Keyboard > Layouts_. Dostępne opcje są takie same jak te, które oferował instalator. Jeśli masz więcej niż jeden, naciskaj `Super + I`, aby przechodzić między nimi, i `Super + Shift + I`, aby wracać, albo skorzystaj ze wskaźnika klawiatury, który pojawia się po prawej stronie górnego paska.

## Dostrajanie klawiatury, myszy i trackpada

Hyprland pozwala skonfigurować wszystkie urządzenia wejściowe z dużą szczegółowością. Możesz zmienić powtarzanie klawiszy na naddźwiękowo szybkie albo ustawić naturalne przewijanie na trackpadzie. Oto przykład tego, co wpisać w sekcji _Setup > Input_:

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

CapsLock działa jak zwykły Caps Lock, a `Shift + CapsLock` to klawisz compose, czyli klawisz, który uruchamia [szybkie emoji](10-hotkeys.md#quick-emojis) i [inne uzupełnienia](10-hotkeys.md#quick-completions). Jeśli wolisz mieć klawisz compose gdzie indziej, zamień `omarchy:shift_caps_compose` w `kb_options`. Na przykład tak przeniesiesz klawisz compose na Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Używanie Alt jako Super

Na niektórych klawiaturach używanie klawisza Windows lub Cmd jako Super jest niewygodne. Możesz zamienić go z Alt za pomocą tej zmiany:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Klawisze funkcyjne

Górny rząd klawiatury laptopa domyślnie wysyła klawisze multimedialne (głośność, jasność itd.), a przytrzymanie `Fn` daje F1-F12. `Fn + Esc` blokuje to w odwrotnej konfiguracji, dopóki nie naciśniesz tej kombinacji ponownie.

Większość klawiatur sama zapamiętuje tę blokadę. Laptopy ASUS i klawiatury w stylu Apple zostawiają to Linuxowi, który przy każdym uruchomieniu ustawia je na klawiszach multimedialnych. Aby zamiast tego zaczynały od F1-F12, uruchom `omarchy device keyboard toprow fnkeys` (a `omarchy device keyboard toprow mediakeys`, aby wrócić). Na niektórych laptopach zmiana zaczyna działać po ponownym uruchomieniu. Komputery Mac z Apple Silicon zachowują własne ustawienie.

## Gesty trackpada

Przeciągaj palcami po trackpadzie, aby poruszać się po pulpicie:

| Gest | Akcja |
| --- | --- |
| Trzy palce w lewo / w prawo | Poprzedni / następny obszar roboczy, w tym puste |
| Trzy palce w górę | Przełączenie konsoli AI |
| Trzy palce w dół | Otwarcie menu Omarchy |
| Cztery palce w lewo / w prawo | Przeniesienie aktywnego okna do poprzedniego / następnego obszaru roboczego |
| Cztery palce w dół | Przełączenie trybu pełnoekranowego |

Aby zmienić jeden z nich, najpierw wyłącz go w sekcji _Setup > Input_, a dopiero potem dodaj własny [gest trackpada](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), ponieważ Hyprland nie przyjmie dwóch gestów dla tej samej liczby palców i tego samego kierunku:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Aby wyłączyć wszystkie gesty Omarchy, ustaw `omarchy_default_gestures = false` w pobliżu początku pliku `~/.config/hypr/hyprland.lua`, zanim wczytają się ustawienia domyślne Omarchy.

Na laptopach Dell XPS z haptycznym touchpadem możesz też ustawić siłę kliknięcia na niską, średnią lub wysoką w sekcji _Trigger > Hardware > Touchpad Haptics_.

## Pisanie po chińsku, japońsku i koreańsku

W tych językach pisze się za pomocą metody wprowadzania: na zwykłej klawiaturze wpisujesz dźwięki lub pociągnięcia, a metoda wprowadzania zamienia je w znaki. Omarchy konfiguruje ją za Ciebie i daje każdemu językowi te same skróty przełączania.

### Konfiguracja

Podczas instalacji wybierz japoński, koreański, chiński (uproszczony, Pinyin), Tajwan (Zhuyin) lub Hongkong (Cangjie), gdy instalator zapyta o klawiaturę. Omarchy automatycznie skonfiguruje klawiaturę i pasującą metodę wprowadzania, także podczas konfiguracji przy pierwszym uruchomieniu w trybie offline.

| Wybór w instalatorze | Metoda wprowadzania |
| --- | --- |
| Japoński | Mozc |
| Japoński (klawiatura US) | Mozc z amerykańskim układem klawiatury |
| Koreański | Standardowy dwuzestawowy Hangul |
| Chiński (uproszczony, Pinyin) | Pinyin |
| Tajwan (Zhuyin) | Chewing, w standardowym układzie Zhuyin |
| Hongkong (Cangjie) | Cangjie, z hongkońskimi formami znaków |

Po instalacji dodawaj lub usuwaj metody wprowadzania w sekcji _Setup > Keyboard > Input Methods_. Podobnie jak _Layouts_, selektor otwiera się w menu Omarchy z zaznaczonymi bieżącymi wyborami. Kliknij lub naciśnij `Enter`, aby przełączyć wybór, a każda zmiana obowiązuje od razu. Odznaczenie metody wprowadzania usuwa ją z cyklu bez odinstalowywania jej, a układ klawiatury pozostaje dostępny.

Wybranie języka wprowadzania nie zmienia języka pulpitu. I odwrotnie, wybranie japońskiego, koreańskiego lub chińskiego w sekcji _Setup > Region > Language_ dodaje jego metodę wprowadzania, gdy nie masz jeszcze żadnej.

### Przełączanie podczas pisania

Pisanie zaczyna się w trybie łacińskim.

| Klawisz | Co robi |
| --- | --- |
| `Super + I` | Przechodzi do następnej metody wprowadzania lub następnego układu klawiatury |
| `Super + Shift + I` | Przechodzi wstecz, więc przy trzech skonfigurowanych możesz poruszać się między dwoma sąsiadami |
| Naciśnięcie samego `Shift` | Wychodzi z metody wprowadzania takiej jak Pinyin do liter łacińskich i wraca przy następnym naciśnięciu, tak jak działają Sogou, Microsoft Pinyin i macOS. `Shift` plus litera nadal wpisuje wielką literę. |
| 全角/半角 (klawiatury japońskie) | Przełącza wprowadzanie japońskie |
| 変換 / 無変換 (klawiatury japońskie) | Włącza / wyłącza wprowadzanie japońskie |
| 한/영 (koreański) | Włącza i wyłącza Hangul |
| 한자 (koreański) | Konwertuje na Hanja |

W przypadku koreańskiego 한/영 i 한자 działają niezależnie od tego, czy Twoja klawiatura ma dedykowane klawisze, czy wysyła za nie Right Alt i Right Ctrl, jak w wielu laptopach. Dlatego Right Alt i Right Ctrl nie są tam zwykłymi modyfikatorami, a dyktowanie przełącza się zamiast tego za pomocą `Alt + Space`.

Wskaźnik klawiatury pojawia się po prawej stronie górnego paska, gdy masz więcej niż jeden układ klawiatury lub metodę wprowadzania. Kliknij go, aby przełączać języki wprowadzania; dla japońskiego wyświetla あ dla hiragany. Jeśli masz też wiele układów klawiatury, kliknij wskaźnik prawym przyciskiem myszy, aby przechodzić między nimi.

Aby wybrać spośród japońskich wariantów znaków, przełącz na japoński, wpisz słowo takie jak `nihongo`, a następnie naciśnij `Space` dwa razy. Naciśnij `Enter`, aby zaakceptować wybór.

### Warto wiedzieć

- Klawisze Hangul, Zhuyin i Cangjie pozostają w standardowych pozycjach, nawet gdy piszesz litery łacińskie w układzie Dvorak, Colemak lub AZERTY. Jeśli u Ciebie tak nie jest, bo dodałeś Hangul lub Chewing w starszej wersji Omarchy, odznacz i ponownie zaznacz tę metodę w sekcji _Setup > Keyboard > Input Methods_, aby przenieść jej klawisze we właściwe miejsca. Omarchy nie rusza silnika, na którym już piszesz.
- `Ctrl + Space` pozostaje dostępne dla Tmux i Herdr, a `Shift + CapsLock` pozostaje klawiszem compose.
- `Super + I` działa obok wszystkich klawiszy przełączania Fcitx, których już używasz, a Twoje własne klawisze przełączania zostają zachowane. Możesz zastąpić ten skrót w sekcji _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy i Array są w tym samym pakiecie co Cangjie i pojawiają się w selektorze _Input Methods_.
- Metody wprowadzania i klawisz compose działają w oparciu o usługę [Fcitx5](https://fcitx-im.org/), która już działa w każdej sesji. Aby ustawić alternatywne układy lub klawisze silników, zainstaluj jej narzędzie ustawień za pomocą `omarchy pkg add fcitx5-configtool` i uruchom je z terminala.

### Z terminala

`omarchy setup keyboard` i `omarchy setup input` otwierają te same selektory co menu. Aby dodać jeden język bezpośrednio, użyj `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` lub `cangjie5`.
