# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. Ma to być system operacyjny, którego możesz używać do _Prawdziwej Pracy_ w _Prawdziwym Świecie_. W którym zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Oto więc, co robimy:

1. *Szyfrowanie całego dysku jest zawsze włączone*: To najważniejszy krok w zabezpieczaniu fizycznej ochrony Twoich danych. Jeśli Twój komputer zostanie zgubiony lub ukradziony, dane są w pełni zaszyfrowane przy użyciu standardowego LUKS (Linux Unified Key Setup).
2. *Zapora sieciowa jest domyślnie włączona*: Cały ruch przychodzący jest domyślnie blokowany, z kilkoma wyjątkami: port 53317 dla [LocalSend](https://localsend.org/); zapytania DNS do własnego resolvera komputera pod adresem mostka Docker (172.17.0.1), przyjmowane z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom; oraz multicast DNS (port 5353), który pozwala drukarkom i innym urządzeniom w Twojej sieci odnajdywać się nawzajem, a także rozgłasza tam nazwę Twojego komputera. Oprócz tego zapora zachowuje standardowe zezwolenia UFW dla pingu, pobierania adresu z routera (DHCP) i wykrywania UPnP. Nawet ssh jest wyłączone, dopóki nie włączysz go w _Setup > Security > SSHD_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczeniem szybkości przeciwko atakom brute force). Blokujemy nawet dostęp do Dockera, używając konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby zapobiec przypadkowemu wystawieniu kontenerów na świat.
3. *Arch zawsze ma najnowsze aktualizacje*: Arch, dystrybucja bazowa, na której zbudowane jest Omarchy, jest dystrybucją rolling release. Oznacza to, że każda luka bezpieczeństwa, która zostanie odkryta i załatana w dowolnym pakiecie, jest szybko dostępna do instalacji przy użyciu `omarchy-update`. W ten sposób zawsze używasz najnowszych, najbezpieczniejszych wersji wszystkiego.
4. *Omarchy utrzymuje własne pakiety i mirror*: Omarchy domyślnie polega wyłącznie na pakietach z własnych repozytoriów Arch core/extra/multilib (a na maszynach ARM — Arch Linux ARM) oraz na własnym Omarchy Package Repository. Możesz instalować oprogramowanie bezpośrednio z AUR, ale instalacja bazowa tego nie robi — tylko kilka opcjonalnych instalacji, jak przeglądarki firm trzecich, pobiera pakiety z AUR.
5. *Cloudflare chroni nas przed DDoS*: Infrastruktura dystrybucyjna Omarchy — obrazy ISO, pakiety Omarchy, mirror Arch — jest chroniona za potężną tarczą anty-DDoS Cloudflare i hostowana w ich CDN. Zapewnia to znakomitą dostępność.

## Zmiana haseł

W instalacji z szyfrowaniem masz dwa hasła: jedno odblokowuje dysk podczas rozruchu, a drugie służy do logowania i `sudo`. Kreator konfiguracji ustawia je jako takie same. _Update > Password_ w menu Omarchy zmienia oba naraz, więc pozostają takie same: pyta o bieżące hasło dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia Twoje hasło logowania tak, aby było zgodne. Bez szyfrowania dysku zmienia tylko hasło logowania. Jeśli zmiana zostanie przerwana, uruchom _Update > Password_ ponownie: zapyta o hasło, które obecnie odblokowuje dysk, dokończy zmianę i ustawi hasło logowania na to hasło. Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy-drive-password` w terminalu.

## Przekazywanie używanego już komputera

Jeśli przekazujesz komputer komuś innemu, nie musisz instalować go ponownie. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, w razie potrzeby podaj hasło szyfrowania dysku i uruchom ponownie. To usuwa każde konto użytkownika i wszystko w `/home`, wyrzuca wszystkie pakiety i zmiany systemowe wprowadzone od instalacji oraz czyści tożsamość maszyny — połączenia sieciowe, klucze hosta i wszystko. Po ponownym uruchomieniu pojawi się kreator konfiguracji z pierwszego rozruchu, gotowy, aby nowy właściciel wpisał własne imię i hasło, które odblokowuje również dysk, jeśli jest zaszyfrowany.

Działa to poprzez przywrócenie bazowej migawki wykonywanej przez instalator, więc jest dostępne tylko na maszynach zainstalowanych z ISO Omarchy. A na dysku zainstalowanym bez szyfrowania, co starsze instalatory dopuszczały, reset jest kasowaniem, a nie bezpiecznym wymazywaniem, więc jeśli dane były wrażliwe, wykonaj zamiast tego świeżą instalację. Jeśli włączyłeś Secure Boot, [wyłącz Secure Boot](#turn-off-secure-boot) przed resetem. Maszyna przeniesiona do systemd-boot na potrzeby Secure Boot wraca do pierwotnego programu rozruchowego, więc jej następny właściciel konfiguruje Secure Boot od początku.

## Sudo bez hasła

Czasami chcesz, aby `sudo` przestało pytać o hasło, najczęściej gdy agent AI wykonuje dla Ciebie długi odcinek pracy systemowej. _Setup > Security > Passwordless Sudo_ pyta, na jak długo zezwolić na dostęp: **15 minut**, **1 Hour**, **1 Day** lub **Permanently**. Obok pozostałych wskaźników paska menu pojawia się czerwona ikona ostrzeżenia, gdy dostęp jest aktywny. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć dostęp. Możesz także podać własną liczbę minut (od 1 do 1440) poleceniem `omarchy-sudo-passwordless 30` albo użyć `omarchy-sudo-passwordless permanent`.

Dostęp ograniczony czasowo wygasa automatycznie, w tym natychmiast po wznowieniu z uśpienia, które przekroczyło termin. Ponowne uruchomienie komputera kończy go wcześniej. Dostęp stały przetrwa ponowne uruchomienia i pozostaje włączony, dopóki go nie wyłączysz.

Aktualizacja lub usunięcie pakietu ustawień Omarchy kończy każde tymczasowe zezwolenie, zanim zmieni się jego obsługa wygasania. Jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed próbą włączenia kolejnego zezwolenia; błąd nie oznacza, że dostęp bez hasła jest nieaktywny.

Miej co do tego jasność: gdy jest włączone, wszystko działające jako Twój użytkownik może zrobić wszystko jako root bez pytania. To jest cały sens i to jest też całe ryzyko.

## Logowanie bez hasła

Niektóre maszyny muszą uruchamiać się, gdy nie ma nikogo, kto wpisałby hasło dysku: maszyna zdalna, serwer domowy lub taka, którą przekazałeś agentowi. _Setup > Security > Passwordless Login_ umieszcza klucz odblokowujący dysk w obrazie rozruchowym, więc maszyna uruchamia się prosto do pulpitu, na **Next boot**, **Next 3 boots** lub **Always**. Budzenie ze snu również przestaje pytać o hasło. Uruchom to ponownie, aby wyłączyć, co usuwa klucz z dysku.

Gdy jest włączone, szyfrowanie nie chroni już maszyny przed kimś, kto ją zabierze: klucz podróżuje razem z nią. Włączaj je tylko na tak długo, jak potrzebujesz.

## Secure Boot

Secure Boot sprawia, że komputer sprawdza, czy program rozruchowy i jądro są podpisane, zanim je uruchomi. Niektóre gry tego potrzebują, jak [Fortnite](26-gaming.md#fortnite). Działa na większości komputerów PC z procesorami Intel i AMD. Nie jest dostępny na maszynach ARM (laptopy RTX Spark, DGX Spark, laptopy Snapdragon, Raspberry Pi), komputerach Mac, Steam Deck ani HP ZBook Ultra G3a 16. ZBook potrzebuje obejścia problemu ze snem, które koliduje z Secure Boot.

### Zanim zaczniesz

- Jeśli używasz także Windows z BitLockerem, [wstrzymaj BitLocker](#windows-and-bitlocker) przed zmianą czegokolwiek w ustawieniach UEFI.
- Uruchom `omarchy update` i uruchom ponownie, jeśli o to poprosi.
- W ustawieniach UEFI włącz **TPM 2.0** (często nazywane Intel PTT lub AMD fTPM) oraz **IOMMU** (Intel VT-d lub AMD-Vi).
- Twoje ustawienia UEFI muszą pozwalać na wyczyszczenie kluczy Secure Boot. Niektóre laptopy, jak wiele Razer Blade, tego nie robią i jeszcze nie mogą używać Secure Boot.
- Najprostszy sposób to _Setup > Security > Secure Boot_ w menu Omarchy (`Super + Space`), które przeprowadzi Cię przez wszystko poniżej i otwiera się ponownie po każdym ponownym uruchomieniu. Jeśli tej pozycji menu tam nie ma, Secure Boot nie jest dostępne w tej instalacji.
- Najpierw uruchom `omarchy-boot-backend`. Jeśli powie `limine`, musisz użyć menu, ponieważ najpierw przenosi Twój komputer do systemd-boot, programu rozruchowego, którego potrzebuje Secure Boot. Zajmuje to dwa ponowne uruchomienia i nie można tego cofnąć. Przeniesienie usuwa starsze migawki, a Windows może zniknąć z menu rozruchowego, więc zanim zaczniesz, upewnij się, że własne menu rozruchowe komputera może uruchomić Windows.
- Hibernacja nie działa, gdy Secure Boot jest włączone, a niektóre starsze migawki nie mogą zostać przywrócone.

### Włączanie Secure Boot

1. Sprawdź, czy Twój komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nic nie wypisze, jesteś gotowy. Jeśli zgłosi problem, napraw go (zobacz [Troubleshooting](#troubleshooting)) i uruchom sprawdzanie ponownie.

2. Jeśli już skonfigurowałeś Omarchy Secure Boot i zachowałeś jego klucze albo zarządzasz kluczami przy użyciu `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj z osobą, która zarządza tymi kluczami. Ich wyczyszczenie może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie do ustawień UEFI poleceniem `systemctl reboot --firmware-setup`, wyczyść wszystkie klucze Secure Boot, jak pokazano w tabeli poniżej, a następnie zapisz i wyjdź.

3. Po powrocie do Omarchy włącz Secure Boot i uruchom ponownie:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Większość komputerów sama włącza Secure Boot po tym kroku. Jeśli Twój tego nie robi, włącz je w ustawieniach UEFI. Na płytach ASUS ustaw także **OS Type** na **Windows UEFI Mode**.

5. Sprawdź, czy działa. Każda linia powinna mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Wybierz opcję, która czyści **wszystkie** klucze. Nie wybieraj **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc jeśli nie możesz tego znaleźć, sprawdź instrukcję komputera.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, a potem **Delete All Keys**. Pozostaw Custom Mode włączony. Jeśli potem ekran pozostanie czarny przy starcie na komputerze stacjonarnym z kartą graficzną, podłącz monitor zamiast tego do płyty głównej. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. W niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a potem _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, a potem _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a potem _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli zaproponuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a potem _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, a potem potwierdź przy ponownym uruchomieniu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pozostaw **Enforce Secure Boot** włączone. |

### Windows i BitLocker

Jeśli używasz także Windows z BitLockerem, zapisz swój 48-cyfrowy klucz odzyskiwania w miejscu innym niż ten komputer. Przed zmianą jakichkolwiek ustawień UEFI otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy włączyć BitLocker ponownie, uruchom Windows z własnego menu rozruchowego komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłączanie Secure Boot

1. Jeśli używasz Windows z BitLockerem, najpierw [go wstrzymaj](#windows-and-bitlocker).
2. Uruchom ponownie do ustawień UEFI poleceniem `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Disabled**.
3. Po powrocie do Omarchy uruchom:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Rozwiązywanie problemów

| Problem | Rozwiązanie |
|---|---|
| Sprawdzanie wspomina moduły DKMS | Secure Boot nie może ładować sterowników, które Twój komputer zbudował sam. Usuń pakiet `-dkms`, który wymienia, oraz pozostały po nim folder w `/var/lib/dkms`, albo zastąp go podpisaną wersją Omarchy, na przykład `linux-omarchy-nvidia-open` zamiast `nvidia-open-dkms`. Dla kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki wymagają, aby `linux-omarchy` było Twoim jedynym jądrem i nie było wstrzymywane przed aktualizacjami. |
| Brakuje TPM 2.0 | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU jest niedostępne | Włącz **Intel VT-d** lub **AMD-Vi** w ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy-boot-rebuild` i uruchom ponownie. |
| Błąd `immutable` klucza podczas rejestrowania | Twoje oprogramowanie układowe mogło wyczyścić tylko jeden klucz. Jeśli konfigurujesz z nowymi kluczami, użyj opcji, która czyści **wszystkie** klucze Secure Boot. |
| `SecureBoot=0` po ponownym uruchomieniu | Włącz **Secure Boot** w ustawieniach UEFI. Na płytach ASUS ustaw także **OS Type** na **Windows UEFI Mode**. |
| Błąd `extra signature` | Inne narzędzie, na przykład `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w linii `sbctl tracking`. Jeśli błąd wymienia jądro, zainstaluj je ponownie poleceniem `sudo pacman -S linux-omarchy`. Jeśli wymienia program rozruchowy, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Następnie uruchom `sudo omarchy-boot-rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Reset do ustawień fabrycznych lub przywracanie migawki odmawia uruchomienia | Najpierw [wyłącz Secure Boot](#turn-off-secure-boot). |

## Klucze podpisywania

Klucz publiczny dla wszystkich podpisów ISO i pakietu repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i będzie używany do bezproblemowego wdrażania wszelkich ewentualnych aktualizacji.

Podpis dla dowolnego wydania ISO znajdziesz, dodając `.sig` do jego URL, na przykład `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Obrazy ISO edycji chińskiej zaczynają się zamiast tego od `omarchy-cn`, na przykład `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
