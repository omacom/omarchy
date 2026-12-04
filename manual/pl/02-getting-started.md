# Pierwsze kroki

Omarchy instaluje się przy użyciu obrazu ISO. Możesz wybrać instalację na całym dysku, która przejmuje cały dysk, albo instalację w wolnym miejscu, która umieszcza Omarchy w nieprzydzielonym miejscu na dysku — tak właśnie działa dual boot obok Windowsa albo innego systemu operacyjnego (zobacz [instalacja dual boot](50-dual-boot-install.md) — pamiętaj, że najpierw musisz wyłączyć BitLocker w Windowsie). Tak czy inaczej, instalacja domyślnie używa pełnego szyfrowania, a opcja całego dysku wyczyści wybrany dysk, więc koniecznie zrób kopię zapasową, zanim użyjesz istniejącego dysku!

Na Macu z Apple Silicon instalujesz z poziomu macOS, bez ISO ani pendrive'a USB. Zobacz [Omarchy dla Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najpierw [pobierz ISO Omarchy](https://omarchy.org/), umieść je na pendrive'ie USB (użyj [Rufus](https://rufus.ie/) w Windowsie, [balenaEtcher](https://etcher.balena.io/) na Macu albo [caligula](https://github.com/ifd3f/caligula) w Linuksie) i uruchom komputer z pendrive'a.

Wyłącz **Secure Boot** w ustawieniach UEFI przed uruchomieniem z pendrive'a USB, ale zostaw włączone **TPM 2.0**. Możesz [skonfigurować Secure Boot](48-security.md#secure-boot), gdy Omarchy będzie już zainstalowane.

Potem odpowiedz na pytania konfiguracyjne i potwierdź je w ten sposób:

 ![install-config](images/install-config.webp)

Następnie wybierz dysk do instalacji, usiądź wygodnie i oglądaj pokaz instalacji. Na najszybszych nowoczesnych maszynach może się skończyć w mniej niż minutę, ale nawet na starszym komputerze nie powinno to zająć więcej niż 5 minut.

 ![install-done](images/install-done.webp)

Teraz jesteś gotowy na Omarchy!

### Używaj klawiatury przewodowej albo 2.4ghz!

Pełne szyfrowanie dysku nie pozwoli ci wpisać hasła z klawiatury Bluetooth przy starcie. Tak samo jak nie możesz użyć klawiatury Bluetooth, żeby wejść do BIOS-u na PC. Potrzebujesz klawiatury, która używa odbiornika 2.4ghz albo kabla (co i tak jest dużo przyjemniejsze ze względu na opóźnienia!). Osobiście uwielbiam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalowanie dla innego właściciela

Jeśli przygotowujesz maszynę dla kogoś innego — członka rodziny, nowego pracownika, kupującego — nie powinieneś odpowiadać na osobiste pytania w jego imieniu. Naciśnij `Ctrl + C` na samym pierwszym ekranie instalatora (wybór klawiatury), a Omarchy zaproponuje przygotowanie maszyny dla innego właściciela. System instaluje się od razu, ale cała osobista konfiguracja — układ klawiatury, nazwa użytkownika, hasło — jest odkładana do pierwszego uruchomienia maszyny. Dysk nadal jest zaszyfrowany, a hasło, które nowy właściciel wybierze przy tym pierwszym uruchomieniu, staje się też hasłem szyfrowania. (Maszynę, której już używałeś, też można przekazać bez ponownej instalacji — zobacz [resetowanie komputera](48-security.md).)

### Instalacje nienadzorowane

ISO może też zainstalować się całkowicie samodzielnie — bez klawiatury, bez kreatora — gdy otrzyma swoją konfigurację na drugim dysku. Tak właśnie należy traktować Omarchy jako obraz bazowy dla VM i maszyn flotowych. Zobacz [instalacje nienadzorowane](51-unattended-installs.md).

### Szyfrowanie

Omarchy jest zawsze instalowane z szyfrowaniem. To bezpieczny, odpowiedzialny wybór dla każdego komputera, który może zostać zgubiony albo ukradziony. Nie chcesz, żeby ktokolwiek z dostępem do twojego sprzętu mógł dostać się do twoich danych!

W przypadku maszyny, która musi się uruchomić bez nikogo, kto wpisze hasło dysku, jak maszyna zdalna albo taka, którą przekazałeś agentowi, włącz zamiast tego [logowanie bez hasła](48-security.md#passwordless-login).

### Język

Omarchy mówi w 50 językach — ten sam zestaw co omarchy.org — a angielski jest domyślny. Aby przełączyć, otwórz menu Omarchy i przejdź do _Setup > Region > Language_, albo uruchom `omarchy language <code>` w terminalu (`omarchy language list` pokazuje kody). Menu, pulpit i własne powiadomienia Omarchy zmieniają język natychmiast, a każda aplikacja, którą otworzysz potem, też podąża za tą zmianą. Aplikacje, które były już otwarte, przełączą się, gdy je ponownie uruchomisz.

Aby zachować język, ale pisać daty, godziny, liczby, kwoty pieniędzy, jednostki i rozmiary papieru tak, jak robi to inny region (na przykład angielski z europejskimi datami i zegarem 24-godzinnym), wybierz region w _Setup > Region > Formats_, gdzie każdy wybór pokazuje przykład, albo uruchom `omarchy region formats <code>` (`omarchy region formats list` pokazuje kody). _Same as language_ wraca do formatów właściwych dla języka. Podobnie jak przełączenie języka, dociera to do aplikacji, które otworzysz potem.

Omarchy występuje w dwóch edycjach. Edycja China ma chińskie mirrory Omarchy i aplikacje działające w Chinach kontynentalnych zamiast zablokowanych, wraz z ich skrótami klawiszowymi; edycja global to cała reszta. Instalator wybiera edycję China na podstawie strefy czasowej Chin kontynentalnych. Aby przełączyć, wybierz _China_ albo _Global_ w _Setup > Region > Edition_, albo uruchom `omarchy region set cn` albo `omarchy region set global`. Dodaje to aplikacje i skróty klawiszowe edycji i od razu aktualizuje system z jej mirrorów; narzędzia deweloperskie takie jak npm, pip i Go podążą za zmianą po następnym ponownym uruchomieniu.

### Pomoc, gdy utkniesz

Jeśli utkniesz, zwykle znajdziesz kogoś chętnego do pomocy na kanale _#omarchy-help_ na [społecznościowym Discordzie](https://omarchy.org/discord).
