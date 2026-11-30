# Pierwsze kroki

Omarchy instaluje się przy użyciu obrazu ISO. Możesz wybrać między instalacją na całym dysku, która przejmuje cały dysk, a instalacją w wolnym miejscu, która umieszcza Omarchy w nieprzydzielonym miejscu na dysku — w ten sposób możesz używać dual boot obok Windowsa lub innego systemu operacyjnego (zobacz [instalacja dual-boot](50-dual-boot-install.md) — pamiętaj, że najpierw musisz wyłączyć BitLocker w Windowsie). Tak czy inaczej, instalacja domyślnie obejmuje pełne szyfrowanie, a opcja całego dysku wyczyści wybrany dysk, więc koniecznie zrób kopię zapasową, zanim użyjesz istniejącego dysku!

Na komputerze Mac z Apple Silicon instalujesz z poziomu macOS, bez ISO ani pendrive'a USB. Zobacz [Omarchy dla Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najpierw [pobierz ISO Omarchy](https://omarchy.org/), umieść je na pendrivie USB (użyj [Rufus](https://rufus.ie/) w Windowsie, [balenaEtcher](https://etcher.balena.io/) na Macu lub [caligula](https://github.com/ifd3f/caligula) w Linuksie) i uruchom komputer z pendrive'a.

_Musisz wyłączyć Secure Boot i/lub TPM w BIOS-ie. Musisz je wyłączyć, aby móc zainstalować Omarchy. To schematy bezpieczeństwa Microsoftu przeznaczone dla Windowsa i dystrybucji Linuksa powiązanych z Microsoftem._

Następnie odpowiedz na pytania konfiguracyjne i potwierdź je w ten sposób:

 ![install-config](images/install-config.webp)

Następnie wybierz dysk do instalacji, usiądź wygodnie i oglądaj pokaz instalacji. Na najszybszych nowoczesnych maszynach może to zająć mniej niż minutę, ale nawet na starszym komputerze nie powinno to potrwać dłużej niż 5 minut.

 ![install-done](images/install-done.webp)

Teraz jesteś gotowy na Omarchy!

### Używaj klawiatury przewodowej lub 2.4ghz!

Pełne szyfrowanie dysku nie pozwoli Ci wpisać hasła z klawiatury Bluetooth podczas uruchamiania. Tak samo jak nie możesz użyć klawiatury Bluetooth, aby wejść do BIOS-u na PC. Będziesz potrzebować klawiatury, która używa odbiornika 2.4ghz albo kabla (co i tak jest znacznie lepsze pod względem opóźnień!). Osobiście uwielbiam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalowanie dla innego właściciela

Jeśli przygotowujesz maszynę dla kogoś innego — członka rodziny, nowego pracownika, kupującego — nie powinieneś odpowiadać na osobiste pytania w jego imieniu. Naciśnij `Ctrl + C` na samym pierwszym ekranie instalatora (wybór klawiatury), a Omarchy zaproponuje przygotowanie maszyny dla innego właściciela. System instaluje się od razu, ale cała osobista konfiguracja — układ klawiatury, nazwa użytkownika, hasło — jest odkładana do pierwszego uruchomienia maszyny. Dysk nadal jest domyślnie szyfrowany, a hasło, które nowy właściciel wybierze przy tym pierwszym uruchomieniu, staje się również hasłem szyfrowania. (Maszynę, której już używałeś, też można przekazać bez ponownej instalacji — zobacz [resetowanie komputera](48-security.md).)

### Instalacje nienadzorowane

ISO może też zainstalować się całkowicie samodzielnie — bez klawiatury, bez kreatora — gdy otrzyma swoją konfigurację na drugim dysku. W ten sposób możesz traktować Omarchy jako obraz bazowy dla VM i maszyn we flocie. Zobacz [instalacje nienadzorowane](51-unattended-installs.md).

### Szyfrowanie

Omarchy zawsze instaluje się z szyfrowaniem. To bezpieczny, odpowiedzialny wybór dla każdego komputera, który może zostać zgubiony lub ukradziony. Nie chcesz, żeby ktokolwiek z dostępem do Twojego sprzętu mógł dostać się do Twoich danych!

W przypadku maszyny, która musi uruchamiać się bez nikogo, kto wpisze hasło dysku, takiej jak maszyna zdalna lub taka, którą przekazałeś agentowi, włącz zamiast tego [logowanie bez hasła](48-security.md#passwordless-login).

### Język

Omarchy mówi w 50 językach — to ten sam zestaw co na omarchy.org — a domyślnym jest angielski. Aby przełączyć, otwórz menu Omarchy i przejdź do _Konfiguracja > Region > Język_ lub uruchom `omarchy language <code>` w terminalu (`omarchy language list` pokazuje kody). Menu, pulpit i własne powiadomienia Omarchy zmieniają język od razu, a każda aplikacja, którą otworzysz później, również. Aplikacje, które były już otwarte, przełączą się po ich ponownym uruchomieniu.

Aby zachować język, ale zapisywać daty, godziny, liczby, pieniądze, jednostki i rozmiary papieru tak, jak robi to inny region (na przykład angielski z europejskimi datami i zegarem 24-godzinnym), wybierz region w _Konfiguracja > Region > Formaty_, gdzie przy każdej opcji widać przykład, lub uruchom `omarchy region formats <code>` (`omarchy region formats list` pokazuje kody). _Tak samo jak język_ wraca do formatów właściwych dla języka. Podobnie jak zmiana języka, dotyczy to aplikacji, które otworzysz później.

Omarchy występuje w dwóch edycjach. Edycja chińska ma chińskie mirrory Omarchy oraz aplikacje działające w Chinach kontynentalnych zamiast zablokowanych, wraz z ich skrótami klawiszowymi; edycja globalna to cała reszta. Instalator wybiera edycję chińską na podstawie strefy czasowej Chin kontynentalnych. Aby przełączyć, wybierz _Chiny_ lub _Globalna_ w _Konfiguracja > Region > Edycja_ lub uruchom `omarchy region set cn` albo `omarchy region set global`. Dodaje to aplikacje i skróty klawiszowe edycji oraz od razu aktualizuje system z jej mirrorów; narzędzia deweloperskie, takie jak npm, pip i Go, podążą za tym po następnym restarcie. Na Apple Silicon pakiety Asahi nadal pochodzą z GitHuba, więc aktualizacja tam wymaga, aby GitHub był osiągalny.

### Pomoc, jeśli utkniesz

Jeśli utkniesz, zwykle znajdziesz kogoś chętnego do pomocy na kanale _#omarchy-help_ na [Discordzie społeczności](https://omarchy.org/discord).
