# Pierwsze kroki

Omarchy instaluje się przy użyciu ISO. Możesz wybrać między instalacją na całym dysku, która przejmuje cały dysk, a instalacją w wolnym miejscu, która umieszcza Omarchy w nieprzydzielonym miejscu na dysku — tak właśnie działa dual boot obok Windowsa lub innego systemu operacyjnego (zobacz [instalacja dual boot](50-dual-boot-install.md) — pamiętaj, że najpierw musisz wyłączyć BitLocker w Windowsie). Tak czy inaczej, instalacja domyślnie stosuje pełne szyfrowanie, a opcja całego dysku wyczyści wybrany dysk, więc przed użyciem istniejącego koniecznie zrób kopię zapasową!

Na Macu z Apple Silicon instalujesz zamiast tego z macOS, bez ISO ani pamięci USB. Zobacz [Omarchy dla Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Najpierw pobierz ISO Omarchy](https://omarchy.org/), umieść je na pamięci USB (użyj [Rufus](https://rufus.ie/) w Windowsie, [balenaEtcher](https://etcher.balena.io/) na Macu lub [caligula](https://github.com/ifd3f/caligula) w Linuksie) i uruchom komputer z tej pamięci.

_Musisz wyłączyć Secure Boot i/lub TPM w BIOS-ie. Musisz je wyłączyć, aby móc zainstalować Omarchy. To schematy bezpieczeństwa Microsoftu przeznaczone dla Windowsa i dystrybucji Linuksa powiązanych z Microsoftem._

Następnie odpowiedz na pytania konfiguracyjne i potwierdź je w ten sposób:

 ![install-config](images/install-config.webp)

Następnie wybierz dysk do instalacji, usiądź wygodnie i oglądaj pokaz instalacji. Na najszybszych nowoczesnych maszynach może to potrwać mniej niż minutę, ale nawet na starszym komputerze nie powinno zająć więcej niż 5 minut.

 ![install-done](images/install-done.webp)

Teraz jesteś gotowy na Omarchy!

### Używaj klawiatury przewodowej lub 2.4ghz!

Pełne szyfrowanie dysku nie pozwoli Ci wpisać hasła z klawiatury Bluetooth podczas uruchamiania. Tak samo jak nie możesz użyć klawiatury Bluetooth, aby wejść do BIOS-u na PC. Będziesz potrzebować klawiatury, która używa odbiornika 2.4ghz albo kabla (co i tak jest znacznie przyjemniejsze ze względu na opóźnienia!). Osobiście uwielbiam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalacja dla innego właściciela

Jeśli przygotowujesz maszynę dla kogoś innego — członka rodziny, nowego pracownika, kupującego — nie powinieneś odpowiadać na osobiste pytania w jego imieniu. Naciśnij `Ctrl + C` na samym pierwszym ekranie instalatora (wybór klawiatury), a Omarchy zaproponuje zamiast tego przygotowanie maszyny dla innego właściciela. System instaluje się od razu, ale cała osobista konfiguracja — układ klawiatury, nazwa użytkownika, hasło — jest odkładana do pierwszego uruchomienia maszyny. Dysk nadal jest domyślnie szyfrowany, a hasło, które nowy właściciel wybierze przy tym pierwszym uruchomieniu, staje się również hasłem szyfrowania. (Maszynę, której już używałeś, można też przekazać bez ponownej instalacji — zobacz [resetowanie komputera](48-security.md).)

### Instalacje nienadzorowane

ISO może też zainstalować się całkowicie samodzielnie — bez klawiatury, bez kreatora — gdy otrzyma swoją konfigurację na drugim dysku. W ten sposób traktuje się Omarchy jako obraz bazowy dla VM i maszyn flotowych. Zobacz [instalacje nienadzorowane](51-unattended-installs.md).

### Szyfrowanie

Omarchy zawsze instaluje się z szyfrowaniem. To bezpieczny, odpowiedzialny wybór dla każdego komputera, który może zostać zgubiony lub ukradziony. Nie chcesz, aby ktokolwiek mający dostęp do Twojego sprzętu mógł dostać się do Twoich danych!

W przypadku maszyny, która musi uruchamiać się bez nikogo, kto wpisałby hasło dysku, takiej jak maszyna zdalna lub taka, którą przekazałeś agentowi, włącz zamiast tego [Logowanie bez hasła](48-security.md#passwordless-login).

### Język

Omarchy mówi w 50 językach — tym samym zestawie co omarchy.org — a angielski jest domyślny. Aby przełączyć, otwórz menu Omarchy i przejdź do _Konfiguracja > Region > Język_ lub uruchom `omarchy language <code>` w terminalu (`omarchy language list` pokazuje kody). Menu, pulpit i własne powiadomienia Omarchy zmieniają język natychmiast, a każda aplikacja, którą otworzysz później, również za tym podąża. Aplikacje, które były już otwarte, przełączą się po ich ponownym uruchomieniu.

Aby zachować język, ale zapisywać daty, godziny, liczby, pieniądze, jednostki i rozmiary papieru tak, jak robi to inny region (na przykład angielski z europejskimi datami i zegarem 24-godzinnym), wybierz region w _Konfiguracja > Region > Formaty_, gdzie każda opcja pokazuje próbkę, lub uruchom `omarchy region formats <code>` (`omarchy region formats list` pokazuje kody). _Tak samo jak język_ wraca do formatów właściwych dla danego języka. Podobnie jak przełączenie języka, dotyczy to aplikacji, które otworzysz później.

Omarchy występuje w dwóch edycjach. Edycja China ma chińskie mirrory Omarchy oraz aplikacje działające w Chinach kontynentalnych zamiast zablokowanych, wraz z ich skrótami klawiszowymi; edycja global to cała reszta. Instalator wybiera edycję China na podstawie strefy czasowej Chin kontynentalnych. Aby przełączyć, wybierz _Chiny_ lub _Globalna_ w _Konfiguracja > Region > Edycja_ lub uruchom `omarchy region set cn` albo `omarchy region set global`. Dodaje to aplikacje i skróty klawiszowe danej edycji oraz od razu aktualizuje system z jej mirrorów; narzędzia deweloperskie, takie jak npm, pip i Go, podążą za tym po następnym ponownym uruchomieniu. Na maszynach ARM pakiety systemowe nadal pochodzą z mirrorów globalnych, ponieważ chińskie mają na razie tylko pakiety x86.

### Pomoc, jeśli utkniesz

Jeśli utkniesz, zwykle znajdziesz kogoś chętnego do pomocy na kanale _#omarchy-help_ w [społecznościowym Discordzie](https://omarchy.org/discord).
