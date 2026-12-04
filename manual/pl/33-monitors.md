# Monitory

Omarchy najlepiej sprawdza się na wyświetlaczu klasy retina obsługującym skalowanie 2x. To właśnie jest potrzebne, żeby uzyskać te ładne, ostre fonty programistyczne. Właśnie do tego zoptymalizowana jest niemal każda nowa, premiumowa konstrukcja laptopowa z ekranem o wysokiej rozdzielczości. Właśnie to chcesz uruchomić na 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) albo 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy pozwala Hyprland dobrać skalę dla każdego monitora, więc wyświetlacz o niższej gęstości nie jest zmuszany do 2x. Jeśli ten wybór nie przypadnie Ci do gustu, powiedzmy przy 27" lub 32" 4K, wybierz skalę ułamkową z panelu wyświetlania na górnym pasku (`Super + Ctrl + D`) albo ustaw domyślną dla każdego monitora, otwierając `~/.config/hypr/monitors.lua` i przełączając na rekomendację dla tego zestawu:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

Aplikacje GTK i X11 są wyjątkiem: początkowo są rysowane dla wyświetlacza 2x, dopóki nie wybierzesz skali w panelu wyświetlania. Jeśli używasz wyświetlacza 1080p lub 1440p i wychodzą za duże, wybierz 1x w panelu albo ustaw to samodzielnie:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Zmiany w `GDK_SCALE` dotyczą aplikacji uruchomionych po zmianie (a GTK obsługuje tylko liczby całkowite, więc trzymaj się najbliższej liczby całkowitej skali swojego monitora). Upewnij się więc, że po zmianie zamkniesz okna, które masz za duże (albo zamknij wszystkie okna za pomocą `Ctrl + Alt + Del`!).

Możesz też szybko przechodzić przez główne współczynniki skalowania monitora (1x, 1.25x, 1.6x, 2x, 3x, 4x), używając `Super + /`, aby pójść wyżej, i `Super + Alt + /`, aby pójść niżej, albo wybrać jeden z panelu wyświetlania na górnym pasku. Zmieniają one tylko monitor, na którym jesteś skupiony, więc ekran laptopa i wyświetlacz zewnętrzny mogą każdy mieć własną skalę. Panel ustawia też dla każdego monitora jasność, rozdzielczość, częstotliwość odświeżania i obrót oraz ma suwak rozmiaru tekstu opisany poniżej. Twoje wybory są zapisywane dla tego fizycznego monitora w `~/.local/state/omarchy/monitors/settings`, więc przetrwają ponowne uruchomienie i podążają za monitorem do dowolnego portu lub stacji dokującej, do której zostanie podłączony następnym razem. Mają pierwszeństwo przed każdą regułą dla tego samego monitora w `~/.config/hypr/monitors.lua`, którego Omarchy nigdy nie edytuje. Jeśli wolisz ustawiać monitory w całości w tym pliku, dodaj do niego `omarchy_monitor_panel_settings = false`, a zmiany z panelu będą obowiązywać tylko do czasu ponownego załadowania Hyprland. Ponieważ `GDK_SCALE` ma jedną wartość dla wszystkich ekranów, wybrana skala ustawia ją na podstawie monitora o najniższej skali, więc aplikacje X11 wychodzą trochę za małe na gęstszym ekranie, zamiast za duże na drugim.

### Powiększanie lub zmniejszanie tekstu

Skalowanie monitora zmienia rozmiar wszystkiego. Jeśli chcesz tylko większy lub mniejszy _tekst_, jest na to jedno pokrętło:

```
omarchy display text size 14
```

Przyjmuje rozmiar w pikselach od 9 do 20 i przesuwa razem powłokę Omarchy, aplikacje GTK i Twój terminal, więc cały pulpit zachowuje proporcje. Uruchom je bez argumentu, aby zobaczyć, gdzie jesteś, i `omarchy display text size reset`, aby wrócić do wartości domyślnej. Foot to jedyny maruder: nie ma sposobu na ponowne załadowanie swojej konfiguracji, więc uruchomione terminale zachowują stary rozmiar, dopóki nie otworzysz nowego.

### Rozszerzanie i klonowanie ekranów laptopa

Gdy podłączasz ekran zewnętrzny do laptopa, wyświetlacz jest automatycznie rozszerzany. Możesz jednak zmienić to na klonowanie za pomocą _Rozszerz_ | _Klonuj_ w panelu wyświetlania na górnym pasku, _Trigger > Hardware_ w menu Omarchy albo `Super + Ctrl + Alt + Delete`. Jest to szczególnie pomocne, jeśli ten ekran zewnętrzny to projektor i chcesz coś pokazać podczas pracy.

Gdy używasz rozszerzania, zamknięcie pokrywy laptopa automatycznie wyłączy wewnętrzny ekran. Otwarcie pokrywy włączy go z powrotem. Możesz też sterować tym ręcznie za pomocą _Trigger > Hardware_ w menu Omarchy albo `Super + Ctrl + Delete`.

Gdy laptop jest podłączony do zasilania, zamknięcie pokrywy nigdy nie usypia go, więc zadokowany laptop pozostaje przytomny, nawet jeśli ekran zewnętrzny na chwilę się odłączy. Gdy nie ma podłączonego ekranu zewnętrznego, zamknięcie pokrywy przy zasilaniu po prostu go blokuje. Na baterii zamknięcie pokrywy jak zwykle wstrzymuje system.

### Rozmieszczanie wielu ekranów

Hyprland świetnie działa z wieloma ekranami. Panel wyświetlania na górnym pasku rysuje je tam, gdzie się znajdują: przeciągnij jeden do boku drugiego, aby przenieść go tam, a układ jest zapisywany wraz z pozostałymi ustawieniami każdego monitora. W przypadku wszystkiego, czego panel nie obejmuje, przeczytaj więcej o tym, jak je rozmieścić, w [dokumentacji monitorów Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/). W Omarchy trafiają one do `~/.config/hypr/monitors.lua` jako wpisy `hl.monitor` — plik jest dostarczany z zakomentowanymi przykładami dla wyłączania monitora, trybów, których panel nie oferuje, koloru 10-bitowego i zmiennej częstotliwości odświeżania.

Każdy monitor ma własne przestrzenie robocze od 1 do 10, więc `Super + 1` zawsze oznacza pierwszą przestrzeń roboczą monitora, na którym jesteś. Za kulisami Hyprland nadal numeruje przestrzenie robocze na wszystkich monitorach: Twój ekran laptopa (lub pierwszy monitor) dostaje 1–10, następny monitor 11–20 i tak dalej, a każdy monitor zachowuje swój blok za każdym razem, gdy go podłączysz. Używaj tych liczb, jeśli piszesz [reguły przestrzeni roboczych](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) lub reguły okien dla konkretnego monitora, więc przestrzeń robocza 12 jest drugą przestrzenią roboczą Twojego drugiego monitora. `~/.local/state/omarchy/monitors/workspaces` wypisuje, który blok ma każdy monitor.

Klawisze strzałek działają pomiędzy monitorami, które w Twoim układzie mają wspólną krawędź. Ekrany, które stykają się tylko w rogu albo mają między sobą przerwę, nie są sąsiadami, więc użyj `Ctrl + Alt + Tab`, aby się między nimi przemieszczać.

| Skrót klawiszowy | Pomiędzy monitorami |
| --- | --- |
| `Super + Arrow` | Przenosi fokus na monitor po tej stronie, gdy w tym kierunku nie ma już żadnego okna |
| `Super + Shift + Arrow` | Zamienia się z oknem na monitorze po tej stronie |
| `Super + Alt + Arrow` | Przenosi okno do grupy na monitorze po tej stronie |
| `Super + Shift + Ctrl + Arrow` | Przenosi okno na monitor po tej stronie, na przestrzeń roboczą, którą pokazuje |
| `Super + Shift + Alt + Arrow` | Przenosi przestrzeń roboczą na monitor po tej stronie, zachowując jej numer, jeśli jest wolny |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Przenosi fokus na następny lub poprzedni monitor, niezależnie od układu |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Pozostają na monitorze, na którym jesteś |

Możesz też sprawdzić [Hyprmon](https://github.com/erans/hyprmon/), jeśli chcesz TUI, które pomoże Ci w pozycjonowaniu wielu ekranów.

### Sterowanie jasnością

Jasnością monitora steruje się dedykowanymi klawiszami funkcyjnymi do zwiększania/zmniejszania jasności. Jeśli przytrzymasz Shift podczas naciskania tych klawiszy, przejdziesz do maksymalnej lub minimalnej jasności. Klawisze sterują wyświetlaczem, na którym jesteś skupiony, więc monitory zewnętrzne obsługujące DDC/CI są regulowane w taki sam sposób jak ekran laptopa.

### Ekrany Apple

Jeśli używasz ekranu Apple, zwykłe klawisze jasności na klawiaturze również będą automatycznie działać, jeśli jesteś skupiony na ekranie Apple. Odbywa się to za pomocą polecenia `asdcontrol`.

Pamiętaj, że jeśli używasz ekranu Apple 6K XDR, możesz zobaczyć ekran widmo na liście `hyprctl monitors`. Możesz to wyłączyć czymś w rodzaju `hl.monitor({ output = "DP-2", disabled = true })` w `~/.config/hypr/monitors.lua`.

Na maszynach Intel należy łączyć się z ekranami Apple za pomocą zwykłego kabla Thunderbolt. Na innych maszynach bez Thunderbolt zazwyczaj będziesz musiał użyć [kabla DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), aby to zadziałało.
