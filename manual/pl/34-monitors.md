# Monitory

Prawie wszystko, co dotyczy Twoich ekranów, ustawisz w jednym miejscu: panelu wyświetlania na górnym pasku, który otworzysz, klikając ikonę wyświetlania lub naciskając `Super + Ctrl + D`. Ustawisz w nim skalę, jasność, rozdzielczość, częstotliwość odświeżania, orientację i położenie każdego monitora, a także rozmiar tekstu dla całego pulpitu. Ten rozdział omawia panel, pasujące do niego skróty klawiaturowe oraz plik konfiguracyjny dla tych kilku rzeczy, których panel nie obejmuje.

![Panel wyświetlania z suwakiem rozmiaru tekstu, przyciskami skalowania od 1x do 4x oraz układem dwóch monitorów](images/monitors-display-panel.webp)

### Skalowanie

Skala określa, jak duże jest wszystko rysowane. Omarchy pozwala Hyprland wybrać skalę dla każdego monitora, więc wyświetlacz o mniejszej gęstości nie jest zmuszany do 2x. Jeśli ten wybór nie przypadnie Ci do gustu, powiedzmy przy 27" lub 32" 4K, zmień ją:

- Wybierz skalę w panelu wyświetlania (`Super + Ctrl + D`) lub
- Przechodź przez główne wartości (1x, 1.25x, 1.5x, 2x, 3x, 4x) za pomocą `Super + /`, aby przejść wyżej, i `Super + Alt + /`, aby przejść niżej.

Tak czy inaczej zmiana dotyczy tylko monitora, na którym masz fokus, więc ekran laptopa i wyświetlacz zewnętrzny mogą każdy mieć własną skalę.

Twoje wybory w panelu są zapisywane dla fizycznego monitora w `~/.local/state/omarchy/monitors/settings`, więc przetrwają ponowne uruchomienie i podążają za monitorem do dowolnego portu lub stacji dokującej, do której zostanie podłączony następnym razem.

#### Kiedy niektóre aplikacje wychodzą za duże

Aplikacje GTK i X11 współdzielą jedną skalę dla wszystkich ekranów. Omarchy ustawia `GDK_SCALE` na podstawie najniższej skali podłączonego monitora, zaokrąglonej do liczby całkowitej, jeszcze zanim otworzysz panel wyświetlania. Na dwóch różnych ekranach aplikacje te mogą wyglądać trochę za małe na tym o większej gęstości.

Jeśli automatyczna skala jest nieprawidłowa dla Twojego wyświetlacza, wybierz skalę w panelu i uruchom ponownie aplikacje, które wyglądają źle. Jeśli aplikacje otwierane z launchera nadal używają wcześniejszej skali, wyloguj się i zaloguj ponownie. Możesz też ustawić `GDK_SCALE` za pomocą linii takiej jak `hl.env("GDK_SCALE", "1")` w `~/.config/hypr/monitors.lua`. Skala zapisana w panelu dla podłączonego monitora ma pierwszeństwo.

### Zwiększanie lub zmniejszanie tekstu

Skalowanie monitora zmienia rozmiar wszystkiego. Jeśli chcesz tylko większy lub mniejszy _tekst_, użyj suwaka rozmiaru tekstu w panelu wyświetlania albo polecenia, które za nim stoi:

```
omarchy display text size 14
```

Przyjmuje ono rozmiar w pikselach od 9 do 20 i porusza powłokę Omarchy, aplikacje GTK oraz Twój terminal razem, więc cały pulpit zachowuje proporcje. Uruchom je bez argumentu, aby zobaczyć, gdzie jesteś, oraz `omarchy display text size reset`, aby wrócić do wartości domyślnej. Foot jest jedynym maruderem: nie ma sposobu, aby ponownie wczytać swoją konfigurację, więc uruchomione terminale zachowują stary rozmiar, dopóki nie otworzysz nowego.

### Sterowanie jasnością

Jasność monitora jest sterowana dedykowanymi klawiszami funkcyjnymi do zwiększania/zmniejszania jasności. Przytrzymaj `Shift`, naciskając je, aby przejść do maksymalnej lub minimalnej jasności. Klawisze sterują wyświetlaczem, na którym masz fokus, więc monitory zewnętrzne reguluje się tak samo jak ekran laptopa, albo przez podświetlenie jądra, które monitor udostępnia, albo przez DDC/CI (standard sterowania monitorem przez jego kabel).

### Rozszerzanie i dublowanie ekranów laptopa

Gdy podłączasz zewnętrzny ekran do laptopa, wyświetlanie jest automatycznie rozszerzane. Możesz to zmienić na dublowanie zamiast tego za pomocą _Extend_ | _Mirror_ w panelu wyświetlania, _Trigger > Hardware_ w menu Omarchy lub `Super + Ctrl + Alt + Delete`. Jest to szczególnie pomocne, jeśli ten zewnętrzny ekran to projektor i chcesz coś pokazać, jednocześnie pracując.

Gdy rozszerzasz, zamknięcie pokrywy laptopa automatycznie wyłącza ekran wewnętrzny, a otwarcie pokrywy włącza go z powrotem. Możesz też sterować tym ręcznie za pomocą _Trigger > Hardware_ w menu Omarchy lub `Super + Ctrl + Delete`.

To, co robi zamknięcie pokrywy, zależy od zasilania i ekranów:

| Sytuacja | Zamknięcie pokrywy |
| --- | --- |
| Podłączony do zasilania, podłączony ekran zewnętrzny | Laptop pozostaje obudzony, nawet jeśli ekran zewnętrzny na chwilę się rozłączy |
| Podłączony do zasilania, brak ekranu zewnętrznego | Laptop się blokuje, ale nie usypia |
| Na baterii | Laptop usypia się jak zwykle |

### Rozmieszczanie wielu ekranów

Panel wyświetlania rysuje Twoje ekrany tam, gdzie się znajdują: przeciągnij jeden do boku drugiego, aby przenieść go tam, a układ jest zapisywany wraz z pozostałymi ustawieniami każdego monitora.

Dla wszystkiego, czego panel nie obejmuje, dodaj wpisy `hl.monitor` do `~/.config/hypr/monitors.lua`. Plik zawiera zakomentowane przykłady utrzymywania monitora wyłączonego, trybów, których panel nie oferuje, koloru 10-bitowego oraz zmiennej częstotliwości odświeżania, a [dokumentacja monitorów Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) zawiera resztę. Możesz też sprawdzić [Hyprmon](https://github.com/erans/hyprmon/), jeśli chcesz TUI, które pomoże Ci w pozycjonowaniu wielu ekranów.

Omarchy nigdy nie edytuje `monitors.lua`, a wybory dokonane w panelu mają pierwszeństwo przed dowolną regułą dla tego samego monitora w tym pliku. Jeśli wolisz ustawiać monitory w całości w tym pliku, dodaj do niego `omarchy_monitor_panel_settings = false`, a zmiany panelu będą trwały tylko do momentu ponownego wczytania Hyprland.

### Przechodzenie między ekranami

Klawisze strzałek działają między monitorami, które współdzielą krawędź w Twoim układzie. Ekrany, które stykają się tylko w rogu albo mają między sobą przerwę, nie są sąsiadami, więc użyj `Ctrl + Alt + Tab`, aby przechodzić między nimi.

| Skrót klawiszowy | Między monitorami |
| --- | --- |
| `Super + Arrow` | Przenosi fokus na monitor po tej stronie, gdy nie ma już okna w tym kierunku |
| `Super + Shift + Arrow` | Zamienia się z oknem na monitorze po tej stronie |
| `Super + Alt + Arrow` | Przenosi okno do grupy na monitorze po tej stronie |
| `Super + Shift + Ctrl + Arrow` | Przenosi okno na monitor po tej stronie, na przestrzeń roboczą, którą on pokazuje |
| `Super + Shift + Alt + Arrow` | Przenosi przestrzeń roboczą na monitor po tej stronie, zachowując jej numer, jeśli jest wolny |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Przenosi fokus na następny lub poprzedni monitor, niezależnie od układu |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Pozostaje na monitorze, na którym jesteś |

### Przestrzenie robocze na każdym monitorze

Każdy monitor ma własne przestrzenie robocze od 1 do 10, więc `Super + 1` zawsze oznacza pierwszą przestrzeń roboczą monitora, na którym jesteś.

Reszta tego jest Ci potrzebna tylko, jeśli piszesz [reguły przestrzeni roboczych](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland lub reguły okien dla konkretnego monitora. Za kulisami Hyprland nadal numeruje przestrzenie robocze we wszystkich monitorach: Twój ekran laptopa (lub pierwszy monitor) dostaje 1–10, następny monitor 11–20 itd., a każdy monitor zachowuje swój blok za każdym razem, gdy go podłączasz. Używaj tych numerów w swoich regułach, więc przestrzeń robocza 12 jest drugą przestrzenią roboczą Twojego drugiego monitora. `~/.local/state/omarchy/monitors/workspaces` wymienia, jaki blok ma każdy monitor.

### Ekrany Apple

Jeśli używasz ekranu Apple, zwykłe klawisze jasności na klawiaturze również działają automatycznie, gdy masz na nim fokus. Odbywa się to przez podświetlenie jądra, gdy wyświetlacz takie udostępnia, a w przeciwnym razie przez polecenie `asdcontrol`.

Na maszynach Intel podłączaj się do ekranów Apple zwykłym kablem Thunderbolt. Na innych maszynach bez Thunderbolt zazwyczaj będziesz musiał użyć [kabla DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), aby to działało. Ten kabel jest też tym, co sprawia, że głośniki i kamera internetowa Studio Display działają niezawodnie.

Jeśli używasz ekranu Apple 6K XDR, możesz zobaczyć ekran-widmo na liście `hyprctl monitors`. Możesz to wyłączyć czymś takim jak `hl.monitor({ output = "DP-2", disabled = true })` w `~/.config/hypr/monitors.lua`.

### Jaki monitor kupić

Omarchy jest w najlepszej formie na wyświetlaczu klasy retina obsługującym 2x. Tego potrzebujesz, aby uzyskać te ładne, ostre czcionki programistyczne, i właśnie pod to optymalizowanych jest prawie wszystkie nowe laptopy premium z ekranami o wysokiej rozdzielczości. Na pulpicie oznacza to 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) lub 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
