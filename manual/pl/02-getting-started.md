# Pierwsze kroki

Omarchy instaluje się przy użyciu ISO. Możesz wybrać między instalacją na całym dysku, która przejmuje cały dysk, a instalacją w wolnym miejscu, która umieszcza Omarchy w nieprzydzielonym miejscu na dysku — w ten sposób uruchomisz dual boot obok Windowsa lub innego systemu operacyjnego (zobacz [instalacja dual boot](50-dual-boot-install.md) — pamiętaj, że najpierw musisz wyłączyć BitLocker w Windowsie). Tak czy inaczej, instalacja jest zawsze w pełni zaszyfrowana, a opcja całego dysku wyczyści wybrany dysk, więc przed użyciem istniejącego dysku koniecznie zrób kopię zapasową!

Na Macu z Apple Silicon instalujesz zamiast tego z macOS, bez ISO ani pamięci USB. Zobacz [Omarchy dla Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najpierw [pobierz ISO Omarchy](https://omarchy.org/), umieść je na pamięci USB (użyj [Rufus](https://rufus.ie/) w Windowsie, [balenaEtcher](https://etcher.balena.io/) na Macu lub [caligula](https://github.com/ifd3f/caligula) w Linuksie) i uruchom komputer z tej pamięci.

Są trzy ISO, więc wybierz to dla swojego komputera:

- **x86** dla komputerów PC z procesorem Intel lub AMD.
- **ARM** dla NVIDIA DGX Spark, laptopów RTX Spark od ASUS i Dell oraz Raspberry Pi 4.
- **Snapdragon** dla laptopów z procesorem Qualcomm Snapdragon.

W Chinach kontynentalnych zamiast tego pobierz ISO wydania chińskiego z [omarchy.cn](https://omarchy.cn/).

Omarchy obsługuje Secure Boot i [konfigurujesz go](48-security.md#secure-boot) po zainstalowaniu Omarchy. Sama pamięć USB nie może się jeszcze z nim uruchomić, więc wyłącz **Secure Boot** w ustawieniach UEFI przed uruchomieniem z pamięci, ale zostaw włączone **TPM 2.0**.

Nie jesteś gotowy do instalacji? Naciśnij `Space` na ekranie powitalnym instalatora, aby wypróbować pełny pulpit Omarchy bez dotykania dysków. Sprzęt i sterowniki Twojego komputera są konfigurowane na czas sesji, więc możesz naprawdę przetestować Wi-Fi, dźwięk, motywy i aplikacje.

Następnie odpowiedz na pytania dotyczące konfiguracji i potwierdź je w ten sposób:

 ![install-config](images/install-config.webp)

Następnie wybierz dysk do instalacji, usiądź wygodnie i patrz, jak toczy się instalacyjne widowisko. Na najszybszych nowoczesnych komputerach może się to skończyć w mniej niż minutę, ale nawet na starszym komputerze nie powinno to zająć więcej niż 5 minut.

 ![install-done](images/install-done.webp)

Teraz jesteś gotowy na Omarchy!

### Używaj klawiatury przewodowej lub 2.4ghz!

Szyfrowanie całego dysku nie pozwoli Ci wprowadzić hasła z klawiatury Bluetooth przy uruchomieniu. Tak samo jak nie możesz użyć klawiatury Bluetooth, aby wejść do BIOS-u na komputerze PC. Będziesz potrzebować klawiatury, która używa odbiornika 2.4ghz albo kabla (co i tak jest znacznie lepsze pod względem opóźnień!). Osobiście uwielbiam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalowanie dla innego właściciela

Jeśli przygotowujesz komputer dla kogoś innego — członka rodziny, nowego pracownika, kupującego — nie powinieneś odpowiadać na osobiste pytania w jego imieniu. Naciśnij `Ctrl + C` na samym pierwszym ekranie instalatora (wybór klawiatury), a Omarchy zaproponuje zamiast tego przygotowanie komputera dla innego właściciela. System instaluje się od razu, ale cała osobista konfiguracja — układ klawiatury, nazwa użytkownika, hasło — jest odkładana do pierwszego uruchomienia komputera. Dysk nadal jest zaszyfrowany, a hasło, które nowy właściciel wybierze przy tym pierwszym uruchomieniu, stanie się również hasłem szyfrowania. (Komputer, którego już używałeś, też można przekazać bez ponownej instalacji — zobacz [resetowanie komputera](48-security.md).)

### Instalacje nienadzorowane

ISO może też zainstalować się całkowicie samodzielnie — bez klawiatury, bez kreatora — gdy otrzyma swoją konfigurację na drugim dysku. W ten sposób traktujesz Omarchy jako obraz bazowy dla VM i flot komputerów. Zobacz [instalacje nienadzorowane](51-unattended-installs.md).

### Szyfrowanie

Omarchy jest zawsze instalowane z szyfrowaniem. To bezpieczny i odpowiedzialny wybór dla każdego komputera, który może zostać zgubiony lub ukradziony. Nie chcesz, żeby ktokolwiek z dostępem do Twojego sprzętu mógł dostać się do Twoich danych!

W przypadku komputera, który musi uruchomić się, gdy nie ma nikogo, kto mógłby wpisać hasło dysku, na przykład komputera zdalnego lub takiego, który przekazałeś agentowi, włącz zamiast tego [logowanie bez hasła](48-security.md#passwordless-login).

### Język

Omarchy mówi w 50 językach — to ten sam zestaw co na omarchy.org — a angielski jest domyślny. Aby go zmienić, otwórz menu Omarchy i przejdź do _Setup > Region > Language_ lub uruchom `omarchy language <code>` w terminalu (`omarchy language list` pokazuje kody). Menu, pulpit i własne powiadomienia Omarchy od razu zmieniają język, a każda aplikacja, którą otworzysz później, również za tym podąża. Aplikacje, które były już otwarte, zmienią język po ich ponownym uruchomieniu.

Aby zachować język, ale zapisywać daty, godziny, liczby, pieniądze, jednostki i formaty papieru tak, jak robi to inny region (powiedzmy angielski z europejskimi datami i zegarem 24-godzinnym), wybierz region w _Setup > Region > Formats_, gdzie każda opcja pokazuje przykład, lub uruchom `omarchy region formats <code>` (`omarchy region formats list` pokazuje kody). _Same as language_ wraca do formatów właściwych dla języka. Podobnie jak zmiana języka, dociera to do aplikacji, które otworzysz później.

Omarchy występuje w dwóch wydaniach. Wydanie chińskie ma chińskie mirrory Omarchy oraz aplikacje, które działają w Chinach kontynentalnych, w miejsce zablokowanych, wraz z ich skrótami klawiszowymi; wydanie globalne to cała reszta. Instalator wybiera wydanie chińskie na podstawie strefy czasowej Chin kontynentalnych. Aby je zmienić, wybierz _China_ lub _Global_ w _Setup > Region > Edition_ lub uruchom `omarchy region set cn` albo `omarchy region set global`. Od razu dodaje aplikacje i skróty klawiszowe wydania oraz aktualizuje system z jego mirrorów; narzędzia deweloperskie, takie jak npm, pip i Go, podążą za tym po następnym ponownym uruchomieniu.

### Pomoc, gdy utkniesz

Jeśli utkniesz, zazwyczaj znajdziesz kogoś chętnego do pomocy na kanale _#omarchy-help_ na [społecznościowym Discordzie](https://omarchy.org/discord).
