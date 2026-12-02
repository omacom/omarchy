# Pierwsze kroki

Omarchy instaluje się przy użyciu ISO. Możesz wybrać instalację na całym dysku, która przejmuje cały dysk, albo instalację w wolnym miejscu, która umieszcza Omarchy w nieprzydzielonym miejscu na dysku — tak właśnie dual bootujesz obok Windows lub innego OS (zobacz [instalacja dual-boot](50-dual-boot-install.md) — pamiętaj, że najpierw musisz wyłączyć BitLocker w Windows). Tak czy inaczej, instalacja domyślnie stosuje pełne szyfrowanie, a opcja instalacji na całym dysku wyczyści wybrany dysk, więc koniecznie zrób kopię zapasową, zanim użyjesz istniejącego dysku!

Na Macu z Apple Silicon instalujesz z macOS, bez ISO ani pamięci USB. Zobacz [Omarchy dla Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najpierw [pobierz ISO Omarchy](https://omarchy.org/), umieść je na pamięci USB (użyj [Rufus](https://rufus.ie/) w Windows, [balenaEtcher](https://etcher.balena.io/) na Macu albo [caligula](https://github.com/ifd3f/caligula) na Linuxie) i uruchom komputer z tej pamięci.

_Musisz wyłączyć Secure Boot i/lub TPM w BIOS. Musisz je wyłączyć, aby móc zainstalować Omarchy. To microsoftowe mechanizmy bezpieczeństwa przeznaczone dla Windows i dystrybucji Linuxa powiązanych z Microsoftem._

Następnie odpowiedz na pytania dotyczące konfiguracji i potwierdź je w ten sposób:

 ![install-config](images/install-config.webp)

Następnie wybierz dysk do instalacji i usiądź wygodnie, aby obejrzeć pokaz instalacji. Na najszybszych nowoczesnych maszynach można to zrobić w mniej niż minutę, ale nawet na starszym komputerze nie powinno to potrwać dłużej niż 5 minut.

 ![install-done](images/install-done.webp)

Teraz jesteś gotowy na Omarchy!

### Używaj klawiatury przewodowej lub 2.4ghz!

Szyfrowanie całego dysku nie pozwoli ci wpisać hasła z klawiatury Bluetooth podczas uruchamiania. Tak samo jak nie możesz użyć klawiatury Bluetooth, aby wejść do BIOS na PC. Będziesz potrzebować klawiatury, która używa dongla 2.4ghz albo kabla (co i tak jest znacznie przyjemniejsze ze względu na opóźnienia!). Osobiście uwielbiam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalacja dla innego właściciela

Jeśli przygotowujesz komputer dla kogoś innego — członka rodziny, nowego pracownika, kupującego — nie powinieneś odpowiadać na osobiste pytania w jego imieniu. Naciśnij `Ctrl + C` na samym pierwszym ekranie instalatora (wyborze klawiatury), a Omarchy zaproponuje przygotowanie komputera dla innego właściciela. System zainstaluje się od razu, ale cała osobista konfiguracja — układ klawiatury, nazwa użytkownika, hasło — zostanie odłożona do pierwszego uruchomienia komputera. Dysk nadal jest zaszyfrowany, a hasło wybrane przez nowego właściciela podczas tego pierwszego uruchomienia staje się również hasłem szyfrowania. (Komputer, którego już używałeś, również można przekazać bez ponownej instalacji — zobacz [resetowanie komputera](48-security.md).)

### Instalacje nienadzorowane

ISO może również zainstalować się całkowicie samodzielnie — bez klawiatury, bez kreatora — gdy otrzyma swoją konfigurację na drugim dysku. W ten sposób można traktować Omarchy jako obraz bazowy dla VM i flot maszyn. Zobacz [instalacje nienadzorowane](51-unattended-installs.md).

### Szyfrowanie

Omarchy jest zawsze instalowane z szyfrowaniem. To bezpieczny i odpowiedzialny wybór dla każdego komputera, który może zostać zgubiony lub ukradziony. Nie chcesz, aby ktokolwiek, kto ma dostęp do twojego sprzętu, mógł dostać się do twoich danych!

W przypadku komputera, który musi uruchamiać się bez nikogo, kto mógłby wpisać hasło dysku, takiego jak komputer zdalny albo taki, który przekazałeś agentowi, włącz zamiast tego [logowanie bez hasła](48-security.md#passwordless-login).

### Język

Omarchy mówi w 50 językach — tym samym zestawie co omarchy.org — a angielski jest językiem domyślnym. Aby przełączyć język, otwórz menu Omarchy i przejdź do _Konfiguracja > Region > Język_ albo uruchom `omarchy language <code>` w terminalu (`omarchy language list` pokazuje kody). Menu, pulpit i własne powiadomienia Omarchy zmieniają język natychmiast, a każda aplikacja, którą otworzysz później, również się dostosuje. Aplikacje, które były już otwarte, przełączą się po ich ponownym uruchomieniu.

Aby zachować język, ale zapisywać daty, godziny, liczby, pieniądze, jednostki i rozmiary papieru tak, jak robi to inny region (na przykład po angielsku, ale z europejskimi datami i zegarem 24-godzinnym), wybierz region w _Konfiguracja > Region > Formaty_, gdzie każdy wybór pokazuje przykład, albo uruchom `omarchy region formats <code>` (`omarchy region formats list` pokazuje kody). _Tak samo jak język_ przywraca formaty właściwe dla danego języka. Podobnie jak przełączenie języka, zmiana dotyczy aplikacji, które otworzysz później.

Omarchy występuje w dwóch edycjach. Edycja chińska ma chińskie mirrory Omarchy oraz aplikacje, które działają w Chinach kontynentalnych, w miejsce zablokowanych, wraz z ich skrótami klawiszowymi; edycja globalna to cała reszta. Instalator wybiera edycję chińską na podstawie strefy czasowej Chin kontynentalnych. Aby przełączyć edycję, wybierz _Chiny_ lub _Globalna_ w _Konfiguracja > Region > Edycja_ albo uruchom `omarchy region set cn` lub `omarchy region set global`. Dodaje to aplikacje i skróty klawiszowe danej edycji oraz od razu aktualizuje system z jej mirrorów; narzędzia programistyczne, takie jak npm, pip i Go, dostosują się po następnym ponownym uruchomieniu.

### Pomoc, jeśli utkniesz

Jeśli utkniesz, zwykle znajdziesz kogoś chętnego do pomocy na kanale _#omarchy-help_ na [społecznościowym Discordzie](https://omarchy.org/discord).
