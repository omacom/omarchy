# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _Tikram darbui_ _Tikrame pasaulyje_, kur prarastas nešiojamasis kompiuteris negali virsti saugumo ekstremalia situacija. Iš karto, jums nieko nenustatant:

- **Dabartinis Omarchy ISO šifruoja jūsų sistemą ir failus.** Jis naudoja LUKS, standartinį Linux disko šifravimą. Jūsų disko slaptažodis saugo jūsų failus, jei jūsų kompiuteris pasimeta arba pavagiamas. Senesnės instaliacijos galėjo būti nustatytos be šifravimo.
- **Ugniasienė įjungta.** Visas įeinantis srautas blokuojamas, išskyrus tą nedidelę dalį, kurios reikia namų tinklui. Žr. [ugniasienę](#the-firewall).
- **Saugumo pataisos pasiekia greitai.** Arch, distribucija, kuria paremta Omarchy, yra nuolat atnaujinama distribucija, todėl bet kurio pažeidžiamumo pataisa pasiekiama vos tik ji supakuojama. Paleiskite `omarchy update` ir ją turėsite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusi šio skyriaus dalis yra apie tai, ką galite keisti: jūsų slaptažodžius, kada kompiuteris jų prašo, kaip perduoti kompiuterį kitam ir Secure Boot. Apie prisijungimą piršto atspaudu ir FIDO2 žr. [aparatinės įrangos autentifikavimas](38-hardware-authentication.md).

## Slaptažodžių keitimas

Šifruota instaliacija turi du slaptažodžius: vienas atrakina diską įkrovos metu, kitas skirtas prisijungimui ir `sudo`. Sąranka juos nustato vienodus, o _Update > Password_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie lieka vienodi. Ji paprašo dabartinio disko slaptažodžio, tada naujojo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį, kad atitiktų.

- Kompiuteryje be disko šifravimo ji keičia tik jūsų prisijungimo slaptažodį.
- Jei keitimas nutrūksta, vėl paleiskite _Update > Password_. Ji paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį į jį.
- Norėdami pakeisti kito šifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų prašyti slaptažodžio, dažniausiai kai AI agentas už jus atlieka ilgą sistemos darbo atkarpą. _Setup > Security > Passwordless Sudo_ paklausia, kiek laiko leisti prieigą: **15 minučių**, **1 valandą**, **1 dieną** arba **Nuolat**. Raudona įspėjimo piktograma atsiranda šalia kitų indikatorių viršutinėje juostoje, kol prieiga aktyvi. Spustelėkite ją arba vėl paleiskite komandą, kad prieigą išjungtumėte. Taip pat galite nurodyti savo minučių skaičių (nuo 1 iki 1440) su `omarchy security passwordless sudo 30` arba naudoti `omarchy security passwordless sudo permanent`.

Laikina prieiga baigiasi automatiškai, įskaitant iškart po pabudimo iš miego režimo, kuris peržengė terminą. Kompiuterio paleidimas iš naujo ją užbaigia anksčiau. Nuolatinė prieiga išlieka po perkrovimų ir lieka įjungta, kol ją išjungsite.

Omarchy atnaujinimas gali užbaigti laikiną prieigą anksčiau. O jei komanda praneša apie autorizavimo ar valymo klaidą, išspręskite ją prieš bandydami dar kartą: klaida nereiškia, kad prieiga be slaptažodžio išjungta.

Būkite dėl šito blaivūs: kol ji įjungta, viskas, kas veikia su jūsų naudotojo teisėmis, gali daryti bet ką su root teisėmis, neprašoma slaptažodžio. Tai ir yra visas tikslas, ir kartu visa rizika.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi įsijungti be nieko šalia, kas įvestų disko slaptažodį: nuotolinis kompiuteris, namų serveris arba vienas, kurį perdavėte agentui. _Setup > Security > Passwordless Login_ įdeda raktą, atrakinantį diską, į įkrovos atvaizdą, todėl kompiuteris įsikrauna tiesiai į jūsų darbalaukį **Kitai įkrovai**, **Kitoms 3 įkrovoms** arba **Visada**. Pabudimas iš miego taip pat nustoja prašyti jūsų slaptažodžio. Paleiskite tai dar kartą, kad išjungtumėte, ir tai pašalins raktą iš disko.

Kol ji įjungta, šifravimas nebesaugo kompiuterio nuo žmogaus, kuris jį paima: raktas keliauja kartu su juo. Įjunkite ją tik tiek laiko, kiek jums reikia. (Apie tokių kompiuterių instaliavimą be priežiūros žr. [instaliacijos be priežiūros](06-unattended-installs.md).)

## SSH agentas

Jei jūsų SSH raktas turi slaptafrazę, jos prašoma kiekvieną kartą, kai atliekate `ssh` arba `git push`. SSH agentas laiko atrakintą raktą už jus, todėl slaptafrazę įvedate tik kartą. Omarchy jo nepaleidžia iš karto, bet jį įjungti užtenka vieno žingsnio:

1. Omarchy meniu pasirinkite _Setup > Security > SSH Agent_.
2. Atsijunkite ir vėl prisijunkite, kad kiekviena programa apie tai žinotų.

Pirmą kartą naudojant raktą su slaptafraze, dialogas jos paprašys, su galimybe prisiminti ją jūsų raktinėje, kad jūsų nebeprašytų dar kartą.

Norėdami jį išjungti, pasirinkite _Remove > Services > SSH Agent_ ir atsijunkite bei vėl prisijunkite.

Jei savo SSH raktams naudojate 1Password, jums šito nereikia. 1Password turi savo agentą.

## Ugniasienė

Ugniasienė pagal numatytuosius nustatymus įjungta ir blokuoja visą įeinantį srautą, su keliomis išimtimis:

| Leidžiama įeiti | Kodėl |
| --- | --- |
| Prievadas 53317 | [LocalSend](https://localsend.org/) failų bendrinimas |
| Multicast DNS (prievadas 5353) | Leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vieniems kitus. Ten taip pat paskelbia jūsų kompiuterio pavadinimą. |
| Ping, DHCP ir UPnP aptikimas | Standartiniai UFW leidimai, įskaitant adreso gavimą iš jūsų maršrutizatoriaus |
| DNS užklausos iš Docker konteinerių | Priimamos tik Docker tilto adresu (172.17.0.1), paties kompiuterio resolver, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai yra užrakinti, nors galėtumėte tikėtis, kad jie atviri:

- **SSH išjungtas**, kol jo neįjungsite per _Setup > Security > SSHD_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su spartos ribojimu nuo brute force).
- **Docker negali netyčia atidaryti prievadų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų atviri iš išorės.

## Iš kur gaunama jūsų programinė įranga

Pagal numatytuosius nustatymus Omarchy remiasi tik paketais iš pačios Arch core/extra/multilib saugyklų (ARM kompiuteriuose – Arch Linux ARM) ir savo Omarchy Package Repository. Galite įdiegti programinę įrangą iš AUR, bet bazinė instaliacija to nedaro. Tik kelios pasirenkamos instaliacijos, pvz., trečiųjų šalių naršyklės, gaunamos iš AUR.

Omarchy platinimo infrastruktūra (ISO, Omarchy paketai, Arch veidrodis) talpinama Cloudflare CDN, už jo DDoS apsaugos, kuri išlaiko ją pasiekiamą. Viskas pasirašyta, žr. [pasirašymo raktai](#signing-keys).

## Jau naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kitam žmogui, jums nereikia jo įdiegti iš naujo. Omarchy meniu paleiskite _Remove > Factory Reset_, įveskite `reset`, kad patvirtintumėte, įveskite savo disko šifravimo slaptažodį, jei prašoma, ir perkraukite.

Tai ištrina kiekvieną naudotojo paskyrą ir viską, kas yra `/home`, išmeta visus paketus ir sistemos pakeitimus, kuriuos padarėte nuo instaliacijos, ir išvalo kompiuterio tapatybę: tinklo ryšius, host raktus ir viską. Kas pakyla iš naujo, yra sąrankos vedlys iš pirmosios įkrovos, pasirengęs naujam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis šifruotas.

Trys dalykai, kuriuos reikia žinoti pirmiausia:

- Tai veikia atkuriant bazinę [momentinę kopiją](48-system-snapshots.md), kurią padaro diegimo programa, todėl tai prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO.
- Gamyklinių nustatymų atkūrimas nėra saugus ištrynimas. Nešifruotame diske jis ištrina jūsų failus, o šifruotame – pakeičia slaptažodį neperšifruodamas to, kas ten buvo. Jei duomenys buvo jautrūs, prieš iš naujo įdiegdami ir perduodami kompiuterį naudokite disko gamintojo saugaus ištrynimo procedūrą.
- Jei įjungėte Secure Boot, [išjunkite jį](#turn-off-secure-boot) prieš atkūrimą. Kompiuteris, kuris dėl Secure Boot buvo perkeltas į systemd-boot, grįžta prie savo pradinės įkrovos tvarkyklės, todėl jo kitas savininkas Secure Boot nustato nuo pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas yra pasirašytas, todėl galite patikrinti, kad tai, ką atsisiuntėte, yra tai, ką paskelbė Omarchy. Viešasis raktas visiems ISO parašams ir Omarchy repo paketams yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinkite openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` pakete jis taip pat yra, ir tai yra būdas, kuriuo bet koks būsimas rakto pakeitimas pasiekia jūsų kompiuterį.

Bet kurios ISO laidos parašą galite rasti pridėję `.sig` prie jos URL, pvz., `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO vietoj to prasideda `omarchy-cn`, pvz., `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį patikrinti, ar įkrovos tvarkyklė (maža programa, kuri paleidžia Omarchy) ir branduolys yra pasirašyti, prieš juos paleidžiant, todėl įkrovos metu negali įsikrauti niekas, kas buvo pakeista. Kasdieniam naudojimui jums jo nereikia, bet kai kuriems žaidimams reikia, pvz., [Fortnite](23-gaming.md#fortnite).

Jis veikia daugumoje Intel ir AMD PC bei UEFI ARM64 kompiuteriuose su TPM 2.0, ARM SMMU ir pasirašytu ARM64 branduoliu (`linux-omarchy-efi-signed`, pvz., palaikomuose Snapdragon nešiojamuosiuose kompiuteriuose). Jis nepasiekiamas Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 arba ARM kompiuteriuose be TPM 2.0 ar UEFI Secure Boot raktų valdymo. ZBook reikia miego režimo apėjimo, kuris konfliktuoja su Secure Boot.

Lengviausias būdas jį nustatyti yra _Setup > Security > Secure Boot_ Omarchy meniu (`Super + Space`), kuris veda jus per viską, kas pateikta žemiau, ir vėl atsidaro po kiekvieno perkrovimo. Jei šio meniu punkto nėra, Secure Boot šioje instaliacijoje nepasiekiamas. Žemiau pateikti žingsniai yra tas pats dalykas, padarytas rankiniu būdu.

Keletas žingsnių vyksta jūsų UEFI nustatymuose, programinės aparatinės įrangos sąrankos ekrane, kuris anksčiau buvo vadinamas BIOS. `systemctl reboot --firmware-setup` perkrauna tiesiai į jį.

### Prieš pradėdami

Žinokite, ko atsisakote:

- Hibernacija neveikia, kol Secure Boot įjungtas.
- Kai kurių senesnių momentinių kopijų negalima atkurti.

Tada patikrinkite kiekvieną iš šių dalykų:

- **Windows su BitLocker?** Prieš keisdami ką nors savo UEFI nustatymuose, [laikinai sustabdykite BitLocker](#windows-and-bitlocker).
- **Atnaujinta?** Paleiskite `omarchy update` ir perkraukite, jei jis to prašo.
- **TPM 2.0 ir IOMMU įjungti?** Savo UEFI nustatymuose įjunkite **TPM 2.0**, saugumo lustą jūsų kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM), ir **IOMMU**, kuris apriboja, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi tai leisti. Kai kurie nešiojamieji kompiuteriai, pvz., daugelis Razer Blades, to neleidžia ir dar negali naudoti Secure Boot.
- **Kuri įkrovos tvarkyklė?** Paleiskite `omarchy boot backend`. Jei jis sako `limine`, turite naudoti meniu, o ne žemiau pateiktus žingsnius, nes jis pirmiausia perkelia jūsų kompiuterį į systemd-boot, įkrovos tvarkyklę, kurios reikia Secure Boot. Tam reikia dviejų perkrovimų ir to negalima atšaukti. Perkėlimas ištrina jūsų senesnes momentines kopijas, o Windows gali išnykti iš įkrovos meniu, todėl prieš pradėdami įsitikinkite, kad paties jūsų kompiuterio įkrovos meniu gali paleisti Windows.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris pasirengęs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei jis nieko neišveda, esate pasirengę. Jei jis praneša apie problemą, ištaisykite ją (žr. [Trikčių šalinimas](#troubleshooting)) ir vėl paleiskite patikrą.

2. Jei jau nustatėte Omarchy Secure Boot ir išsaugojote jo raktus arba valdote savo raktus su `sbctl`, pereikite prie 3 žingsnio. Jei remiatės kitais pasirinktiniais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas valdo tuos raktus. Jų išvalymas gali sustabdyti kitos operacinės sistemos įkrovą. Priešingu atveju perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup`, išvalykite visus Secure Boot raktus, kaip parodyta žemiau esančioje lentelėje, tada išsaugokite ir išeikite.

3. Grįžę į Omarchy, užregistruokite Secure Boot raktus:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 kompiuteryje perkraukite tiesiai į UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Enabled**, prieš paleisdami Omarchy. Pirmosios įkrovos metu iškart po **Clear All Secure Boot Keys** HP programinė aparatinė įranga gali vieną kartą ištrinti naujai užregistruotus raktus (net ir įeinant į UEFI tiesiogiai); jei UEFI vis tiek rodo **Platform Key: Not Enrolled**, išeikite neišsaugodami, užregistruokite dar kartą, tada UEFI įjunkite **Secure Boot**. Kituose modeliuose perkraukite įprastai.

4. Dauguma kompiuterių po šito patys įjungia Secure Boot. Jei jūsiškis ne, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

5. Patikrinkite, ar jis veikia. Kiekviena eilutė turi rašyti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei laikinai sustabdėte BitLocker, įsikraukite į Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Secure Boot raktų valymas

Pasirinkite parinktį, kuri išvalo **visus** raktus. Nesirinkite **Restore Factory Keys**, **Reset All Keys** ar **Reset BIOS Defaults**. Meniu pavadinimai skiriasi tarp modelių, todėl pasitikrinkite savo kompiuterio vadovą, jei nerandate.

| Gamintojas | Kur rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Jei po to paleidimo metu ekranas lieka juodas staliniame kompiuteryje su vaizdo plokšte, vietoj to prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** jų visų neišvalo. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei jis siūlo **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (arba _Boot Options_ OmniBook kompiuteryje): **Clear All Secure Boot Keys**, tada patvirtinkite, kai perkrausite. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Palikite **Enforce Secure Boot** įjungtą. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas, ir jis gali pareikalauti savo atkūrimo rakto, kai pasikeičia įkrovos sąranka. Taigi, jei taip pat naudojate Windows su BitLocker, laikinai jį sustabdykite, kol nustatote Secure Boot. (Laikinai sustabdyti čia pakanka. Omarchy diegimas šalia Windows yra kitoks: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Tada, prieš keisdami kokius nors UEFI nustatymus, Windows atidarykite terminalą kaip administratorius ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasirengę vėl įjungti BitLocker, paleiskite Windows iš paties savo kompiuterio įkrovos meniu ir paleiskite tai administratoriaus terminale.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot išjungimas

1. Jei naudojate Windows su BitLocker, pirmiausia [laikinai jį sustabdykite](#windows-and-bitlocker).
2. Per `systemctl reboot --firmware-setup` perkraukite į savo UEFI nustatymus ir nustatykite **Secure Boot** į **Disabled**.
3. Grįžę į Omarchy, paleiskite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jei laikinai sustabdėte BitLocker, įsikraukite į Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Sprendimas |
|---|---|
| Patikra mini DKMS modulius | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris pats susikūrė, ir Secure Boot negali jų įkelti. Pašalinkite nurodytą `-dkms` paketą ir jo likusį aplanką `/var/lib/dkms` arba pakeiskite jį pasirašyta Omarchy versija, pvz., `linux-omarchy-nvidia-open` vietoj `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Savo UEFI nustatymuose įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM). Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU nepasiekiamas | Savo UEFI nustatymuose įjunkite **Intel VT-d** arba **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir perkraukite. |
| `immutable` rakto klaida registruojant | Jūsų programinė aparatinė įranga galėjo išvalyti tik vieną raktą. Jei nustatote su naujais raktais, naudokite parinktį, kuri išvalo **visus** Secure Boot raktus. |
| `SecureBoot=0` po perkrovimo | Savo UEFI nustatymuose įjunkite **Secure Boot**. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pvz., `sbctl sign`, iš naujo pasirašė Omarchy įkrovos failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, nurodytam `sbctl tracking` eilutėje. Jei klaida nurodo branduolį, iš naujo jį įdiekite su `sudo pacman -S linux-omarchy`. Jei ji nurodo įkrovos tvarkyklę, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinių nustatymų atkūrimas arba momentinės kopijos atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |
