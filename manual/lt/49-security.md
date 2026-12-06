# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _Tikram Darbui_ _Tikrame Pasaulyje_, kur nešiojamojo kompiuterio praradimas negali virsti saugumo krize. Iš karto, nieko jums nereikia nustatyti:

- **Dabartinis Omarchy ISO užšifruoja jūsų sistemą ir failus.** Jis naudoja LUKS, standartinį Linux disko šifravimą. Jūsų disko slaptažodis saugo jūsų failus, jei jūsų kompiuteris pasimeta ar pavagiamas. Senesni įdiegimai galėjo būti nustatyti be šifravimo.
- **Užkarda įjungta.** Visas gaunamas srautas blokuojamas, išskyrus tą nedidelę dalį, kurios reikia namų tinklui. Žr. [užkardą](#the-firewall).
- **Saugumo pataisos atkeliauja greitai.** Arch, distribucija, kuria pagrįsta Omarchy, yra riedanti distribucija, todėl bet kurios pažeidžiamybės pataisa prieinama, kai tik ji supakuojama. Paleiskite `omarchy update` ir ją turėsite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusioje šio skyriaus dalyje aprašoma, ką galite keisti: savo slaptažodžius, kada kompiuteris jų prašo, kaip perduoti kompiuterį kitam ir Secure Boot. Apie prisijungimą piršto atspaudu ir FIDO2 žr. [aparatinį autentifikavimą](38-hardware-authentication.md).

## Slaptažodžių keitimas

Užšifruotas įdiegimas turi du slaptažodžius: vienas atrakina diską įkrovos metu, kitas skirtas prisijungimui ir `sudo`. Sąranka juos padaro vienodus, o _Update > Password_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie išlieka vienodi. Jis paprašo dabartinio disko slaptažodžio, tada naujo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį tokį pat.

- Kompiuteryje be disko šifravimo jis pakeičia tik jūsų prisijungimo slaptažodį.
- Jei keitimas nutrūksta, paleiskite _Update > Password_ dar kartą. Jis paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir nustatys jį kaip jūsų prisijungimo slaptažodį.
- Norėdami pakeisti kito užšifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų prašyti, dažniausiai kai AI agentas už jus ilgai atlieka sistemos darbus. _Setup > Security > Passwordless Sudo_ paklausia, kiek laiko leisti prieigą: **15 minučių**, **1 valanda**, **1 diena** arba **Visam laikui**. Kol prieiga aktyvi, viršutinėje juostoje šalia kitų indikatorių rodoma raudona įspėjimo piktograma. Spustelėkite ją arba paleiskite komandą dar kartą, kad išjungtumėte prieigą. Taip pat galite nurodyti savo minučių skaičių (nuo 1 iki 1440) naudodami `omarchy sudo passwordless 30` arba naudoti `omarchy sudo passwordless permanent`.

Laiko apribota prieiga automatiškai baigiasi, įskaitant iš karto po atnaujinimo iš miego režimo, kuris peržengė terminą. Kompiuterio paleidimas iš naujo ją nutraukia anksčiau. Nuolatinė prieiga išlieka po perkrovimų ir lieka įjungta, kol ją išjungsite.

Omarchy atnaujinimas gali anksčiau nutraukti laiko apribotą prieigą. O jei komanda praneša apie autorizacijos ar valymo klaidą, išspręskite ją prieš bandydami dar kartą: klaida nereiškia, kad prieiga be slaptažodžio išjungta.

Būkite blaivūs dėl šio dalyko: kol ji įjungta, bet kas, veikiantis kaip jūsų naudotojas, gali daryti bet ką kaip root, nebūdamas paklaustas. Tai yra visa esmė, ir tai yra visa rizika.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi paleisti be nieko šalia, kas įvestų disko slaptažodį: nuotolinis kompiuteris, namų serveris arba tas, kurį perdavėte agentui. _Setup > Security > Passwordless Login_ įdeda raktą, kuris atrakina diską, į įkrovos atvaizdą, todėl kompiuteris įsikrauna tiesiai į jūsų darbalaukį, **Kitai įkrovai**, **Kitoms 3 įkrovoms** arba **Visada**. Pažadinimas iš miego taip pat nustoja prašyti jūsų slaptažodžio. Paleiskite jį dar kartą, kad išjungtumėte, o tai pašalina raktą iš disko.

Kol jis įjungtas, šifravimas nebesaugo kompiuterio nuo žmogaus, kuris jį paima: raktas keliauja kartu su juo. Įjunkite jį tik tiek laiko, kiek jums reikia. (Apie tokių kompiuterių diegimą be dalyvavimo žr. [diegimus be priežiūros](06-unattended-installs.md).)

## SSH agentas

Jei jūsų SSH raktas turi slaptafrazę, jūsų prašoma ją įvesti kiekvieną kartą, kai `ssh` arba `git push`. SSH agentas laiko atrakintą raktą už jus, todėl slaptafrazę įvedate vieną kartą. Omarchy pagal numatytuosius nustatymus jo nepaleidžia, bet jį įjungti yra vienas žingsnis:

1. Omarchy meniu pasirinkite _Setup > Security > SSH Agent_.
2. Atsijunkite ir prisijunkite iš naujo, kad kiekviena programa apie jį žinotų.

Pirmą kartą, kai naudojate raktą su slaptafraze, dialogo langas paprašo jos, su galimybe atsiminti ją jūsų raktų pakabuke, kad jūsų nebeprašytų dar kartą.

Norėdami jį išjungti, pasirinkite _Remove > Services > SSH Agent_ ir atsijunkite bei prisijunkite iš naujo.

Jei savo SSH raktams naudojate 1Password, jums to nereikia. 1Password turi savo agentą.

## Užkarda

Užkarda pagal numatytuosius nustatymus įjungta ir blokuoja visą gaunamą srautą, su keliomis išimtimis:

| Leidžiama įeiti | Kodėl |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failų bendrinimas |
| Multicast DNS (port 5353) | Leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vienam kitą. Jis taip pat ten skelbia jūsų kompiuterio vardą. |
| Ping, DHCP ir UPnP aptikimas | Standartiniai UFW leidimai, įskaitant adreso gavimą iš jūsų maršrutizatoriaus |
| DNS užklausos iš Docker konteinerių | Priimamos tik Docker tilto adresu (172.17.0.1), kompiuterio nuosavame atpažintuve, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai užrakinti, kuriuos galbūt tikitės esant atvirus:

- **SSH išjungtas**, kol jo neįjungsite per _Setup > Security > SSHD_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su greičio apribojimu prieš brutalią jėgą).
- **Docker negali netyčia atidaryti prievadų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų atskleisti.

## Iš kur gaunama jūsų programinė įranga

Pagal numatytuosius nustatymus Omarchy remiasi tik paketais iš pačios Arch core/extra/multilib saugyklų (ARM įrenginiuose – Arch Linux ARM) ir savo Omarchy Package Repository. Galite įdiegti programinę įrangą iš AUR, bet bazinis diegimas to nedaro. Tik keli pasirenkami diegimai, pavyzdžiui, trečiųjų šalių naršyklės, gaunami iš AUR.

Omarchy platinimo infrastruktūra (ISO, Omarchy paketai, Arch veidrodis) talpinama Cloudflare CDN, už jo DDoS apsaugos, kuri išlaiko ją prieinamą. Viskas pasirašyta, žr. [pasirašymo raktus](#signing-keys).

## Jau naudoto kompiuterio perdavimas

Jei perduodate savo kompiuterį kitam žmogui, jums nereikia jo iš naujo įdiegti. Paleiskite _Remove > Factory Reset_ Omarchy meniu, įveskite `reset`, kad patvirtintumėte, įveskite savo disko šifravimo slaptažodį, jei paprašys, ir perkraukite.

Tai ištrina kiekvieną naudotojo paskyrą ir viską `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos padarėte nuo įdiegimo, ir išvalo kompiuterio tapatybę: tinklo ryšius, pagrindinio kompiuterio raktus ir visa kita. Kas pakyla, yra sąrankos vedlys iš pirmosios įkrovos, pasiruošęs naujam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis užšifruotas.

Trys dalykai, kuriuos reikia žinoti pirmiausia:

- Tai veikia atkuriant bazinę [momentinę kopiją](48-system-snapshots.md), kurią daro diegimo programa, todėl prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO.
- Gamyklinis atstatymas nėra saugus ištrynimas. Neužšifruotame diske jis ištrina jūsų failus, o užšifruotame – pakeičia slaptažodį neperšifruodamas to, kas ten buvo. Jei duomenys buvo jautrūs, prieš perdiegdami ir perduodami kompiuterį naudokite disko gamintojo saugaus ištrynimo procedūrą.
- Jei įjungėte Secure Boot, [išjunkite ją](#turn-off-secure-boot) prieš atstatymą. Kompiuteris, kuris dėl Secure Boot buvo perkeltas į systemd-boot, grįžta prie pradinio įkroviklio, todėl kitas savininkas Secure Boot nustato nuo pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas pasirašytas, todėl galite patikrinti, kad tai, ką atsisiuntėte, yra tai, ką Omarchy paskelbė. Visų ISO parašų ir Omarchy saugyklos paketų viešasis raktas yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinti openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketas `omarchy/omarchy-keyring` taip pat jį turi, ir taip bet kuris būsimas rakto pakeitimas pasiekia jūsų kompiuterį.

Bet kurios ISO versijos parašą galite rasti pridėję `.sig` prie jos URL, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO vietoj to prasideda `omarchy-cn`, pavyzdžiui, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį patikrinti, kad įkroviklis (maža programa, kuri paleidžia Omarchy) ir branduolys yra pasirašyti prieš juos paleidžiant, todėl įkrovos metu negali įkelti nieko sugadinto. Kasdieniam naudojimui jos nereikia, bet kai kuriems žaidimams reikia, pavyzdžiui, [Fortnite](23-gaming.md#fortnite).

Jis veikia daugumoje Intel ir AMD asmeninių kompiuterių, ir UEFI ARM64 kompiuteriuose su TPM 2.0, ARM SMMU ir pasirašytu ARM64 branduoliu (`linux-omarchy-efi-signed`, pavyzdžiui, palaikomuose Snapdragon nešiojamuose kompiuteriuose). Jis neprieinamas Mac kompiuteriuose, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 arba ARM kompiuteriuose be TPM 2.0 ar UEFI Secure Boot raktų valdymo. ZBook reikia miego apėjimo, kuris prieštarauja Secure Boot.

Lengviausias būdas ją nustatyti yra _Setup > Security > Secure Boot_ Omarchy meniu (`Super + Space`), kuris veda jus per viską toliau ir vėl atsidaro po kiekvieno perkrovimo. Jei to meniu elemento nėra, Secure Boot šiame diegime neprieinama. Toliau pateikti žingsniai yra tas pats, daroma rankiniu būdu.

Keli žingsniai vyksta jūsų UEFI nustatymuose, programinės aparatinės įrangos sąrankos ekrane, kuris anksčiau vadinosi BIOS. `systemctl reboot --firmware-setup` paleidžia tiesiai į jį iš naujo.

### Prieš pradedant

Žinokite, ko atsisakote:

- Hibernacija neveikia, kol Secure Boot įjungta.
- Kai kurių senesnių momentinių kopijų negalima atkurti.

Tada patikrinkite kiekvieną iš šių:

- **Windows su BitLocker?** [Pristabdykite BitLocker](#windows-and-bitlocker) prieš keisdami ką nors savo UEFI nustatymuose.
- **Atnaujinta?** Paleiskite `omarchy update` ir perkraukite, jei jis to paprašo.
- **TPM 2.0 ir IOMMU įjungti?** Savo UEFI nustatymuose įjunkite **TPM 2.0**, saugumo lustą jūsų kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM), ir **IOMMU**, kuris apriboja, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi tai leisti. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blades, to neleidžia ir dar negali naudoti Secure Boot.
- **Kuris įkroviklis?** Paleiskite `omarchy boot backend`. Jei jis sako `limine`, turite naudoti meniu, o ne toliau pateiktus žingsnius, nes jis pirmiausia perkelia jūsų kompiuterį į systemd-boot, įkroviklį, kurio reikia Secure Boot. Tam reikia dviejų perkrovimų ir to negalima atšaukti. Perkelimas ištrina jūsų senesnes momentines kopijas, o Windows gali iškristi iš įkrovos meniu, todėl prieš pradedami įsitikinkite, kad jūsų kompiuterio nuosavas įkrovos meniu gali paleisti Windows.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris pasiruošęs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei jis nieko nespausdina, esate pasiruošę. Jei jis praneša apie problemą, ištaisykite ją (žr. [Trikčių šalinimą](#troubleshooting)) ir paleiskite patikrinimą dar kartą.

2. Jei jau nustatėte Omarchy Secure Boot ir pasilikote jos raktus, arba valdote savo raktus naudodami `sbctl`, pereikite prie 3 žingsnio. Jei remiatės kitais tinkintais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas valdo tuos raktus. Jų išvalymas gali sustabdyti kitos operacinės sistemos įkrovą. Priešingu atveju perkraukite į savo UEFI nustatymus naudodami `systemctl reboot --firmware-setup`, išvalykite visus Secure Boot raktus, kaip parodyta lentelėje toliau, tada išsaugokite ir išeikite.

3. Grįžę į Omarchy, įregistruokite Secure Boot raktus:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 atveju perkraukite tiesiai į UEFI nustatymus naudodami `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Enabled** prieš įkraudami Omarchy. Pirmosios įkrovos metu iš karto po **Clear All Secure Boot Keys** HP programinė aparatinė įranga gali vieną kartą ištrinti naujai įregistruotus raktus (net kai UEFI įeinama tiesiogiai); jei UEFI vis dar rodo **Platform Key: Not Enrolled**, išeikite neišsaugodami, įregistruokite dar kartą, tada įjunkite **Secure Boot** UEFI. Kituose modeliuose perkraukite įprastai.

4. Dauguma kompiuterių po to patys įjungia Secure Boot. Jei jūsiškis to nedaro, įjunkite ją savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

5. Patikrinkite, ar ji veikia. Kiekvienoje eilutėje turėtų būti parašyta `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei pristabdėte BitLocker, įsikraukite į Windows ir [įjunkite ją atgal](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Pasirinkite parinktį, kuri išvalo **visus** raktus. Nesirinkite **Restore Factory Keys**, **Reset All Keys** arba **Reset BIOS Defaults**. Meniu pavadinimai skiriasi tarp modelių, todėl patikrinkite savo kompiuterio vadovą, jei nerandate.

| Prekės ženklas | Kur rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Jei po to darbalaukyje su vaizdo plokšte ekranas paleidimo metu lieka juodas, prijunkite monitorių prie pagrindinės plokštės vietoj to. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** neišvalo jų visų. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei jis pasiūlys **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (arba _Boot Options_ OmniBook): **Clear All Secure Boot Keys**, tada patvirtinkite, kai perkrausite. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Palikite **Enforce Secure Boot** įjungtą. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas, ir jis gali reikalauti savo atkūrimo rakto, kai keičiasi įkrovos sąranka. Todėl, jei taip pat naudojate Windows su BitLocker, pristabdykite jį, kol nustatote Secure Boot. (Čia pakanka pristabdyti. Omarchy diegimas šalia Windows yra kitoks: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Tada, prieš keisdami bet kokius UEFI nustatymus, atidarykite terminalą kaip administratorius Windows ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio nuosavo įkrovos meniu ir paleiskite tai administratoriaus terminale.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot išjungimas

1. Jei naudojate Windows su BitLocker, pirmiausia [pristabdykite jį](#windows-and-bitlocker).
2. Perkraukite į savo UEFI nustatymus naudodami `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Disabled**.
3. Grįžę į Omarchy, paleiskite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jei pristabdėte BitLocker, įsikraukite į Windows ir [įjunkite jį atgal](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Pataisymas |
|---|---|
| Patikrinimas mini DKMS modulius | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris pats susikūrė, ir Secure Boot jų negali įkelti. Pašalinkite jo įvardytą `-dkms` paketą ir jo likusį aplanką `/var/lib/dkms`, arba pakeiskite jį Omarchy pasirašyta versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoj `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM) savo UEFI nustatymuose. Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU neprieinamas | Įjunkite **Intel VT-d** arba **AMD-Vi** savo UEFI nustatymuose. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir perkraukite. |
| `immutable` rakto klaida registruojant | Jūsų programinė aparatinė įranga galėjo išvalyti tik vieną raktą. Jei nustatote su naujais raktais, naudokite parinktį, kuri išvalo **visus** Secure Boot raktus. |
| `SecureBoot=0` po perkrovimo | Įjunkite **Secure Boot** savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy įkrovos failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, išvardytam `sbctl tracking` eilutėje. Jei klaida įvardija branduolį, įdiekite jį iš naujo naudodami `sudo pacman -S linux-omarchy`. Jei ji įvardija įkroviklį, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atstatymas arba momentinės kopijos atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |
