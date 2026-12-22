# Monitory

Prawie wszystko, co dotyczy Twoich ekranów, ustawia się w jednym miejscu: w panelu wyświetlania na górnym pasku, który otworzysz, klikając ikonę wyświetlacza lub naciskając `Super + Ctrl + D`. Ustawia on skalę, jasność, rozdzielczość, częstotliwość odświeżania, orientację i położenie każdego monitora, a także rozmiar tekstu dla całego pulpitu. Ten rozdział opisuje panel, powiązane z nim skróty klawiszowe oraz plik konfiguracyjny dla tych kilku rzeczy, do których panel nie sięga.

![Panel wyświetlania z suwakiem rozmiaru tekstu, przyciskami skali od 1x do 4x i układem dwóch monitorów](images/monitors-display-panel.webp)

### Skalowanie

Skala określa, jak duże jest wszystko rysowane na ekranie. Omarchy pozwala, aby Hyprland wybrał skalę dla każdego monitora, więc wyświetlacz o niższej gęstości pikseli nie jest zmuszany do 2x. Jeśli ten wybór Ci nie odpowiada, na przykład na 27" lub 32" 4K, zmień go:

- Wybierz skalę w panelu wyświetlania (`Super + Ctrl + D`) albo
- Przechodź po głównych skalach (1x, 1.25x, 1.6x, 2x, 3x, 4x) za pomocą `Super + /`, aby przejść wyżej, i `Super + Alt + /`, aby przejść niżej.

Tak czy inaczej zmiana dotyczy tylko monitora, na którym masz fokus, więc ekran laptopa i zewnętrzny wyświetlacz mogą mieć każdy własną skalę.

Twoje wybory w panelu są zapisywane dla każdego fizycznego monitora w `~/.local/state/omarchy/monitors/settings`, więc przetrwają ponowne uruchomienie i podążą za monitorem do dowolnego portu lub stacji dokującej, do której podłączysz go następnym razem.

#### Kiedy niektóre aplikacje są wyświetlane w zbyt dużym rozmiarze

Aplikacje GTK i X11 są wyjątkiem od skalowania per monitor. Dzielą jedną skalę dla wszystkich ekranów, ustawianą przez zmienną środowiskową o nazwie `GDK_SCALE`, i na początku są rysowane dla wyświetlacza 2x, dopóki nie wybierzesz skali w panelu wyświetlania. Na wyświetlaczu 1080p lub 1440p mogą więc wychodzić za duże.

Rozwiązaniem jest wybranie dla tego monitora 1x w panelu, a następnie zamknięcie i ponowne otwarcie za dużych aplikacji, ponieważ zmiana dociera tylko do aplikacji uruchomionych po niej. (Możesz zamknąć wszystkie okna naraz za pomocą `Ctrl + Alt + Del`!)

Gdy już wybierzesz skalę, `GDK_SCALE` podąża za monitorem o najniższej skali, więc przy dwóch różnych ekranach te aplikacje wyjdą trochę za małe na gęstszym z nich, zamiast za duże na drugim.

### Powiększanie lub pomniejszanie tekstu

Skalowanie monitora zmienia rozmiar wszystkiego. Jeśli chcesz tylko większy lub mniejszy _tekst_, użyj suwaka rozmiaru tekstu w panelu wyświetlania albo polecenia, które za nim stoi:

```
omarchy display text size 14
```

Przyjmuje ono rozmiar w pikselach od 9 do 20 i przesuwa razem powłokę Omarchy, aplikacje GTK i Twój terminal, więc cały pulpit zachowuje proporcje. Uruchom je bez argumentu, aby zobaczyć, na czym stoisz, oraz `omarchy display text size reset`, aby wrócić do wartości domyślnej. Foot to jedyny maruder: nie ma sposobu na ponowne wczytanie swojej konfiguracji, więc uruchomione terminale zachowują stary rozmiar, dopóki nie otworzysz nowego.

### Sterowanie jasnością

Jasnością monitora steruje się dedykowanymi klawiszami funkcyjnymi jasności w górę / w dół. Przytrzymaj `Shift` podczas ich naciskania, aby przejść do maksymalnej lub minimalnej jasności. Klawisze sterują wyświetlaczem, na którym masz fokus, więc monitory zewnętrzne reguluje się tak samo jak ekran laptopa, albo przez podświetlenie jądra, które monitor udostępnia, albo przez DDC/CI (standard sterowania monitorem przez jego kabel).

### Rozszerzanie i dublowanie ekranów laptopa

Gdy podłączasz zewnętrzny ekran do laptopa, wyświetlacz jest automatycznie rozszerzany. Możesz zmienić to na dublowanie za pomocą _Extend_ | _Mirror_ w panelu wyświetlania, _Trigger > Hardware_ w menu Omarchy lub `Super + Ctrl + Alt + Delete`. Jest to szczególnie pomocne, jeśli ten zewnętrzny ekran to projektor i chcesz coś pokazać podczas pracy.

Gdy rozszerzasz, zamknięcie pokrywy laptopa automatycznie wyłącza wewnętrzny ekran, a otwarcie pokrywy włącza go z powrotem. Możesz też sterować tym ręcznie za pomocą _Trigger > Hardware_ w menu Omarchy lub `Super + Ctrl + Delete`.

To, co robi zamknięcie pokrywy, zależy od zasilania i ekranów:

| Sytuacja | Zamknięcie pokrywy |
| --- | --- |
| Podłączony do zasilania, podłączony zewnętrzny ekran | Laptop pozostaje obudzony, nawet jeśli zewnętrzny ekran na chwilę się odłączy |
| Podłączony do zasilania, brak zewnętrznego ekranu | Laptop się blokuje, ale nie zasypia |
| Na baterii | Laptop jak zwykle przechodzi w stan wstrzymania |

### Rozmieszczanie wielu ekranów

Panel wyświetlania rysuje Twoje ekrany tam, gdzie się znajdują: przeciągnij jeden do boku drugiego, aby przenieść go tam, a układ zostanie zapisany razem z pozostałymi ustawieniami każdego monitora.

W przypadku wszystkiego, czego panel nie obejmuje, dodaj wpisy `hl.monitor` do `~/.config/hypr/monitors.lua`. Plik jest dostarczany z zakomentowanymi przykładami trzymania monitora wyłączonego, trybów, których panel nie oferuje, koloru 10-bitowego i zmiennej częstotliwości odświeżania, a [dokumentacja monitorów Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) zawiera resztę. Możesz też sprawdzić [Hyprmon](https://github.com/erans/hyprmon/), jeśli chcesz TUI, które pomoże Ci w pozycjonowaniu wielu ekranów.

Omarchy nigdy nie edytuje `monitors.lua`, a wybory dokonane w panelu mają pierwszeństwo przed każdą regułą dla tego samego monitora w tym pliku. Jeśli wolisz ustawiać monitory w całości w tym pliku, dodaj do niego `omarchy_monitor_panel_settings = false`, a zmiany panelu będą obowiązywać tylko do czasu ponownego wczytania Hyprland.

### Przechodzenie między ekranami

Klawisze strzałek działają między monitorami, które dzielą krawędź w Twoim układzie. Ekrany, które stykają się tylko rogiem albo mają między sobą przerwę, nie są sąsiadami, więc aby przejść między nimi, użyj `Ctrl + Alt + Tab`.

| Skrót klawiszowy | Między monitorami |
| --- | --- |
| `Super + Arrow` | Przenosi fokus na monitor po tej stronie, gdy w tym kierunku nie ma już żadnego okna |
| `Super + Shift + Arrow` | Zamienia się z oknem na monitorze po tej stronie |
| `Super + Alt + Arrow` | Przenosi okno do grupy na monitorze po tej stronie |
| `Super + Shift + Ctrl + Arrow` | Przenosi okno na monitor po tej stronie, na przestrzeń roboczą, którą on pokazuje |
| `Super + Shift + Alt + Arrow` | Przenosi przestrzeń roboczą na monitor po tej stronie, zachowując jej numer, jeśli jest wolny |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Przenosi fokus na następny lub poprzedni monitor, niezależnie od układu |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Pozostają na monitorze, na którym jesteś |

### Przestrzenie robocze na każdym monitorze

Każdy monitor ma własne przestrzenie robocze od 1 do 10, więc `Super + 1` zawsze oznacza pierwszą przestrzeń roboczą monitora, na którym jesteś.

Reszta tego jest Ci potrzebna tylko wtedy, gdy piszesz [reguły przestrzeni roboczych](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland lub reguły okien dla konkretnego monitora. Za kulisami Hyprland wciąż numeruje przestrzenie robocze we wszystkich monitorach: ekran Twojego laptopa (lub pierwszy monitor) dostaje 1–10, następny monitor 11–20 i tak dalej, a każdy monitor zachowuje swój blok przy każdym podłączeniu. Używaj tych numerów w swoich regułach, więc przestrzeń robocza 12 to druga przestrzeń robocza Twojego drugiego monitora. `~/.local/state/omarchy/monitors/workspaces` wymienia, jaki blok ma każdy monitor.

### Wyświetlacze Apple

Jeśli używasz wyświetlacza Apple, zwykłe klawisze jasności na klawiaturze również działają automatycznie, gdy masz na nim fokus. Odbywa się to przez podświetlenie jądra, gdy wyświetlacz takie udostępnia, a w przeciwnym razie przez polecenie `asdcontrol`.

Na maszynach Intel podłączaj się do wyświetlaczy Apple zwykłym kablem Thunderbolt. Na innych maszynach bez Thunderbolt zwykle będziesz musiał użyć [kabla DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), aby to zadziałało. Ten kabel sprawia też, że głośniki i kamera internetowa Studio Display działają niezawodnie.

Jeśli używasz wyświetlacza Apple 6K XDR, możesz zobaczyć widmowy ekran na liście `hyprctl monitors`. Możesz to wyłączyć czymś w rodzaju `hl.monitor({ output = "DP-2", disabled = true })` w `~/.config/hypr/monitors.lua`.

### Jaki monitor kupić

Omarchy jest w najlepszej formie na wyświetlaczu klasy retina z obsługą 2x. To właśnie tego potrzebujesz, aby uzyskać te ładne, ostre fonty programistyczne, i to właśnie pod to zoptymalizowane są prawie wszystkie nowe laptopy premium z ekranami o wysokiej rozdzielczości. Na pulpicie oznacza to 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) lub 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
