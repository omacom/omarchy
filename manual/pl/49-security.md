# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. To ma być system operacyjny, którego możesz używać do _prawdziwej pracy_ w _prawdziwym świecie_, w którym zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Od razu po instalacji, bez konieczności konfigurowania czegokolwiek z Twojej strony:

- **Obecny obraz ISO Omarchy szyfruje Twój system i pliki.** Używa LUKS, standardowego szyfrowania dysku w systemie Linux. Twoje hasło dysku chroni Twoje pliki, jeśli komputer zostanie zgubiony lub ukradziony. Starsze instalacje mogły zostać skonfigurowane bez szyfrowania.
- **Zapora jest włączona.** Cały ruch przychodzący jest blokowany poza tym nielicznym, którego potrzebuje sieć domowa. Zobacz [zaporę](#the-firewall).
- **Poprawki bezpieczeństwa docierają szybko.** Arch, dystrybucja, na której opiera się Omarchy, jest dystrybucją kroczącą, więc poprawka każdej podatności jest dostępna, gdy tylko zostanie spakowana. Uruchom `omarchy update` i już ją masz.
- **Twoje oprogramowanie pochodzi z krótkiej listy źródeł.** Zobacz [skąd pochodzi Twoje oprogramowanie](#where-your-software-comes-from).

Reszta tego rozdziału dotyczy tego, co możesz zmienić: Twoich haseł, tego, kiedy komputer o nie pyta, jak przekazać komputer dalej oraz Secure Boot. Informacje o logowaniu odciskiem palca i FIDO2 znajdziesz w sekcji [uwierzytelnianie sprzętowe](38-hardware-authentication.md).

## Zmiana haseł

Zaszyfrowana instalacja ma dwa hasła: jedno odblokowuje dysk przy starcie, drugie służy do logowania i `sudo`. Instalator ustawia je jako takie same, a _Update > Password_ w menu Omarchy (`Super + Space`) zmienia oba razem, więc pozostają takie same. Pyta o bieżące hasło dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia hasło logowania tak, aby pasowało.

- Na komputerze bez szyfrowania dysku zmienia tylko Twoje hasło logowania.
- Jeśli zmiana zostanie przerwana, uruchom _Update > Password_ ponownie. Zapyta o hasło, które odblokowuje dysk teraz, dokończy zmianę i ustawi do niego Twoje hasło logowania.
- Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy drive password` w terminalu.

## Sudo bez hasła

Czasem chcesz, żeby `sudo` przestało pytać, najczęściej gdy agent AI wykonuje dla Ciebie długi odcinek pracy systemowej. _Setup > Security > Passwordless Sudo_ to włącza i pozostaje włączone, również po ponownych uruchomieniach, dopóki tego nie wyłączysz. Czerwona ikona ostrzeżenia siedzi obok pozostałych wskaźników na górnym pasku przez cały ten czas. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć sudo bez hasła. Z terminala jest to `omarchy security passwordless sudo`.

Jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed ponowną próbą: błąd nie oznacza, że sudo bez hasła jest wyłączone.

Miej co do tego jasność: gdy jest włączone, wszystko, co działa jako Twój użytkownik, może zrobić wszystko jako root bez pytania. To jest cały sens i to jest też całe ryzyko.

## Blokada dysku

Na komputerze z układem bezpieczeństwa TPM 2.0 _Setup > Security > Disk Lock_ wiąże Twój zaszyfrowany dysk z tym komputerem. Nadal wpisujesz to samo hasło dysku przy starcie, ale działa ono tylko razem z układem, więc ktoś, kto wyjmie dysk lub go skopiuje, nie może otworzyć go samym hasłem. Nowa instalacja zwykle włącza to sama, gdy komputer to obsługuje, ale pozostawia to wyłączone na zaszyfrowanym dysku, który przygotowałeś samodzielnie.

Włączenie tego daje Ci klucz odzyskiwania, chyba że dysk już taki ma. Zapisz go w swoim menedżerze haseł: otwiera dysk, jeśli układ zostanie kiedykolwiek zresetowany lub wymieniony. Wybierz Disk Lock ponownie, aby to wyłączyć, co powinieneś zrobić przed przeniesieniem dysku do innego komputera lub wymianą płyty głównej. W terminalu to samo robi `omarchy security tpm`.

## Logowanie bez hasła

Niektóre komputery muszą uruchamiać się bez nikogo, kto wpisałby hasło dysku: komputer zdalny, serwer domowy lub taki, który oddałeś agentowi. _Setup > Security > Passwordless Login_ umieszcza klucz odblokowujący dysk w obrazie rozruchowym, więc komputer uruchamia się prosto do pulpitu. Budzenie ze snu również przestaje pytać o Twoje hasło. Pozostaje włączone, z czerwoną ikoną ostrzeżenia na górnym pasku, dopóki nie klikniesz tej ikony lub nie uruchomisz tego ponownie, aby to wyłączyć, co usuwa klucz z dysku.

Gdy jest włączone, szyfrowanie nie chroni już komputera przed kimś, kto go zabierze: klucz podróżuje razem z nim. Włączaj to tylko na tak długo, jak tego potrzebujesz. (W sprawie instalacji takich komputerów bez udziału człowieka zobacz [instalacje nienadzorowane](06-unattended-installs.md).)

## Klucze SSH

Każdy komputer z TPM, układem bezpieczeństwa wbudowanym w większość laptopów od 2016 roku, może mieć własny klucz SSH, powiązany z tym układem. Nic tajnego nie jest nigdy kopiowane między Twoimi komputerami, a zgubienie laptopa oznacza usunięcie jednego klucza. Uruchom `omarchy security ssh key`, aby zobaczyć klucz publiczny tego komputera. Za pierwszym razem tworzy taki klucz.

Klucz działa bez hasła ani monitu, a jego plik jest bezużyteczny na każdej innej maszynie, więc nie można go skopiować i użyć gdzie indziej. Program działający jako Ty na tym komputerze nadal może go używać, gdy działa. Klucze TPM to ECDSA, a nie Ed25519, co akceptują zarówno GitHub, jak i OpenSSH.

Komputer bez TPM, taki jak Mac z Apple Silicon, nie dostaje klucza od Omarchy. Przynieś własny, z hasłem.

Aby używać klucza między swoimi komputerami, zaloguj się za pomocą `gh auth login`, aby pokazać Publish i Revoke w menu SSH.

1. Wybierz _Setup > Security > SSH > Publish Key to GitHub_ na każdym komputerze lub uruchom `omarchy security ssh publish`. Tworzy klucz, jeśli jeszcze go nie ma, kopiuje go i otwiera stronę GitHub służącą do jego dodania. Nazwij go nazwą komputera, abyś mógł je rozróżniać. To również pozwala Ci na `git push` przez SSH.
2. Na komputerze, do którego chcesz się logować, wybierz _Setup > Security > SSH > Allow Logins_ i zdecyduj się pobrać swoje klucze z GitHub.
3. Gdy dodajesz lub wycofujesz komputer, wybierz _Setup > Security > SSH > Sync Keys from GitHub_ (lub uruchom `omarchy security ssh sync`) na tych, do których się logujesz. Dodaje klucze opublikowane od tego czasu i usuwa te, które usunąłeś z GitHub. Klucze dodane ręcznie są pozostawiane w spokoju. Każde konto jest przypięte do swojego ID konta GitHub, więc jeśli ktoś inny kiedykolwiek przejmie Twoją nazwę użytkownika, synchronizacja odmówi, zamiast wpuścić jego klucze. Po zmianie nazwy własnego konta zsynchronizuj nową nazwę.

Aby wycofać komputer lub odciąć zgubiony, wybierz _Setup > Security > SSH > Revoke Key on GitHub_ (lub uruchom `omarchy security ssh revoke`). Otwiera stronę GitHub z Twoimi kluczami i pokazuje odcisk palca tego komputera, abyś mógł usunąć właściwy, a następnie zsynchronizuj jak w kroku 3. Jeśli usuniesz ostatni klucz na swoim koncie GitHub, synchronizacja odmówi, zamiast Cię zablokować, więc usuń ręcznie jego wiersz `github:` z `~/.ssh/authorized_keys`.

Jeśli każdy klucz na zsynchronizowanym koncie ma już lokalne ograniczenia SSH, synchronizacja zapisuje jego ID konta GitHub w komentarzu `# omarchy-ssh-sync` w `~/.ssh/authorized_keys`. Usuń ten komentarz, aby przestać synchronizować, zachowując ograniczone klucze.

GitHub usuwa klucze, które nie były z nim używane przez rok. Komputer, który loguje się tylko do Twoich pozostałych komputerów, odpadnie w ten sposób, a następna synchronizacja usunie jego dostęp.

## Agent SSH

Na komputerze z TPM Omarchy od razu uruchamia agenta SSH: agenta TPM, który przechowuje klucz tego komputera. Inne klucze, które dodajesz za pomocą `ssh-add`, trafiają dalej do własnego agenta OpenSSH za nim, więc jeden agent obsługuje oba i wpisujesz hasło klucza raz na logowanie.

Jeśli wcześniej skonfigurowałeś starszego agenta gcr, Omarchy pozostawiło go w spokoju. Wybierz _Setup > Security > SSH > Switch to TPM_, aby się przenieść, a następnie wyloguj się i zaloguj ponownie. Tworzy klucz tego komputera, a jeśli `~/.ssh/config` wysyła ssh do gcr, kieruje ten wiersz do agenta TPM i zachowuje stary plik jako `~/.ssh/config.bak`. Uruchamiaj `ssh-add path/to/private-key` po każdym logowaniu, aby odblokować klucz, który gcr odblokowywał z Twojego pęku kluczy.

Jeśli używasz 1Password do SSH, jego wiersz `IdentityAgent` w `~/.ssh/config` wysyła ssh obok klucza tego komputera, a `omarchy security ssh key` tak mówi. Usuń ten wiersz, aby używać klucza TPM, lub zachowaj oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje, jak pozwolić agentowi TPM sięgać również po klucze 1Password.

## Zapora

Zapora jest domyślnie włączona i blokuje cały ruch przychodzący, z kilkoma wyjątkami:

| Dozwolone przychodzące | Powód |
| --- | --- |
| Port 53317 | Udostępnianie plików przez [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Pozwala drukarkom i innym urządzeniom w Twojej sieci odnajdywać się nawzajem. Ogłasza tam również nazwę Twojego komputera. |
| Ping, DHCP i wykrywanie UPnP | Standardowe zezwolenia UFW, w tym pobieranie adresu z routera |
| Zapytania DNS z kontenerów Docker | Akceptowane tylko pod adresem mostka Docker (172.17.0.1), własnym resolverem komputera, z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom |

Jeszcze dwie rzeczy są zamknięte, choć mógłbyś oczekiwać, że będą otwarte:

- **SSH jest wyłączone**, dopóki nie włączysz go przez _Setup > Security > SSH > Allow Logins_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczeniem szybkości przeciw brute force). _Stop Logins_ w tym samym menu wyłącza je ponownie.
- **Docker nie może przez przypadek otworzyć portów na świat.** Omarchy używa konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby Twoje kontenery nie były wystawione na zewnątrz.

## Skąd pochodzi Twoje oprogramowanie

Domyślnie Omarchy opiera się wyłącznie na pakietach z własnych repozytoriów Arch core/extra/multilib (Arch Linux ARM na maszynach ARM) oraz własnego Omarchy Package Repository. Możesz instalować oprogramowanie z AUR, ale instalacja bazowa tego nie robi. Tylko kilka opcjonalnych instalacji, jak przeglądarki firm trzecich, pobiera z AUR.

Infrastruktura dystrybucyjna Omarchy (obrazy ISO, pakiety Omarchy, mirror Arch) jest hostowana na CDN Cloudflare, za jego ochroną przed DDoS, co utrzymuje jej dostępność. Wszystko jest podpisane, zobacz [klucze podpisujące](#signing-keys).

## Przekazywanie komputera, którego już używałeś

Jeśli przekazujesz swój komputer komuś innemu, nie musisz go ponownie instalować. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, wprowadź hasło szyfrowania dysku, jeśli zostaniesz o to poproszony, i uruchom ponownie.

To kasuje każde konto użytkownika i wszystko w `/home`, wyrzuca wszystkie pakiety i zmiany systemowe, które wprowadziłeś od instalacji, oraz czyści tożsamość maszyny: połączenia sieciowe, klucze hosta i wszystko. To, co wraca, to kreator konfiguracji z pierwszego uruchomienia, gotowy, aby nowy właściciel wprowadził własne imię i hasło, które również odblokowuje dysk, jeśli jest zaszyfrowany.

Trzy rzeczy, które warto wiedzieć najpierw:

- Działa to przez przywrócenie bazowej [migawki](48-system-snapshots.md), którą wykonuje instalator, więc jest dostępne tylko na maszynach zainstalowanych z obrazu ISO Omarchy.
- Reset fabryczny nie jest bezpiecznym wymazywaniem. Na niezaszyfrowanym dysku usuwa Twoje pliki, a na zaszyfrowanym zmienia hasło bez ponownego szyfrowania tego, co tam było. Jeśli dane były wrażliwe, użyj procedury bezpiecznego wymazywania producenta dysku przed ponowną instalacją i przekazaniem maszyny.
- Jeśli włączyłeś Secure Boot, [wyłącz Secure Boot](#turn-off-secure-boot) przed resetem. Maszyna, która została przeniesiona na systemd-boot dla Secure Boot, wraca do swojego oryginalnego bootloadera, więc jej następny właściciel konfiguruje Secure Boot od początku.

## Klucze podpisujące

Każdy obraz ISO i pakiet Omarchy jest podpisany, więc możesz sprawdzić, że to, co pobrałeś, jest tym, co Omarchy opublikowało. Klucz publiczny dla wszystkich podpisów ISO i pakietów repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i to przez niego każda przyszła zmiana klucza dociera do Twojej maszyny.

Podpis dla każdej wersji ISO znajdziesz, dodając `.sig` do jej URL, jak `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Obrazy ISO edycji chińskiej zaczynają się zamiast tego od `omarchy-cn`, jak `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot sprawia, że Twój komputer sprawdza, czy bootloader (mały program, który uruchamia Omarchy) i jądro są podpisane, zanim je uruchomi, więc nic, przy czym majstrowano, nie może załadować się przy starcie. Nie potrzebujesz tego do codziennego użytku, ale niektóre gry tak, jak [Fortnite](23-gaming.md#fortnite).

Działa na większości komputerów PC z Intel i AMD oraz na maszynach UEFI ARM64 z TPM 2.0, ARM SMMU i podpisanym jądrem ARM64 (`linux-omarchy-efi-signed`, takich jak obsługiwane laptopy Snapdragon). Nie jest dostępne na Macach, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 ani na maszynach ARM bez TPM 2.0 lub zarządzania kluczami UEFI Secure Boot. ZBook potrzebuje obejścia problemu snu, które koliduje z Secure Boot.

Najłatwiej skonfigurować to przez _Setup > Security > Secure Boot_ w menu Omarchy (`Super + Space`), które prowadzi Cię przez konfigurację i otwiera się ponownie po każdym restarcie. Jeśli tego elementu menu tam nie ma, Secure Boot nie jest dostępne w tej instalacji. Poniższe kroki to to samo zrobione ręcznie. Na płytach MSI sprawdź również preset oprogramowania układowego w kroku 4 sekcji [Włączanie Secure Boot](#turn-on-secure-boot).

Kilka kroków odbywa się w ustawieniach UEFI, ekranie konfiguracji oprogramowania układowego, który kiedyś nazywano BIOS. `systemctl reboot --firmware-setup` restartuje prosto do niego.

### Zanim zaczniesz

Wiedz, z czego rezygnujesz:

- Hibernacja nie działa, gdy Secure Boot jest włączone.
- Niektórych starszych migawek nie można przywrócić.

Następnie sprawdź każde z poniższych:

- **Windows z BitLocker?** [Wstrzymaj BitLocker](#windows-and-bitlocker) przed zmianą czegokolwiek w ustawieniach UEFI.
- **Aktualne?** Uruchom `omarchy update` i uruchom ponownie, jeśli Cię o to poprosi.
- **TPM 2.0 i IOMMU włączone?** W ustawieniach UEFI włącz **TPM 2.0**, układ bezpieczeństwa w Twoim komputerze (często nazywany Intel PTT lub AMD fTPM), oraz **IOMMU**, które odgradza to, do czego urządzenia mogą sięgać w pamięci (Intel VT-d lub AMD-Vi).
- **Czy możesz wyczyścić klucze Secure Boot?** Twoje ustawienia UEFI muszą na to pozwalać. Niektóre laptopy, jak wiele Razer Blades, tego nie robią i jeszcze nie mogą używać Secure Boot.
- **Nadal na Limine z dyskiem MBR?** Zanim Omarchy będzie mogło przełączyć się na systemd-boot dla Secure Boot, dysk zawierający partycję systemową EFI musi używać GPT. Przełączenie zatrzymuje się przed wprowadzeniem zmian, jeśli znajdzie MBR (`dos`).
- **Który bootloader?** Uruchom `omarchy boot backend`. Jeśli mówi `limine`, musisz użyć menu zamiast poniższych kroków, ponieważ najpierw przenosi Twój komputer na systemd-boot, bootloader, którego potrzebuje Secure Boot. To wymaga dwóch restartów i nie można tego cofnąć. Przeniesienie usuwa Twoje starsze migawki, a Windows może zniknąć z menu rozruchowego, więc upewnij się, że własne menu rozruchowe Twojego komputera może uruchomić Windows, zanim zaczniesz.

### Włączanie Secure Boot

1. Sprawdź, czy Twój komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nic nie wypisuje, jesteś gotowy. Jeśli zgłasza problem, napraw go (zobacz [Rozwiązywanie problemów](#troubleshooting)) i uruchom kontrolę ponownie.

2. Jeśli już skonfigurowałeś Omarchy Secure Boot i zachowałeś jego klucze lub zarządzasz kluczami za pomocą `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj się z tym, kto zarządza tymi kluczami. Ich wyczyszczenie może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup`, wyczyść wszystkie klucze Secure Boot, jak pokazano w tabeli poniżej, a następnie zapisz i wyjdź.

3. Z powrotem w Omarchy zapisz klucze Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 uruchom ponownie prosto do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Enabled** przed uruchomieniem Omarchy. Przy pierwszym uruchomieniu bezpośrednio po **Clear All Secure Boot Keys** oprogramowanie układowe HP może raz wymazać nowo zapisane klucze (nawet przy bezpośrednim wejściu do UEFI); jeśli UEFI nadal pokazuje **Platform Key: Not Enrolled**, wyjdź bez zapisywania, zapisz klucze jeszcze raz, a następnie włącz **Secure Boot** w UEFI. Na innych modelach uruchom ponownie normalnie.

4. Większość komputerów sama włącza Secure Boot po tym kroku. Jeśli Twój tego nie robi, włącz je w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**.

   Na płytach MSI, jeśli Twoje ustawienia UEFI mają opcję **Secure Boot Preset**, upewnij się, że jest ustawiona na **Maximum Security**, nawet jeśli Secure Boot włączyło się automatycznie. Zrób to przed wznowieniem BitLocker, jeśli go wstrzymałeś. Preset **Hardware/OS Compatibility** może pozwalać na komponenty rozruchowe, które nie przechodzą kontroli podpisów.

5. Sprawdź, czy działa. Każdy wiersz powinien mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go z powrotem](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Wybierz opcję, która czyści **wszystkie** klucze. Nie wybieraj **Restore Factory Keys**, **Reset All Keys** ani **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc sprawdź instrukcję komputera, jeśli nie możesz tego znaleźć.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, a następnie **Delete All Keys**. Pozostaw Custom Mode włączony. Na modelach z menu _Security_ InsydeH2O (takich jak XPS 13 DX13260) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a następnie w _Expert Key Management_ włącz **Custom Mode** i ustaw **Delete all Keys** na **YES**; zaakceptuj każdy kod potwierdzający pokazany przy restarcie. Zobacz [Rozwiązywanie problemów](#troubleshooting). Jeśli ekran pozostaje potem czarny przy starcie na komputerze stacjonarnym z kartą graficzną, podłącz monitor do płyty głównej zamiast tego. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Na niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, a następnie _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli oferuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (lub _Boot Options_ na OmniBook): **Clear All Secure Boot Keys**, a następnie potwierdź przy restarcie. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pozostaw **Enforce Secure Boot** włączone. |

### Windows i BitLocker

BitLocker to szyfrowanie dysku Windows i może zażądać klucza odzyskiwania, gdy zmieni się konfiguracja rozruchu. Więc jeśli używasz również Windows z BitLocker, wstrzymaj go, gdy konfigurujesz Secure Boot. (Wstrzymanie tutaj wystarcza. Instalowanie Omarchy obok Windows jest inne: do tego BitLocker musi zostać [całkowicie wyłączony](04-dual-boot-install.md#bitlocker).)

Najpierw zapisz swój 48-cyfrowy klucz odzyskiwania gdzie indziej niż na tym komputerze. Następnie, przed zmianą jakichkolwiek ustawień UEFI, otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy, aby ponownie włączyć BitLocker, uruchom Windows z własnego menu rozruchowego komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłączanie Secure Boot

1. Jeśli używasz Windows z BitLocker, [wstrzymaj go](#windows-and-bitlocker) najpierw.
2. Uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Disabled**.
3. Z powrotem w Omarchy uruchom:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jeśli wstrzymałeś BitLocker, uruchom Windows i [włącz go z powrotem](#windows-and-bitlocker).

### Rozwiązywanie problemów

| Problem | Rozwiązanie |
|---|---|
| Kontrola wspomina o modułach DKMS | Moduły DKMS to sterowniki, które Twój komputer zbudował samodzielnie, a Secure Boot nie może ich załadować. Usuń pakiet `-dkms`, który wymienia, oraz pozostały po nim folder w `/var/lib/dkms` lub zamień go na podpisaną wersję Omarchy, taką jak `linux-omarchy-nvidia-open` dla `nvidia-open-dkms`. Dla kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki potrzebują, aby `linux-omarchy` było Twoim jedynym jądrem i nie było wstrzymywane przed aktualizacjami. |
| Brakuje TPM 2.0 | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU jest niedostępne | Włącz **Intel VT-d** lub **AMD-Vi** w ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy boot rebuild` i uruchom ponownie. |
| Błąd klucza `immutable` podczas zapisywania | Twoje oprogramowanie układowe mogło wyczyścić tylko jeden klucz. Jeśli konfigurujesz z nowymi kluczami, użyj opcji, która czyści **wszystkie** klucze Secure Boot. |
| Konfiguracja wciąż prosi o wyczyszczenie kluczy lub UEFI oferuje tylko **Audit Mode** | Na dotkniętym oprogramowaniu układowym Dell wyczyść wszystkie klucze Secure Boot i wybierz **Audit Mode** w UEFI. Na oprogramowaniu układowym XPS 13 DX13260 InsydeH2O (karta _Security_) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a następnie w _Expert Key Management_ ustaw **Custom Mode** na **Enabled** i **Delete all Keys** na **YES** oraz zaakceptuj kod potwierdzający pokazany przy restarcie. Egzekwowanie Secure Boot pozostaje wyłączone, gdy oprogramowanie układowe jest w Audit Mode. Uruchom Omarchy i otwórz _Setup > Security > Secure Boot_. Wybierz **Re-enroll Secure Boot keys**, jeśli jest oferowane, a następnie potwierdź **Enable Secure Boot now?** i postępuj zgodnie z instrukcjami restartu kreatora. |
| `SecureBoot=0` po ponownym uruchomieniu | Włącz **Secure Boot** w ustawieniach UEFI. Na płytach ASUS ustaw również **OS Type** na **Windows UEFI Mode**. |
| Błąd `extra signature` | Inne narzędzie, takie jak `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w wierszu `sbctl tracking`. Jeśli błąd wymienia jądro, zainstaluj je ponownie za pomocą `sudo pacman -S linux-omarchy`. Jeśli wymienia loader, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Następnie uruchom `sudo omarchy boot rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Reset fabryczny lub przywracanie migawki odmawia uruchomienia | Najpierw [wyłącz Secure Boot](#turn-off-secure-boot). |
