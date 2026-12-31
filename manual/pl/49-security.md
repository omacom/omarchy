# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. To ma być system operacyjny, którego możesz używać do _Prawdziwej Pracy_ w _Prawdziwym Świecie_, w którym zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Od razu po instalacji, bez niczego do skonfigurowania z Twojej strony:

- **Bieżące ISO Omarchy szyfruje Twój system i pliki.** Używa LUKS, standardowego szyfrowania dysku w Linux. Twoje hasło dysku chroni Twoje pliki, jeśli komputer zostanie zgubiony lub ukradziony. Starsze instalacje mogły zostać skonfigurowane bez szyfrowania.
- **Zapora sieciowa jest włączona.** Cały ruch przychodzący jest blokowany, z wyjątkiem tego nielicznego, którego potrzebuje sieć domowa. Zobacz [zaporę sieciową](#the-firewall).
- **Poprawki bezpieczeństwa docierają szybko.** Arch, dystrybucja, na której zbudowano Omarchy, jest dystrybucją rolling, więc poprawka każdej podatności jest dostępna, gdy tylko zostanie spakowana. Uruchom `omarchy update` i ją masz.
- **Twoje oprogramowanie pochodzi z krótkiej listy źródeł.** Zobacz [skąd pochodzi Twoje oprogramowanie](#where-your-software-comes-from).

Reszta tego rozdziału dotyczy tego, co możesz zmienić: Twoich haseł, tego, kiedy maszyna o nie pyta, przekazywania maszyny dalej oraz Secure Boot. W sprawie logowania odciskiem palca i FIDO2 zobacz [uwierzytelnianie sprzętowe](38-hardware-authentication.md).

## Zmiana Twoich haseł

Zaszyfrowana instalacja ma dwa hasła: jedno odblokowuje dysk przy starcie, drugie służy do logowania i `sudo`. Instalator ustawia je jako takie same, a _Update > Password_ w menu Omarchy (`Super + Space`) zmienia oba razem, więc pozostają takie same. Pyta o bieżące hasło dysku, potem o nowe, zmienia hasło dysku, a potem ustawia Twoje hasło logowania tak, aby pasowało.

- Na maszynie bez szyfrowania dysku zmienia tylko Twoje hasło logowania.
- Jeśli zmiana zostanie przerwana, uruchom ponownie _Update > Password_. Pyta o hasło, które teraz odblokowuje dysk, kończy zmianę i ustawia do niego Twoje hasło logowania.
- Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy drive password` w terminalu.

## Sudo bez hasła

Czasem chcesz, żeby `sudo` przestało pytać, najczęściej gdy agent AI wykonuje za Ciebie długi odcinek pracy systemowej. _Setup > Security > Passwordless Sudo_ to włącza i pozostaje to włączone, także po restartach, dopóki tego nie wyłączysz. Ikona ostrzeżenia, czerwona w większości motywów, przez cały czas znajduje się obok innych wskaźników na górnym pasku. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć sudo bez hasła. Z terminala jest to `omarchy security passwordless sudo`.

Jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed ponowną próbą: błąd nie oznacza, że sudo bez hasła jest wyłączone.

Miej co do tego jasność: gdy jest włączone, wszystko działające jako Twój użytkownik może zrobić wszystko jako root bez pytania. To jest cały sens i to jest też całe ryzyko.

## Blokada dysku

Na komputerze z układem bezpieczeństwa TPM 2.0 _Setup > Security > Disk Lock_ wiąże Twój zaszyfrowany dysk z tym komputerem. Nadal wpisujesz to samo hasło dysku przy starcie, ale działa ono tylko razem z układem, więc ktoś, kto wyjmie dysk lub go skopiuje, nie może go otworzyć samym hasłem. Nowa instalacja zwykle włącza to sama, gdy komputer to obsługuje, ale pozostawia to wyłączone na zaszyfrowanym dysku, który przygotowałeś samodzielnie.

Włączenie tego daje Ci klucz odzyskiwania, chyba że dysk już go ma. Zapisz go w swoim menedżerze haseł: otwiera dysk, jeśli układ kiedykolwiek zostanie zresetowany lub wymieniony. Wybierz Disk Lock ponownie, aby to wyłączyć, co powinieneś zrobić przed przeniesieniem dysku do innego komputera lub wymianą płyty głównej. W terminalu `omarchy security tpm` robi to samo.

## Logowanie bez hasła

Niektóre maszyny muszą uruchamiać się bez nikogo, kto wpisałby hasło dysku: maszyna zdalna, serwer domowy lub taka, którą przekazałeś agentowi. _Setup > Security > Passwordless Login_ umieszcza klucz odblokowujący dysk w obrazie rozruchowym, więc maszyna uruchamia się prosto do Twojego pulpitu. Budzenie ze snu lub z bezczynnego ekranu też przestaje pytać o Twoje hasło, więc jesteś pytany tylko wtedy, gdy sam zablokowałeś ekran. Pozostaje włączone, z ikoną ostrzeżenia na górnym pasku, dopóki nie klikniesz tej ikony lub nie uruchomisz tego ponownie, aby to wyłączyć, co usuwa klucz z dysku.

Gdy jest włączone, szyfrowanie nie chroni już maszyny przed kimś, kto ją zabierze: klucz podróżuje razem z nią. Włączaj to tylko na tak długo, jak tego potrzebujesz. (W przypadku instalacji takich maszyn bez nadzoru zobacz [instalacje nienadzorowane](06-unattended-installs.md).)

## Klucze SSH

Każdy komputer z TPM, układem bezpieczeństwa wbudowanym w większość laptopów od 2016 roku, może mieć własny klucz SSH, powiązany z tym układem. Nic tajnego nigdy nie jest kopiowane między Twoimi komputerami, a zgubienie laptopa oznacza usunięcie jednego klucza. Uruchom `omarchy security ssh key`, aby zobaczyć klucz publiczny tego komputera. Za pierwszym razem tworzy jeden.

Klucz działa bez hasła ani monitu, a jego plik jest bezużyteczny na każdej innej maszynie, więc nie może zostać skopiowany i użyty gdzie indziej. Program działający jako Ty na tym komputerze może go nadal używać, gdy działa. Klucze TPM to ECDSA, a nie Ed25519, co GitHub i OpenSSH akceptują.

Komputer bez TPM, taki jak Mac z Apple Silicon, nie otrzymuje klucza od Omarchy. Przynieś własny, z hasłem.

Aby używać klucza między swoimi komputerami, zaloguj się za pomocą `gh auth login`, aby pokazać Publish i Revoke w menu SSH.

1. Wybierz _Setup > Security > SSH > Publish Key to GitHub_ na każdym komputerze lub uruchom `omarchy security ssh publish`. Tworzy klucz, jeśli jeszcze go nie ma, kopiuje go i otwiera stronę GitHub do dodawania go. Nazwij go nazwą komputera, abyś mógł je rozróżnić. To również pozwala Ci na `git push` przez SSH.
2. Na komputerze, do którego chcesz się logować, wybierz _Setup > Security > SSH > Allow Logins_ i wybierz pobranie swoich kluczy z GitHub.
3. Gdy dodajesz lub wycofujesz komputer, wybierz _Setup > Security > SSH > Sync Keys from GitHub_ (lub uruchom `omarchy security ssh sync`) na tych, do których się logujesz. Dodaje klucze opublikowane od tego czasu i usuwa te, które usunąłeś z GitHub. Klucze dodane ręcznie są pozostawiane w spokoju. Każde konto jest przypięte do swojego ID konta GitHub, więc jeśli ktoś inny kiedykolwiek przejmie Twoją nazwę użytkownika, synchronizacja odmówi, zamiast wpuścić jego klucze. Po zmianie nazwy własnego konta zsynchronizuj nową nazwę.

Aby wycofać komputer lub odciąć zgubiony, wybierz _Setup > Security > SSH > Revoke Key on GitHub_ (lub uruchom `omarchy security ssh revoke`). Otwiera stronę GitHub z Twoimi kluczami i pokazuje odcisk palca tego komputera, abyś mógł usunąć właściwy, a potem zsynchronizuj jak w kroku 3. Jeśli usuniesz ostatni klucz na swoim koncie GitHub, synchronizacja odmówi, zamiast zablokować Ci dostęp, więc usuń jego linię `github:` z `~/.ssh/authorized_keys` ręcznie.

Jeśli każdy klucz na zsynchronizowanym koncie ma już lokalne ograniczenia SSH, synchronizacja zapisuje jego ID konta GitHub w komentarzu `# omarchy-ssh-sync` w `~/.ssh/authorized_keys`. Usuń ten komentarz, aby przestać synchronizować, zachowując swoje ograniczone klucze.

GitHub usuwa klucze, które nie były z nim używane przez rok. Komputer, który loguje się tylko do Twoich innych komputerów, odpadnie w ten sposób, a następna synchronizacja usunie jego dostęp.

## Agent SSH

Na komputerze z TPM Omarchy od razu uruchamia agenta SSH: agenta TPM, który przechowuje klucz tego komputera. Inne klucze dodane za pomocą `ssh-add` trafiają dalej do własnego agenta OpenSSH za nim, więc jeden agent obsługuje oba, a hasło klucza wpisujesz raz na logowanie.

Jeśli wcześniej skonfigurowałeś starszego agenta gcr, Omarchy zostawiło go w spokoju. Wybierz _Setup > Security > SSH > Switch to TPM_, aby się przenieść, a potem wyloguj się i zaloguj ponownie. Tworzy klucz tego komputera, a jeśli `~/.ssh/config` wysyła ssh do gcr, wskazuje tę linię na agenta TPM i zachowuje stary plik jako `~/.ssh/config.bak`. Uruchom `ssh-add path/to/private-key` po każdym logowaniu, aby odblokować klucz, który gcr odblokowywał z Twojego portfela kluczy.

Jeśli używasz 1Password do SSH, jego linia `IdentityAgent` w `~/.ssh/config` wysyła ssh poza klucz tego komputera, a `omarchy security ssh key` tak mówi. Usuń tę linię, aby używać klucza TPM, lub zachowaj oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje, jak pozwolić agentowi TPM sięgać też do kluczy 1Password.

## Zapora sieciowa

Zapora sieciowa jest domyślnie włączona i blokuje cały ruch przychodzący, z kilkoma wyjątkami:

| Dozwolone przychodzące | Dlaczego |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) udostępnianie plików |
| Multicast DNS (port 5353) | Pozwala drukarkom i innym urządzeniom w Twojej sieci odnajdywać się nawzajem. Ogłasza tam również nazwę Twojego komputera. |
| Ping, DHCP, and UPnP discovery | Standardowe zezwolenia UFW, w tym uzyskiwanie adresu z routera |
| DNS queries from Docker containers | Akceptowane tylko pod adresem mostka Docker (172.17.0.1), własnym resolverem komputera, z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom |

Dwie kolejne rzeczy są zablokowane, a mógłbyś oczekiwać, że będą otwarte:

- **SSH jest wyłączone**, dopóki nie włączysz go za pomocą _Setup > Security > SSH > Allow Logins_, które autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczeniem szybkości przeciw brute force). _Stop Logins_ w tym samym menu wyłącza je ponownie.
- **Docker nie może przypadkiem otworzyć portów na świat.** Omarchy używa konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby Twoje kontenery nie były wystawione.

## Skąd pochodzi Twoje oprogramowanie

Domyślnie Omarchy polega tylko na pakietach z własnych repozytoriów Arch core/extra/multilib (Arch Linux ARM na maszynach ARM) i własnym Omarchy Package Repository. Wbudowane instalatory przeglądarki i edytora również korzystają z tych repozytoriów. Nadal możesz instalować oprogramowanie z AUR za pomocą _Install > AUR_.

Infrastruktura dystrybucji Omarchy (ISO, pakiety Omarchy, mirror Arch) jest hostowana na CDN Cloudflare, za jego ochroną przed DDoS, co utrzymuje ją dostępną. Wszystko jest podpisane, zobacz [klucze podpisywania](#signing-keys).

## Przekazywanie maszyny, której już używałeś

Jeśli przekazujesz swoją maszynę komuś innemu, nie musisz jej ponownie instalować. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, wprowadź hasło szyfrowania dysku, jeśli zostaniesz o to poproszony, i uruchom ponownie.

To wymazuje każde konto użytkownika i wszystko w `/home`, wyrzuca wszystkie pakiety i zmiany systemowe, które wprowadziłeś od instalacji, i czyści tożsamość maszyny: połączenia sieciowe, klucze hosta i wszystko. To, co wraca, to kreator konfiguracji z pierwszego uruchomienia, gotowy dla nowego właściciela, aby wprowadził własne imię i hasło, które również odblokowuje dysk, jeśli jest zaszyfrowany.

Trzy rzeczy, które warto wiedzieć najpierw:

- Działa przez przywrócenie bazowej [migawki](48-system-snapshots.md), którą instalator wykonuje, więc jest dostępne tylko na maszynach zainstalowanych z ISO Omarchy.
- Przywracanie ustawień fabrycznych nie jest bezpiecznym wymazywaniem. Na niezaszyfrowanym dysku usuwa Twoje pliki, a na zaszyfrowanym zmienia hasło bez ponownego szyfrowania tego, co tam było. Jeśli dane były wrażliwe, użyj procedury bezpiecznego wymazywania producenta dysku przed ponowną instalacją i przekazaniem maszyny.
- Jeśli włączyłeś Secure Boot, [wyłącz go](#turn-off-secure-boot) przed resetem. Maszyna przeniesiona do systemd-boot dla Secure Boot wraca do oryginalnego bootloadera, więc jej następny właściciel konfiguruje Secure Boot od początku.

## Klucze podpisywania

Każde ISO i pakiet Omarchy są podpisane, więc możesz sprawdzić, że to, co pobrałeś, jest tym, co Omarchy opublikowało. Klucz publiczny dla wszystkich podpisów ISO i pakietów repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i jest sposobem, w jaki każda przyszła zmiana klucza dociera do Twojej maszyny.

Podpis dla każdej wersji ISO znajdziesz, dodając `.sig` do jej URL, jak `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO edycji chińskiej zaczynają się zamiast tego od `omarchy-cn`, jak `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot sprawia, że Twój komputer sprawdza, czy bootloader (mały program, który uruchamia Omarchy) i jądro są podpisane, zanim je uruchomi, więc nic zmodyfikowanego nie może załadować się przy starcie. Nie potrzebujesz tego do codziennego użytku, ale niektóre gry tak, jak [Fortnite](23-gaming.md#fortnite).

Działa na większości PC z Intel i AMD oraz na maszynach UEFI ARM64 z TPM 2.0, ARM SMMU i podpisanym jądrem ARM64 (`linux-omarchy-efi-signed`, takich jak obsługiwane laptopy Snapdragon). Nie jest dostępne na Macach, Raspberry Pi, Steam Deck ani maszynach ARM bez TPM 2.0 lub zarządzania kluczami UEFI Secure Boot.

Najłatwiejszy sposób skonfigurowania to _Setup > Security > Secure Boot_ w menu Omarchy (`Super + Space`), które prowadzi Cię przez konfigurację i otwiera się ponownie po każdym restarcie. Jeśli tej pozycji menu tam nie ma, Secure Boot nie jest dostępne w tej instalacji. Kroki poniżej to to samo zrobione ręcznie. Na płytach MSI sprawdź również preset firmware w kroku 4 [Włącz Secure Boot](#turn-on-secure-boot).

Kilka kroków odbywa się w ustawieniach UEFI, ekranie konfiguracji firmware, który kiedyś nazywał się BIOS. `systemctl reboot --firmware-setup` restartuje prosto do niego.

### Zanim zaczniesz

Wiedz, z czego rezygnujesz:

- Hibernacja nie działa, gdy Secure Boot jest włączone.
- Niektórych starszych migawek nie można przywrócić.

Potem sprawdź każde z poniższych:

- **Windows z BitLocker?** [Wstrzymaj BitLocker](#windows-and-bitlocker) przed zmianą czegokolwiek w ustawieniach UEFI.
- **Aktualne?** Uruchom `omarchy update` i uruchom ponownie, jeśli o to poprosi.
- **TPM 2.0 i IOMMU włączone?** W ustawieniach UEFI włącz **TPM 2.0**, układ bezpieczeństwa w Twoim komputerze (często nazywany Intel PTT lub AMD fTPM), oraz **IOMMU**, który ogranicza, do czego urządzenia mogą sięgać w pamięci (Intel VT-d lub AMD-Vi).
- **Czy możesz wyczyścić klucze Secure Boot?** Twoje ustawienia UEFI muszą na to pozwalać. Niektóre laptopy, jak wiele Razer Blades, tego nie robią i jeszcze nie mogą używać Secure Boot.
- **Nadal na Limine z dyskiem MBR?** Zanim Omarchy będzie mogło przełączyć się na systemd-boot dla Secure Boot, dysk zawierający Twoją partycję systemową EFI musi używać GPT. Przełączenie zatrzymuje się przed wprowadzeniem zmian, jeśli znajdzie MBR (`dos`).
- **Który bootloader?** Uruchom `omarchy boot backend`. Jeśli powie `limine`, musisz użyć menu zamiast kroków poniżej, ponieważ najpierw przenosi Twój komputer do systemd-boot, bootloadera, którego potrzebuje Secure Boot. To wymaga dwóch restartów i nie może zostać cofnięte. Przeniesienie usuwa Twoje starsze migawki, a Windows może zniknąć z menu rozruchowego, więc upewnij się, że własne menu rozruchowe Twojego komputera może uruchomić Windows, zanim zaczniesz.

### Włącz Secure Boot

1. Sprawdź, czy Twój komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nic nie wypisze, jesteś gotowy. Jeśli zgłosi problem, napraw go (zobacz [Rozwiązywanie problemów](#troubleshooting)) i uruchom sprawdzenie ponownie.

2. Jeśli już skonfigurowałeś Omarchy Secure Boot i zachowałeś jego klucze lub zarządzasz kluczami za pomocą `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj z tym, kto zarządza tymi kluczami. Zmiana ich może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i postępuj zgodnie z krokami dla swojego firmware poniżej, aby wejść w Setup Mode. Zapisz ostateczne zmiany i uruchom Omarchy.

3. Z powrotem w Omarchy zapisz klucze Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 uruchom ponownie prosto do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Enabled** przed uruchomieniem Omarchy. Przy pierwszym uruchomieniu bezpośrednio po **Clear All Secure Boot Keys** firmware HP może raz wymazać nowo zapisane klucze (nawet przy bezpośrednim wejściu do UEFI); jeśli UEFI nadal pokazuje **Platform Key: Not Enrolled**, wyjdź bez zapisywania, zapisz jeszcze raz, a potem włącz **Secure Boot** w UEFI. Na innych modelach uruchom ponownie normalnie.

4. Większość komputerów włącza Secure Boot sama po tym. Jeśli Twój nie, włącz go w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**.

   Na płytach MSI, jeśli Twoje ustawienia UEFI mają opcję **Secure Boot Preset**, upewnij się, że jest ustawiona na **Maximum Security**, nawet jeśli Secure Boot włączyło się automatycznie. Zrób to przed wznowieniem BitLocker, jeśli go wstrzymałeś. Preset **Hardware/OS Compatibility** może pozwalać na komponenty rozruchowe, które nie przechodzą sprawdzenia podpisu.

5. Sprawdź, czy działa. Każda linia powinna mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go z powrotem](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Użyj kroków dla swojego firmware, aby wejść w Setup Mode. Na innych markach wybierz opcję, która czyści **wszystkie** klucze Secure Boot. Wybierz **Restore Factory Keys** tylko wtedy, gdy te kroki tego wymagają. Unikaj **Reset All Keys** i **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc sprawdź instrukcję komputera, jeśli nie możesz znaleźć opcji.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, potem **Delete All Keys**. Pozostaw Custom Mode włączony. Na modelach z menu _Security_ InsydeH2O (takich jak XPS 13 DX13260) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potem w _Expert Key Management_ włącz **Custom Mode** i ustaw **Delete all Keys** na **YES**; zaakceptuj każdy kod potwierdzenia pokazany przy restarcie. Zobacz [Rozwiązywanie problemów](#troubleshooting). Jeśli ekran pozostanie czarny przy starcie potem na desktopie z kartą graficzną, podłącz monitor do płyty głównej zamiast tego. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, potem _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, potem _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, potem _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli zaoferuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, potem _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (lub _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, potem potwierdź przy restarcie. |
| **Framework** | _Security > Secure Boot > PK Options_: usuń tylko **Platform Key (PK)**. Pozostaw **Enforce Secure Boot** tak, jak jest, podczas usuwania PK. Unikaj **Erase all Secure Boot Settings**, które może ukryć stan Secure Boot przed Linux na dotkniętym firmware. Jeśli już wymazałeś klucze, wyłącz **Enforce Secure Boot**, wybierz **Restore Secure Boot to Factory Settings**, potem zapisz i uruchom Omarchy raz. Wróć do firmware, aby usunąć PK, i pozostaw **Enforce Secure Boot** wyłączone, dopóki Omarchy nie zapisze swoich kluczy. Po zapisaniu i restarcie włącz **Enforce Secure Boot** z powrotem w UEFI, jeśli Secure Boot pozostaje wyłączone. |

### Windows i BitLocker

BitLocker to szyfrowanie dysku Windows i może zażądać klucza odzyskiwania, gdy zmieni się konfiguracja rozruchu. Więc jeśli używasz też Windows z BitLocker, wstrzymaj go, gdy konfigurujesz Secure Boot. (Wstrzymanie tutaj wystarczy. Instalowanie Omarchy obok Windows jest inne: do tego BitLocker musi zostać [całkowicie wyłączony](04-dual-boot-install.md#bitlocker).)

Najpierw zapisz swój 48-cyfrowy klucz odzyskiwania gdzieś indziej niż ten komputer. Potem, przed zmianą jakichkolwiek ustawień UEFI, otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy włączyć BitLocker z powrotem, uruchom Windows z własnego menu rozruchowego komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłącz Secure Boot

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
| The check mentions DKMS modules | Moduły DKMS to sterowniki, które Twój komputer zbudował sam, a Secure Boot nie może ich załadować. Usuń pakiet `-dkms`, który wymienia, i jego pozostały folder w `/var/lib/dkms`, lub zastąp go podpisaną wersją Omarchy, taką jak `linux-omarchy-nvidia-open` dla `nvidia-open-dkms`. Dla kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki wymagają, aby `linux-omarchy` było Twoim jedynym jądrem i nie było wstrzymywane przed aktualizacjami. |
| TPM 2.0 is missing | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU is unavailable | Włącz **Intel VT-d** lub **AMD-Vi** w ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy boot rebuild` i uruchom ponownie. |
| An `immutable` key error during enrollment | Istniejący klucz firmware może blokować zapisywanie. Jeśli konfigurujesz z nowymi kluczami, postępuj zgodnie z [instrukcjami dla swojego firmware](#clearing-secure-boot-keys), aby wejść w Setup Mode. |
| Setup keeps asking you to clear the keys, or the UEFI offers only **Audit Mode** | Na dotkniętym firmware Dell wyczyść wszystkie klucze Secure Boot i wybierz **Audit Mode** w UEFI. Na firmware XPS 13 DX13260 InsydeH2O (zakładka _Security_) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, potem w _Expert Key Management_ ustaw **Custom Mode** na **Enabled** i **Delete all Keys** na **YES** oraz zaakceptuj kod potwierdzenia pokazany przy restarcie. Wymuszanie Secure Boot pozostaje wyłączone, gdy firmware jest w Audit Mode. Uruchom Omarchy i otwórz _Setup > Security > Secure Boot_. Wybierz **Re-enroll Secure Boot keys**, jeśli jest oferowane, potem potwierdź **Enable Secure Boot now?** i postępuj zgodnie z instrukcjami restartu kreatora. |
| `SecureBoot=0` after rebooting | Włącz **Secure Boot** w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**. |
| An `extra signature` error | Inne narzędzie, takie jak `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w linii `sbctl tracking`. Jeśli błąd wymienia jądro, zainstaluj je ponownie za pomocą `sudo pacman -S linux-omarchy`. Jeśli wymienia loader, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Potem uruchom `sudo omarchy boot rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Factory reset or snapshot restore refuses to run | Najpierw [wyłącz Secure Boot](#turn-off-secure-boot). |
