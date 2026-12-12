# Monitory

Prawie wszystko, co dotyczy Twoich ekranów, ustawia się w jednym miejscu: w panelu wyświetlania na górnym pasku, który otwierasz, klikając ikonę wyświetlania lub naciskając `Super + Ctrl + D`. Ustawia on skalę, jasność, rozdzielczość, częstotliwość odświeżania, obrót i położenie każdego monitora, a także rozmiar tekstu dla całego pulpitu. Ten rozdział opisuje panel, powiązane z nim skróty klawiszowe oraz plik konfiguracyjny do tych kilku rzeczy, których panel nie obejmuje.

![Panel wyświetlania ze suwakiem rozmiaru tekstu, przyciskami skali od 1x do 4x i układem dwóch monitorów](images/monitors-display-panel.webp)

### Skalowanie

Skala określa, jak duże jest wszystko rysowane. Omarchy pozwala Hyprland dobrać skalę dla każdego monitora, więc wyświetlacz o mniejszej gęstości nie jest zmuszany do 2x. Jeśli ten dobór nie przypadł Ci do gustu, powiedzmy na 27" lub 32" 4K, zmień ją:

- Wybierz skalę w panelu wyświetlania (`Super + Ctrl + D`) albo
- Przechodź przez główne skale (1x, 1.25x, 1.6x, 2x, 3x, 4x) za pomocą `Super + /`, aby pójść wyżej, i `Super + Alt + /`, aby pójść niżej.

Tak czy inaczej zmiana dotyczy tylko monitora, na którym masz fokus, więc ekran laptopa i wyświetlacz zewnętrzny mogą mieć każdy własną skalę.

Twoje wybory w panelu są zapisywane dla danego monitora fizycznego w `~/.local/state/omarchy/monitors/settings`, więc przetrwają ponowne uruchomienie i podążają za monitorem do dowolnego portu lub stacji dokującej, do której podłączysz go następnym razem.

#### Gdy niektóre aplikacje wychodzą za duże

Aplikacje GTK i X11 są wyjątkiem od skalowania dla poszczególnych monitorów. Dzielą one jedną skalę dla wszystkich ekranów, ustawianą przez zmienną środowiskową o nazwie `GDK_SCALE`, i początkowo są rysowane dla wyświetlacza 2x, dopóki nie wybierzesz skali w panelu wyświetlania. Dlatego na wyświetlaczu 1080p lub 1440p mogą wychodzić za duże.

Rozwiązaniem jest wybrać 1x dla tego monitora w panelu, a następnie zamknąć i ponownie otworzyć te za duże aplikacje, ponieważ zmiana dociera tylko do aplikacji uruchomionych po niej. (Możesz zamknąć wszystkie okna jednocześnie za pomocą `Ctrl + Alt + Del`!)

Gdy już wybierzesz skalę, `GDK_SCALE` podąża za monitorem o najniższej skali, więc przy dwóch różnych ekranach aplikacje te wychodzą nieco za małe na gęstszym z nich, zamiast za duże na drugim.

### Powiększanie lub pomniejszanie tekstu

Skalowanie monitora zmienia rozmiar wszystkiego. Jeśli chcesz tylko większy lub mniejszy _tekst_, użyj suwaka rozmiaru tekstu w panelu wyświetlania albo polecenia, które za nim stoi:

```
omarchy display text size 14
```

Przyjmuje ono rozmiar w pikselach od 9 do 20 i przesuwa razem powłokę Omarchy, aplikacje GTK i Twój terminal, więc cały pulpit zachowuje proporcje. Uruchom je bez argumentu, aby zobaczyć, gdzie jesteś, oraz `omarchy display text size reset`, aby wrócić do ustawienia domyślnego. Foot jest jedynym maruderem: nie ma sposobu na ponowne wczytanie swojej konfiguracji, więc uruchomione terminale zachowują stary rozmiar, dopóki nie otworzysz nowego.

### Sterowanie jasnością

Jasnością monitora steruje się dedykowanymi klawiszami funkcyjnymi do zwiększania/zmniejszania jasności. Przytrzymaj `Shift`, naciskając je, aby przejść do maksymalnej lub minimalnej jasności. Klawisze sterują wyświetlaczem, na którym masz fokus, więc monitory zewnętrzne obsługujące DDC/CI (standard sterowania monitorem przez jego kabel) są regulowane w taki sam sposób jak ekran laptopa.

### Rozszerzanie i dublowanie ekranów laptopa

Gdy podłączysz zewnętrzny ekran do laptopa, wyświetlacz jest automatycznie rozszerzany. Możesz zmienić to na dublowanie za pomocą _Extend_ | _Mirror_ w panelu wyświetlania, _Trigger > Hardware_ w menu Omarchy albo `Super + Ctrl + Alt + Delete`. Jest to szczególnie pomocne, jeśli tym zewnętrznym ekranem jest projektor i chcesz coś pokazać w trakcie pracy.

Gdy rozszerzasz, zamknięcie pokrywy laptopa automatycznie wyłącza ekran wewnętrzny, a otwarcie pokrywy włącza go z powrotem. Możesz też sterować tym ręcznie za pomocą _Trigger > Hardware_ w menu Omarchy albo `Super + Ctrl + Delete`.

To, co robi zamknięcie pokrywy, zależy od zasilania i ekranów:

| Sytuacja | Zamknięcie pokrywy |
| --- | --- |
| Podłączony do zasilania, podłączony ekran zewnętrzny | Laptop pozostaje obudzony, nawet jeśli ekran zewnętrzny na chwilę się odłączy |
| Podłączony do zasilania, brak ekranu zewnętrznego | Laptop się blokuje, ale nie usypia |
| Na baterii | Laptop zawiesza się jak zwykle |

### Rozmieszczanie wielu ekranów

Panel wyświetlania rysuje Twoje ekrany tam, gdzie się znajdują: przeciągnij jeden przy boku drugiego, aby przenieść go tam, a układ jest zapisywany wraz z pozostałymi ustawieniami każdego monitora.

Do wszystkiego, czego panel nie obejmuje, dodaj wpisy `hl.monitor` do `~/.config/hypr/monitors.lua`. Plik zawiera zakomentowane przykłady utrzymywania monitora wyłączonego, trybów, których panel nie oferuje, koloru 10-bitowego i zmiennej częstotliwości odświeżania, a [dokumentacja monitorów Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) ma resztę. Możesz też sprawdzić [Hyprmon](https://github.com/erans/hyprmon/), jeśli chcesz TUI, które pomoże Ci w pozycjonowaniu wielu ekranów.

Omarchy nigdy nie edytuje `monitors.lua`, a wybory dokonane w panelu mają pierwszeństwo przed każdą regułą dla tego samego monitora zawartą w tym pliku. Jeśli wolisz ustawiać swoje monitory w całości w tym pliku, dodaj do niego `omarchy_monitor_panel_settings = false`, a zmiany panelu będą trwały tylko do ponownego wczytania Hyprland.

### Przechodzenie między ekranami

Klawisze strzałek działają między monitorami, które mają wspólną krawędź w Twoim układzie. Ekrany, które stykają się tylko rogiem albo mają między sobą przerwę, nie są sąsiadami, więc użyj `Ctrl + Alt + Tab`, aby przejść między nimi.

| Skrót klawiszowy | Między monitorami |
| --- | --- |
| `Super + Arrow` | Przenosi fokus na monitor po tej stronie, gdy w tym kierunku nie ma już żadnego okna |
| `Super + Shift + Arrow` | Zamienia się z oknem na monitorze po tej stronie |
| `Super + Alt + Arrow` | Przenosi okno do grupy na monitorze po tej stronie |
| `Super + Shift + Ctrl + Arrow` | Przenosi okno na monitor po tej stronie, na obszar roboczy, który on pokazuje |
| `Super + Shift + Alt + Arrow` | Przenosi obszar roboczy na monitor po tej stronie, zachowując jego numer, jeśli jest wolny |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Przenosi fokus na następny lub poprzedni monitor, niezależnie od układu |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Pozostają na monitorze, na którym jesteś |

### Obszary robocze na każdym monitorze

Każdy monitor ma własne obszary robocze od 1 do 10, więc `Super + 1` zawsze oznacza pierwszy obszar roboczy monitora, na którym jesteś.

Reszta jest Ci potrzebna tylko wtedy, gdy piszesz [reguły obszarów roboczych](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland lub reguły okien dla konkretnego monitora. Za kulisami Hyprland nadal numeruje obszary robocze na wszystkich monitorach: Twój ekran laptopa (lub pierwszy monitor) dostaje 1–10, następny monitor 11–20 i tak dalej, a każdy monitor zachowuje swój blok przy każdym podłączeniu. Używaj tych numerów w swoich regułach, więc obszar roboczy 12 to drugi obszar roboczy Twojego drugiego monitora. `~/.local/state/omarchy/monitors/workspaces` zawiera listę, który blok ma każdy monitor.

### Wyświetlacze Apple

Jeśli używasz wyświetlacza Apple, zwykłe klawisze jasności na klawiaturze również działają automatycznie, gdy masz na nim fokus. Odbywa się to za pomocą polecenia `asdcontrol`.

Na maszynach Intel podłączaj się do wyświetlaczy Apple za pomocą zwykłego kabla Thunderbolt. Na innych maszynach bez Thunderbolt zazwyczaj będziesz musiał użyć [kabla DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), aby to zadziałało. Ten kabel sprawia również, że głośniki i kamera internetowa Studio Display działają niezawodnie.

Jeśli używasz wyświetlacza Apple 6K XDR, możesz zobaczyć widmowy ekran na swojej liście `hyprctl monitors`. Możesz to wyłączyć czymś w rodzaju `hl.monitor({ output = "DP-2", disabled = true })` w `~/.config/hypr/monitors.lua`.

### Jaki monitor kupić

Omarchy jest najlepszy na wyświetlaczu klasy retina obsługującym 2x. To jest to, czego potrzebujesz, aby uzyskać te ładne, ostre fonty programistyczne, i to pod to zoptymalizowana jest prawie cała reszta nowych laptopów premium z ekranami o wysokiej rozdzielczości. Na desktopie oznacza to 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) albo 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
