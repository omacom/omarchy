# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _Tikram Darbui_ _Tikrame Pasaulyje_ atlikti. Kur praradus nešiojamąjį kompiuterį negali kilti saugumo ekstremali situacija. Taigi štai ką mes darome:

1. *Viso disko šifravimas visada įjungtas*: tai svarbiausias žingsnis siekiant užtikrinti fizinę jūsų duomenų apsaugą. Jei jūsų kompiuteris prarandamas arba pavagiamas, duomenys yra visiškai užšifruoti naudojant standartinį LUKS (Linux Unified Key Setup).
2. *Ugniasienė įjungta pagal numatytuosius nustatymus*: visas gaunamas srautas pagal numatytuosius nustatymus blokuojamas, su keliomis išimtimis: 53317 prievadas, skirtas [LocalSend](https://localsend.org/); DNS užklausos į paties kompiuterio vardų serverį Docker tilto adresu (172.17.0.1), priimamos iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams; ir daugiaadresis DNS (5353 prievadas), kuris leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vieniems kitus ir taip pat ten skelbia jūsų kompiuterio pavadinimą. Be šių, ugniasienė išlaiko standartinius UFW leidimus ping, adresui iš jūsų maršrutizatoriaus gauti (DHCP) ir UPnP aptikimui. Net ssh išjungtas, kol jo neįjungsite per _Sąranka > Saugumas > SSHD_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimą slaptažodžiu ir tik tada atidaro 22 prievadą (su greičio ribojimu nuo brutalios jėgos atakų). Mes net apribojame Docker prieigą naudodami [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai netyčia nebūtų atverti pasauliui.
3. *Arch visada turi naujausius atnaujinimus*: Arch, pagrindinė distribucija, kuria remiasi Omarchy, yra nuolat atnaujinama distribucija. Tai reiškia, kad bet kuri aptikta ir pataisyta bet kurio paketo saugumo spraga greitai tampa prieinama įdiegti naudojant `omarchy-update`. Taip visada naudojate naujausias, saugiausias visko versijas.
4. *Omarchy prižiūri savo paketus ir veidrodį*: Omarchy pagal numatytuosius nustatymus remiasi tik paketais iš pačios Arch core/extra/multilib saugyklų (ARM kompiuteriuose – Arch Linux ARM) ir savo Omarchy Package Repository. Programinę įrangą galite įdiegti tiesiai iš AUR, bet bazinis diegimas to nedaro – tik keli pasirenkami diegimai, pavyzdžiui, trečiųjų šalių naršyklės, siunčiasi iš AUR.
5. *Cloudflare saugo mus nuo DDoS*: Omarchy platinimo infrastruktūra – ISO atvaizdai, Omarchy paketai, Arch veidrodis – yra apsaugota už galingo Cloudflare DDoS skydo ir talpinama jų CDN. Tai užtikrina puikų pasiekiamumą.

## Slaptažodžių keitimas

Užšifruotame diegime turite du slaptažodžius: vieną, kuris atrakina diską įkrovos metu, ir vieną, kuriuo prisijungiate ir naudojate `sudo`. Sąranka nustato juos vienodus. _Atnaujinimas > Slaptažodis_ Omarchy meniu pakeičia abu iš karto, todėl jie lieka vienodi: paprašo dabartinio disko slaptažodžio, tada naujo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį, kad atitiktų. Be disko šifravimo keičia tik jūsų prisijungimo slaptažodį. Jei keitimas nutrūksta, vėl paleiskite _Atnaujinimas > Slaptažodis_: paprašys slaptažodžio, kuriuo dabar atrakinamas diskas, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį į jį. Norėdami pakeisti kito užšifruoto disko slaptažodį, terminale paleiskite `omarchy-drive-password`.

## Jau naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kam nors kitam, jums nereikia jo iš naujo diegti. Omarchy meniu paleiskite _Šalinimas > Gamyklinis atkūrimas_, įveskite `reset` patvirtinimui, jei prašoma, įveskite disko šifravimo slaptažodį ir perkraukite. Tai ištrina visas vartotojų paskyras ir viską, kas yra `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote po diegimo, ir išvalo kompiuterio tapatybę – tinklo ryšius, pagrindinio kompiuterio raktus ir visa kita. Kas pasileidžia, tai pirmosios įkrovos sąrankos vedlys, paruoštas naujam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis užšifruotas.

Tai veikia atkuriant pradinę momentinę kopiją, kurią sukuria diegimo programa, todėl prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO. O diske, įdiegtame be šifravimo, kaip leisdavo senesnės diegimo programos, atkūrimas yra ištrynimas, o ne saugus išvalymas, todėl jei duomenys buvo jautrūs, vietoj to atlikite švarų diegimą.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų klausti, dažniausiai kai AI agentas už jus atlieka ilgą sistemos darbo atkarpą. _Sąranka > Saugumas > Sudo be slaptažodžio_ klausia, kiek laiko leisti prieigą: **15 minučių**, **1 valanda**, **1 diena** arba **Visam laikui**. Kol prieiga aktyvi, šalia kitų meniu juostos indikatorių pasirodo raudona įspėjimo piktograma. Spustelėkite ją arba vėl paleiskite komandą, kad prieigą išjungtumėte. Taip pat galite nurodyti savo minučių skaičių (nuo 1 iki 1440) su `omarchy-sudo-passwordless 30` arba naudoti `omarchy-sudo-passwordless permanent`.

Laikina prieiga baigiasi automatiškai, įskaitant iš karto po atnaujinimo iš miego režimo, kuris peržengė terminą. Kompiuterio perkrovimas ją užbaigia anksčiau. Nuolatinė prieiga išlieka po perkrovimų ir lieka įjungta, kol ją išjungsite.

Omarchy nustatymų paketo atnaujinimas arba pašalinimas užbaigia bet kokį laikiną leidimą prieš pasikeičiant jo galiojimo pabaigos palaikymui. Jei komanda praneša apie autorizacijos arba išvalymo klaidą, išspręskite ją prieš bandydami įjungti kitą leidimą; klaida nereiškia, kad prieiga be slaptažodžio neaktyvi.

Būkite dėl šito aiškūs: kol ji įjungta, viskas, kas veikia kaip jūsų vartotojas, gali daryti bet ką kaip root be klausimo. Tai yra visa esmė, ir tai taip pat yra visa rizika.

## Prisijungimas be slaptažodžio

Kai kuriuos kompiuterius reikia paleisti, kai šalia nėra nieko, kas įvestų disko slaptažodį: nuotolinį kompiuterį, namų serverį arba tokį, kurį perdavėte agentui. _Sąranka > Saugumas > Prisijungimas be slaptažodžio_ įdeda raktą, atrakinantį diską, į įkrovos atvaizdą, todėl kompiuteris paleidžiamas tiesiai į jūsų darbalaukį, **Kitai įkrovai**, **Kitoms 3 įkrovoms** arba **Visada**. Pabudimas iš miego taip pat nustoja klausti jūsų slaptažodžio. Paleiskite ją dar kartą, kad išjungtumėte, o tai pašalina raktą iš disko.

Kol ji įjungta, šifravimas nebesaugo kompiuterio nuo to, kas jį paima: raktas keliauja kartu su juo. Įjunkite tik tiek laiko, kiek jums reikia.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį patikrinti, ar įkrovos įkėlimo programa ir branduolys yra pasirašyti, prieš juos paleidžiant. Kai kuriems žaidimams to reikia, pavyzdžiui, [Fortnite](26-gaming.md#fortnite). Tai veikia daugumoje Intel ir AMD kompiuterių. Mac kompiuteriai, Steam Deck ir HP ZBook Ultra G3a 16 yra išskirti. ZBook reikia miego režimo apėjimo, kuris konfliktuoja su Secure Boot.

### Prieš pradedant

- Jei taip pat naudojate Windows su BitLocker, [sustabdykite BitLocker](#windows-and-bitlocker) prieš keisdami ką nors savo UEFI nustatymuose.
- Paleiskite `omarchy update` ir perkraukite, jei prašo.
- Savo UEFI nustatymuose įjunkite **TPM 2.0** (dažnai vadinamą Intel PTT arba AMD fTPM) ir **IOMMU** (Intel VT-d arba AMD-Vi).
- Paleiskite `omarchy-boot-backend`. Jei sako `limine`, pirmiausia perjunkite į systemd-boot per _Atnaujinimas > Secure Bootloader_ Omarchy meniu (`Super + Space`) ir, kai prašoma, perkraukite du kartus. Perjungimas ištrina jūsų senesnes momentines kopijas, o Windows gali išnykti iš įkrovos meniu (vis tiek galite ją paleisti iš savo kompiuterio įkrovos meniu). Jei to meniu elemento nėra, Secure Boot šiame diegime neprieinamas.
- Jūsų UEFI nustatymai turi leisti išvalyti Secure Boot raktus. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blades, to neleidžia ir dar negali naudoti Secure Boot.
- Hibernacija neveikia, kol Secure Boot įjungtas, ir kai kurių senesnių momentinių kopijų negalima atkurti.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris paruoštas.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei nieko nespausdina, esate paruošti. Jei praneša apie problemą, ją ištaisykite (žr. [Trikčių šalinimas](#troubleshooting)) ir vėl paleiskite patikrinimą.

2. Jei jau nustatėte Omarchy Secure Boot ir išsaugojote jo raktus arba tvarkote savo raktus su `sbctl`, pereikite prie 3 veiksmo. Jei remiatės kitais tinkintais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tuos raktus tvarko. Jų išvalymas gali sustabdyti kitos operacinės sistemos įkrovą. Priešingu atveju perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup`, išvalykite visus Secure Boot raktus, kaip parodyta žemiau esančioje lentelėje, tada išsaugokite ir išeikite.

3. Grįžę į Omarchy, įjunkite Secure Boot ir perkraukite:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Dauguma kompiuterių po to patys įjungia Secure Boot. Jei jūsiškis ne, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

5. Patikrinkite, ar veikia. Kiekviena eilutė turėtų sakyti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Pasirinkite parinktį, kuri išvalo **visus** raktus. Nesirinkite **Restore Factory Keys**, **Reset All Keys** arba **Reset BIOS Defaults**. Meniu pavadinimai skiriasi tarp modelių, todėl patikrinkite savo kompiuterio vadovą, jei negalite rasti.

| Gamintojas | Kur rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Jei po to paleidžiant ekranas lieka juodas staliniame kompiuteryje su vaizdo plokšte, prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** neišvalo jų visų. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei siūlo **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, tada patvirtinkite perkraudami. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Palikite **Enforce Secure Boot** įjungtą. |

### Windows ir BitLocker

Jei taip pat naudojate Windows su BitLocker, išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur nei šiame kompiuteryje. Prieš keisdami bet kokius UEFI nustatymus, atidarykite terminalą kaip administratorius Windows ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio įkrovos meniu ir paleiskite tai administratoriaus terminale.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot išjungimas

1. Jei naudojate Windows su BitLocker, pirmiausia [ją sustabdykite](#windows-and-bitlocker).
2. Perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Disabled**.
3. Grįžę į Omarchy, paleiskite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jei sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Pataisymas |
|---|---|
| Patikrinime minimi DKMS moduliai | Secure Boot negali įkelti tvarkyklių, kurias jūsų kompiuteris sukūrė pats. Pašalinkite nurodytą `-dkms` paketą ir jo likusį aplanką `/var/lib/dkms` arba pakeiskite jį pasirašyta Omarchy versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoj `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM) savo UEFI nustatymuose. Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU neprieinamas | Įjunkite **Intel VT-d** arba **AMD-Vi** savo UEFI nustatymuose. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy-boot-rebuild` ir perkraukite. |
| `immutable` rakto klaida registruojant | Jūsų programinė-aparatinė įranga galėjo išvalyti tik vieną raktą. Jei nustatote su naujais raktais, naudokite parinktį, kuri išvalo **visus** Secure Boot raktus. |
| `SecureBoot=0` po perkrovimo | Įjunkite **Secure Boot** savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, perrašė Omarchy įkrovos failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, nurodytam `sbctl tracking` eilutėje. Jei klaida nurodo branduolį, iš naujo jį įdiekite su `sudo pacman -S linux-omarchy`. Jei nurodo įkėlimo programą, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy-boot-rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atkūrimas arba momentinės kopijos atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |

## Pasirašymo raktai

Viešasis raktas visiems ISO parašams ir Omarchy repo paketui yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinkite openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketas taip pat turi tai ir bus naudojamas, kad bet kokie galimi atnaujinimai būtų įdiegti sklandžiai.

Parašą bet kuriam ISO leidimui galite rasti pridėję `.sig` prie jo URL, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
