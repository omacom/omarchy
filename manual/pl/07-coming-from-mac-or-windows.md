# Przychodzisz z Maca lub Windowsa

Jeśli spędziłeś lata na macOS lub Windows, Twoje palce znają setkę rzeczy, o których Twój mózg zapomniał, że kiedykolwiek się ich nauczył. Ten rozdział jest warstwą tłumaczącą: dokąd te instynkty trafiają w Omarchy. Same funkcje są szczegółowo opisane w innych miejscach. To jest tylko mapa.

### Super jest centrum wszystkiego

Cała pamięć mięśniowa, którą zbudowałeś wokół Cmd lub klawisza Windows, przenosi się na jeden klawisz: Super. To klawisz Windows na klawiaturze PC i jest kotwicą niemal każdego skrótu klawiszowego w Omarchy.

Twój odruch sięgania po Spotlight, Raycast lub menu Start staje się `Super + Space`. Otwiera to menu Omarchy, które uruchamia aplikacje, zmienia ustawienia, instaluje oprogramowanie, przechwytuje ekran i robi niemal wszystko inne. Zacznij pisać, aby filtrować. `Super + Alt + Space` pokazuje każdą aplikację na jednej siatce, tak jak robi to Launchpad. Zobacz [okna i obszary robocze](08-navigation.md).

### Żadnych ikon na pulpicie, a dock trzyma się z dala

Nie ma ikon do układania na pulpicie. Jest dock, ale chowa się, gdy tylko obszar roboczy ma okno, dopóki nie przesuniesz wskaźnika do krawędzi ekranu, przy której się znajduje (dolnej, chyba że go przeniesiesz). Zobacz [dock](08-navigation.md#the-dock).

Aplikacje uruchamiasz skrótem klawiszowym lub z menu: `Super + Return` dla terminala, `Super + Shift + Return` dla przeglądarki i `Super + K` dla listy wszystkiego, co jest przypisane.

Jedynym stałym elementem interfejsu jest [górny pasek](09-the-top-bar.md), który pokrywa to, co wcześniej robiły dla Ciebie pasek menu, zasobnik systemowy i Notification Center. Niemal każdy widget na nim robi coś po kliknięciu lewym, prawym i środkowym przyciskiem.

### Okna same się układają

Największa zmiana sposobu myślenia: nie przeciągasz okien ani nie przyciągasz ich do połówek ekranu. Otwierasz okno i zajmuje ono cały ekran. Otwierasz drugie i dzielą go między siebie. Nigdy nie wyławiasz okna spod innego, ponieważ okna na siebie nie nachodzą.

Gdy naprawdę potrzebujesz pływającego okna, `Super + T` wyłącza aktywne z kafelkowania (i włącza je z powrotem). Ale najpierw daj kafelkowaniu prawdziwą szansę. To serce całości. [Okna i obszary robocze](08-navigation.md) przeprowadzą Cię przez to.

Obszary robocze będą wydawać się znajome: to macOS Spaces lub pulpity wirtualne Windows, tyle że naprawdę będziesz ich używać, ponieważ `Super + 1/2/3/4` przeskakuje bezpośrednio do jednego, a `Super + Shift + 1/2/3/4` wysyła tam aktywne okno. Żadnego opóźnienia animacji, tylko natychmiastowe przeskoki. Oznacza to, że możesz nawet nie potrzebować wielu monitorów, jeśli wcześniej byłeś do tego przyzwyczajony.

### Kopiowanie i wklejanie po prostu działa

Na Macu miałeś Cmd + C wszędzie. Na Windows miałeś Ctrl + C wszędzie, z wyjątkiem terminala, gdzie zabija to Twój program. Omarchy daje Ci `Super + C`, `Super + X` i `Super + V` i działają one wszędzie, w tym w terminalu. Żadnego osobnego odruchu do nauczenia się dla powłoki.

Użytkownicy Windows: Wasza historia schowka z Win + V znajduje się pod `Super + Ctrl + V` i przechowuje obrazy, a także tekst. Zobacz [schowek](11-unified-clipboard-history.md).

### Tabela tłumaczeń

| Sięgasz po | W Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / menu Start | `Super + Space`, menu Omarchy |
| AirDrop | LocalSend, przez `Super + Ctrl + S`. Zobacz [aplikacje desktopowe](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` lub `Print Screen`. Zobacz [zrzuty ekranu i nagrywanie](14-screenshots-recording.md) |
| Udostępnianie ekranu podczas rozmowy | Uruchom je z poziomu rozmowy, a potem wybierz ekran, okno lub region. Zobacz [udostępnianie ekranu](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Drukarki i skanery | _Print Settings_ w siatce aplikacji (`Super + Alt + Space`). Zobacz [jak dodać drukarkę?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Historia powiadomień pod `Super + Shift + Alt + ,` |
| Time Machine (dla systemu) | Automatyczne [migawki systemu](48-system-snapshots.md) przy każdej aktualizacji |
| App Store / pobieranie instalatora | _Install_ w menu lub `omarchy pkg add`. Zobacz [inne pakiety](17-other-packages.md) |
| Ustawienia systemowe / Panel sterowania | _Setup_ w menu, które edytuje zwykłe pliki konfiguracyjne. Zobacz [dotfiles](44-dotfiles.md) |
| Finder / Eksplorator plików | Files, pod `Super + Shift + F`. Zobacz [aplikacje desktopowe](20-guis.md#files) |
| Safari / Edge | Google Chrome pod `Super + Shift + Return`; wybierz inną w _Setup > Defaults > Browser_. Zobacz [przeglądarki](18-browsers.md) |
| Podgląd / Zdjęcia | Omaview do zdjęć, wideo i muzyki, Document Viewer do plików PDF. Zobacz [aplikacje desktopowe](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, pod `Super + Shift + N`; wybierz inny w _Setup > Defaults > Editor_ |

### Niektóre rzeczy naprawdę działają inaczej

Wiele ustawień znajduje się w plikach tekstowych, które edytujesz, a nie w panelach, przez które się przeklikujesz. Brzmi to prymitywnie, dopóki nie uświadomisz sobie, że oznacza to, iż każdą zmianę można zobaczyć, skopiować na następną maszynę i umieścić w systemie kontroli wersji. Menu _Setup_ przenosi Cię bezpośrednio do właściwego pliku i po zakończeniu restartuje wszystko, co wymaga restartu.

Aktualizacje przychodzą przez jedno polecenie, _Update > Omarchy_, które aktualizuje samo Omarchy i każdy pakiet w systemie, najpierw tworząc migawkę. Żadnych aktualizatorów poszczególnych aplikacji, które nękałyby Cię w losowych momentach. Zobacz [aktualizacje](47-updates.md).

Oprogramowanie pochodzi z menedżera pakietów, a nie z pobranych instalatorów. Zobacz [inne pakiety](17-other-packages.md).

A gdy zamkniesz okno, aplikacja naprawdę się kończy. Nie ma zawieszenia znanego z macOS, w którym program dalej działa bez żadnych okien. `Super + W` (lub `Super + Q`, jeśli to jest ta pamięć palców, z którą przyszedłeś) oznacza koniec.

### Na sprzęcie Mac

Omarchy dobrze działa na Macach z procesorami Intel oraz na Macach M1, M2 i M3 z Omarchy for Apple Silicon. Zobacz [wsparcie dla Maców](05-mac-support.md). A klawiatura jest dla Ciebie łaskawa: Omarchy niczego nie przemapowuje, a Linux traktuje klawisz Command jako Super, więc Super znajduje się dokładnie tam, gdzie zawsze był Cmd. Twój kciuk nawet nie zauważy przeprowadzki.

### Daj sobie dwa tygodnie

Instynkty przeniosą się szybciej, niż myślisz. Przejrzyj raz rozdział [skróty klawiszowe](10-hotkeys.md), a za każdym razem, gdy wypadnie Ci z głowy jakieś przypisanie, naciśnij `Super + K`. Pokaże Ci je wszystkie. To jedyny skrót klawiszowy, który naprawdę musisz zapamiętać.
