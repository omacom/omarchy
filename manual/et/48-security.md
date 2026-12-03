# Turvalisus

Omarchy võtab turvalisust äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemiks, millega saab teha _päris tööd_ _päris maailmas_. Kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Nii et siin on, mida me teeme:

1. *Kogu ketta krüpteerimine on alati sees*: See on kõige olulisem samm sinu andmete füüsiliseks kaitsmiseks. Kui sinu arvuti kaob või varastatakse, on andmed standardse LUKS-iga (Linux Unified Key Setup) täielikult krüpteeritud.
2. *Tulemüür on vaikimisi lubatud*: Kogu sissetulev liiklus on vaikimisi blokeeritud, mõne erandiga: port 53317 [LocalSendi](https://localsend.org/) jaoks; DNS-päringud arvuti enda resolverile Docker bridge'i aadressil (172.17.0.1), mida võetakse vastu privaatsetest aadressivahemikest, mille Docker oma konteineritele annab; ja multicast DNS (port 5353), mis laseb printeritel ja muudel sinu võrgus olevatel seadmetel üksteist leida ning teatab seal ka sinu arvuti nime. Lisaks neile säilitab tulemüür UFW standardload pingi jaoks, ruuterilt aadressi saamiseks (DHCP) ja UPnP avastamiseks. Isegi ssh on välja lülitatud, kuni lülitad selle sisse _Setup > Security > SSHD_ kaudu, mis autoriseerib sinu SSH-võtme, lülitab parooliga sisselogimised välja ja avab alles seejärel pordi 22 (brute force'i vastu kiirusepiiranguga). Me lukustame isegi Dockeri juurdepääsu [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistusega, et sinu konteinerid ei satuks kogemata maailmale avatuks.
3. *Archil on alati uusimad värskendused*: Arch, alusdistro, millele Omarchy on ehitatud, on rolling distribution. See tähendab, et iga turvanõrkus, mis mõnes paketis avastatakse ja paigatakse, on `omarchy-update` abil kiiresti paigaldamiseks saadaval. Nii kasutad alati kõige uuemaid ja turvalisemaid versioone kõigest.
4. *Omarchy haldab oma pakette ja peeglit*: Omarchy tugineb vaikimisi ainult Archi enda core/extra/multilib repositooriumide (ARM-masinate puhul Arch Linux ARM-i) pakettidele ja oma Omarchy Package Repositoryle. Sa saad tarkvara paigaldada otse AUR-ist, kuid baaspaigaldus seda ei tee — ainult mõned valikulised paigaldused, näiteks kolmandate osapoolte brauserid, võtavad AUR-ist.
5. *Cloudflare kaitseb meid DDoS-i eest*: Omarchy levitaristu — ISO-d, Omarchy paketid, Archi peegel — on kaitstud Cloudflare'i hirmuäratava DDoS-kilbi taga ja majutatud nende CDN-is. See tagab suurepärase kättesaadavuse.

## Paroolide muutmine

Krüpteeritud paigaldusel on sul kaks parooli: üks, mis avab ketta käivitamisel, ja üks, millega logid sisse ja kasutad `sudo`-t. Setup teeb need samaks. _Update > Password_ Omarchy menüüs muudab mõlemat korraga, nii et need jäävad samaks: see küsib praegust kettaparooli, seejärel uut, muudab ketta oma ja seab seejärel sinu sisselogimisparooli sellega vastavusse. Ilma kettakrüpteerimiseta muudab see ainult sinu sisselogimisparooli. Kui muutmine katkeb, käivita _Update > Password_ uuesti: see küsib parooli, mis ketta praegu avab, viib muudatuse lõpule ja seab sinu sisselogimisparooli selleks. Teise krüpteeritud ketta parooli muutmiseks käivita terminalis `omarchy-drive-password`.

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti paigaldama. Käivita Omarchy menüüs _Remove > Factory Reset_, kirjuta kinnitamiseks `reset`, sisesta küsimisel oma kettakrüpteerimise parool ja taaskäivita. See kustutab iga kasutajakonto ja kõik `/home` all oleva, viskab ära kõik paketid ja süsteemimuudatused, mille oled pärast paigaldamist teinud, ning puhastab masina identiteedi — võrguühendused, host keys ja kõik. Mis üles tuleb, on esimeselt käivituselt pärit setup wizard, mis on valmis selleks, et uus omanik sisestaks oma nime ja parooli, mis avab ka ketta, kui see on krüpteeritud.

See töötab paigaldaja tehtud baseline snapshot'i taastamisega, nii et see on saadaval ainult Omarchy ISO-lt paigaldatud masinatel. Ja ilma krüpteerimiseta paigaldatud kettal, nagu vanemad paigaldajad lubasid, on lähtestamine kustutamine, mitte secure erase, nii et kui andmed olid tundlikud, tee selle asemel värske paigaldus.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitööd. _Setup > Security > Passwordless Sudo_ küsib, kui kauaks juurdepääsu lubada: **15 minutit**, **1 tund**, **1 päev** või **Püsivalt**. Kuni juurdepääs on aktiivne, ilmub teiste menüüriba indikaatorite kõrvale punane hoiatusikoon. Klõpsa seda või käivita käsk uuesti, et juurdepääs välja lülitada. Sa saad ka oma minutite arvu (1 kuni 1440) anda käsuga `omarchy-sudo-passwordless 30` või kasutada käsku `omarchy-sudo-passwordless permanent`.

Ajastatud juurdepääs aegub automaatselt, sealhulgas kohe pärast jätkamist suspendist, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle enneaegselt. Püsiv juurdepääs püsib taaskäivituste üle ja jääb lubatuks, kuni selle keelad.

Omarchy settings package'i värskendamine või eemaldamine lõpetab iga ajutise loa enne, kui selle aegumise tugi muutub. Kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne, kui proovid teist luba lubada; viga ei tähenda, et paroolita juurdepääs oleks passiivne.

Ole selle osas selgepilguline: kuni see on sees, saab kõik, mis töötab sinu kasutajana, teha root'ina kõike ilma küsimata. See on kogu mõte ja see on ka kogu risk.

## Paroolita sisselogimine

Mõni masin peab käivituma ilma, et keegi oleks kohal kettaparooli kirjutama: kaugmasin, koduserver või masin, mille oled agendile andnud. _Setup > Security > Passwordless Login_ paneb ketta avava võtme boot image'isse, nii et masin käivitub otse sinu desktopile, **Järgmiseks käivituseks**, **Järgmisteks 3 käivituseks** või **Alati**. Unest ärkamine lõpetab samuti sinu parooli küsimise. Käivita see uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kuni see on sees, ei kaitse krüpteerimine masinat enam selle vastu, kes selle võtab: võti reisib sellega kaasa. Lülita see sisse ainult nii kauaks, kui seda vajad.

## Secure Boot

Omarchy pakub x86_64 puhul valikulist UEFI Secure Booti Omarchy allkirjastatud bootloaderite ja kernelitega. Sa ei genereeri, salvesta ega roteeri oma masinas kerneli allkirjastamisvõtmeid: Omarchy allkirjastab bootloaderi ja kerneli keskselt ning `omarchy-boot-secure` registreerib Microsofti võtmete kõrvale Omarchy avaliku Root CA.

Enne Secure Booti lubamist kinnita, et sinu masin vastab nendele nõuetele:

- **x86_64 UEFI firmware** koos **TPM 2.0** ja **hardware IOMMU**-ga (Intel VT-d või AMD-Vi), mis on UEFI seadetes lubatud. BIOS/legacy boot, Inteliga ja T2 Macid, Steam Deck, HP ZBook Ultra G3a 16 ja ARM (`aarch64`) ei ole täna toetatud.
- **`systemd-boot` aktiivne:** kontrolli käsuga `omarchy-boot-backend`. Kui sinu masin kasutab Limine'i, vaheta kõigepealt _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`) abil, mille lõpuleviimiseks on vaja kahte edukat käivitust, ja kinnita `omarchy-boot-switch status` abil `Switch: active`. Vahetamine eemaldab Limine'i snapshot'id ja võib boot menüüst teiste OS-ide kirjed maha visata.
- **Aktiivseid DKMS-mooduleid pole:** kernel lockdowni all ei saa lokaalselt ehitatud allkirjastamata DKMS-moodulid laadida. Eemalda kõik `*-dkms` paketid ja `/var/lib/dkms` all olevad jääkpuud või vaheta eelnevalt ehitatud Omarchy draiveripakettide vastu (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (või olemasolevad `sbctl` võtmed):** sinu firmware peab laskma sul Secure Booti võtmed Setup Mode'i tühjendada, et `omarchy-boot-secure` saaks Omarchy Root CA registreerida. Sülearvutid, mille firmware peidab Secure Booti võtmehaldust (näiteks paljud Razer Blade'i mudelid), ei saa kohandatud CA-sid registreerida, kuni Omarchy tarnib Microsofti allkirjastatud shim'i.
- **Hibernationi kompromiss:** kernel lockdown blokeerib kontrollimata hibernation image'itest jätkamise, nii et hibernation ei ole Secure Booti lubamise ajal saadaval.

### Secure Booti lubamine

1. Käivita `omarchy update` ja taaskäivita, kui paigaldati uus kernel.

2. Paigalda setup tool ja kontrolli oma masinat enne UEFI seadete puudutamist:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Kui käivitad Windowsi dual-bootina koos **BitLockeriga**, peata BitLocker kõrgendatud õigustega Windows PowerShellis **enne** mis tahes Secure Booti võtmete või seadete muutmist (sealhulgas User Mode'i võtmevärskendusi) ja hoia oma 48-kohaline BitLockeri taastamisvõti käepärast:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Sisene UEFI Setup Mode'i (ühekordne BIOS-i samm).** Jäta see samm vahele, kui haldad võtmeid juba `sbctl`-iga User Mode'is või kui Omarchy Root CA on juba registreeritud. Varunda kõik kohandatud võtmed, mida tahad säilitada, taaskäivita UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja tühjenda **kõik** Secure Booti võtmed (ära vali _Restore Factory Keys_, Delli _Reset All Keys_ ega _Reset BIOS Defaults_):

   | Püsivara / tootja | Kust Setup Mode'i siseneda |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (hoia _Enforce Secure Boot_ lubatuna). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Jäta _Custom Mode_ lubatuks ja väldi _Reset All Keys_ valikut. Delli XPS desktopidel diskreetsete GPU-dega (näiteks XPS 8950/8960) vaheta monitor integreeritud ekraaniväljundile, kui POST läheb pärast võtmete kustutamist tühjaks. |
   | **ThinkPad / Lenovo** | Kasuta _Security > Secure Boot_ all mudelipõhist valikut, mis tühjendab **kõik** Secure Booti võtmed. Ainult `PK` tühjendamine võib jätta `KEK` ja `db` muutumatuks. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktopid)** | _Security_ või _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (või _Delete all Secure Boot variables_). |

5. Käivita tagasi Omarchysse ja luba Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Taaskäivita. Paljud plaadid lülitavad Secure Booti pärast registreerimist automaatselt sisse; kui sinu oma jätab selle välja, ava UEFI seaded ja sea **Secure Boot** väärtuseks **Enabled**. Pärast Omarchysse tagasi käivitamist kontrolli, et kõik 14 kontrolli läbivad:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Kui käivitad Windowsi dual-bootina, käivita Windows firmware'i boot menüü kaudu, et kinnitada selle puhas käivitumine. Kui BitLocker peatati 3. sammus, kontrolli kõrgendatud PowerShellis, et `Confirm-SecureBootUEFI` tagastab `True`, ja jätka BitLockeriga, et see pitseeriks end uuesti värskendatud Secure Booti andmebaasi vastu:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Ära kunagi käivita `sbctl sign` Omarchy kerneli ega `systemd-boot` peal — mõlemad saabuvad Omarchy eelallkirjastatuna ja `omarchy-boot-secure` lükkab lokaalselt ümberallkirjastatud koopiad tagasi.

### Secure Booti keelamine

1. Kui käivitad Windowsi dual-bootina koos BitLockeriga, peata BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) enne UEFI Secure Booti seadete muutmist või tehasevõtmete taastamist.
2. Taaskäivita UEFI firmware'i seadetesse ja sea **Secure Boot** väärtuseks **Disabled**.
3. Käivita tagasi Omarchysse ja käivita:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` keeldub, kuni firmware teatab endiselt, et Secure Boot on lubatud, et sa ei saaks oma masinat kogemata käivitamatuks jätta. Kui see on keelatud, saad soovi korral BIOS-is tehasevõtmed taastada ja seejärel Windowsi käivitada, et BitLockeriga jätkata.

### Veaotsing

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Eemalda loetletud `*-dkms` pakett ja `/var/lib/dkms` all olev jääkkataloog või vaheta eelnevalt ehitatud allkirjastatud paketi vastu, näiteks `linux-omarchy-nvidia-open` või `linux-omarchy-nvidia-580xx`, seejärel käivita uuesti `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` või `db-...`:** Tühjendati ainult `PK`. Kasuta firmware'i valikut, mis tühjendab **kõik** Secure Booti võtmed, taaskäivita ja proovi uuesti `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` või `Signed systemd-boot loader has an extra signature`:** Eemalda teatatud tee jälgimisest käsuga `sudo sbctl remove-file <path>`, paigalda uuesti `linux-omarchy` või `systemd-boot-omarchy-signed`, käivita `sudo omarchy-boot-rebuild` ja proovi uuesti.
- **`Omarchy Secure Boot is enabled` tehase lähtestamise või vana snapshot'i taastamise ajal:** Lülita Secure Boot firmware'is välja ja käivita kõigepealt `sudo omarchy-boot-secure disable`.

## Allkirjastamisvõtmed

Kõigi ISO allkirjade ja Omarchy repo paketi avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org-is](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja seda kasutatakse võimalike värskenduste sujuvaks levitamiseks.

Sa saad iga ISO väljalaske allkirja, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
