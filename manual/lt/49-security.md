# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _Tikram Darbui_ _Tikrame Pasaulyje_, kur praradus nešiojamąjį kompiuterį tai negali virsti saugumo krize. Iš karto, nieko jums nenustačius:

- **Dabartinis Omarchy ISO šifruoja jūsų sistemą ir failus.** Jis naudoja LUKS, standartinį Linux disko šifravimą. Jei kompiuteris pasimestų arba būtų pavogtas, jūsų disko slaptažodis apsaugo jūsų failus. Senesni įdiegimai galėjo būti nustatyti be šifravimo.
- **Ugnasienė įjungta.** Visas gaunamas srautas blokuojamas, išskyrus nedidelę dalį, kurios reikia namų tinklui. Žr. [ugniasienę](#the-firewall).
- **Saugumo pataisos atkeliauja greitai.** Arch, distribucija, kuria grindžiama Omarchy, yra nuolat atnaujinama distribucija, todėl bet kokio pažeidžiamumo pataisa tampa prieinama vos tik ji supakuojama. Paleiskite `omarchy update` ir ją turėsite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusi šio skyriaus dalis yra apie tai, ką galite keisti: savo slaptažodžius, kada įrenginys jų prašo, kaip perduoti įrenginį kitam ir Secure Boot. Apie prisijungimą piršto atspaudu ir FIDO2 žr. [aparatinės įrangos autentifikavimą](38-hardware-authentication.md).

## Slaptažodžių keitimas

Užšifruotas įdiegimas turi du slaptažodžius: vienas atrakina diską paleidimo metu, kitas skirtas prisijungimui ir `sudo`. Sąranka juos padaro vienodus, o _Atnaujinimas > Slaptažodis_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie lieka vienodi. Ji paprašo dabartinio disko slaptažodžio, tada naujo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį, kad jis sutaptų.

- Įrenginyje be disko šifravimo ji keičia tik jūsų prisijungimo slaptažodį.
- Jei keitimas nutrūksta, dar kartą paleiskite _Atnaujinimas > Slaptažodis_. Ji paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį tokį pat.
- Norėdami pakeisti kito užšifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų prašyti slaptažodžio, dažniausiai kai AI agentas už jus atlieka ilgą sistemos darbo atkarpą. _Sąranka > Saugumas > Sudo be slaptažodžio_ paklausia, kiek laiko leisti prieigą: **15 minučių**, **1 valandai**, **1 dienai** arba **Nuolat**. Kol prieiga aktyvi, viršutinėje juostoje šalia kitų indikatorių rodoma raudona įspėjimo piktograma. Spustelėkite ją arba dar kartą paleiskite komandą, kad prieigą išjungtumėte. Taip pat galite nurodyti savo minučių skaičių (nuo 1 iki 1440) su `omarchy security passwordless sudo 30` arba naudoti `omarchy security passwordless sudo permanent`.

Laikina prieiga baigiasi automatiškai, taip pat ir iš karto atnaujinus darbą po miego režimo, per kurį buvo peržengtas terminas. Kompiuterio paleidimas iš naujo ją užbaigia anksčiau. Nuolatinė prieiga išlieka po perkrovimų ir lieka įjungta, kol ją išjungsite.

Omarchy atnaujinimas gali užbaigti laikiną prieigą anksčiau. O jei komanda praneša apie autorizacijos arba valymo klaidą, pašalinkite ją prieš bandydami dar kartą: klaida nereiškia, kad prieiga be slaptažodžio išjungta.

Būkite dėl šio dalyko atviri sau: kol ji įjungta, viskas, kas veikia su jūsų naudotojo teisėmis, gali be klausimų daryti viską su root teisėmis. Tai yra visa esmė ir kartu visa rizika.

## Prisijungimas be slaptažodžio

Kai kurie įrenginiai turi paleisti, kai šalia nėra nieko, kas įvestų disko slaptažodį: nuotolinis įrenginys, namų serveris arba įrenginys, kurį perdavėte agentui. _Sąranka > Saugumas > Prisijungimas be slaptažodžio_ į paleidimo atvaizdą įdeda raktą, kuris atrakina diską, todėl įrenginys paleidžiamas tiesiai į jūsų darbalaukį: **Kitam paleidimui**, **Kitiems 3 paleidimams** arba **Visada**. Pabudus iš miego režimo jūsų slaptažodžio taip pat nebeklausiama. Paleiskite tai dar kartą, kad išjungtumėte, ir tai pašalins raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo įrenginio nuo to, kas jį paima: raktas keliauja kartu su juo. Įjunkite tai tik tiek laiko, kiek reikia. (Apie tokių įrenginių diegimą be žmogaus dalyvavimo žr. [diegimą be priežiūros](06-unattended-installs.md).)

## SSH agentas

Jei jūsų SSH raktas turi slaptafrazę, jos prašoma kaskart, kai naudojate `ssh` arba `git push`. SSH agentas laiko atrakintą raktą už jus, todėl slaptafrazę įvedate vieną kartą. Omarchy tokio agento iš karto nepaleidžia, bet jį įjungti reikia vieno žingsnio:

1. Omarchy meniu pasirinkite _Sąranka > Saugumas > SSH agentas_.
2. Atsijunkite ir vėl prisijunkite, kad visos programos apie tai žinotų.

Pirmą kartą naudojant raktą su slaptafraze, dialogo lange jos paklausiama ir siūloma prisiminti ją jūsų raktinėje, kad nebūtų klausiama dar kartą.

Norėdami jį išjungti, pasirinkite _Šalinti > Paslaugos > SSH agentas_ ir atsijunkite bei vėl prisijunkite.

Jei savo SSH raktams naudojate 1Password, jums to nereikia. 1Password turi savo agentą.

## Ugnasienė

Ugnasienė pagal numatytuosius nustatymus įjungta ir blokuoja visą gaunamą srautą, su keliomis išimtimis:

| Leidžiama į vidų | Kodėl |
| --- | --- |
| 53317 prievadas | [LocalSend](https://localsend.org/) failų bendrinimas |
| Multicast DNS (5353 prievadas) | Leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vienas kitą. Ten taip pat paskelbiamas jūsų kompiuterio vardas. |
| Ping, DHCP ir UPnP aptikimas | Standartiniai UFW leidimai, įskaitant adreso gavimą iš jūsų maršrutizatoriaus |
| DNS užklausos iš Docker konteinerių | Priimamos tik Docker tilto adresu (172.17.0.1), paties kompiuterio sprendiklyje, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai užrakinti, nors galėtumėte tikėtis, kad jie atviri:

- **SSH išjungtas**, kol jo neįjungsite per _Sąranka > Saugumas > SSHD_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su spartos ribojimu prieš grubios jėgos atakas).
- **Docker negali netyčia atidaryti prievadų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų atviri.

## Iš kur gaunama jūsų programinė įranga

Pagal numatytuosius nustatymus Omarchy remiasi tik paketais iš pačios Arch core/extra/multilib saugyklų (ARM įrenginiuose – iš Arch Linux ARM) ir savo Omarchy Package Repository. Programinę įrangą galite įdiegti iš AUR, bet bazinis įdiegimas to nedaro. Tik keli pasirenkami įdiegimai, pavyzdžiui, trečiųjų šalių naršyklės, gaunami iš AUR.

Omarchy platinimo infrastruktūra (ISO, Omarchy paketai, Arch veidrodis) talpinama Cloudflare CDN, už jo DDoS apsaugos, kuri užtikrina jos prieinamumą. Viskas pasirašyta, žr. [pasirašymo raktus](#signing-keys).

## Naudoto įrenginio perdavimas kitam

Jei perduodate savo įrenginį kam nors kitam, jums nereikia jo diegti iš naujo. Omarchy meniu paleiskite _Šalinti > Gamyklinis atstatymas_, įveskite `reset`, kad patvirtintumėte, jei prašoma, įveskite savo disko šifravimo slaptažodį ir paleiskite iš naujo.

Tai ištrina kiekvieną naudotojo paskyrą ir viską `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote po įdiegimo, ir išvalo įrenginio tapatybę: tinklo ryšius, pagrindinio kompiuterio raktus ir visa kita. Paleidus pasirodo sąrankos vedlys iš pirmojo paleidimo, pasiruošęs naujajam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis užšifruotas.

Pirmiausia žinokite tris dalykus:

- Tai veikia atkuriant bazinę [momentinę kopiją](48-system-snapshots.md), kurią padaro diegimo programa, todėl prieinama tik įrenginiuose, įdiegtuose iš Omarchy ISO.
- Gamyklinis atstatymas nėra saugus ištrynimas. Neužšifruotame diske jis ištrina jūsų failus, o užšifruotame pakeičia slaptažodį nešifruodamas to, kas ten buvo, iš naujo. Jei duomenys buvo jautrūs, prieš diegdami iš naujo ir perduodami įrenginį kitam naudokite disko gamintojo saugaus ištrynimo procedūrą.
- Jei įjungėte Secure Boot, prieš atstatymą [jį išjunkite](#turn-off-secure-boot). Įrenginys, kuris dėl Secure Boot buvo perkeltas į systemd-boot, grįžta prie savo pradinės paleidyklės, todėl kitas jo savininkas Secure Boot nustato nuo pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas yra pasirašytas, todėl galite patikrinti, ar tai, ką atsisiuntėte, yra tai, ką Omarchy paskelbė. Visų ISO parašų ir Omarchy saugyklos paketų viešasis raktas yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinti openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` jis taip pat yra, ir taip bet koks būsimo rakto pakeitimas pasiekia jūsų įrenginį.

Bet kurio ISO leidimo parašą galite rasti prie jo URL pridėję `.sig`, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO vietoj to prasideda `omarchy-cn`, pavyzdžiui, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį patikrinti, ar paleidyklė (maža programa, kuri paleidžia Omarchy) ir branduolys yra pasirašyti, prieš juos paleidžiant, todėl paleidimo metu negali įsikelti niekas pakeista. Kasdieniam naudojimui jums to nereikia, bet kai kuriems žaidimams reikia, pavyzdžiui, [Fortnite](23-gaming.md#fortnite).

Tai veikia daugumoje Intel ir AMD kompiuterių ir UEFI ARM64 įrenginiuose su TPM 2.0, ARM SMMU ir pasirašytu ARM64 branduoliu (`linux-omarchy-efi-signed`, pavyzdžiui, palaikomuose Snapdragon nešiojamuosiuose kompiuteriuose). Tai neprieinama Mac kompiuteriuose, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 arba ARM įrenginiuose be TPM 2.0 arba UEFI Secure Boot raktų valdymo. ZBook reikia miego režimo apėjimo sprendimo, kuris konfliktuoja su Secure Boot.

Lengviausias būdas tai nustatyti yra _Sąranka > Saugumas > Secure Boot_ Omarchy meniu (`Super + Space`), kuris jus praveda per viską, kas aprašyta toliau, ir po kiekvieno perkrovimo vėl atsidaro. Jei to meniu elemento nėra, Secure Boot šiame įdiegtame įrenginyje neprieinamas. Toliau aprašyti žingsniai yra tas pats, atliekamas rankiniu būdu.

Keli žingsniai atliekami jūsų UEFI nustatymuose, programinės aparatinės įrangos sąrankos ekrane, kuris anksčiau vadinosi BIOS. `systemctl reboot --firmware-setup` paleidžia tiesiai į jį.

### Prieš pradedant

Žinokite, ko atsisakote:

- Kol Secure Boot įjungtas, neveikia užmigdymas (hibernation).
- Kai kurių senesnių momentinių kopijų negalima atkurti.

Tada patikrinkite kiekvieną iš šių dalykų:

- **Windows su BitLocker?** Prieš ką nors keisdami savo UEFI nustatymuose, [laikinai sustabdykite BitLocker](#windows-and-bitlocker).
- **Atnaujinta?** Paleiskite `omarchy update` ir, jei prašoma, paleiskite iš naujo.
- **TPM 2.0 ir IOMMU įjungti?** Savo UEFI nustatymuose įjunkite **TPM 2.0**, saugumo lustą jūsų kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM), ir **IOMMU**, kuris apriboja, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi tai leisti. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blades, to neleidžia ir kol kas negali naudoti Secure Boot.
- **Vis dar naudojate Limine su MBR disku?** Prieš Omarchy galėdama perjungti į systemd-boot dėl Secure Boot, diskas, kuriame yra jūsų EFI sistemos skaidinys, turi naudoti GPT. Perjungimas sustoja prieš atlikdamas pakeitimus, jei randa MBR (`dos`).
- **Kokia paleidyklė?** Paleiskite `omarchy boot backend`. Jei ji sako `limine`, turite naudoti meniu, o ne toliau aprašytus žingsnius, nes ji pirmiausia perkelia jūsų kompiuterį į systemd-boot, paleidyklę, kurios reikia Secure Boot. Tam reikia dviejų perkrovimų ir to negalima atšaukti. Perkėlimas ištrina jūsų senesnes momentines kopijas, o Windows gali iškristi iš paleidimo meniu, todėl prieš pradėdami įsitikinkite, kad jūsų kompiuterio paties paleidimo meniu gali paleisti Windows.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris pasiruošęs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei ji nieko neišspausdina, esate pasiruošę. Jei ji praneša apie problemą, pašalinkite ją (žr. [Trikčių šalinimą](#troubleshooting)) ir dar kartą paleiskite patikrinimą.

2. Jei jau nustatėte Omarchy Secure Boot ir išsaugojote jos raktus arba tvarkote savo raktus su `sbctl`, pereikite prie 3 žingsnio. Jei remiatės kitais tinkintais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tvarko tuos raktus. Jų išvalymas gali neleisti kitai operacinei sistemai paleisti. Kitu atveju paleiskite į savo UEFI nustatymus su `systemctl reboot --firmware-setup`, išvalykite visus Secure Boot raktus, kaip parodyta toliau esančioje lentelėje, tada išsaugokite ir išeikite.

3. Grįžę į Omarchy, įrašykite Secure Boot raktus:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 įrenginyje paleiskite tiesiai į UEFI nustatymus su `systemctl reboot --firmware-setup` ir prieš paleisdami Omarchy nustatykite **Secure Boot** į **Enabled**. Pirmą kartą paleidus iš karto po **Clear All Secure Boot Keys**, HP programinė aparatinė įranga gali vieną kartą ištrinti naujai įrašytus raktus (net ir tiesiogiai įėjus į UEFI); jei UEFI vis dar rodo **Platform Key: Not Enrolled**, išeikite neišsaugodami, dar kartą įrašykite ir tada UEFI įjunkite **Secure Boot**. Kituose modeliuose paleiskite įprastai iš naujo.

4. Dauguma kompiuterių po to Secure Boot įsijungia patys. Jei jūsų kompiuteris to nepadaro, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

5. Patikrinkite, ar tai veikia. Kiekviena eilutė turi rašyti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei laikinai sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Pasirinkite parinktį, kuri išvalo **visus** raktus. Nesirinkite **Restore Factory Keys**, **Reset All Keys** arba **Reset BIOS Defaults**. Meniu pavadinimai skirtinguose modeliuose skiriasi, todėl, jei nerandate, patikrinkite savo kompiuterio vadovą.

| Gamintojas | Kur tai rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Jei po to darbalaukyje su vaizdo plokšte paleidimo metu ekranas lieka juodas, prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** jų visų neišvalo. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei siūloma **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (arba _Boot Options_ OmniBook įrenginyje): **Clear All Secure Boot Keys**, tada, kai paleisite iš naujo, patvirtinkite. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Palikite **Enforce Secure Boot** įjungtą. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas, ir pasikeitus paleidimo sąrankai jis gali pareikalauti savo atkūrimo rakto. Todėl, jei taip pat naudojate Windows su BitLocker, nustatydami Secure Boot jį laikinai sustabdykite. (Čia pakanka laikino sustabdymo. Omarchy diegimas šalia Windows yra kitoks: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Tada, prieš keisdami bet kokius UEFI nustatymus, Windows atidarykite terminalą kaip administratorius ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio paties paleidimo meniu ir paleiskite tai administratoriaus terminale.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot išjungimas

1. Jei naudojate Windows su BitLocker, pirmiausia [jį laikinai sustabdykite](#windows-and-bitlocker).
2. Paleiskite į savo UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Disabled**.
3. Grįžę į Omarchy, paleiskite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jei laikinai sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Pataisymas |
|---|---|
| Patikrinimas mini DKMS modulius | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris susikūrė pats, ir Secure Boot negali jų įkelti. Pašalinkite jo nurodytą `-dkms` paketą ir jo likusį aplanką `/var/lib/dkms` arba pakeiskite jį pasirašyta Omarchy versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoj `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Savo UEFI nustatymuose įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM). Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU neprieinamas | Savo UEFI nustatymuose įjunkite **Intel VT-d** arba **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir paleiskite iš naujo. |
| `immutable` rakto klaida įrašymo metu | Jūsų programinė aparatinė įranga galėjo išvalyti tik vieną raktą. Jei nustatote su naujais raktais, naudokite parinktį, kuri išvalo **visus** Secure Boot raktus. |
| `SecureBoot=0` po perkrovimo | Savo UEFI nustatymuose įjunkite **Secure Boot**. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy paleidimo failus. Paleiskite `sudo omarchy boot secure status` ir kiekvienam keliui, nurodytam `sbctl tracking` eilutėje, naudokite `sudo sbctl remove-file <path>`. Jei klaida nurodo branduolį, įdiekite jį iš naujo su `sudo pacman -S linux-omarchy`. Jei ji nurodo paleidyklę, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atstatymas arba momentinės kopijos atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |
