# Pierwsze kroki

Omarchy instaluje się przy użyciu ISO. Możesz wybrać między instalacją na całym dysku, która przejmuje cały dysk, a instalacją w wolnym miejscu, która umieszcza Omarchy w nieprzydzielonym miejscu na dysku — w ten sposób uruchamiasz dual boot obok Windows lub innego systemu operacyjnego (zobacz [instalacja dual-boot](50-dual-boot-install.md) — pamiętaj, że najpierw musisz wyłączyć BitLocker w Windows). Tak czy inaczej instalacja domyślnie stosuje pełne szyfrowanie, a opcja całego dysku wymaże wybrany dysk, więc koniecznie zrób kopię zapasową przed użyciem istniejącego dysku!

Na Macu z Apple Silicon instalujesz zamiast tego z macOS, bez ISO ani pendrive'a USB. Zobacz [Omarchy na Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Najpierw pobierz ISO Omarchy](https://omarchy.org/), nagraj je na pendrive USB (użyj [Rufus](https://rufus.ie/) w Windows, [balenaEtcher](https://etcher.balena.io/) na Macu lub [caligula](https://github.com/ifd3f/caligula) w Linuksie) i uruchom komputer z tego pendrive'a.

_Musisz wyłączyć Secure Boot i/lub TPM w BIOS-ie. Musisz je wyłączyć, żeby móc zainstalować Omarchy. To schematy bezpieczeństwa Microsoftu przeznaczone dla Windows i powiązanych z Microsoftem dystrybucji Linuksa._

Następnie odpowiedz na pytania konfiguracyjne i potwierdź je tak jak tutaj:

 ![install-config](images/install-config.webp)

Następnie wybierz dysk do instalacji, usiądź wygodnie i oglądaj pokaz instalacji. Na najszybszych nowoczesnych maszynach może się skończyć w mniej niż minutę, ale nawet na starszym komputerze nie powinno to zająć więcej niż 5 minut.

 ![install-done](images/install-done.webp)

Teraz jesteś gotowy na Omarchy!

### Używaj klawiatury przewodowej lub 2.4ghz!

Szyfrowanie całego dysku nie pozwoli Ci wpisać hasła z klawiatury Bluetooth przy starcie. Tak samo jak nie możesz użyć klawiatury Bluetooth, żeby wejść do BIOS-u na PC. Będziesz potrzebować klawiatury, która korzysta z odbiornika 2.4ghz albo kabla (co i tak jest dużo lepsze pod względem opóźnień!). Osobiście uwielbiam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalacja dla innego właściciela

Jeśli przygotowujesz maszynę dla kogoś innego — członka rodziny, nowego pracownika, kupującego — nie powinieneś odpowiadać na osobiste pytania w jego imieniu. Naciśnij `Ctrl + C` na samym pierwszym ekranie instalatora (wybór klawiatury), a Omarchy zamiast tego zaproponuje przygotowanie maszyny dla innego właściciela. System zainstaluje się od razu, ale cała osobista konfiguracja — układ klawiatury, nazwa użytkownika, hasło — zostanie odłożona do pierwszego uruchomienia maszyny. Dysk nadal jest domyślnie szyfrowany, a hasło, które nowy właściciel wybierze przy tym pierwszym uruchomieniu, stanie się też hasłem szyfrowania. (Maszynę, której już używałeś, też można przekazać bez ponownej instalacji — zobacz [resetowanie komputera](48-security.md).)

### Instalacje nienadzorowane

ISO może też zainstalować się całkowicie samodzielnie — bez klawiatury, bez kreatora — gdy otrzyma swoją konfigurację na drugim dysku. W ten sposób można traktować Omarchy jako obraz bazowy dla VM i maszyn we flocie. Zobacz [instalacje nienadzorowane](51-unattended-installs.md).

### Szyfrowanie

Omarchy zawsze instaluje się z szyfrowaniem. To bezpieczny, odpowiedzialny wybór dla każdego komputera, który może zostać zgubiony lub ukradziony. Nie chcesz, żeby ktokolwiek z dostępem do Twojego sprzętu mógł dobrać się do Twoich danych!

W przypadku maszyny, która musi się uruchomić, gdy nie ma nikogo, kto wpisałby hasło dysku, takiej jak maszyna zdalna albo taka, którą przekazałeś agentowi, włącz zamiast tego [Logowanie bez hasła](48-security.md#passwordless-login).

### Język

Omarchy mówi w 50 językach — w tym samym zestawie co omarchy.org — a domyślnym jest angielski. Aby przełączyć, otwórz menu Omarchy i przejdź do _Setup > Region > Language_ lub uruchom `omarchy language <code>` w terminalu (`omarchy language list` pokazuje kody). Menu, pulpit i własne powiadomienia Omarchy od razu zmieniają język, a każda aplikacja, którą otworzysz później, też pójdzie za tym. Aplikacje, które były już otwarte, przełączą się po ich ponownym uruchomieniu.

Aby zachować język, ale zapisywać daty, godziny, liczby, pieniądze, jednostki i rozmiary papieru tak, jak robi to inny region (powiedzmy angielski z europejskimi datami i zegarem 24-godzinnym), wybierz region w _Setup > Region > Formats_, gdzie przy każdej opcji widać próbkę, lub uruchom `omarchy region formats <code>` (`omarchy region formats list` pokazuje kody). _Same as language_ wraca do formatów właściwych dla języka. Podobnie jak przełączenie języka, dotyczy to aplikacji, które otworzysz później.

Omarchy występuje w dwóch edycjach. Edycja China ma chińskie mirrory Omarchy oraz aplikacje działające w Chinach kontynentalnych zamiast zablokowanych, wraz z ich skrótami klawiszowymi; edycja globalna to cała reszta. Instalator wybiera edycję China na podstawie strefy czasowej Chin kontynentalnych. Aby przełączyć, wybierz _China_ lub _Global_ w _Setup > Region > Edition_ lub uruchom `omarchy region set cn` albo `omarchy region set global`. Od razu dodaje to aplikacje i skróty klawiszowe danej edycji oraz aktualizuje system z jej mirrorów; narzędzia programistyczne, takie jak npm, pip i Go, podążą za tym po następnym ponownym uruchomieniu.

### Pomoc, gdy utkniesz

Jeśli utkniesz, zwykle znajdziesz kogoś chętnego do pomocy na kanale _#omarchy-help_ na [społecznościowym Discordzie](https://omarchy.org/discord).
