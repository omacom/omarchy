# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. Ma to być system operacyjny, którego możesz używać do _Prawdziwej Pracy_ w _Prawdziwym Świecie_. Taki, w którym utrata laptopa nie może doprowadzić do kryzysu bezpieczeństwa. Oto więc, co robimy:

1. *Szyfrowanie całego dysku jest zawsze włączone*: To najważniejszy krok w fizycznej ochronie Twoich danych. Jeśli Twój komputer zostanie zgubiony lub ukradziony, dane są w pełni zaszyfrowane przy użyciu standardowego LUKS (Linux Unified Key Setup).
2. *Zapora sieciowa jest domyślnie włączona*: Cały ruch przychodzący jest domyślnie blokowany, z kilkoma wyjątkami: port 53317 dla [LocalSend](https://localsend.org/); zapytania DNS do własnego resolvera komputera pod adresem mostka Docker (172.17.0.1), przyjmowane z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom; oraz multicast DNS (port 5353), który pozwala drukarkom i innym urządzeniom w Twojej sieci odnajdywać się nawzajem, a także rozgłasza tam nazwę Twojego komputera. Oprócz tego zapora sieciowa zachowuje standardowe zezwolenia UFW dla polecenia ping, uzyskiwania adresu z routera (DHCP) i wykrywania UPnP. Nawet ssh jest wyłączone, dopóki nie włączysz go przez _Setup > Security > SSHD_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczeniem liczby prób, aby chronić przed atakami brute force). Blokujemy nawet dostęp do Dockera przy użyciu konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby zapobiec przypadkowemu wystawieniu Twoich kontenerów na świat.
3. *Arch zawsze ma najnowsze aktualizacje*: Arch, bazowa dystrybucja, na której zbudowano Omarchy, jest dystrybucją typu rolling. Oznacza to, że każda luka bezpieczeństwa, która zostanie odkryta i załatana w dowolnym pakiecie, jest szybko dostępna do instalacji przy użyciu `omarchy-update`. W ten sposób zawsze używasz najnowszych, najbezpieczniejszych wersji wszystkiego.
4. *Omarchy utrzymuje własne pakiety i mirror*: Omarchy domyślnie polega wyłącznie na pakietach z własnych repozytoriów Arch core/extra/multilib (a na maszynach ARM – Arch Linux ARM) oraz na własnym Omarchy Package Repository. Możesz instalować oprogramowanie bezpośrednio z AUR, ale instalacja bazowa tego nie robi – tylko kilka opcjonalnych instalacji, takich jak przeglądarki firm trzecich, pobiera pakiety z AUR.
5. *Cloudflare chroni nas przed DDoS*: Infrastruktura dystrybucji Omarchy – obrazy ISO, pakiety Omarchy, mirror Arch – jest chroniona za potężną tarczą anty-DDoS Cloudflare i hostowana w ich CDN. Zapewnia to znakomitą dostępność.

## Zmiana haseł

Masz dwa hasła w instalacji z szyfrowaniem: jedno odblokowuje dysk podczas rozruchu, a drugie służy do logowania i `sudo`. Kreator konfiguracji ustawia je jako takie same. _Update > Password_ w menu Omarchy zmienia oba naraz, więc pozostają takie same: prosi o bieżące hasło dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia do niego dopasowane hasło logowania. Bez szyfrowania dysku zmienia tylko hasło logowania. Jeśli zmiana zostanie przerwana, uruchom ponownie _Update > Password_: poprosi o hasło, które obecnie odblokowuje dysk, dokończy zmianę i ustawi do niego hasło logowania. Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy-drive-password` w terminalu.

## Przekazywanie dalej komputera, którego już używałeś

Jeśli przekazujesz swój komputer komuś innemu, nie musisz go ponownie instalować. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, w razie potrzeby podaj hasło szyfrowania dysku i uruchom ponownie komputer. Spowoduje to usunięcie każdego konta użytkownika i wszystkiego w `/home`, odrzucenie wszystkich pakietów i zmian systemowych wprowadzonych od czasu instalacji oraz wyczyszczenie tożsamości komputera – połączeń sieciowych, kluczy hosta i wszystkiego. Po ponownym uruchomieniu pojawi się kreator konfiguracji z pierwszego rozruchu, gotowy, aby nowy właściciel podał własną nazwę i hasło, które – jeśli dysk jest zaszyfrowany – również go odblokowuje.

Działa to poprzez przywrócenie bazowej migawki wykonanej przez instalator, więc jest dostępne tylko na komputerach zainstalowanych z obrazu ISO Omarchy. A na dysku zainstalowanym bez szyfrowania, co pozwalały starsze instalatory, reset jest usunięciem danych, a nie bezpiecznym wymazaniem, więc jeśli dane były wrażliwe, zamiast tego wykonaj świeżą instalację.

## Sudo bez hasła

Czasem chcesz, aby `sudo` przestało pytać o hasło, najczęściej gdy agent AI wykonuje za Ciebie długi odcinek pracy systemowej. _Setup > Security > Passwordless Sudo_ pyta, na jak długo zezwolić na dostęp: **15 minut**, **1 godzina**, **1 dzień** lub **Na stałe**. Czerwona ikona ostrzeżenia pojawia się obok pozostałych wskaźników paska menu, gdy dostęp jest aktywny. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć dostęp. Możesz też podać własną liczbę minut (od 1 do 1440) za pomocą `omarchy-sudo-passwordless 30` albo użyć `omarchy-sudo-passwordless permanent`.

Dostęp ograniczony czasowo wygasa automatycznie, w tym natychmiast po wznowieniu ze wstrzymania, które przekroczyło termin. Ponowne uruchomienie komputera kończy go wcześniej. Dostęp stały przetrwa ponowne uruchomienia i pozostaje włączony, dopóki go nie wyłączysz.

Aktualizacja lub usunięcie pakietu ustawień Omarchy kończy każde tymczasowe przyznanie dostępu, zanim zmieni się jego obsługa wygasania. Jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed próbą włączenia kolejnego przyznania; błąd nie oznacza, że dostęp bez hasła jest nieaktywny.

Miej co do tego jasność: gdy jest to włączone, wszystko działające jako Twój użytkownik może zrobić wszystko jako root bez pytania. To jest cały sens tego rozwiązania i zarazem całe ryzyko.

## Logowanie bez hasła

Niektóre komputery muszą uruchamiać się, gdy nie ma nikogo, kto wpisałby hasło dysku: komputer zdalny, serwer domowy albo taki, który przekazałeś agentowi. _Setup > Security > Passwordless Login_ umieszcza klucz odblokowujący dysk w obrazie rozruchowym, dzięki czemu komputer uruchamia się prosto do pulpitu, na **następne uruchomienie**, **następne 3 uruchomienia** lub **zawsze**. Budzenie ze snu również przestaje pytać o hasło. Uruchom to ponownie, aby wyłączyć, co usuwa klucz z dysku.

Gdy jest to włączone, szyfrowanie nie chroni już komputera przed kimś, kto go zabierze: klucz podróżuje razem z nim. Włączaj to tylko na tak długo, jak tego potrzebujesz.

## Secure Boot

Omarchy oferuje opcjonalny UEFI Secure Boot na x86_64 z programami rozruchowymi i jądrami podpisanymi przez Omarchy. Nie generujesz, nie przechowujesz ani nie rotujesz kluczy podpisywania jądra na swoim komputerze: Omarchy podpisuje program rozruchowy i jądro centralnie, a `omarchy-boot-secure` rejestruje publiczny Root CA Omarchy obok kluczy Microsoft.

Przed włączeniem Secure Boot upewnij się, że Twój komputer spełnia te wymagania:

- **Oprogramowanie układowe UEFI x86_64** z **TPM 2.0** i **sprzętowym IOMMU** (Intel VT-d lub AMD-Vi) włączonymi w ustawieniach UEFI. BIOS / uruchamianie w trybie legacy, komputery Mac z procesorami Intel i T2, Steam Deck, HP ZBook Ultra G3a 16 oraz ARM (`aarch64`) nie są obecnie obsługiwane.
- **`systemd-boot` jest aktywny:** sprawdź to za pomocą `omarchy-boot-backend`. Jeśli Twój komputer używa Limine, najpierw przełącz go za pomocą _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), co wymaga dwóch udanych uruchomień do zakończenia, i potwierdź `Switch: active` za pomocą `omarchy-boot-switch status`. Przełączenie usuwa migawki Limine i może usunąć wpisy innych systemów operacyjnych z menu rozruchu.
- **Brak aktywnych modułów DKMS:** w trybie kernel lockdown lokalnie zbudowane niepodpisane moduły DKMS nie mogą się ładować. Usuń wszystkie pakiety `*-dkms` i pozostałe drzewa w `/var/lib/dkms` albo przełącz się na gotowe pakiety sterowników Omarchy (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **Tryb UEFI Setup Mode (lub istniejące klucze `sbctl`):** oprogramowanie układowe musi pozwalać Ci wyczyścić klucze Secure Boot i przejść do trybu Setup Mode, aby `omarchy-boot-secure` mogło zarejestrować Root CA Omarchy. Laptopy, których oprogramowanie układowe ukrywa zarządzanie kluczami Secure Boot (takie jak wiele modeli Razer Blade), nie mogą rejestrować własnych CA, dopóki Omarchy nie dostarczy shim podpisanego przez Microsoft.
- **Kompromis dotyczący hibernacji:** kernel lockdown blokuje wznawianie niezweryfikowanych obrazów hibernacji, więc hibernacja jest niedostępna, gdy Secure Boot jest włączony.

### Włączanie Secure Boot

1. Uruchom `omarchy update` i uruchom ponownie komputer, jeśli zainstalowano nowe jądro.

2. Zainstaluj narzędzie konfiguracyjne i sprawdź swój komputer, zanim dotkniesz ustawień UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Jeśli uruchamiasz dual-boot z Windows i **BitLocker**, wstrzymaj BitLocker w PowerShell Windows z podwyższonymi uprawnieniami **przed** zmianą jakichkolwiek kluczy lub ustawień Secure Boot (w tym aktualizacji kluczy w trybie User Mode) i miej pod ręką 48-cyfrowy klucz odzyskiwania BitLocker:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Przejdź do trybu UEFI Setup Mode (jednorazowy krok w BIOS-ie).** Pomiń ten krok, jeśli już zarządzasz kluczami za pomocą `sbctl` w trybie User Mode lub jeśli Root CA Omarchy jest już zarejestrowany. Wykonaj kopię zapasową wszystkich niestandardowych kluczy, które chcesz zachować, uruchom ponownie komputer do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i wyczyść **wszystkie** klucze Secure Boot (nie wybieraj _Restore Factory Keys_, _Reset All Keys_ firmy Dell ani _Reset BIOS Defaults_):

   | Oprogramowanie układowe / producent | Gdzie przejść do trybu Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (pozostaw _Enforce Secure Boot_ włączone). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Pozostaw _Custom Mode_ włączony i unikaj _Reset All Keys_. Na komputerach stacjonarnych Dell XPS z dedykowanymi GPU (takimi jak XPS 8950/8960) przełącz monitor na wyjście zintegrowanego układu graficznego, jeśli po usunięciu kluczy ekran POST pozostanie pusty. |
   | **ThinkPad / Lenovo** | Użyj opcji właściwej dla danego modelu w _Security > Secure Boot_, która czyści **wszystkie** klucze Secure Boot. Wyczyszczenie tylko `PK` może pozostawić `KEK` i `db` jako niezmienne. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ lub _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (lub _Delete all Secure Boot variables_). |

5. Uruchom ponownie Omarchy i włącz Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Uruchom ponownie komputer. Wiele płyt włącza Secure Boot automatycznie po rejestracji; jeśli Twoja pozostawi go wyłączonym, otwórz ustawienia UEFI i ustaw **Secure Boot** na **Enabled**. Po ponownym uruchomieniu Omarchy sprawdź, czy wszystkie 14 kontroli przechodzi pomyślnie:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Jeśli uruchamiasz dual-boot z Windows, uruchom Windows z menu rozruchu oprogramowania układowego, aby potwierdzić, że uruchamia się czysto. Jeśli BitLocker został wstrzymany w kroku 3, sprawdź, czy `Confirm-SecureBootUEFI` zwraca `True` w PowerShell z podwyższonymi uprawnieniami, i wznów BitLocker, aby ponownie przypieczętował się do zaktualizowanej bazy danych Secure Boot:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Nigdy nie uruchamiaj `sbctl sign` na jądrze Omarchy ani na `systemd-boot` – oba są dostarczane wstępnie podpisane przez Omarchy, a `omarchy-boot-secure` odrzuca kopie ponownie podpisane lokalnie.

### Wyłączanie Secure Boot

1. Jeśli uruchamiasz dual-boot z Windows i BitLocker, wstrzymaj BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) przed zmianą ustawień UEFI Secure Boot lub przywróceniem kluczy fabrycznych.
2. Uruchom ponownie komputer do ustawień oprogramowania układowego UEFI i ustaw **Secure Boot** na **Disabled**.
3. Uruchom ponownie Omarchy i wykonaj:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` odmawia działania, gdy oprogramowanie układowe nadal zgłasza włączony Secure Boot, dzięki czemu nie możesz przypadkowo pozostawić komputera niemożliwego do uruchomienia. Po wyłączeniu możesz opcjonalnie przywrócić klucze fabryczne w BIOS-ie, a następnie uruchomić Windows, aby wznowić BitLocker.

### Rozwiązywanie problemów

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Usuń wymieniony pakiet `*-dkms` i pozostały katalog w `/var/lib/dkms` albo przełącz się na gotowy podpisany pakiet, taki jak `linux-omarchy-nvidia-open` lub `linux-omarchy-nvidia-580xx`, a następnie ponownie uruchom `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` lub `db-...`:** Wyczyszczono tylko `PK`. Użyj opcji oprogramowania układowego, która czyści **wszystkie** klucze Secure Boot, uruchom ponownie komputer i ponów `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` lub `Signed systemd-boot loader has an extra signature`:** Przestań śledzić zgłoszoną ścieżkę za pomocą `sudo sbctl remove-file <path>`, ponownie zainstaluj `linux-omarchy` lub `systemd-boot-omarchy-signed`, uruchom `sudo omarchy-boot-rebuild` i ponów próbę.
- **`Omarchy Secure Boot is enabled` podczas przywracania ustawień fabrycznych lub przywracania starej migawki:** Najpierw wyłącz Secure Boot w oprogramowaniu układowym i uruchom `sudo omarchy-boot-secure disable`.

## Klucze podpisywania

Klucz publiczny dla wszystkich podpisów ISO i pakietu repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i będzie używany do bezproblemowego wdrażania wszelkich potencjalnych aktualizacji.

Podpis dla dowolnego wydania ISO znajdziesz, dodając `.sig` do jego adresu URL, na przykład `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
