# Aplikacje terminalowe

TUI (terminal user interface) to aplikacja pełnoekranowa, która działa wewnątrz terminala i jest obsługiwana z klawiatury. Omarchy stawia na nie, ponieważ są szybkie, dopasowują się do Twojego motywu i działają tak samo przez SSH. Oto te, które masz zainstalowane.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) to zachwycająca alternatywa dla czegoś takiego jak aplikacja GitHub Desktop, która działa wewnątrz terminala.

Możesz uruchomić go bezpośrednio, przechodząc do dowolnego katalogu zarządzanego przez Git i uruchamiając `lazygit`. Możesz też uruchomić go wewnątrz [Neovim](30-neovim.md), gdzie uruchamia się go za pomocą `Space G G`.

Między różnymi panelami przeskakujesz za pomocą `Tab`. W panelu Files wybierasz pliki do przygotowania do commita za pomocą `Space`, a potem możesz utworzyć nowy commit za pomocą `c`. Wszystkie dostępne polecenia zobaczysz za pomocą `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) to piękny menedżer zasobów, który pokazuje zużycie pamięci, CPU, dysku i sieci. Wyświetla też wszystkie aktywne procesy i pozwala nimi zarządzać.

Omarchy nazywa go Monitorem aktywności (Menedżer zadań, jeśli przychodzisz z Windows), a uruchamiasz go z launchera aplikacji albo naciskając `Super + Shift + T`. Otwiera się jako okno pływające, które możesz dokować za pomocą `Super + T`.

## Herdr

[Herdr](https://herdr.dev) to terminalowy menedżer przestrzeni roboczych stworzony do uruchamiania [agentów](32-ai.md) kodujących. Daje Ci przestrzenie robocze, karty i panele oraz utrzymuje je wszystkie w trwałej sesji, od której możesz się odłączyć i do której możesz wrócić później, podobnie jak [Tmux](25-terminal.md#tmux).

Uruchamiasz go (albo ponownie podłączasz się do istniejącej sesji) z launchera aplikacji albo za pomocą `Super + Ctrl + Return`. Omarchy dostarcza konfigurację Herdr odzwierciedlającą jego konfigurację Tmux, więc tutaj klawiszem prefiksu też jest `Ctrl + Space`. Wszystkie skróty klawiszowe możesz przejrzeć za pomocą `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) pokazuje informacje o systemie, takie jak wersja jądra, czas pracy, motyw, CPU, pamięć i nie tylko. To następca popularnego narzędzia neofetch.

Omarchy umieściło to jako _System > Informacje_ w menu Omarchy (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) to terminalowy odtwarzacz muzyki w stylu retro, inspirowany Winamp 2.x, wraz z wbudowanymi stacjami radiowymi z lo-fi beats. Uruchomisz go za pomocą `Super + Shift + Alt + M` albo z menu Omarchy w sekcji _Aplikacje_. Naciśnij `?`, aby zobaczyć pełną listę klawiszy.

## A co z Wi-Fi i Bluetooth?

Nie znajdziesz TUI do Wi-Fi i Bluetooth. Te zadania należą do paneli na [górnym pasku](09-the-top-bar.md#the-panels). Kliknij ikonę Wi-Fi na górnym pasku (albo naciśnij `Super + Ctrl + N`), aby zobaczyć sieci i się połączyć, oraz kliknij ikonę Bluetooth (albo naciśnij `Super + Ctrl + B`), aby parować i łączyć urządzenia. Więcej informacji znajdziesz w sekcji [sieć](36-networking.md).

## Dodawanie własnych

Każdy program terminalowy może otrzymać pełne traktowanie jak aplikacja. Przejdź do _Zainstaluj > TUI_ w menu Omarchy (`Super + Space`), nadaj mu nazwę, polecenie uruchamiania, styl okna i ikonę, a pojawi się w launcherze aplikacji jak każda inna aplikacja. Możesz go ponownie usunąć w sekcji _Usuń > TUI_.
