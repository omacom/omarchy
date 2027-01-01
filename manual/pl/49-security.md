# Bezpieczeństwo

Omarchy traktuje bezpieczeństwo niezwykle poważnie. Ma to być system operacyjny, którego możesz używać do _Prawdziwej Pracy_ w _Prawdziwym Świecie_, gdzie zgubienie laptopa nie może prowadzić do kryzysu bezpieczeństwa. Od razu po instalacji, bez żadnej konfiguracji z Twojej strony:

- **Obecny obraz ISO Omarchy szyfruje Twój system i pliki.** Używa LUKS, standardowego szyfrowania dysku w systemie Linux. Twoje hasło dysku chroni Twoje pliki, jeśli komputer zostanie zgubiony lub ukradziony. Starsze instalacje mogły zostać skonfigurowane bez szyfrowania.
- **Zapora jest włączona.** Cały ruch przychodzący jest blokowany, z wyjątkiem tego niewielkiego zakresu, który jest potrzebny sieci domowej. Zobacz [zaporę](#the-firewall).
- **Poprawki bezpieczeństwa trafiają szybko.** Arch, dystrybucja, na której zbudowano Omarchy, jest dystrybucją kroczącą, więc poprawka każdej podatności jest dostępna, gdy tylko zostanie spakowana. Uruchom `omarchy update` i już ją masz.
- **Twoje oprogramowanie pochodzi z krótkiej listy źródeł.** Zobacz [skąd pochodzi Twoje oprogramowanie](#where-your-software-comes-from).

Reszta tego rozdziału dotyczy tego, co możesz zmienić: swoich haseł, tego, kiedy maszyna o nie pyta, sposobu przekazania maszyny dalej oraz Secure Boot. Informacje o logowaniu odciskiem palca i FIDO2 znajdziesz w [autoryzacji sprzętowej](38-hardware-authentication.md).

## Zmiana haseł

Zaszyfrowana instalacja ma dwa hasła: jedno odblokowuje dysk przy starcie, drugie służy do logowania i `sudo`. Instalator ustawia je jako takie same, a _Update > Password_ w menu Omarchy (`Super + Space`) zmienia oba razem, więc pozostają takie same. Pyta o bieżące hasło dysku, potem o nowe, zmienia hasło dysku, a następnie ustawia hasło logowania tak, aby było zgodne.

- Na maszynie bez szyfrowania dysku zmienia tylko hasło logowania.
- Jeśli zmiana zostanie przerwana, uruchom ponownie _Update > Password_. Zapyta o hasło, które obecnie odblokowuje dysk, dokończy zmianę i ustawi do niego hasło logowania.
- Aby zmienić hasło innego zaszyfrowanego dysku, uruchom `omarchy drive password` w terminalu.

## Współdzielenie komputera

_Setup > Users > Add_ daje innej osobie konto na Twoim komputerze. Każdy wybiera własne hasło, a to hasło w zupełności wystarcza, aby powiedzieć, kim jesteś: wpisz swoje, gdy komputer się uruchamia, a otworzy się Twój pulpit, wpisz ich hasło, a otworzy się ich pulpit. Ekran logowania działa tak samo.

Aby zmienić osobę, zablokuj ekran i pozwól jej wpisać jej hasło. Twój pulpit pozostaje otwarty za jej pulpitem i wraca w takim stanie, w jakim go zostawiłeś, gdy zablokujesz jej pulpit i wpiszesz swoje hasło. Ikona osób na prawym końcu górnego paska pokazuje, kto jest zalogowany i ile miejsca zajmują pliki wszystkich osób; wybranie tam kogoś blokuje ekran za Ciebie. Zamknięcie systemu lub ponowne uruchomienie ostrzega Cię, gdy ktoś inny jest nadal zalogowany.

- **Administratorzy** mogą zmieniać system oraz dodawać lub usuwać osoby. Użytkownicy **Standard** nie mogą.
- Każde hasło musi różnić się od haseł wszystkich innych osób. Administrator może ustawić nowe hasło dla każdego w _Setup > Users_. Użytkownicy Standard zmieniają własne w _Update > Password_, chyba że komputer jest zaszyfrowany — wtedy robi to administrator.
- Na zaszyfrowanym komputerze hasło każdej osoby otwiera dysk, więc dysk jest tylko tak bezpieczny, jak najsłabsze z nich. Konta w codziennym użyciu chronią pliki osób przed sobą nawzajem, ale ktoś, kto potrafi otworzyć dysk i wie, jak to zrobić, może odczytać wszystko, co się na nim znajduje, więc współdziel komputer z osobami, którym ufasz.
- Blokada dysku (poniżej) działa dla jednej osoby. Dodanie drugiej osoby wyłącza ją wraz z jej kluczem odzyskiwania.
- Gdy usuniesz kogoś, jego hasło przestaje otwierać dysk. Możesz zachować jego pliki, które wtedy stają się Twoje.

## Sudo bez hasła

Czasami chcesz, aby `sudo` przestało pytać o hasło, najczęściej gdy agent AI wykonuje za Ciebie długi odcinek pracy systemowej. _Setup > Security > Passwordless Sudo_ to włącza i pozostaje to włączone, również po ponownych uruchomieniach, dopóki tego nie wyłączysz. Ikona ostrzeżenia, czerwona w większości motywów, przez cały czas znajduje się obok innych wskaźników na górnym pasku. Kliknij ją lub uruchom polecenie ponownie, aby wyłączyć sudo bez hasła. Z terminala jest to `omarchy security passwordless sudo`.

Jeśli polecenie zgłosi błąd autoryzacji lub czyszczenia, rozwiąż go przed ponowną próbą: błąd nie oznacza, że sudo bez hasła jest wyłączone.

Miej co do tego jasność: gdy jest to włączone, wszystko, co działa jako Twój użytkownik, może zrobić wszystko jako root bez pytania. To jest cały sens i to jest też całe ryzyko.

## Blokada dysku

Na komputerze z układem zabezpieczającym TPM 2.0 _Setup > Security > Disk Lock_ wiąże Twój zaszyfrowany dysk z tym komputerem. Nadal wpisujesz to samo hasło dysku przy starcie, ale działa ono tylko razem z układem, więc ktoś, kto wyjmie dysk lub go skopiuje, nie może otworzyć go samym hasłem. Nowa instalacja normalnie włącza to sama, gdy komputer to obsługuje, ale pozostawia to wyłączone na zaszyfrowanym dysku, który przygotowałeś samodzielnie.

Włączenie tego daje Ci klucz odzyskiwania, chyba że dysk już taki ma. Zapisz go w swoim menedżerze haseł: otwiera dysk, jeśli układ kiedykolwiek zostanie zresetowany lub wymieniony. Wybierz ponownie Disk Lock, aby to wyłączyć, co powinieneś zrobić przed przeniesieniem dysku do innego komputera lub wymianą płyty głównej. W terminalu `omarchy security tpm` robi to samo.

## Logowanie bez hasła

Niektóre maszyny muszą uruchamiać się bez nikogo, kto wpisałby hasło dysku: maszyna zdalna, serwer domowy lub taka, którą przekazałeś agentowi. _Setup > Security > Passwordless Login_ umieszcza klucz odblokowujący dysk w obrazie rozruchowym, więc maszyna uruchamia się prosto do Twojego pulpitu. Budzenie ze snu lub z bezczynnego ekranu również przestaje pytać o hasło, więc jesteś pytany tylko wtedy, gdy sam zablokowałeś ekran. Pozostaje to włączone, z ikoną ostrzeżenia na górnym pasku, dopóki nie klikniesz tej ikony lub nie uruchomisz tego ponownie, aby to wyłączyć, co usuwa klucz z dysku.

Gdy jest to włączone, szyfrowanie nie chroni już maszyny przed kimś, kto ją zabierze: klucz podróżuje razem z nią. Włączaj to tylko na tak długo, jak tego potrzebujesz. (Informacje o instalacjach takich maszyn bez udziału użytkownika znajdziesz w [instalacjach nienadzorowanych](06-unattended-installs.md).)

## Klucze SSH

Każdy komputer z TPM, układem zabezpieczającym wbudowanym w większość laptopów od 2016 roku, może mieć własny klucz SSH, powiązany z tym układem. Nic tajnego nigdy nie jest kopiowane między Twoimi komputerami, a zgubienie laptopa oznacza usunięcie jednego klucza. Uruchom `omarchy security ssh key`, aby zobaczyć klucz publiczny tego komputera. Za pierwszym razem tworzy taki klucz.

Klucz działa bez hasła ani monitu, a jego plik jest bezużyteczny na każdej innej maszynie, więc nie można go skopiować i użyć gdzie indziej. Program działający jako Ty na tym komputerze nadal może go używać, gdy działa. Klucze TPM to ECDSA, a nie Ed25519, co akceptują zarówno GitHub, jak i OpenSSH.

Komputer bez TPM, taki jak Mac z Apple Silicon, nie otrzymuje klucza od Omarchy. Przynieś własny, z hasłem.

Aby używać klucza między swoimi komputerami, zaloguj się za pomocą `gh auth login`, aby pokazać Publish i Revoke w menu SSH.

1. Wybierz _Setup > Security > SSH > Publish Key to GitHub_ na każdym komputerze lub uruchom `omarchy security ssh publish`. Tworzy klucz, jeśli jeszcze go nie ma, kopiuje go i otwiera stronę GitHub służącą do jego dodania. Nazwij go nazwą komputera, abyś mógł je odróżnić. To również pozwala Ci wykonywać `git push` przez SSH.
2. Na komputerze, na którym chcesz się logować, wybierz _Setup > Security > SSH > Allow Logins_ i zdecyduj się pobrać swoje klucze z GitHub.
3. Gdy dodajesz lub wycofujesz komputer, wybierz _Setup > Security > SSH > Sync Keys from GitHub_ (lub uruchom `omarchy security ssh sync`) na tych, na których się logujesz. Dodaje klucze opublikowane od tamtej pory i usuwa te, które usunąłeś z GitHub. Klucze dodane ręcznie pozostawia w spokoju. Każde konto jest przypięte do swojego identyfikatora konta GitHub, więc jeśli ktoś inny kiedykolwiek przejmie Twoją nazwę użytkownika, synchronizacja odmówi, zamiast wpuścić jego klucze. Po zmianie nazwy własnego konta zsynchronizuj nową nazwę.

Aby wycofać komputer lub odciąć zgubiony, wybierz _Setup > Security > SSH > Revoke Key on GitHub_ (lub uruchom `omarchy security ssh revoke`). Otwiera stronę GitHub z Twoimi kluczami i pokazuje odcisk palca tego komputera, abyś mógł usunąć właściwy, a następnie wykonaj synchronizację jak w kroku 3. Jeśli usuniesz ostatni klucz na swoim koncie GitHub, synchronizacja odmówi, aby Cię nie zablokować, więc usuń ręcznie jego linię `github:` z `~/.ssh/authorized_keys`.

Jeśli każdy klucz na zsynchronizowanym koncie ma już lokalne ograniczenia SSH, synchronizacja zapisuje jego identyfikator konta GitHub w komentarzu `# omarchy-ssh-sync` w `~/.ssh/authorized_keys`. Usuń ten komentarz, aby przestać synchronizować, zachowując swoje klucze z ograniczeniami.

GitHub usuwa klucze, które nie były z nim używane przez rok. Komputer, który loguje się tylko do Twoich innych komputerów, odpadnie w ten sposób, a następna synchronizacja usunie jego dostęp.

## Agent SSH

Na komputerze z TPM Omarchy od razu uruchamia agenta SSH: agenta TPM, który przechowuje klucz tego komputera. Inne klucze, które dodajesz za pomocą `ssh-add`, trafiają dalej do własnego agenta OpenSSH za nim, więc jeden agent obsługuje oba, a hasło klucza wpisujesz raz na logowanie.

Jeśli wcześniej skonfigurowałeś starszego agenta gcr, Omarchy pozostawił go w spokoju. Wybierz _Setup > Security > SSH > Switch to TPM_, aby się przenieść, a następnie wyloguj się i zaloguj ponownie. Tworzy klucz tego komputera, a jeśli `~/.ssh/config` wysyła ssh do gcr, kieruje tę linię do agenta TPM i zachowuje stary plik jako `~/.ssh/config.bak`. Uruchamiaj `ssh-add path/to/private-key` po każdym logowaniu, aby odblokować klucz, który gcr odblokowywał z Twojego zestawu kluczy.

Jeśli używasz 1Password dla SSH, jego linia `IdentityAgent` w `~/.ssh/config` wysyła ssh poza klucz tego komputera, a `omarchy security ssh key` tak mówi. Usuń tę linię, aby używać klucza TPM, lub zachowaj oba: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` pokazuje, jak pozwolić agentowi TPM sięgać także do kluczy 1Password.

## Zapora

Zapora jest domyślnie włączona i blokuje cały ruch przychodzący, z kilkoma wyjątkami:

| Dozwolone przychodzące | Dlaczego |
| --- | --- |
| Port 53317 | Udostępnianie plików [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Pozwala drukarkom i innym urządzeniom w Twojej sieci odnajdywać się nawzajem. Ogłasza tam również nazwę Twojego komputera. |
| Ping, DHCP i wykrywanie UPnP | Standardowe zezwolenia UFW, w tym uzyskiwanie adresu z routera |
| Zapytania DNS z kontenerów Docker | Akceptowane tylko pod adresem mostu Docker (172.17.0.1), własnym resolverem komputera, z prywatnych zakresów adresów, które Docker przydziela swoim kontenerom |

Jeszcze dwie rzeczy są zablokowane, a mógłbyś oczekiwać, że będą otwarte:

- **SSH jest wyłączone**, dopóki nie włączysz go przez _Setup > Security > SSH > Allow Logins_, co autoryzuje Twój klucz SSH, wyłącza logowanie hasłem i dopiero wtedy otwiera port 22 (z ograniczoną szybkością przeciwko atakom siłowym). _Stop Logins_ w tym samym menu wyłącza je ponownie.
- **Docker nie może przypadkowo otworzyć portów na świat.** Omarchy używa konfiguracji [ufw-docker](https://github.com/chaifeng/ufw-docker), aby Twoje kontenery nie były wystawione na zewnątrz.

## Skąd pochodzi Twoje oprogramowanie

Domyślnie Omarchy opiera się wyłącznie na pakietach z własnych repozytoriów Arch core/extra/multilib (Arch Linux ARM na maszynach ARM) oraz na własnym Omarchy Package Repository. Wbudowane instalatory przeglądarki i edytora również korzystają z tych repozytoriów. Nadal możesz instalować oprogramowanie z AUR za pomocą _Install > AUR_.

Infrastruktura dystrybucyjna Omarchy (obrazy ISO, pakiety Omarchy, mirror Arch) jest hostowana w CDN Cloudflare, za jego ochroną przed DDoS, co utrzymuje jej dostępność. Wszystko jest podpisane, zobacz [klucze podpisywania](#signing-keys).

## Przekazywanie komputera, którego już używałeś

Jeśli przekazujesz swoją maszynę komuś innemu, nie musisz jej ponownie instalować. Uruchom _Remove > Factory Reset_ w menu Omarchy, wpisz `reset`, aby potwierdzić, wprowadź hasło szyfrowania dysku, jeśli zostaniesz o to poproszony, i uruchom ponownie.

Wymazuje to każde konto użytkownika i wszystko w `/home`, wyrzuca wszystkie pakiety i zmiany systemowe, które wprowadziłeś od instalacji, oraz czyści tożsamość maszyny: połączenia sieciowe, klucze hosta i wszystko. To, co wraca, to kreator konfiguracji z pierwszego uruchomienia, gotowy, aby nowy właściciel wprowadził własne imię i hasło, które odblokowuje również dysk, jeśli jest zaszyfrowany.

Trzy rzeczy, które warto wiedzieć wcześniej:

- Działa to poprzez przywrócenie bazowej [migawki](48-system-snapshots.md), którą wykonuje instalator, więc jest dostępne tylko na maszynach zainstalowanych z obrazu ISO Omarchy.
- Przywracanie ustawień fabrycznych nie jest bezpiecznym wymazywaniem. Na niezaszyfrowanym dysku usuwa Twoje pliki, a na zaszyfrowanym zmienia hasło bez ponownego szyfrowania tego, co tam było. Jeśli dane były wrażliwe, przed ponowną instalacją i przekazaniem maszyny użyj procedury bezpiecznego wymazywania producenta dysku.
- Jeśli włączyłeś Secure Boot, [wyłącz go](#turn-off-secure-boot) przed resetowaniem. Maszyna, która została przeniesiona do systemd-boot dla Secure Boot, wraca do swojego oryginalnego bootloadera, więc jej następny właściciel konfiguruje Secure Boot od początku.

## Klucze podpisywania

Każdy obraz ISO i pakiet Omarchy jest podpisany, więc możesz sprawdzić, czy to, co pobrałeś, jest tym, co opublikowało Omarchy. Klucz publiczny dla wszystkich podpisów ISO i pakietów repozytorium Omarchy to `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([zweryfikuj na openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakiet `omarchy/omarchy-keyring` również go zawiera i w ten sposób każda przyszła zmiana klucza trafia na Twoją maszynę.

Podpis dla każdego wydania ISO znajdziesz, dodając `.sig` do jego adresu URL, na przykład `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` lub `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Obrazy ISO edycji chińskiej zaczynają się natomiast od `omarchy-cn`, na przykład `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot sprawia, że komputer sprawdza, czy bootloader (mały program, który uruchamia Omarchy) i jądro są podpisane, zanim je uruchomi, więc nic, przy czym manipulowano, nie może załadować się przy starcie. Nie potrzebujesz tego do codziennego użytkowania, ale niektóre gry tego wymagają, na przykład [Fortnite](23-gaming.md#fortnite).

Działa na większości komputerów PC z Intel i AMD oraz na maszynach UEFI ARM64 z TPM 2.0, ARM SMMU i podpisanym jądrem ARM64 (`linux-omarchy-efi-signed`, takich jak obsługiwane laptopy Snapdragon). Nie jest dostępne na komputerach Mac, Raspberry Pi, Steam Deck ani na maszynach ARM bez TPM 2.0 lub zarządzania kluczami UEFI Secure Boot.

Najłatwiej skonfigurować to przez _Setup > Security > Secure Boot_ w menu Omarchy (`Super + Space`), które prowadzi Cię przez konfigurację i otwiera się ponownie po każdym restarcie. Jeśli tej pozycji menu tam nie ma, Secure Boot nie jest dostępne w tej instalacji. Kroki poniżej robią ręcznie to samo. Na płytach MSI sprawdź także ustawienie wstępne oprogramowania układowego w kroku 4 w [Włączanie Secure Boot](#turn-on-secure-boot).

Kilka kroków odbywa się w ustawieniach UEFI, ekranie konfiguracji oprogramowania układowego, który kiedyś nazywano BIOS. `systemctl reboot --firmware-setup` restartuje prosto do niego.

### Zanim zaczniesz

Wiedz, z czego rezygnujesz:

- Hibernacja nie działa, gdy Secure Boot jest włączone.
- Niektórych starszych migawek nie można przywrócić.

Następnie sprawdź każde z poniższych:

- **Windows z BitLocker?** [Zawieś BitLocker](#windows-and-bitlocker) przed zmianą czegokolwiek w ustawieniach UEFI.
- **Aktualne?** Uruchom `omarchy update` i uruchom ponownie, jeśli o to poprosi.
- **TPM 2.0 i IOMMU włączone?** W ustawieniach UEFI włącz **TPM 2.0**, układ zabezpieczający w Twoim komputerze (często nazywany Intel PTT lub AMD fTPM), oraz **IOMMU**, który ogranicza to, do czego urządzenia mogą sięgać w pamięci (Intel VT-d lub AMD-Vi).
- **Czy możesz wyczyścić klucze Secure Boot?** Twoje ustawienia UEFI muszą na to pozwalać. Niektóre laptopy, jak wiele Razer Blades, tego nie robią i nie mogą jeszcze używać Secure Boot.
- **Nadal na Limine z dyskiem MBR?** Zanim Omarchy będzie mogło przełączyć na systemd-boot dla Secure Boot, dysk zawierający Twoją partycję systemową EFI musi używać GPT. Przełączenie zatrzymuje się przed wprowadzeniem zmian, jeśli znajdzie MBR (`dos`).
- **Który bootloader?** Uruchom `omarchy boot backend`. Jeśli powie `limine`, musisz użyć menu zamiast kroków poniżej, ponieważ najpierw przenosi Twój komputer do systemd-boot, bootloadera, którego potrzebuje Secure Boot. Zajmuje to dwa restarty i nie można tego cofnąć. Przeniesienie usuwa Twoje starsze migawki, a Windows może zniknąć z menu rozruchowego, więc upewnij się, że własne menu rozruchowe Twojego komputera może uruchomić Windows, zanim zaczniesz.

### Włączanie Secure Boot

1. Sprawdź, czy Twój komputer jest gotowy.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jeśli nie wypisuje niczego, jesteś gotowy. Jeśli zgłosi problem, napraw go (zobacz [Rozwiązywanie problemów](#troubleshooting)) i uruchom sprawdzenie ponownie.

2. Jeśli już skonfigurowałeś Omarchy Secure Boot i zachowałeś jego klucze lub zarządzasz kluczami za pomocą `sbctl`, przejdź do kroku 3. Jeśli polegasz na innych niestandardowych kluczach Secure Boot, zatrzymaj się tutaj i skonsultuj się z tym, kto zarządza tymi kluczami. Zmiana ich może uniemożliwić uruchomienie innego systemu operacyjnego. W przeciwnym razie uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i postępuj zgodnie z krokami dla swojego oprogramowania układowego poniżej, aby wejść w Setup Mode. Zapisz końcowe zmiany i uruchom Omarchy.

3. Z powrotem w Omarchy zapisz klucze Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Na Snapdragon X2 HP OmniBook Ultra 14 uruchom ponownie prosto do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Enabled** przed uruchomieniem Omarchy. Przy pierwszym uruchomieniu bezpośrednio po **Clear All Secure Boot Keys** oprogramowanie układowe HP może raz wymazać nowo zapisane klucze (nawet przy bezpośrednim wejściu do UEFI); jeśli UEFI nadal pokazuje **Platform Key: Not Enrolled**, wyjdź bez zapisywania, zapisz klucze jeszcze raz, a następnie włącz **Secure Boot** w UEFI. Na innych modelach uruchom ponownie normalnie.

4. Większość komputerów sama włącza Secure Boot po tym kroku. Jeśli Twój tego nie robi, włącz je w ustawieniach UEFI. Na płytach ASUS ustaw także **OS Type** na **Windows UEFI Mode**.

   Na płytach MSI, jeśli Twoje ustawienia UEFI mają opcję **Secure Boot Preset**, upewnij się, że jest ustawiona na **Maximum Security**, nawet jeśli Secure Boot włączyło się automatycznie. Zrób to przed wznowieniem BitLocker, jeśli go zawiesiłeś. Ustawienie wstępne **Hardware/OS Compatibility** może zezwalać na komponenty rozruchowe, które nie przechodzą kontroli podpisu.

5. Sprawdź, czy działa. Każda linia powinna mówić `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jeśli zawiesiłeś BitLocker, uruchom Windows i [włącz go z powrotem](#windows-and-bitlocker).

### Czyszczenie kluczy Secure Boot

Użyj kroków dla swojego oprogramowania układowego, aby wejść w Setup Mode. W innych markach wybierz opcję, która czyści **wszystkie** klucze Secure Boot. Wybieraj **Restore Factory Keys** tylko wtedy, gdy te kroki tego wymagają. Unikaj **Reset All Keys** i **Reset BIOS Defaults**. Nazwy menu różnią się między modelami, więc sprawdź instrukcję komputera, jeśli nie możesz znaleźć opcji.

| Marka | Gdzie to znaleźć |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: włącz **Custom Mode**, a następnie **Delete All Keys**. Pozostaw Custom Mode włączony. W modelach z menu _Security_ InsydeH2O (takich jak XPS 13 DX13260) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a następnie w _Expert Key Management_ włącz **Custom Mode** i ustaw **Delete all Keys** na **YES**; zaakceptuj każdy kod potwierdzenia pokazany przy ponownym uruchomieniu. Zobacz [Rozwiązywanie problemów](#troubleshooting). Jeśli ekran pozostanie potem czarny przy starcie na komputerze stacjonarnym z kartą graficzną, podłącz monitor do płyty głównej zamiast tego. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. W niektórych modelach **Reset to Setup Mode** nie czyści ich wszystkich. |
| **ASUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, wyłącz **Provision Factory Default Keys**, a następnie _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Reset to Setup Mode_. Odpowiedz nie, jeśli zaoferuje **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: ustaw **Secure Boot Mode** na **Custom**, a następnie _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (lub _Boot Options_ w OmniBook): **Clear All Secure Boot Keys**, a następnie potwierdź przy ponownym uruchomieniu. |
| **Framework** | _Security > Secure Boot > PK Options_: usuń tylko **Platform Key (PK)**. Pozostaw **Enforce Secure Boot** bez zmian podczas usuwania PK. Unikaj **Erase all Secure Boot Settings**, co może ukryć stan Secure Boot przed systemem Linux w dotkniętym oprogramowaniu układowym. Jeśli już wymazałeś klucze, wyłącz **Enforce Secure Boot**, wybierz **Restore Secure Boot to Factory Settings**, a następnie zapisz i uruchom Omarchy raz. Wróć do oprogramowania układowego, aby usunąć PK i pozostaw **Enforce Secure Boot** wyłączone, dopóki Omarchy nie zapisze swoich kluczy. Po zapisaniu i ponownym uruchomieniu włącz z powrotem **Enforce Secure Boot** w UEFI, jeśli Secure Boot pozostanie wyłączone. |

### Windows i BitLocker

BitLocker to szyfrowanie dysku Windows i może zażądać swojego klucza odzyskiwania, gdy zmieni się konfiguracja rozruchu. Więc jeśli używasz także Windows z BitLocker, zawieś go, gdy konfigurujesz Secure Boot. (Zawieszenie tutaj wystarczy. Instalowanie Omarchy obok Windows jest inne: do tego BitLocker musi zostać [całkowicie wyłączony](04-dual-boot-install.md#bitlocker).)

Najpierw zapisz swój 48-cyfrowy klucz odzyskiwania gdzie indziej niż na tym komputerze. Następnie, przed zmianą jakichkolwiek ustawień UEFI, otwórz terminal jako administrator w Windows i uruchom:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Gdy będziesz gotowy włączyć BitLocker z powrotem, uruchom Windows z własnego menu rozruchowego komputera i uruchom to w terminalu administratora.

```powershell
manage-bde -protectors -enable C:
```

### Wyłączanie Secure Boot

1. Jeśli używasz Windows z BitLocker, [zawieś go](#windows-and-bitlocker) najpierw.
2. Uruchom ponownie do ustawień UEFI za pomocą `systemctl reboot --firmware-setup` i ustaw **Secure Boot** na **Disabled**.
3. Z powrotem w Omarchy uruchom:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jeśli zawiesiłeś BitLocker, uruchom Windows i [włącz go z powrotem](#windows-and-bitlocker).

### Rozwiązywanie problemów

| Problem | Naprawa |
|---|---|
| Sprawdzenie wspomina moduły DKMS | Moduły DKMS to sterowniki, które Twój komputer zbudował samodzielnie, a Secure Boot nie może ich załadować. Usuń pakiet `-dkms`, który wymienia, i jego pozostały folder w `/var/lib/dkms`, lub zastąp go podpisaną wersją Omarchy, taką jak `linux-omarchy-nvidia-open` dla `nvidia-open-dkms`. Dla kontrolerów Xbox uruchom `omarchy install gaming xbox-controllers`. Podpisane sterowniki wymagają, aby `linux-omarchy` było Twoim jedynym jądrem i nie było wstrzymywane przed aktualizacjami. |
| Brakuje TPM 2.0 | Włącz **TPM 2.0** (Intel PTT lub AMD fTPM) w ustawieniach UEFI. Jeśli jest ustawienie banku PCR, wybierz **SHA-256**. |
| IOMMU jest niedostępne | Włącz **Intel VT-d** lub **AMD-Vi** w ustawieniach UEFI. |
| `iommu.passthrough=0 missing or overridden` | Uruchom `sudo omarchy boot rebuild` i uruchom ponownie. |
| Błąd klucza `immutable` podczas zapisywania | Istniejący klucz oprogramowania układowego może blokować zapisywanie. Jeśli konfigurujesz z nowymi kluczami, postępuj zgodnie z [instrukcjami dla swojego oprogramowania układowego](#clearing-secure-boot-keys), aby wejść w Setup Mode. |
| Konfiguracja wciąż prosi o wyczyszczenie kluczy lub UEFI oferuje tylko **Audit Mode** | W dotkniętym oprogramowaniu układowym Dell wyczyść wszystkie klucze Secure Boot i wybierz **Audit Mode** w UEFI. W oprogramowaniu układowym XPS 13 DX13260 InsydeH2O (karta _Security_) ustaw **Secure Boot** na **Enabled**, **Select Secure Mode** na **Audit Mode**, a następnie w _Expert Key Management_ ustaw **Custom Mode** na **Enabled** i **Delete all Keys** na **YES** oraz zaakceptuj kod potwierdzenia pokazany przy ponownym uruchomieniu. Egzekwowanie Secure Boot pozostaje wyłączone, gdy oprogramowanie układowe jest w Audit Mode. Uruchom Omarchy i otwórz _Setup > Security > Secure Boot_. Wybierz **Re-enroll Secure Boot keys**, jeśli zostanie zaoferowane, a następnie potwierdź **Enable Secure Boot now?** i postępuj zgodnie z instrukcjami kreatora dotyczącymi ponownego uruchomienia. |
| `SecureBoot=0` po ponownym uruchomieniu | Włącz **Secure Boot** w ustawieniach UEFI. Na płytach ASUS ustaw także **OS Type** na **Windows UEFI Mode**. |
| Błąd `extra signature` | Inne narzędzie, takie jak `sbctl sign`, ponownie podpisało pliki rozruchowe Omarchy. Uruchom `sudo omarchy boot secure status` i użyj `sudo sbctl remove-file <path>` dla każdej ścieżki wymienionej w linii `sbctl tracking`. Jeśli błąd wymienia jądro, zainstaluj je ponownie za pomocą `sudo pacman -S linux-omarchy`. Jeśli wymienia loader, uruchom `sudo pacman -S systemd-boot-omarchy-signed`. Następnie uruchom `sudo omarchy boot rebuild`. Nie używaj `sbctl sign` na plikach Omarchy. |
| Przywracanie ustawień fabrycznych lub przywracanie migawki odmawia uruchomienia | Najpierw [wyłącz Secure Boot](#turn-off-secure-boot). |
