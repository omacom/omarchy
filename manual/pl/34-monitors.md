# Monitory

Prawie wszystko, co dotyczy Twoich ekranów, ustawia się w jednym miejscu: w panelu ekranu na górnym pasku, który otworzysz, klikając ikonę ekranu lub naciskając `Super + Ctrl + D`. Ustawisz w nim skalę, jasność, rozdzielczość, częstotliwość odświeżania, obrót i położenie każdego monitora, a także rozmiar tekstu dla całego pulpitu. Ten rozdział opisuje panel, powiązane z nim skróty klawiszowe oraz plik konfiguracyjny dla tych kilku rzeczy, których panel nie obejmuje.

![Panel ekranu ze suwakiem rozmiaru tekstu, przyciskami skali od 1x do 4x oraz układem dwóch monitorów](images/monitors-display-panel.webp)

### Skalowanie

Skala określa, jak duże jest wszystko rysowane. Omarchy pozwala Hyprland dobrać skalę dla każdego monitora, więc ekran o mniejszej gęstości pikseli nie jest zmuszany do 2x. Jeśli ten dobór Ci nie odpowiada, na przykład na 27" lub 32" 4K, zmień go:

- Wybierz skalę w panelu ekranu (`Super + Ctrl + D`) albo
- Przechodź przez najważniejsze wartości (1x, 1.25x, 1.5x, 2x, 3x, 4x) za pomocą `Super + /`, aby pójść wyżej, i `Super + Alt + /`, aby pójść niżej.

Tak czy inaczej, zmiana dotyczy tylko monitora, na którym masz fokus, więc ekran laptopa i ekran zewnętrzny mogą mieć każdy własną skalę.

Twoje wybory w panelu są zapisywane dla każdego fizycznego monitora w `~/.local/state/omarchy/monitors/settings`, więc przetrwają ponowne uruchomienie i podążą za monitorem do dowolnego portu lub stacji dokującej, do której podłączysz go następnym razem.

#### Gdy niektóre aplikacje wychodzą za duże

Aplikacje GTK i X11 są wyjątkiem od skalowania per monitor. Dzielą jedną skalę dla wszystkich ekranów, ustawianą przez zmienną środowiskową o nazwie `GDK_SCALE`, i początkowo są rysowane dla ekranu 2x, dopóki nie wybierzesz skali w panelu ekranu. Na ekranie 1080p lub 1440p mogą więc wychodzić za duże.

Rozwiązaniem jest wybranie 1x dla tego monitora w panelu, a potem zamknięcie i ponowne otwarcie za dużych aplikacji, ponieważ zmiana dociera tylko do aplikacji uruchomionych po niej. (Możesz zamknąć wszystkie okna naraz za pomocą `Ctrl + Alt + Del`!)

Gdy już wybierzesz skalę, `GDK_SCALE` podąża za monitorem o najniższej skali, więc przy dwóch różnych ekranach aplikacje te wyjdą trochę za małe na gęstszym ekranie, zamiast za duże na drugim.

### Powiększanie lub pomniejszanie tekstu

Skalowanie monitora zmienia rozmiar wszystkiego. Jeśli chcesz tylko większy lub mniejszy _tekst_, użyj suwaka rozmiaru tekstu w panelu ekranu albo polecenia, które za nim stoi:

```
omarchy display text size 14
```

Przyjmuje ono rozmiar w pikselach od 9 do 20 i przesuwa powłokę Omarchy, aplikacje GTK oraz Twój terminal razem, więc cały pulpit zachowuje proporcje. Uruchom je bez argumentu, aby zobaczyć, na czym stoisz, oraz `omarchy display text size reset`, aby wrócić do wartości domyślnej. Foot to jedyny maruder: nie ma sposobu na przeładowanie swojej konfiguracji, więc uruchomione terminale zachowają stary rozmiar, dopóki nie otworzysz nowego.

### Sterowanie jasnością

Jasnością monitora sterują dedykowane klawisze funkcyjne jasności w górę/w dół. Przytrzymaj `Shift`, naciskając je, aby przejść do maksymalnej lub minimalnej jasności. Klawisze sterują ekranem, na którym masz fokus, więc monitory zewnętrzne reguluje się tak samo jak ekran laptopa, albo przez podświetlenie jądra, które monitor udostępnia, albo przez DDC/CI (standard sterowania monitorem przez jego kabel).

### Rozszerzanie i klonowanie ekranów laptopa

Gdy podłączasz ekran zewnętrzny do laptopa, obraz jest automatycznie rozszerzany. Możesz zmienić to na klonowanie za pomocą _Extend_ | _Mirror_ w panelu ekranu, _Trigger > Hardware_ w menu Omarchy albo `Super + Ctrl + Alt + Delete`. Jest to szczególnie pomocne, jeśli tym ekranem zewnętrznym jest projektor i chcesz coś pokazać, jednocześnie pracując.

Gdy rozszerzasz obraz, zamknięcie pokrywy laptopa automatycznie wyłącza ekran wewnętrzny, a otwarcie pokrywy włącza go z powrotem. Możesz też sterować tym ręcznie za pomocą _Trigger > Hardware_ w menu Omarchy albo `Super + Ctrl + Delete`.

To, co robi zamknięcie pokrywy, zależy od zasilania i ekranów:

| Sytuacja | Zamknięcie pokrywy |
| --- | --- |
| Podłączony do zasilania, podłączony ekran zewnętrzny | Laptop pozostaje obudzony, nawet jeśli ekran zewnętrzny na chwilę się rozłączy |
| Podłączony do zasilania, brak ekranu zewnętrznego | Laptop się blokuje, ale nie zasypia |
| Na baterii | Laptop usypia się jak zwykle |

### Rozmieszczanie wielu ekranów

Panel ekranu rysuje Twoje ekrany tam, gdzie się znajdują: przeciągnij jeden do boku drugiego, aby przenieść go tam, a układ jest zapisywany wraz z pozostałymi ustawieniami każdego monitora.

Do wszystkiego, czego panel nie obejmuje, dodaj wpisy `hl.monitor` do `~/.config/hypr/monitors.lua`. Plik jest dostarczany z zakomentowanymi przykładami trzymania monitora wyłączonego, trybów, których panel nie oferuje, koloru 10-bitowego oraz zmiennej częstotliwości odświeżania, a [dokumentacja monitorów Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) zawiera resztę. Możesz też sprawdzić [Hyprmon](https://github.com/erans/hyprmon/), jeśli chcesz TUI, które pomoże Ci w pozycjonowaniu wielu ekranów.

Omarchy nigdy nie edytuje `monitors.lua`, a wybory dokonane w panelu mają pierwszeństwo przed każdą regułą dla tego samego monitora w tym pliku. Jeśli wolisz ustawiać monitory w całości w tym pliku, dodaj do niego `omarchy_monitor_panel_settings = false`, a zmiany panelu będą trwały tylko do przeładowania Hyprland.

### Przechodzenie między ekranami

Klawisze strzałek działają między monitorami, które dzielą krawędź w Twoim układzie. Ekrany, które stykają się tylko w rogu albo mają między sobą przerwę, nie są sąsiadami, więc użyj `Ctrl + Alt + Tab`, aby przejść między nimi.

| Skrót klawiszowy | Między monitorami |
| --- | --- |
| `Super + Arrow` | Przenosi fokus na monitor po tej stronie, gdy nie ma już okna w tym kierunku |
| `Super + Shift + Arrow` | Wymienia się z oknem na monitorze po tej stronie |
| `Super + Alt + Arrow` | Przenosi okno do grupy na monitorze po tej stronie |
| `Super + Shift + Ctrl + Arrow` | Przenosi okno na monitor po tej stronie, na obszar roboczy, który on pokazuje |
| `Super + Shift + Alt + Arrow` | Przenosi obszar roboczy na monitor po tej stronie, zachowując jego numer, jeśli jest wolny |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Przenosi fokus na następny lub poprzedni monitor, niezależnie od układu |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Pozostają na monitorze, na którym jesteś |

### Obszary robocze na każdym monitorze

Każdy monitor ma własne obszary robocze od 1 do 10, więc `Super + 1` zawsze oznacza pierwszy obszar roboczy monitora, na którym jesteś.

Reszty tego potrzebujesz tylko wtedy, gdy piszesz [reguły obszarów roboczych](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland lub reguły okien dla konkretnego monitora. Za kulisami Hyprland nadal numeruje obszary robocze przez wszystkie monitory: Twój ekran laptopa (lub pierwszy monitor) dostaje 1–10, następny monitor 11–20 i tak dalej, a każdy monitor zachowuje swój blok za każdym razem, gdy go podłączasz. Używaj tych numerów w swoich regułach, więc obszar roboczy 12 to drugi obszar roboczy Twojego drugiego monitora. `~/.local/state/omarchy/monitors/workspaces` wymienia, który blok ma każdy monitor.

### Ekrany Apple

Jeśli używasz ekranu Apple, zwykłe klawisze jasności na klawiaturze działają automatycznie także wtedy, gdy masz na nim fokus. Odbywa się to przez podświetlenie jądra, gdy ekran je udostępnia, a w przeciwnym razie przez polecenie `asdcontrol`.

Na maszynach Intel podłączaj się do ekranów Apple zwykłym kablem Thunderbolt. Na innych maszynach bez Thunderbolt zazwyczaj będziesz musiał użyć [kabla DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), aby to działało. Ten kabel sprawia też, że głośniki i kamera internetowa Studio Display działają niezawodnie.

Jeśli używasz ekranu Apple 6K XDR, możesz zobaczyć widmowy ekran na liście `hyprctl monitors`. Możesz to wyłączyć czymś w rodzaju `hl.monitor({ output = "DP-2", disabled = true })` w `~/.config/hypr/monitors.lua`.

### Jaki monitor kupić

Omarchy jest w najlepszej formie na ekranie klasy retina obsługującym 2x. To jest to, czego potrzebujesz, aby uzyskać te ładne, ostre czcionki programistyczne, i to pod to zoptymalizowana jest prawie cała nowa gama laptopów premium z ekranami o wysokiej rozdzielczości. Na biurku oznacza to 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) albo 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
