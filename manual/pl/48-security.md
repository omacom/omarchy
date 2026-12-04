# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. To ma być system operacyjny, którego możesz używać do _Prawdziwej Pracy_ w _Prawdziwym Świecie_. Tam, gdzie zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Oto więc, co robimy:

1. *Szyfrowanie całego dysku jest zawsze włączone*: To najważniejszy krok w zapewnieniu fizycznej ochrony Twoich danych. Jeśli Twój komputer zostanie zgubiony lub ukradziony, dane są w pełni zaszyfrowane przy użyciu standardowego LUKS (Linux Unified Key Setup).
2. *Zapora sieciowa jest domyślnie włączona*: Cały ruch przychodzący jest domyślnie blokowany, z kilkoma wyjątkami: port 53317 dla [LocalSend](https://localsend.org/); zapytania DNS do własnego resolvera komputera pod adresem mostka Docker (172.17.0.1), przyjmowane z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom; oraz multicast DNS (port 5353), który pozwala drukarkom i innym urządzeniom w Twojej sieci odnajdywać się nawzajem, a także rozgłasza tam nazwę Twojego komputera. Oprócz tego zapora zachowuje standardowe zezwolenia UFW dla ping, pobierania adresu z routera (DHCP) oraz wykrywania UPnP. Nawet ssh jest wyłączone, dopóki nie włączysz go przez _Setup > Security > SSHD_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczeniem liczby prób, chroniącym przed brute force). Blokujemy nawet dostęp do Dockera przy użyciu konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby zapobiec przypadkowemu wystawieniu Twoich kontenerów na świat.
3. *Arch zawsze ma najnowsze aktualizacje*: Arch, dystrybucja bazowa, na której zbudowano Omarchy, jest dystrybucją rolling release. Oznacza to, że każda luka bezpieczeństwa, która zostanie odkryta i załatana w dowolnym pakiecie, jest szybko dostępna do instalacji przy użyciu `omarchy-update`. W ten sposób zawsze używasz najnowszych, najbezpieczniejszych wersji wszystkiego.
4. *Omarchy utrzymuje własne pakiety i mirror*: Omarchy domyślnie polega wyłącznie na pakietach z własnych repozytoriów Arch core/extra/multilib (a na maszynach ARM z repozytoriów Arch Linux ARM) oraz z własnego Omarchy Package Repository. Możesz instalować oprogramowanie bezpośrednio z AUR, ale instalacja bazowa tego nie robi — tylko kilka opcjonalnych instalacji, takich jak przeglądarki firm trzecich, pobiera pakiety z AUR.
5. *Cloudflare chroni nas przed DDoS*: Infrastruktura dystrybucji Omarchy — obrazy ISO, pakiety Omarchy, serwer lustrzany Arch — jest chroniona za potężną tarczą anty-DDoS Cloudflare i hostowana na ich CDN. Zapewnia to znakomitą dostępność.

## Zmiana haseł

Masz dwa hasła w instalacji z szyfrowaniem: jedno odblokowuje dysk przy starcie, a drugie służy do logowania i `sudo`. Kreator konfiguracji ustawia je jako takie same. _Update > Password_ w menu Omarchy zmienia oba naraz, więc pozostają takie same: pyta o bieżące hasło dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia Twoje hasło logowania tak, aby było zgodne. Bez szyfrowania dysku zmienia tylko Twoje hasło logowania. Jeśli zmiana zostanie przerwana, uruchom ponownie _Update > Password_: zapyta o hasło, które obecnie odblokowuje dysk, dokończy zmianę i ustawi Twoje hasło logowania na nie. Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy-drive-password` w terminalu.

## Przekazywanie komputera, z którego już korzystałeś

Jeśli przekazujesz swój komputer komuś innemu, nie musisz instalować go ponownie. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, wprowadź hasło szyfrowania dysku, jeśli zostaniesz o to poproszony, i uruchom ponownie. To wymazuje każde konto użytkownika i wszystko w `/home`, wyrzuca wszystkie pakiety i zmiany systemowe, które wprowadziłeś od instalacji, oraz czyszczy tożsamość maszyny — połączenia sieciowe, klucze hosta i wszystko. To, co uruchomi się z powrotem, to kreator konfiguracji z pierwszego uruchomienia, gotowy, aby nowy właściciel wprowadził własne imię i hasło, które odblokowuje także dysk, jeśli jest zaszyfrowany.

Działa to poprzez przywrócenie podstawowej migawki, którą instalator tworzy, więc jest dostępne tylko na maszynach zainstalowanych z ISO Omarchy. A na dysku zainstalowanym bez szyfrowania, co starsze instalatory umożliwiały, reset jest usunięciem, a nie bezpiecznym wymazaniem, więc jeśli dane były wrażliwe, zamiast tego wykonaj świeżą instalację.

## sudo bez hasła

Czasem chcesz, aby `sudo` przestało pytać, najczęściej gdy agent AI wykonuje dla Ciebie długą serię prac systemowych. _Setup > Security > Passwordless Sudo_ pyta, na jak długo zezwolić na dostęp: **15 minut**, **1 godzina**, **1 dzień** lub **Na stałe**. Czerwona ikona ostrzeżenia pojawia się obok innych wskaźników paska menu, gdy dostęp jest aktywny. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć dostęp. Możesz także podać własną liczbę minut (od 1 do 1440) za pomocą `omarchy-sudo-passwordless 30` lub użyć `omarchy-sudo-passwordless permanent`.

Dostęp czasowy wygasa automatycznie, w tym natychmiast po wznowieniu z uśpienia, które przekroczyło termin. Ponowne uruchomienie komputera kończy go wcześniej. Dostęp stały przetrwa ponowne uruchomienia i pozostaje włączony, dopóki go nie wyłączysz.

Aktualizacja lub usunięcie pakietu ustawień Omarchy kończy każde tymczasowe zezwolenie przed zmianą jego obsługi wygasania. Jeśli polecenie zgłasza błąd autoryzacji lub czyszczenia, rozwiąż go przed próbą włączenia kolejnego zezwolenia; błąd nie oznacza, że dostęp bez hasła jest nieaktywny.

Bądź co do tego trzeźwy: gdy jest włączone, wszystko działające jako Twój użytkownik może zrobić wszystko jako root bez pytania. To cały sens i to także całe ryzyko.

## Logowanie bez hasła

Niektóre maszyny muszą uruchamiać się, gdy nikogo nie ma, aby wpisać hasło dysku: maszyna zdalna, serwer domowy lub taka, którą przekazałeś agentowi. _Setup > Security > Passwordless Login_ umieszcza klucz odblokowujący dysk w obrazie rozruchowym, więc maszyna uruchamia się prosto do pulpitu, na **Następne uruchomienie**, **Następne 3 uruchomienia** lub **Zawsze**. Budzenie ze snu także przestaje pytać o hasło. Uruchom to ponownie, aby wyłączyć, co usuwa klucz z dysku.

Gdy jest włączone, szyfrowanie nie chroni już maszyny przed kimś, kto ją zabierze: klucz podróżuje wraz z nią. Włączaj je tylko na tak długo, jak potrzebujesz.

## Secure Boot

Secure Boot sprawia, że komputer sprawdza, czy bootloader i jądro są podpisane, zanim je uruchomi. Niektóre gry tego potrzebują, jak [Fortnite](26-gaming.md#fortnite). Działa na większości PC z Intel i AMD. Maci, Steam Deck oraz HP ZBook Ultra G3a 16 są wykluczone. ZBook potrzebuje obejścia problemu uśpienia, które koliduje z Secure Boot.

### Zanim zaczniesz

- Jeśli używasz także Windows z BitLocker, [wstrzymaj BitLocker](#windows-and-bitlocker) przed zmianą czegokolwiek w ustawieniach UEFI.
- Uruchom `omarchy update` i uruchom ponownie, jeśli o to poprosi.
- W ustawieniach UEFI włącz **TPM 2.0** (często nazywane Intel PTT lub AMD fTPM) oraz **IOMMU** (Intel VT-d lub AMD-Vi).
- Twoje ustawienia UEFI muszą pozwalać na wyczyszczenie kluczy Secure Boot. Niektóre laptopy, jak wiele Razer Blades, tego nie robią i nie mogą jeszcze używać Secure Boot.
- Uruchom `omarchy-boot-backend`. Jeśli powie `limine`, użyj _Setup > Security > Secure Boot_ w menu Omarchy (`Super + Space`) zamiast poniższych kroków. Najpierw przenosi Twój komputer do systemd-boot, bootloadera potrzebnego Secure Boot, co wymaga dwóch ponownych uruchomień i nie może zostać cofnięte, a następnie przeprowadza Cię przez włączanie Secure Boot. Przeniesienie usuwa Twoje starsze migawki, a Windows może zniknąć z menu rozruchowego, więc upewnij się, że własne menu rozruchowe komputera może uruchomić Windows, zanim zaczniesz. Jeśli tego elementu menu tam nie ma, Secure Boot nie jest dostępne w tej instalacji.
- Hibernacja nie działa, gdy Secure Boot jest włączone, a niektóre starsze migawki nie mogą zostać przywrócone.

### Włączanie Secure Boot

1. Sprawdź, czy Twój komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nic nie wypisuje, jesteś gotowy. Jeśli zgłasza problem, napraw go (zobacz [Rozwiązywanie problemów](#troubleshooting)) i uruchom sprawdzenie ponownie.

2. Jeśli już skonfigurowałeś Omarchy Secure Boot i zachowałeś jego klucze lub zarządzasz kluczami za pomocą `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj z kimkolwiek, kto zarządza tymi kluczami. Ich wyczyszczenie może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup`, wyczyść wszystkie klucze Secure Boot, jak pokazano w tabeli poniżej, a następnie zapisz i wyjdź.

3. Z powrotem w Omarchy, włącz Secure Boot i uruchom ponownie:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Większość komputerów sama włącza Secure Boot po tym. Jeśli Twój nie, włącz go w ustawieniach UEFI. Na płytach ASUS ustaw także **OS Type** na **Windows UEFI Mode**.

5. Sprawdź, czy działa. Każda linia powinna mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go z powrotem](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Wybierz opcję, która czyści **wszystkie** klucze. Nie wybieraj **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc sprawdź instrukcję komputera, jeśli nie możesz tego znaleźć.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, a następnie **Delete All Keys**. Pozostaw Custom Mode włączony. Jeśli ekran pozostaje czarny przy uruchamianiu później na komputerze stacjonarnym z kartą graficzną, podłącz monitor do płyty głównej zamiast tego. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. W niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, a następnie _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli oferuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, a następnie potwierdź przy ponownym uruchomieniu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pozostaw **Enforce Secure Boot** włączone. |

### Windows i BitLocker

Jeśli używasz także Windows z BitLocker, zapisz swój 48-cyfrowy klucz odzyskiwania gdzieś indziej niż na tym komputerze. Przed zmianą jakichkolwiek ustawień UEFI otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy włączyć BitLocker z powrotem, uruchom Windows z własnego menu rozruchowego komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłączanie Secure Boot

1. Jeśli używasz Windows z BitLocker, [wstrzymaj go](#windows-and-bitlocker) najpierw.
2. Uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Disabled**.
3. Z powrotem w Omarchy, uruchom:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go z powrotem](#windows-and-bitlocker).

### Rozwiązywanie problemów

| Problem | Rozwiązanie |
|---|---|
| Sprawdzenie wspomina moduły DKMS | Secure Boot nie może załadować sterowników, które Twój komputer zbudował sam. Usuń pakiet `-dkms`, który wymienia, oraz jego pozostały folder w `/var/lib/dkms`, lub zastąp go podpisaną wersją Omarchy, taką jak `linux-omarchy-nvidia-open` dla `nvidia-open-dkms`. Dla kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki wymagają, aby `linux-omarchy` było Twoim jedynym jądrem i nie było wstrzymywane przed aktualizacjami. |
| Brak TPM 2.0 | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU jest niedostępne | Włącz **Intel VT-d** lub **AMD-Vi** w ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy-boot-rebuild` i uruchom ponownie. |
| Błąd klucza `immutable` podczas rejestracji | Twoje oprogramowanie układowe mogło wyczyścić tylko jeden klucz. Jeśli konfigurujesz z nowymi kluczami, użyj opcji, która czyści **wszystkie** klucze Secure Boot. |
| `SecureBoot=0` po ponownym uruchomieniu | Włącz **Secure Boot** w ustawieniach UEFI. Na płytach ASUS ustaw także **OS Type** na **Windows UEFI Mode**. |
| Błąd `extra signature` | Inne narzędzie, takie jak `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w linii `sbctl tracking`. Jeśli błąd wymienia jądro, zainstaluj je ponownie za pomocą `sudo pacman -S linux-omarchy`. Jeśli wymienia loader, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Następnie uruchom `sudo omarchy-boot-rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Przywracanie ustawień fabrycznych lub przywracanie migawki odmawia uruchomienia | Najpierw [wyłącz Secure Boot](#turn-off-secure-boot). |

## Klucze podpisywania

Klucz publiczny dla wszystkich podpisów ISO i pakietu repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([sprawdź na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i będzie używany do bezproblemowego wdrażania wszelkich potencjalnych aktualizacji.

Możesz znaleźć podpis dla każdej wersji ISO, dodając `.sig` do jej URL, jak `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
