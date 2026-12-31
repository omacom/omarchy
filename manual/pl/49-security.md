# Bezpieczeństwo

Omarchy podchodzi do bezpieczeństwa niezwykle poważnie. Ma to być system operacyjny, którego możesz używać do _Prawdziwej Pracy_ w _Prawdziwym Świecie_, gdzie zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Od razu po instalacji, bez niczego do skonfigurowania z Twojej strony:

- **Bieżący obraz ISO Omarchy szyfruje Twój system i pliki.** Używa LUKS, standardowego szyfrowania dysku w Linuksie. Hasło dysku chroni Twoje pliki, jeśli komputer zostanie zgubiony lub ukradziony. Starsze instalacje mogły zostać skonfigurowane bez szyfrowania.
- **Zapora jest włączona.** Cały ruch przychodzący jest blokowany, z wyjątkiem tego niewielkiego, którego potrzebuje sieć domowa. Zobacz [zaporę](#the-firewall).
- **Poprawki bezpieczeństwa trafiają szybko.** Arch, dystrybucja, na której zbudowane jest Omarchy, jest dystrybucją kroczącą, więc poprawka każdej podatności jest dostępna, gdy tylko zostanie spakowana. Uruchom `omarchy update` i już ją masz.
- **Twoje oprogramowanie pochodzi z krótkiej listy źródeł.** Zobacz [skąd pochodzi Twoje oprogramowanie](#where-your-software-comes-from).

Reszta tego rozdziału dotyczy tego, co możesz zmienić: Twoich haseł, tego, kiedy maszyna o nie pyta, tego, jak przekazać maszynę dalej, oraz Secure Boot. W sprawie logowania odciskiem palca i FIDO2 zobacz [uwierzytelnianie sprzętowe](38-hardware-authentication.md).

## Zmiana haseł

Zaszyfrowana instalacja ma dwa hasła: jedno odblokowuje dysk przy starcie, drugie służy do logowania i `sudo`. Instalator ustawia je jako takie same, a _Update > Password_ w menu Omarchy (`Super + Space`) zmienia oba razem, więc pozostają takie same. Pyta o bieżące hasło dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia Twoje hasło logowania tak, aby się zgadzało.

- Na maszynie bez szyfrowania dysku zmienia tylko Twoje hasło logowania.
- Jeśli zmiana zostanie przerwana, uruchom ponownie _Update > Password_. Zapyta o hasło, które obecnie odblokowuje dysk, dokończy zmianę i ustawi do niego Twoje hasło logowania.
- Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy drive password` w terminalu.

## Sudo bez hasła

Czasem chcesz, żeby `sudo` przestało pytać, najczęściej gdy agent AI wykonuje za Ciebie długi odcinek pracy systemowej. _Setup > Security > Passwordless Sudo_ włącza to i pozostaje to włączone, także po ponownych uruchomieniach, dopóki tego nie wyłączysz. Ikona ostrzeżenia, czerwona w większości motywów, przez cały czas siedzi obok pozostałych wskaźników na górnym pasku. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć sudo bez hasła. Z terminala jest to `omarchy security passwordless sudo`.

Jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed ponowną próbą: błąd nie oznacza, że sudo bez hasła jest wyłączone.

Miej co do tego jasność: gdy jest włączone, wszystko, co działa jako Twój użytkownik, może zrobić wszystko jako root bez pytania. To jest cały sens i to jest też całe ryzyko.

## Blokada dysku

Na komputerze z układem bezpieczeństwa TPM 2.0 _Setup > Security > Disk Lock_ wiąże Twój zaszyfrowany dysk z tym komputerem. Nadal wpisujesz przy starcie to samo hasło dysku, ale działa ono tylko razem z układem, więc ktoś, kto wyjmie dysk lub go skopiuje, nie może otworzyć go samym hasłem. Nowa instalacja zwykle włącza to sama, gdy komputer to obsługuje, ale pozostawia to wyłączone na zaszyfrowanym dysku, który przygotowałeś sam.

Włączenie tego daje Ci klucz odzyskiwania, chyba że dysk już go ma. Zapisz go w swoim menedżerze haseł: otwiera dysk, jeśli układ kiedykolwiek zostanie zresetowany lub wymieniony. Wybierz Disk Lock ponownie, aby to wyłączyć, co powinieneś zrobić przed przeniesieniem dysku do innego komputera lub wymianą płyty głównej. W terminalu to samo robi `omarchy security tpm`.

## Logowanie bez hasła

Niektóre maszyny muszą uruchamiać się bez nikogo, kto mógłby wpisać hasło dysku: maszyna zdalna, serwer domowy lub taka, którą przekazałeś agentowi. _Setup > Security > Passwordless Login_ umieszcza klucz, który odblokowuje dysk, w obrazie rozruchowym, więc maszyna uruchamia się prosto do Twojego pulpitu. Budzenie ze snu również przestaje pytać o Twoje hasło. Pozostaje włączone, z ikoną ostrzeżenia na górnym pasku, dopóki nie klikniesz tej ikony lub nie uruchomisz tego ponownie, aby to wyłączyć, co usuwa klucz z dysku.

Gdy jest włączone, szyfrowanie nie chroni już maszyny przed kimś, kto ją zabierze: klucz podróżuje razem z nią. Włączaj to tylko na tak długo, jak tego potrzebujesz. (W sprawie instalacji takich maszyn bez nadzoru zobacz [instalacje nienadzorowane](06-unattended-installs.md).)

## Klucze SSH

Każdy komputer z TPM, układem bezpieczeństwa wbudowanym w większość laptopów od 2016 roku, może mieć własny klucz SSH, powiązany z tym układem. Nic tajnego nigdy nie jest kopiowane między Twoimi komputerami, a zgubienie laptopa oznacza usunięcie jednego klucza. Uruchom `omarchy security ssh key`, aby zobaczyć klucz publiczny tego komputera. Za pierwszym razem tworzy jeden.

Klucz działa bez frazy hasła ani monitu, a jego plik jest bezużyteczny na każdej innej maszynie, więc nie da się go skopiować i użyć gdzie indziej. Program działający jako Ty na tym komputerze nadal może go używać, gdy działa. Klucze TPM to ECDSA, nie Ed25519, co akceptują zarówno GitHub, jak i OpenSSH.

Komputer bez TPM, taki jak Mac z Apple Silicon, nie otrzymuje klucza od Omarchy. Przynieś własny, z frazą hasła.

Aby używać klucza między swoimi komputerami, zaloguj się za pomocą `gh auth login`, aby pokazać Publish i Revoke w menu SSH.

1. Wybierz _Setup > Security > SSH > Publish Key to GitHub_ na każdym komputerze lub uruchom `omarchy security ssh publish`. Tworzy klucz, jeśli jeszcze go nie ma, kopiuje go i otwiera stronę GitHub do dodawania go. Nazwij go nazwą komputera, abyś mógł je rozróżnić. To również pozwala Ci na `git push` przez SSH.
2. Na komputerze, do którego chcesz się logować, wybierz _Setup > Security > SSH > Allow Logins_ i wybierz pobranie swoich kluczy z GitHub.
3. Gdy dodajesz lub wycofujesz komputer, wybierz _Setup > Security > SSH > Sync Keys from GitHub_ (lub uruchom `omarchy security ssh sync`) na tych, do których się logujesz. Dodaje klucze opublikowane od tego czasu i usuwa te, które usunąłeś z GitHub. Klucze, które dodałeś ręcznie, pozostawia w spokoju. Każde konto jest przypięte do ID swojego konta GitHub, więc jeśli ktoś inny kiedykolwiek przejmie Twoją nazwę użytkownika, synchronizacja odmówi, zamiast wpuścić jego klucze. Po zmianie nazwy własnego konta zsynchronizuj nową nazwę.

Aby wycofać komputer lub odciąć ten, który zgubiłeś, wybierz _Setup > Security > SSH > Revoke Key on GitHub_ (lub uruchom `omarchy security ssh revoke`). Otwiera stronę GitHub z Twoimi kluczami i pokazuje odcisk palca tego komputera, abyś mógł usunąć właściwy, a następnie zsynchronizuj jak w kroku 3. Jeśli usuniesz ostatni klucz na swoim koncie GitHub, synchronizacja odmówi, aby nie zablokować Ci dostępu, więc usuń ręcznie jego linię `github:` z `~/.ssh/authorized_keys`.

Jeśli każdy klucz na zsynchronizowanym koncie ma już lokalne ograniczenia SSH, synchronizacja zapisuje ID jego konta GitHub w komentarzu `# omarchy-ssh-sync` w `~/.ssh/authorized_keys`. Usuń ten komentarz, aby przestać synchronizować, zachowując swoje ograniczone klucze.

GitHub usuwa klucze, których nie używano z nim przez rok. Komputer, który loguje się tylko do Twoich innych komputerów, odpadnie w ten sposób, a następna synchronizacja usunie jego dostęp.

## Agent SSH

Na komputerze z TPM Omarchy od razu uruchamia agenta SSH: agenta TPM, który trzyma klucz tego komputera. Inne klucze, które dodajesz za pomocą `ssh-add`, trafiają dalej do własnego agenta OpenSSH za nim, więc jeden agent obsługuje oba, a frazę hasła klucza wpisujesz raz na logowanie.

Jeśli wcześniej skonfigurowałeś starszego agenta gcr, Omarchy pozostawiło go w spokoju. Wybierz _Setup > Security > SSH > Switch to TPM_, aby się przenieść, a następnie wyloguj się i zaloguj ponownie. Tworzy klucz tego komputera, a jeśli `~/.ssh/config` wysyła ssh do gcr, kieruje tę linię do agenta TPM i zachowuje stary plik jako `~/.ssh/config.bak`. Uruchamiaj `ssh-add path/to/private-key` po każdym logowaniu, aby odblokować klucz, który gcr odblokowywał z Twojego portfela kluczy.

Jeśli używasz 1Password do SSH, jego linia `IdentityAgent` w `~/.ssh/config` wysyła ssh poza klucz tego komputera, a `omarchy security ssh key` o tym mówi. Usuń tę linię, aby używać klucza TPM, lub zachowaj oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje, jak pozwolić agentowi TPM sięgać także do kluczy 1Password.

## Zapora

Zapora jest domyślnie włączona i blokuje cały ruch przychodzący, z kilkoma wyjątkami:

| Dozwolone przychodzące | Dlaczego |
| --- | --- |
| Port 53317 | Udostępnianie plików [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Pozwala drukarkom i innym urządzeniom w Twojej sieci znajdować się nawzajem. Ogłasza tam również nazwę Twojego komputera. |
| Ping, DHCP i wykrywanie UPnP | Standardowe zezwolenia UFW, w tym pobieranie adresu z Twojego routera |
| Zapytania DNS z kontenerów Docker | Akceptowane tylko pod adresem mostu Docker (172.17.0.1), własnym resolverem komputera, z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom |

Dwie kolejne rzeczy są zablokowane, choć mógłbyś oczekiwać, że będą otwarte:

- **SSH jest wyłączone**, dopóki nie włączysz go przez _Setup > Security > SSH > Allow Logins_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczeniem szybkości przeciw brute force). _Stop Logins_ w tym samym menu wyłącza je ponownie.
- **Docker nie może przez przypadek otworzyć portów na świat.** Omarchy używa konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby Twoje kontenery nie były wystawione.

## Skąd pochodzi Twoje oprogramowanie

Domyślnie Omarchy polega tylko na pakietach z własnych repozytoriów Arch core/extra/multilib (Arch Linux ARM na maszynach ARM) oraz własnego Omarchy Package Repository. Wbudowane instalatory przeglądarki i edytora również korzystają z tych repozytoriów. Nadal możesz instalować oprogramowanie z AUR za pomocą _Install > AUR_.

Infrastruktura dystrybucyjna Omarchy (obrazy ISO, pakiety Omarchy, mirror Arch) jest hostowana na CDN Cloudflare, za jego ochroną przed DDoS, co utrzymuje jej dostępność. Wszystko jest podpisane, zobacz [klucze podpisywania](#signing-keys).

## Przekazywanie maszyny, której już używałeś

Jeśli przekazujesz swoją maszynę komuś innemu, nie musisz instalować jej ponownie. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, wprowadź hasło szyfrowania dysku, jeśli zostaniesz o to poproszony, i uruchom ponownie.

To usuwa każde konto użytkownika i wszystko w `/home`, wyrzuca wszystkie pakiety i zmiany systemowe, które wprowadziłeś od instalacji, oraz czyści tożsamość maszyny: połączenia sieciowe, klucze hosta i wszystko. To, co wraca, to kreator konfiguracji z pierwszego uruchomienia, gotowy, aby nowy właściciel wpisał własne imię i hasło, które również odblokowuje dysk, jeśli jest zaszyfrowany.

Trzy rzeczy, które warto wiedzieć wcześniej:

- Działa to przez przywrócenie bazowej [migawki](48-system-snapshots.md), którą tworzy instalator, więc jest dostępne tylko na maszynach zainstalowanych z ISO Omarchy.
- Reset fabryczny nie jest bezpiecznym wymazywaniem. Na niezaszyfrowanym dysku usuwa Twoje pliki, a na zaszyfrowanym zmienia hasło bez ponownego szyfrowania tego, co tam było. Jeśli dane były wrażliwe, użyj procedury bezpiecznego wymazywania producenta dysku przed ponowną instalacją i przekazaniem maszyny.
- Jeśli włączyłeś Secure Boot, [wyłącz go](#turn-off-secure-boot) przed resetem. Maszyna, która została przeniesiona do systemd-boot na potrzeby Secure Boot, wraca do swojego pierwotnego bootloadera, więc jej następny właściciel konfiguruje Secure Boot od początku.

## Klucze podpisywania

Każdy obraz ISO i pakiet Omarchy jest podpisany, abyś mógł sprawdzić, czy to, co pobrałeś, jest tym, co Omarchy opublikowało. Klucz publiczny dla wszystkich podpisów ISO i pakietów repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i w ten sposób każda przyszła zmiana klucza trafia na Twoją maszynę.

Podpis dla każdej wersji ISO znajdziesz, dodając `.sig` do jej URL, jak `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Obrazy ISO edycji chińskiej zaczynają się zamiast tego od `omarchy-cn`, jak `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot sprawia, że Twój komputer sprawdza, czy bootloader (mały program, który uruchamia Omarchy) i kernel są podpisane, zanim je uruchomi, więc nic sfałszowanego nie może załadować się przy starcie. Nie potrzebujesz go do codziennego użycia, ale niektóre gry tak, jak [Fortnite](23-gaming.md#fortnite).

Działa na większości komputerów PC z Intel i AMD oraz na maszynach UEFI ARM64 z TPM 2.0, ARM SMMU i podpisanym kernelem ARM64 (`linux-omarchy-efi-signed`, takich jak obsługiwane laptopy Snapdragon). Nie jest dostępne na Macach, Raspberry Pi, Steam Deck ani na maszynach ARM bez TPM 2.0 lub zarządzania kluczami UEFI Secure Boot.

Najłatwiejszym sposobem skonfigurowania go jest _Setup > Security > Secure Boot_ w menu Omarchy (`Super + Space`), które prowadzi Cię przez konfigurację i otwiera się ponownie po każdym ponownym uruchomieniu. Jeśli tego elementu menu tam nie ma, Secure Boot nie jest dostępne w tej instalacji. Poniższe kroki to to samo wykonane ręcznie. Na płytach MSI sprawdź również preset firmware w kroku 4 [Włączania Secure Boot](#turn-on-secure-boot).

Kilka kroków odbywa się w Twoich ustawieniach UEFI, ekranie konfiguracji firmware, który dawniej nazywano BIOS. `systemctl reboot --firmware-setup` uruchamia ponownie prosto do niego.

### Zanim zaczniesz

Wiedz, z czego rezygnujesz:

- Hibernacja nie działa, gdy Secure Boot jest włączone.
- Niektórych starszych migawek nie da się przywrócić.

Następnie sprawdź każde z poniższych:

- **Windows z BitLocker?** [Zawieś BitLocker](#windows-and-bitlocker) przed zmianą czegokolwiek w swoich ustawieniach UEFI.
- **Aktualne?** Uruchom `omarchy update` i uruchom ponownie, jeśli o to poprosi.
- **TPM 2.0 i IOMMU włączone?** W swoich ustawieniach UEFI włącz **TPM 2.0**, układ bezpieczeństwa w Twoim komputerze (często nazywany Intel PTT lub AMD fTPM), oraz **IOMMU**, które ogranicza, do czego urządzenia mogą sięgać w pamięci (Intel VT-d lub AMD-Vi).
- **Czy możesz wyczyścić klucze Secure Boot?** Twoje ustawienia UEFI muszą na to pozwalać. Niektóre laptopy, jak wiele Razer Blade, nie pozwalają i jeszcze nie mogą używać Secure Boot.
- **Nadal na Limine z dyskiem MBR?** Zanim Omarchy będzie mogło przełączyć się na systemd-boot na potrzeby Secure Boot, dysk zawierający Twoją partycję systemową EFI musi używać GPT. Przełączenie zatrzymuje się przed wprowadzeniem zmian, jeśli znajdzie MBR (`dos`).
- **Który bootloader?** Uruchom `omarchy boot backend`. Jeśli mówi `limine`, musisz użyć menu zamiast poniższych kroków, ponieważ najpierw przenosi Twój komputer do systemd-boot, bootloadera, którego potrzebuje Secure Boot. Wymaga to dwóch ponownych uruchomień i nie da się tego cofnąć. Przeniesienie usuwa Twoje starsze migawki, a Windows może wypaść z menu rozruchowego, więc przed rozpoczęciem upewnij się, że własne menu rozruchowe Twojego komputera może uruchomić Windows.

### Włączanie Secure Boot

1. Sprawdź, czy Twój komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nic nie wypisuje, jesteś gotowy. Jeśli zgłasza problem, napraw go (zobacz [Rozwiązywanie problemów](#troubleshooting)) i uruchom kontrolę ponownie.

2. Jeśli już skonfigurowałeś Omarchy Secure Boot i zachowałeś jego klucze lub zarządzasz swoimi kluczami za pomocą `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj z tym, kto zarządza tymi kluczami. Ich zmiana może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie do swoich ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i wykonaj poniższe kroki dla swojego firmware, aby wejść w Setup Mode. Zapisz swoje finalne zmiany i uruchom Omarchy.

3. Z powrotem w Omarchy zapisz klucze Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 uruchom ponownie prosto do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Enabled** przed uruchomieniem Omarchy. Przy pierwszym uruchomieniu bezpośrednio po **Clear All Secure Boot Keys** firmware HP może raz usunąć nowo zapisane klucze (nawet przy bezpośrednim wejściu do UEFI); jeśli UEFI nadal pokazuje **Platform Key: Not Enrolled**, wyjdź bez zapisywania, zapisz klucze jeszcze raz, a następnie włącz **Secure Boot** w UEFI. Na innych modelach uruchom ponownie normalnie.

4. Większość komputerów włącza Secure Boot sama po tym. Jeśli Twój nie, włącz je w swoich ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**.

   Na płytach MSI, jeśli Twoje ustawienia UEFI mają opcję **Secure Boot Preset**, upewnij się, że jest ustawiona na **Maximum Security**, nawet jeśli Secure Boot włączyło się automatycznie. Zrób to przed wznowieniem BitLocker, jeśli go zawiesiłeś. Preset **Hardware/OS Compatibility** może zezwalać na komponenty rozruchowe, które nie przechodzą kontroli podpisów.

5. Sprawdź, czy działa. Każda linia powinna mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli zawiesiłeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Użyj kroków dla swojego firmware, aby wejść w Setup Mode. Na innych markach wybierz opcję, która czyści **wszystkie** klucze Secure Boot. Wybieraj **Restore Factory Keys** tylko wtedy, gdy te kroki tego wymagają. Unikaj **Reset All Keys** i **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc sprawdź instrukcję swojego komputera, jeśli nie możesz znaleźć opcji.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, a następnie **Delete All Keys**. Pozostaw Custom Mode włączone. W modelach z menu _Security_ InsydeH2O (takich jak XPS 13 DX13260) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a następnie w _Expert Key Management_ włącz **Custom Mode** i ustaw **Delete all Keys** na **YES**; zaakceptuj każdy kod potwierdzenia pokazany przy ponownym uruchomieniu. Zobacz [Rozwiązywanie problemów](#troubleshooting). Jeśli ekran pozostaje potem czarny przy starcie na komputerze stacjonarnym z kartą graficzną, podłącz monitor do płyty głównej zamiast tego. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. W niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, a następnie _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli oferuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (lub _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, a następnie potwierdź przy ponownym uruchomieniu. |
| **Framework** | _Security > Secure Boot > PK Options_: usuń tylko **Platform Key (PK)**. Pozostaw **Enforce Secure Boot** tak, jak jest, podczas usuwania PK. Unikaj **Erase all Secure Boot Settings**, które może ukryć stan Secure Boot przed Linuksem na dotkniętym firmware. Jeśli już usunąłeś klucze, wyłącz **Enforce Secure Boot**, wybierz **Restore Secure Boot to Factory Settings**, a następnie zapisz i uruchom Omarchy raz. Wróć do firmware, aby usunąć PK, i pozostaw **Enforce Secure Boot** wyłączone, dopóki Omarchy nie zapisze swoich kluczy. Po zapisaniu i ponownym uruchomieniu włącz **Enforce Secure Boot** z powrotem w UEFI, jeśli Secure Boot pozostaje wyłączone. |

### Windows i BitLocker

BitLocker to szyfrowanie dysku Windows i może zażądać swojego klucza odzyskiwania, gdy zmieni się konfiguracja rozruchu. Więc jeśli używasz również Windows z BitLocker, zawieś go, gdy konfigurujesz Secure Boot. (Zawieszenie tutaj wystarczy. Instalowanie Omarchy obok Windows jest inne: w tym celu BitLocker musi być [całkowicie wyłączony](04-dual-boot-install.md#bitlocker).)

Najpierw zapisz swój 48-cyfrowy klucz odzyskiwania gdzie indziej niż na tym komputerze. Następnie, przed zmianą jakichkolwiek ustawień UEFI, otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy, aby ponownie włączyć BitLocker, uruchom Windows z własnego menu rozruchowego swojego komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłączanie Secure Boot

1. Jeśli używasz Windows z BitLocker, [zawieś go](#windows-and-bitlocker) najpierw.
2. Uruchom ponownie do swoich ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Disabled**.
3. Z powrotem w Omarchy uruchom:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jeśli zawiesiłeś BitLocker, uruchom Windows i [włącz go ponownie](#windows-and-bitlocker).

### Rozwiązywanie problemów

| Problem | Rozwiązanie |
|---|---|
| Kontrola wspomina moduły DKMS | Moduły DKMS to sterowniki, które Twój komputer zbudował sam, a Secure Boot nie może ich załadować. Usuń pakiet `-dkms`, który wymienia, oraz jego pozostały folder w `/var/lib/dkms`, lub zastąp go podpisaną wersją Omarchy, taką jak `linux-omarchy-nvidia-open` dla `nvidia-open-dkms`. Dla kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki wymagają, aby `linux-omarchy` był Twoim jedynym kernelem i nie był wstrzymywany przed aktualizacjami. |
| Brakuje TPM 2.0 | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w swoich ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU jest niedostępne | Włącz **Intel VT-d** lub **AMD-Vi** w swoich ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy boot rebuild` i uruchom ponownie. |
| Błąd klucza `immutable` podczas zapisywania | Istniejący klucz firmware może blokować zapisywanie. Jeśli konfigurujesz z nowymi kluczami, postępuj zgodnie z [instrukcjami dla swojego firmware](#clearing-secure-boot-keys), aby wejść w Setup Mode. |
| Konfiguracja ciągle prosi o wyczyszczenie kluczy lub UEFI oferuje tylko **Audit Mode** | Na dotkniętym firmware Dell wyczyść wszystkie klucze Secure Boot i wybierz **Audit Mode** w UEFI. W firmware InsydeH2O XPS 13 DX13260 (karta _Security_) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a następnie w _Expert Key Management_ ustaw **Custom Mode** na **Enabled** i **Delete all Keys** na **YES** oraz zaakceptuj kod potwierdzenia pokazany przy ponownym uruchomieniu. Wymuszanie Secure Boot pozostaje wyłączone, gdy firmware jest w Audit Mode. Uruchom Omarchy i otwórz _Setup > Security > Secure Boot_. Wybierz **Re-enroll Secure Boot keys**, jeśli jest oferowane, a następnie potwierdź **Enable Secure Boot now?** i postępuj zgodnie z instrukcjami ponownego uruchomienia kreatora. |
| `SecureBoot=0` po ponownym uruchomieniu | Włącz **Secure Boot** w swoich ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**. |
| Błąd `extra signature` | Inne narzędzie, takie jak `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w linii `sbctl tracking`. Jeśli błąd wymienia kernel, zainstaluj go ponownie za pomocą `sudo pacman -S linux-omarchy`. Jeśli wymienia loader, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Następnie uruchom `sudo omarchy boot rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Reset fabryczny lub przywracanie migawki odmawia uruchomienia | Najpierw [wyłącz Secure Boot](#turn-off-secure-boot). |
