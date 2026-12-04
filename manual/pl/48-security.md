# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. To ma być system operacyjny, którego możesz używać do _Prawdziwej Pracy_ w _Prawdziwym Świecie_. W którym zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Oto, co robimy:

1. *Szyfrowanie całego dysku jest zawsze włączone*: To najważniejszy krok w zabezpieczeniu fizycznej ochrony Twoich danych. Jeśli Twój komputer zostanie zgubiony lub ukradziony, dane są w pełni zaszyfrowane przy użyciu standardowego LUKS (Linux Unified Key Setup).
2. *Zapora sieciowa jest domyślnie włączona*: Cały ruch przychodzący jest domyślnie blokowany, z kilkoma wyjątkami: port 53317 dla [LocalSend](https://localsend.org/); zapytania DNS do własnego resolvera komputera pod adresem mostka Docker (172.17.0.1), przyjmowane z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom; oraz multicast DNS (port 5353), który pozwala drukarkom i innym urządzeniom w Twojej sieci odnajdywać się nawzajem, a także rozgłasza tam nazwę Twojego komputera. Poza tym zapora zachowuje standardowe zezwolenia UFW dla ping, pobierania adresu z routera (DHCP) i wykrywania UPnP. Nawet ssh jest wyłączone, dopóki nie włączysz go w _Setup > Security > SSHD_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczeniem szybkości przeciwko atakom brute force). Blokujemy nawet dostęp do Dockera, używając konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby zapobiec przypadkowemu wystawieniu Twoich kontenerów na świat.
3. *Arch zawsze ma najnowsze aktualizacje*: Arch, dystrybucja bazowa, na której zbudowano Omarchy, jest dystrybucją rolling. Oznacza to, że każda luka bezpieczeństwa, która zostanie odkryta i załatana w dowolnym pakiecie, jest szybko dostępna do zainstalowania przy użyciu `omarchy-update`. W ten sposób zawsze używasz najnowszych, najbezpieczniejszych wersji wszystkiego.
4. *Omarchy utrzymuje własne pakiety i serwer lustrzany*: Omarchy domyślnie polega wyłącznie na pakietach z własnych repozytoriów Arch core/extra/multilib (a na maszynach ARM z repozytoriów Arch Linux ARM) oraz z własnego Omarchy Package Repository. Możesz instalować oprogramowanie bezpośrednio z AUR, ale instalacja bazowa tego nie robi — tylko kilka opcjonalnych instalacji, jak przeglądarki firm trzecich, pobiera z AUR.
5. *Cloudflare chroni nas przed DDoS*: Infrastruktura dystrybucji Omarchy — pliki ISO, pakiety Omarchy, serwer lustrzany Arch — jest chroniona za potężną tarczą anty-DDoS Cloudflare i hostowana w ich CDN. Zapewnia to znakomitą dostępność.

## Zmiana haseł

Na instalacji z szyfrowaniem masz dwa hasła: jedno odblokowuje dysk przy starcie, a drugie służy do logowania i `sudo`. Kreator konfiguracji ustawia je jako takie same. _Update > Password_ w menu Omarchy zmienia oba naraz, więc pozostają takie same: prosi o bieżące hasło dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia hasło logowania tak, aby się zgadzało. Bez szyfrowania dysku zmienia tylko hasło logowania. Jeśli zmiana zostanie przerwana, uruchom _Update > Password_ ponownie: zapyta o hasło, które obecnie odblokowuje dysk, dokończy zmianę i ustawi do niego hasło logowania. Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy-drive-password` w terminalu.

## Przekazywanie używanego wcześniej komputera

Jeśli przekazujesz swój komputer komuś innemu, nie musisz instalować go ponownie. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, w razie potrzeby podaj hasło szyfrowania dysku i uruchom ponownie. To wymazuje każde konto użytkownika i wszystko w `/home`, odrzuca wszystkie pakiety i zmiany systemowe wprowadzone od instalacji oraz czyści tożsamość maszyny — połączenia sieciowe, klucze hosta i wszystko inne. To, co wstanie, to kreator konfiguracji z pierwszego uruchomienia, gotowy, aby nowy właściciel wpisał własne imię i nazwisko oraz hasło, które — jeśli dysk jest zaszyfrowany — również go odblokowuje.

Działa to poprzez przywrócenie bazowej migawki, którą tworzy instalator, więc jest dostępne tylko na maszynach zainstalowanych z ISO Omarchy. A na dysku zainstalowanym bez szyfrowania, jak pozwalały starsze instalatory, reset jest usunięciem, a nie bezpiecznym wymazaniem, więc jeśli dane były wrażliwe, zamiast tego wykonaj świeżą instalację.

## sudo bez hasła

Czasami chcesz, aby `sudo` przestało pytać, najczęściej gdy agent AI wykonuje dla Ciebie długi odcinek pracy systemowej. _Setup > Security > Passwordless Sudo_ pyta, na jak długo zezwolić na dostęp: **15 minut**, **1 godzina**, **1 dzień** lub **Na stałe**. Czerwona ikona ostrzeżenia pojawia się obok pozostałych wskaźników paska menu, gdy dostęp jest aktywny. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć dostęp. Możesz też podać własną liczbę minut (od 1 do 1440) za pomocą `omarchy-sudo-passwordless 30` albo użyć `omarchy-sudo-passwordless permanent`.

Dostęp czasowy wygasa automatycznie, w tym natychmiast po wznowieniu z uśpienia, które przekroczyło termin. Ponowne uruchomienie komputera kończy go wcześniej. Dostęp stały przetrwa ponowne uruchomienia i pozostaje włączony, dopóki go nie wyłączysz.

Aktualizacja lub usunięcie pakietu ustawień Omarchy kończy każde tymczasowe przyznanie dostępu, zanim zmieni się obsługa jego wygasania. Jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed próbą włączenia kolejnego przyznania dostępu; błąd nie oznacza, że dostęp bez hasła jest nieaktywny.

Miej co do tego jasność: gdy jest włączone, wszystko, co działa jako Twój użytkownik, może zrobić wszystko jako root bez pytania. O to właśnie chodzi i na tym właśnie polega całe ryzyko.

## Logowanie bez hasła

Niektóre maszyny muszą uruchamiać się, gdy nie ma nikogo, kto wpisałby hasło dysku: maszyna zdalna, serwer domowy albo taka, którą przekazałeś agentowi. _Setup > Security > Passwordless Login_ umieszcza w obrazie rozruchowym klucz odblokowujący dysk, więc maszyna uruchamia się prosto do pulpitu, na **Następne uruchomienie**, **Następne 3 uruchomienia** lub **Zawsze**. Budzenie ze snu również przestaje pytać o hasło. Uruchom to ponownie, aby wyłączyć, co usuwa klucz z dysku.

Gdy jest włączone, szyfrowanie nie chroni już maszyny przed kimś, kto ją zabierze: klucz podróżuje razem z nią. Włączaj je tylko na tak długo, jak potrzebujesz.

## Secure Boot

Secure Boot sprawia, że Twój komputer sprawdza, czy bootloader i jądro są podpisane, zanim je uruchomi. Niektóre gry tego potrzebują, na przykład [Fortnite](26-gaming.md#fortnite). Działa na większości komputerów PC z procesorami Intel i AMD. Komputery Mac, Steam Deck i HP ZBook Ultra G3a 16 są wykluczone. ZBook potrzebuje obejścia problemu ze snem, które koliduje z Secure Boot.

### Zanim zaczniesz

- Jeśli używasz też Windows z BitLocker, [wstrzymaj BitLocker](#windows-and-bitlocker) przed zmianą czegokolwiek w ustawieniach UEFI.
- Uruchom `omarchy update` i uruchom ponownie, jeśli Cię o to poprosi.
- W ustawieniach UEFI włącz **TPM 2.0** (często nazywane Intel PTT lub AMD fTPM) oraz **IOMMU** (Intel VT-d lub AMD-Vi).
- Uruchom `omarchy-boot-backend`. Jeśli powie `limine`, najpierw przełącz na systemd-boot za pomocą _Update > Secure Bootloader_ w menu Omarchy (`Super + Space`) i uruchom ponownie dwukrotnie, gdy zostaniesz o to poproszony. Przełączenie usuwa starsze migawki, a Windows może zniknąć z menu rozruchowego (nadal możesz go uruchomić z własnego menu rozruchowego komputera). Jeśli tej pozycji menu tam nie ma, Secure Boot nie jest dostępne w tej instalacji.
- Twoje ustawienia UEFI muszą pozwalać na wyczyszczenie kluczy Secure Boot. Niektóre laptopy, jak wiele modeli Razer Blades, na to nie pozwalają i jeszcze nie mogą używać Secure Boot.
- Hibernacja nie działa, gdy Secure Boot jest włączone, a niektórych starszych migawek nie można przywrócić.

### Włączanie Secure Boot

1. Sprawdź, czy Twój komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nic nie wypisze, jesteś gotowy. Jeśli zgłosi problem, napraw go (zobacz [Rozwiązywanie problemów](#troubleshooting)) i uruchom kontrolę ponownie.

2. Jeśli masz już skonfigurowane Omarchy Secure Boot i zachowałeś jego klucze albo zarządzasz kluczami przy użyciu `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj się z osobą zarządzającą tymi kluczami. Wyczyszczenie ich może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup`, wyczyść wszystkie klucze Secure Boot, jak pokazano w tabeli poniżej, a następnie zapisz i wyjdź.

3. Z powrotem w Omarchy włącz Secure Boot i uruchom ponownie:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Większość komputerów sama włącza Secure Boot po tym kroku. Jeśli Twój tego nie zrobi, włącz je w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**.

5. Sprawdź, czy działa. Każda linia powinna mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go z powrotem](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Wybierz opcję, która czyści **wszystkie** klucze. Nie wybieraj **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc sprawdź instrukcję swojego komputera, jeśli nie możesz tego znaleźć.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, a następnie **Delete All Keys**. Pozostaw Custom Mode włączony. Jeśli ekran pozostanie potem czarny przy starcie na komputerze stacjonarnym z kartą graficzną, podłącz monitor do płyty głównej. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, a następnie _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli zaproponuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, a następnie potwierdź przy ponownym uruchomieniu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pozostaw **Enforce Secure Boot** włączone. |

### Windows i BitLocker

Jeśli używasz też Windows z BitLocker, zapisz swój 48-cyfrowy klucz odzyskiwania w miejscu innym niż ten komputer. Przed zmianą jakichkolwiek ustawień UEFI otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy włączyć BitLocker z powrotem, uruchom Windows z własnego menu rozruchowego komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłączanie Secure Boot

1. Jeśli używasz Windows z BitLocker, [najpierw go wstrzymaj](#windows-and-bitlocker).
2. Uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Disabled**.
3. Z powrotem w Omarchy uruchom:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go z powrotem](#windows-and-bitlocker).

### Rozwiązywanie problemów

| Problem | Rozwiązanie |
|---|---|
| Kontrola wspomina o modułach DKMS | Secure Boot nie może wczytywać sterowników, które Twój komputer zbudował samodzielnie. Usuń wskazany przez nią pakiet `-dkms` oraz pozostały po nim folder w `/var/lib/dkms` albo zastąp go podpisaną wersją od Omarchy, na przykład `linux-omarchy-nvidia-open` zamiast `nvidia-open-dkms`. W przypadku kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki wymagają, aby `linux-omarchy` było Twoim jedynym jądrem i nie było wstrzymywane przed aktualizacjami. |
| Brakuje TPM 2.0 | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU jest niedostępne | Włącz **Intel VT-d** lub **AMD-Vi** w ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy-boot-rebuild` i uruchom ponownie. |
| Błąd `immutable` klucza podczas rejestrowania | Twoje oprogramowanie układowe mogło wyczyścić tylko jeden klucz. Jeśli konfigurujesz z nowymi kluczami, użyj opcji, która czyści **wszystkie** klucze Secure Boot. |
| `SecureBoot=0` po ponownym uruchomieniu | Włącz **Secure Boot** w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**. |
| Błąd `extra signature` | Inne narzędzie, takie jak `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w linii `sbctl tracking`. Jeśli błąd wskazuje jądro, zainstaluj je ponownie za pomocą `sudo pacman -S linux-omarchy`. Jeśli wskazuje loader, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Następnie uruchom `sudo omarchy-boot-rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Przywracanie ustawień fabrycznych lub przywracanie migawki odmawia uruchomienia | [Najpierw wyłącz Secure Boot](#turn-off-secure-boot). |

## Klucze podpisywania

Klucz publiczny dla wszystkich podpisów ISO i pakietu repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj w openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i będzie używany do płynnego wdrażania wszelkich potencjalnych aktualizacji.

Podpis dla dowolnego wydania ISO znajdziesz, dodając `.sig` do jego URL, na przykład `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
