# Bezpieczeństwo

Omarchy podchodzi do bezpieczeństwa niezwykle poważnie. To ma być system operacyjny, na którym możesz wykonywać _Prawdziwą Pracę_ w _Prawdziwym Świecie_, w którym zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Od razu po instalacji, bez żadnej konfiguracji z twojej strony:

- **Bieżący obraz ISO Omarchy szyfruje twój system i pliki.** Używa LUKS, standardowego szyfrowania dysku w systemie Linux. Twoje hasło do dysku chroni twoje pliki, jeśli komputer zostanie zgubiony lub ukradziony. Starsze instalacje mogły zostać skonfigurowane bez szyfrowania.
- **Zapora sieciowa jest włączona.** Cały ruch przychodzący jest blokowany poza tym nielicznym, którego potrzebuje sieć domowa. Zobacz [zaporę sieciową](#the-firewall).
- **Poprawki bezpieczeństwa docierają szybko.** Arch, dystrybucja, na której opiera się Omarchy, to dystrybucja krocząca, więc poprawka każdej podatności jest dostępna, gdy tylko zostanie spakowana. Uruchom `omarchy update`, a już ją masz.
- **Twoje oprogramowanie pochodzi z krótkiej listy źródeł.** Zobacz [skąd pochodzi twoje oprogramowanie](#where-your-software-comes-from).

Pozostała część tego rozdziału dotyczy tego, co możesz zmienić: twoich haseł, tego, kiedy komputer o nie pyta, sposobu przekazania komputera dalej oraz Secure Boot. Informacje o logowaniu odciskiem palca i FIDO2 znajdziesz w sekcji [uwierzytelnianie sprzętowe](38-hardware-authentication.md).

## Zmiana haseł

Zaszyfrowana instalacja ma dwa hasła: jedno odblokowuje dysk przy starcie, drugie służy do logowania i `sudo`. Kreator konfiguracji ustawia je jako takie same, a opcja _Update > Password_ w menu Omarchy (`Super + Space`) zmienia oba naraz, więc pozostają takie same. Pyta o bieżące hasło do dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia twoje hasło logowania tak, aby się zgadzało.

- Na komputerze bez szyfrowania dysku zmienia tylko twoje hasło logowania.
- Jeśli zmiana zostanie przerwana, uruchom ponownie _Update > Password_. Zapyta o hasło, które obecnie odblokowuje dysk, dokończy zmianę i ustawi twoje hasło logowania na to hasło.
- Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy drive password` w terminalu.

## Sudo bez hasła

Czasami chcesz, aby `sudo` przestało pytać o hasło, najczęściej gdy agent AI wykonuje za ciebie długi odcinek pracy systemowej. Opcja _Setup > Security > Passwordless Sudo_ pyta, jak długo zezwolić na dostęp: **15 minut**, **1 godzina**, **1 dzień** lub **Na stałe**. Gdy dostęp jest aktywny, obok pozostałych wskaźników na górnym pasku pojawia się czerwona ikona ostrzeżenia. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć dostęp. Możesz też podać własną liczbę minut (od 1 do 1440) poleceniem `omarchy security passwordless sudo 30` albo użyć `omarchy security passwordless sudo permanent`.

Dostęp ograniczony czasowo wygasa automatycznie, w tym natychmiast po wznowieniu z uśpienia, które przekroczyło termin. Ponowne uruchomienie komputera kończy go wcześniej. Dostęp stały przetrwa ponowne uruchomienia i pozostaje włączony, dopóki go nie wyłączysz.

Aktualizacja Omarchy może zakończyć dostęp ograniczony czasowo przed czasem. A jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed ponowną próbą: błąd nie oznacza, że dostęp bez hasła jest wyłączony.

Miej co do tego jasność: gdy jest włączony, wszystko, co działa jako twój użytkownik, może zrobić wszystko jako root bez pytania. To jest cały sens i to jest też całe ryzyko.

## Logowanie bez hasła

Niektóre komputery muszą uruchamiać się, gdy nie ma nikogo, kto wpisałby hasło do dysku: komputer zdalny, serwer domowy lub taki, który przekazałeś agentowi. Opcja _Setup > Security > Passwordless Login_ umieszcza klucz odblokowujący dysk w obrazie rozruchowym, więc komputer uruchamia się prosto do twojego pulpitu, na **Następny rozruch**, **Następne 3 rozruchy** lub **Zawsze**. Budzenie ze snu także przestaje pytać o twoje hasło. Uruchom ją ponownie, aby ją wyłączyć, co usuwa klucz z dysku.

Gdy jest włączona, szyfrowanie nie chroni już komputera przed kimś, kto go zabierze: klucz podróżuje razem z nim. Włączaj ją tylko tak długo, jak jej potrzebujesz. (Informacje o instalacjach takich komputerów bez nadzoru znajdziesz w sekcji [instalacje nienadzorowane](06-unattended-installs.md).)

## Klucze SSH

Każdy komputer z TPM, układem zabezpieczającym wbudowanym w większość laptopów od 2016 roku, może mieć własny klucz SSH, powiązany z tym układem. Żaden sekret nigdy nie jest kopiowany między twoimi komputerami, a zgubienie laptopa oznacza usunięcie jednego klucza. Uruchom `omarchy security ssh key`, aby zobaczyć klucz publiczny tego komputera. Za pierwszym razem tworzy go.

Klucz działa bez hasła ani monitu, a jego plik jest bezużyteczny na żadnym innym komputerze, więc nie można go skopiować i użyć gdzie indziej. Program działający jako ty na tym komputerze może go jednak używać, gdy działa. Klucze TPM to ECDSA, a nie Ed25519, co akceptują zarówno GitHub, jak i OpenSSH.

Komputer bez TPM, taki jak Mac z Apple Silicon, nie otrzymuje klucza od Omarchy. Przygotuj własny, z hasłem.

Aby używać klucza między swoimi komputerami, zaloguj się poleceniem `gh auth login`, aby pokazać opcje Publish i Revoke w menu SSH.

1. Wybierz _Setup > Security > SSH > Publish SSH Key to GitHub_ na każdym komputerze albo uruchom `omarchy security ssh publish`. Tworzy klucz, jeśli jeszcze go nie ma, kopiuje go i otwiera stronę GitHub służącą do jego dodania. Nazwij go nazwą komputera, abyś mógł je odróżniać. To pozwala ci także wykonywać `git push` przez SSH.
2. Na komputerze, do którego chcesz się logować, wybierz _Setup > Security > SSH > Allow SSH Logins_ i zdecyduj się pobrać swoje klucze z GitHub.
3. Gdy dodajesz lub wycofujesz komputer, wybierz _Setup > Security > SSH > Sync SSH Keys from GitHub_ (albo uruchom `omarchy security ssh sync`) na tych, do których się logujesz. Dodaje klucze opublikowane od tego czasu i usuwa te, które usunąłeś z GitHub. Klucze dodane przez ciebie ręcznie pozostają nietknięte. Każde konto jest przypięte do swojego identyfikatora konta GitHub, więc jeśli ktoś inny kiedykolwiek przejmie twoją nazwę użytkownika, synchronizacja odmówi, zamiast wpuścić jego klucze. Po zmianie nazwy własnego konta zsynchronizuj nową nazwę.

Aby wycofać komputer lub odciąć zgubiony, wybierz _Setup > Security > SSH > Revoke SSH Key on GitHub_ (albo uruchom `omarchy security ssh revoke`). Otwiera stronę GitHub z twoimi kluczami i pokazuje odcisk tego komputera, abyś mógł usunąć właściwy, a następnie zsynchronizuj jak w kroku 3. Jeśli usuniesz ostatni klucz na swoim koncie GitHub, synchronizacja odmówi, zamiast zablokować ci dostęp, więc usuń ręcznie jego wiersz `github:` z `~/.ssh/authorized_keys`.

Jeśli każdy klucz na zsynchronizowanym koncie ma już lokalne ograniczenia SSH, synchronizacja zapisuje jego identyfikator konta GitHub w komentarzu `# omarchy-ssh-sync` w `~/.ssh/authorized_keys`. Usuń ten komentarz, aby przestać synchronizować, zachowując ograniczone klucze.

GitHub usuwa klucze, które nie były z nim używane przez rok. Komputer, który loguje się tylko do twoich pozostałych komputerów, odpadnie w ten sposób, a następna synchronizacja usunie mu dostęp.

## Agent SSH

Na komputerze z TPM Omarchy od razu uruchamia agenta SSH: agenta TPM, który przechowuje klucz tego komputera. Pozostałe klucze dodawane poleceniem `ssh-add` trafiają dalej do własnego agenta OpenSSH za nim, więc jeden agent obsługuje oba, a hasło klucza wpisujesz raz na logowanie.

Jeśli wcześniej skonfigurowałeś starszego agenta gcr, Omarchy zostawił go w spokoju. Wybierz _Setup > Security > SSH > Switch SSH to TPM_, aby się przenieść, a następnie wyloguj się i zaloguj ponownie. Tworzy klucz tego komputera, a jeśli `~/.ssh/config` wysyła ssh do gcr, wskazuje ten wiersz na agenta TPM i zachowuje stary plik jako `~/.ssh/config.bak`. Po każdym logowaniu uruchom `ssh-add path/to/private-key`, aby odblokować klucz, który gcr odblokowywał z twojego pęku kluczy.

Jeśli używasz 1Password do SSH, jego wiersz `IdentityAgent` w `~/.ssh/config` wysyła ssh poza kluczem tego komputera, a `omarchy security ssh key` informuje o tym. Usuń ten wiersz, aby używać klucza TPM, albo zachowaj oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje, jak pozwolić agentowi TPM sięgać także do kluczy 1Password.

## Zapora sieciowa

Zapora sieciowa jest domyślnie włączona i blokuje cały ruch przychodzący, z kilkoma wyjątkami:

| Dozwolone połączenia przychodzące | Powód |
| --- | --- |
| Port 53317 | Udostępnianie plików [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Pozwala drukarkom i innym urządzeniom w twojej sieci odnajdywać się nawzajem. Ogłasza tam także nazwę twojego komputera. |
| Ping, DHCP i wykrywanie UPnP | Standardowe zezwolenia UFW, w tym uzyskiwanie adresu od routera |
| Zapytania DNS z kontenerów Docker | Akceptowane tylko pod adresem mostka Docker (172.17.0.1), własnym resolverem komputera, z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom |

Dwie kolejne rzeczy są zablokowane, a mógłbyś się spodziewać, że będą otwarte:

- **SSH jest wyłączone**, dopóki nie włączysz go przez _Setup > Security > SSH > Allow SSH Logins_, co autoryzuje twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczeniem szybkości przeciw atakom siłowym). Opcja _Stop SSH Logins_ w tym samym menu wyłącza je ponownie.
- **Docker nie może przypadkiem otworzyć portów na świat.** Omarchy używa konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby twoje kontenery nie były wystawione na zewnątrz.

## Skąd pochodzi twoje oprogramowanie

Domyślnie Omarchy opiera się wyłącznie na pakietach z własnych repozytoriów Arch core/extra/multilib (na komputerach ARM z repozytoriów Arch Linux ARM) oraz z własnego repozytorium pakietów Omarchy. Możesz instalować oprogramowanie z AUR, ale instalacja podstawowa tego nie robi. Tylko kilka opcjonalnych instalacji, np. przeglądarki firm trzecich, pobiera z AUR.

Infrastruktura dystrybucyjna Omarchy (obrazy ISO, pakiety Omarchy, mirror Arch) jest hostowana w sieci CDN Cloudflare, za jej ochroną przed DDoS, co utrzymuje jej dostępność. Wszystko jest podpisane, zobacz [klucze do podpisywania](#signing-keys).

## Przekazywanie używanego komputera

Jeżeli przekazujesz swój komputer komuś innemu, nie musisz instalować go ponownie. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, wprowadź hasło szyfrowania dysku, jeśli zostaniesz poproszony, i uruchom ponownie.

To usuwa każde konto użytkownika i wszystko w `/home`, wyrzuca wszystkie pakiety i zmiany systemowe wprowadzone od instalacji oraz czyści tożsamość komputera: połączenia sieciowe, klucze hosta i wszystko. To, co wraca, to kreator konfiguracji z pierwszego rozruchu, gotowy, aby nowy właściciel wprowadził własną nazwę i hasło, które także odblokowuje dysk, jeśli jest zaszyfrowany.

Trzy rzeczy, które musisz wiedzieć najpierw:

- Działa przez przywrócenie bazowej [migawki](48-system-snapshots.md), którą tworzy instalator, więc jest dostępne tylko na komputerach zainstalowanych z obrazu ISO Omarchy.
- Przywracanie ustawień fabrycznych nie jest bezpiecznym wymazywaniem. Na niezaszyfrowanym dysku usuwa twoje pliki, a na zaszyfrowanym zmienia hasło bez ponownego szyfrowania tego, co tam było. Jeśli dane były wrażliwe, użyj procedury bezpiecznego wymazywania producenta dysku przed ponowną instalacją i przekazaniem komputera.
- Jeśli włączyłeś Secure Boot, [wyłącz go](#turn-off-secure-boot) przed resetowaniem. Komputer przeniesiony na systemd-boot dla Secure Boot wraca do pierwotnego bootloadera, więc jego następny właściciel konfiguruje Secure Boot od początku.

## Klucze do podpisywania

Każdy obraz ISO i pakiet Omarchy jest podpisany, abyś mógł sprawdzić, że to, co pobrałeś, jest tym, co opublikowało Omarchy. Klucz publiczny dla wszystkich podpisów ISO i pakietów repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj w openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` także go zawiera i w ten sposób każda przyszła zmiana klucza dociera do twojego komputera.

Sygnaturę każdego wydania ISO znajdziesz, dodając `.sig` do jego adresu URL, np. `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Obrazy ISO edycji dla Chin zaczynają się zamiast tego od `omarchy-cn`, np. `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot sprawia, że komputer sprawdza, czy bootloader (mały program, który uruchamia Omarchy) i jądro są podpisane, zanim je uruchomi, więc przy rozruchu nie może załadować się nic, co zostało naruszone. Nie potrzebujesz go do codziennego użytkowania, ale niektóre gry go wymagają, np. [Fortnite](23-gaming.md#fortnite).

Działa na większości komputerów Intel i AMD oraz na komputerach UEFI ARM64 z TPM 2.0, ARM SMMU i podpisanym jądrem ARM64 (`linux-omarchy-efi-signed`, np. obsługiwane laptopy Snapdragon). Nie jest dostępny na komputerach Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na komputerach ARM bez TPM 2.0 lub zarządzania kluczami UEFI Secure Boot. ZBook wymaga obejścia problemu z usypianiem, które koliduje z Secure Boot.

Najłatwiejszy sposób skonfigurowania to _Setup > Security > Secure Boot_ w menu Omarchy (`Super + Space`), który prowadzi cię przez konfigurację i otwiera się ponownie po każdym ponownym uruchomieniu. Jeśli tej pozycji menu tam nie ma, Secure Boot nie jest dostępne w tej instalacji. Poniższe kroki to to samo, zrobione ręcznie. Na płytach MSI sprawdź także ustawienie wstępne oprogramowania układowego w kroku 4 sekcji [Włączanie Secure Boot](#turn-on-secure-boot).

Kilka kroków odbywa się w ustawieniach UEFI, ekranie konfiguracji oprogramowania układowego, który kiedyś nazywano BIOS. `systemctl reboot --firmware-setup` uruchamia ponownie prosto do niego.

### Zanim zaczniesz

Wiedz, z czego rezygnujesz:

- Hibernacja nie działa, gdy Secure Boot jest włączone.
- Niektórych starszych migawek nie można przywrócić.

Potem sprawdź każde z poniższych:

- **Windows z BitLocker?** [Wstrzymaj BitLocker](#windows-and-bitlocker) przed zmianą czegokolwiek w ustawieniach UEFI.
- **Aktualny?** Uruchom `omarchy update` i uruchom ponownie, jeśli cię o to poprosi.
- **TPM 2.0 i IOMMU włączone?** W ustawieniach UEFI włącz **TPM 2.0**, układ zabezpieczający w twoim komputerze (często nazywany Intel PTT lub AMD fTPM), oraz **IOMMU**, które odgradza to, do czego urządzenia mogą sięgać w pamięci (Intel VT-d lub AMD-Vi).
- **Czy możesz wyczyścić klucze Secure Boot?** Twoje ustawienia UEFI muszą na to pozwalać. Niektóre laptopy, np. wiele modeli Razer Blades, tego nie robią i jeszcze nie mogą używać Secure Boot.
- **Nadal na Limine z dyskiem MBR?** Zanim Omarchy będzie mogło przełączyć się na systemd-boot dla Secure Boot, dysk zawierający twoją partycję systemową EFI musi używać GPT. Przełączenie zatrzymuje się przed wprowadzeniem zmian, jeśli znajdzie MBR (`dos`).
- **Który bootloader?** Uruchom `omarchy boot backend`. Jeśli powie `limine`, musisz użyć menu zamiast poniższych kroków, ponieważ najpierw przenosi twój komputer na systemd-boot, bootloader, którego potrzebuje Secure Boot. Wymaga to dwóch ponownych uruchomień i nie można tego cofnąć. Przeniesienie usuwa twoje starsze migawki, a Windows może zniknąć z menu rozruchowego, więc przed rozpoczęciem upewnij się, że własne menu rozruchowe komputera może uruchomić Windows.

### Włączanie Secure Boot

1. Sprawdź, czy twój komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nic nie wypisze, jesteś gotowy. Jeśli zgłosi problem, napraw go (zobacz [Rozwiązywanie problemów](#troubleshooting)) i uruchom sprawdzenie ponownie.

2. Jeśli już skonfigurowałeś Omarchy Secure Boot i zachowałeś jego klucze albo zarządzasz kluczami przy pomocy `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj się z tym, kto zarządza tymi kluczami. Wyczyszczenie ich może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie do ustawień UEFI poleceniem `systemctl reboot --firmware-setup`, wyczyść wszystkie klucze Secure Boot, jak pokazano w tabeli poniżej, a następnie zapisz i wyjdź.

3. Z powrotem w Omarchy zarejestruj klucze Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 uruchom ponownie prosto do ustawień UEFI poleceniem `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Enabled** przed uruchomieniem Omarchy. Przy pierwszym rozruchu bezpośrednio po opcji **Clear All Secure Boot Keys** oprogramowanie układowe HP może raz wymazać nowo zarejestrowane klucze (nawet przy bezpośrednim wejściu do UEFI); jeśli UEFI nadal pokazuje **Platform Key: Not Enrolled**, wyjdź bez zapisywania, zarejestruj klucze jeszcze raz, a następnie włącz **Secure Boot** w UEFI. Na innych modelach uruchom ponownie normalnie.

4. Większość komputerów włącza Secure Boot sama po tym kroku. Jeśli twój tego nie robi, włącz go w ustawieniach UEFI. Na płytach ASUS ustaw także **OS Type** na **Windows UEFI Mode**.

   Na płytach MSI, jeśli twoje ustawienia UEFI mają opcję **Secure Boot Preset**, upewnij się, że jest ustawiona na **Maximum Security**, nawet jeśli Secure Boot włączyło się automatycznie. Zrób to przed wznowieniem BitLocker, jeśli go wstrzymałeś. Ustawienie wstępne **Hardware/OS Compatibility** może zezwolić na składniki rozruchowe, które nie przejdą kontroli podpisu.

5. Sprawdź, czy działa. Każdy wiersz powinien mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Wybierz opcję, która czyści **wszystkie** klucze. Nie wybieraj **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc jeśli nie możesz tego znaleźć, sprawdź instrukcję komputera.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, potem **Delete All Keys**. Pozostaw Custom Mode włączony. Na modelach z menu _Security_ InsydeH2O (takich jak XPS 13 DX13260) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potem w _Expert Key Management_ włącz **Custom Mode** i ustaw **Delete all Keys** na **YES**; zaakceptuj każdy kod potwierdzenia pokazany przy ponownym uruchomieniu. Zobacz [Rozwiązywanie problemów](#troubleshooting). Jeśli ekran pozostanie potem czarny przy starcie na komputerze stacjonarnym z kartą graficzną, podłącz monitor do płyty głównej zamiast tego. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, potem _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, potem _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, potem _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli zaproponuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, potem _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (lub _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potem potwierdź przy ponownym uruchomieniu. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pozostaw **Enforce Secure Boot** włączone. |

### Windows i BitLocker

BitLocker to szyfrowanie dysku Windows i może zażądać klucza odzyskiwania, gdy zmieni się konfiguracja rozruchu. Więc jeśli używasz także Windows z BitLocker, wstrzymaj go, gdy konfigurujesz Secure Boot. (Wstrzymanie tutaj wystarczy. Instalowanie Omarchy obok Windows to co innego: do tego BitLocker musi zostać [całkowicie wyłączony](04-dual-boot-install.md#bitlocker).)

Najpierw zapisz swój 48-cyfrowy klucz odzyskiwania gdzie indziej niż na tym komputerze. Potem, przed zmianą jakichkolwiek ustawień UEFI, otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy włączyć BitLocker ponownie, uruchom Windows z własnego menu rozruchowego komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłączanie Secure Boot

1. Jeśli używasz Windows z BitLocker, najpierw [wstrzymaj go](#windows-and-bitlocker).
2. Uruchom ponownie do ustawień UEFI poleceniem `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Disabled**.
3. Z powrotem w Omarchy uruchom:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Rozwiązywanie problemów

| Problem | Rozwiązanie |
|---|---|
| Kontrola wspomina moduły DKMS | Moduły DKMS to sterowniki, które twój komputer zbudował sam, a Secure Boot nie może ich załadować. Usuń pakiet `-dkms`, który nazywa, oraz jego pozostawiony folder w `/var/lib/dkms`, albo zastąp go podpisaną wersją Omarchy, taką jak `linux-omarchy-nvidia-open` zamiast `nvidia-open-dkms`. Dla kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki wymagają, aby `linux-omarchy` było twoim jedynym jądrem i aby nie wstrzymywano jego aktualizacji. |
| Brakuje TPM 2.0 | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU jest niedostępne | Włącz **Intel VT-d** lub **AMD-Vi** w ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy boot rebuild` i uruchom ponownie. |
| Błąd klucza `immutable` podczas rejestrowania | Twoje oprogramowanie układowe mogło wyczyścić tylko jeden klucz. Jeśli konfigurujesz z nowymi kluczami, użyj opcji, która czyści **wszystkie** klucze Secure Boot. |
| Konfiguracja wciąż prosi o wyczyszczenie kluczy lub UEFI oferuje tylko **Audit Mode** | Na dotkniętym oprogramowaniu układowym Dell wyczyść wszystkie klucze Secure Boot i wybierz **Audit Mode** w UEFI. Na XPS 13 DX13260 z oprogramowaniem układowym InsydeH2O (zakładka _Security_) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a potem w _Expert Key Management_ ustaw **Custom Mode** na **Enabled** i **Delete all Keys** na **YES** oraz zaakceptuj kod potwierdzenia pokazany przy ponownym uruchomieniu. Egzekwowanie Secure Boot pozostaje wyłączone, gdy oprogramowanie układowe jest w trybie Audit Mode. Uruchom Omarchy i otwórz _Setup > Security > Secure Boot_. Wybierz **Re-enroll Secure Boot keys**, jeśli jest oferowane, a następnie potwierdź **Enable Secure Boot now?** i postępuj zgodnie z instrukcjami ponownego uruchomienia kreatora. |
| `SecureBoot=0` po ponownym uruchomieniu | Włącz **Secure Boot** w ustawieniach UEFI. Na płytach ASUS ustaw także **OS Type** na **Windows UEFI Mode**. |
| Błąd `extra signature` | Inne narzędzie, takie jak `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w wierszu `sbctl tracking`. Jeśli błąd nazywa jądro, zainstaluj je ponownie poleceniem `sudo pacman -S linux-omarchy`. Jeśli nazywa loader, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Potem uruchom `sudo omarchy boot rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Przywracanie ustawień fabrycznych lub przywracanie migawki odmawia uruchomienia | Najpierw [wyłącz Secure Boot](#turn-off-secure-boot). |
