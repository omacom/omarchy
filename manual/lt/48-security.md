# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _tikram darbui_ _tikrame pasaulyje_. Kur nešiojamojo kompiuterio praradimas negali virsti saugumo krize. Taigi štai ką mes darome:

1. *Viso disko šifravimas visada įjungtas*: Tai svarbiausias žingsnis fiziškai apsaugant jūsų duomenis. Jei jūsų kompiuteris pasimeta ar pavagiamas, duomenys yra visiškai užšifruoti naudojant standartinį LUKS (Linux Unified Key Setup).
2. *Ugniasienė įjungta pagal numatytuosius nustatymus*: Visas gaunamas srautas pagal numatytuosius nustatymus blokuojamas, su keliomis išimtimis: 53317 prievadas, skirtas [LocalSend](https://localsend.org/); DNS užklausos į paties kompiuterio vardų serverį Docker tilto adresu (172.17.0.1), priimamos iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams; ir daugiaadresis DNS (5353 prievadas), kuris leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vieniems kitus ir taip pat ten skelbia jūsų kompiuterio vardą. Be jų, ugniasienė išlaiko standartinius UFW leidimus ping, adresui iš jūsų maršrutizatoriaus gauti (DHCP) ir UPnP aptikimui. Net ssh yra išjungtas, kol jo neįjungiate per _Setup > Security > SSHD_, kuris patvirtina jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atveria 22 prievadą (su spartos ribojimu nuo brutalios jėgos atakų). Mes net apribojame Docker prieigą naudodami [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai netyčia nebūtų pasiekiami iš pasaulio.
3. *Arch visada turi naujausius atnaujinimus*: Arch, pagrindinė distribucija, ant kurios sukurta Omarchy, yra nuolat atnaujinama distribucija. Tai reiškia, kad bet koks aptiktas ir bet kuriame pakete pataisytas saugumo pažeidžiamumas greitai tampa pasiekiamas įdiegti naudojant `omarchy-update`. Taip visada naudojate naujausias, saugiausias visko versijas.
4. *Omarchy prižiūri savo paketus ir veidrodį*: Omarchy pagal numatytuosius nustatymus remiasi tik paketais iš Arch pagrindinių core/extra/multilib saugyklų (ARM kompiuteriuose — Arch Linux ARM) ir savo Omarchy Package Repository. Programinę įrangą galite įdiegti tiesiai iš AUR, tačiau bazinis įdiegimas to nedaro — tik keli pasirenkami įdiegimai, pavyzdžiui, trečiųjų šalių naršyklės, gaunami iš AUR.
5. *Cloudflare saugo mus nuo DDoS*: Omarchy platinimo infrastruktūra — ISO atvaizdai, Omarchy paketai, Arch veidrodis — yra apsaugota už tvirto Cloudflare DDoS skydo ir talpinama jų CDN. Tai užtikrina puikų pasiekiamumą.

## Slaptažodžių keitimas

Užšifruotai įdiegtoje sistemoje turite du slaptažodžius: vieną, kuris paleidžiant atrakina diską, ir vieną, kuriuo prisijungiate ir naudojate su `sudo`. Sąranka juos nustato tokius pačius. _Update > Password_ Omarchy meniu pakeičia abu iš karto, todėl jie lieka tokie patys: paprašo dabartinio disko slaptažodžio, tada naujojo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį, kad atitiktų. Be disko šifravimo pakeičiamas tik jūsų prisijungimo slaptažodis. Jei keitimas nutrūksta, vėl paleiskite _Update > Password_: jis paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir pagal jį nustatys jūsų prisijungimo slaptažodį. Norėdami pakeisti kito užšifruoto disko slaptažodį, terminale paleiskite `omarchy-drive-password`.

## Jau naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kitam žmogui, jums nereikia jo diegti iš naujo. Paleiskite _Remove > Factory Reset_ Omarchy meniu, įveskite `reset`, kad patvirtintumėte, jei prašoma, įveskite disko šifravimo slaptažodį ir perkraukite. Tai ištrina kiekvieną naudotojo paskyrą ir viską, esantį `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote po įdiegimo, ir išvalo kompiuterio tapatybę — tinklo ryšius, pagrindinio kompiuterio raktus ir viską. Kas paleidžiama paskui, yra sąrankos vedlys iš pirmojo paleidimo, pasiruošęs naujajam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis užšifruotas.

Tai veikia atkuriant pradinę momentinę kopiją, kurią sukuria diegimo programa, todėl prieinama tik kompiuteriams, įdiegtiems iš Omarchy ISO. O diske, įdiegtame be šifravimo, kaip leido senesnės diegimo programos, atstatymas yra ištrynimas, o ne saugus išvalymas, todėl, jei duomenys buvo jautrūs, vietoje to atlikite švarų įdiegimą.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų prašyti, dažniausiai kai DI agentas už jus ilgą laiką atlieka sistemos darbus. _Setup > Security > Passwordless Sudo_ paklausia, kiek laiko leisti prieigą: **15 minučių**, **1 valandą**, **1 dieną** arba **visam laikui**. Kol prieiga aktyvi, šalia kitų meniu juostos indikatorių rodoma raudona įspėjimo piktograma. Spustelėkite ją arba vėl paleiskite komandą, kad prieigą išjungtumėte. Taip pat galite nurodyti savo minučių skaičių (nuo 1 iki 1440) su `omarchy-sudo-passwordless 30` arba naudoti `omarchy-sudo-passwordless permanent`.

Laikina prieiga baigiasi automatiškai, įskaitant iškart pabudus iš sustabdymo, per kurį terminas buvo peržengtas. Kompiuterio paleidimas iš naujo ją nutraukia anksčiau laiko. Nuolatinė prieiga išlieka po perkrovimų ir lieka įjungta, kol ją išjungsite.

Omarchy nustatymų paketo atnaujinimas arba pašalinimas nutraukia bet kokį laikiną leidimą prieš pasikeičiant jo galiojimo pabaigos palaikymui. Jei komanda praneša apie autorizacijos arba valymo klaidą, išspręskite ją prieš bandydami įjungti kitą leidimą; klaida nereiškia, kad prieiga be slaptažodžio neaktyvi.

Būkite dėl šito blaivūs: kol tai įjungta, viskas, kas veikia kaip jūsų naudotojas, gali daryti viską kaip root neprašoma. Tai yra visa esmė, ir tai yra visa rizika.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi įsijungti, kai šalia nėra nieko, kas įvestų disko slaptažodį: nuotolinis kompiuteris, namų serveris arba kompiuteris, kurį perdavėte agentui. _Setup > Security > Passwordless Login_ įdeda raktą, atrakindantį diską, į paleidimo atvaizdą, todėl kompiuteris paleidžiamas tiesiai į darbalaukį **kitam paleidimui**, **kitiems 3 paleidimams** arba **visada**. Pabudus iš miego taip pat nebeprašoma jūsų slaptažodžio. Paleiskite tai vėl, kad išjungtumėte; tai pašalina raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo kompiuterio nuo žmogaus, kuris jį paima: raktas keliauja kartu su juo. Įjunkite tai tik tiek laiko, kiek jums reikia.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį prieš paleidimą patikrinti, ar įkrovos tvarkyklė ir branduolys yra pasirašyti. Kai kuriems žaidimams to reikia, pavyzdžiui, [Fortnite](26-gaming.md#fortnite). Tai veikia daugumoje Intel ir AMD asmeninių kompiuterių. Mac kompiuteriai, Steam Deck ir HP ZBook Ultra G3a 16 nepalaikomi. ZBook reikia miego režimo apėjimo sprendimo, kuris nesuderinamas su Secure Boot.

### Prieš pradedant

- Jei taip pat naudojate Windows su BitLocker, prieš keisdami ką nors savo UEFI nustatymuose [sustabdykite BitLocker](#windows-and-bitlocker).
- Paleiskite `omarchy update` ir perkraukite, jei to prašoma.
- Savo UEFI nustatymuose įjunkite **TPM 2.0** (dažnai vadinamą Intel PTT arba AMD fTPM) ir **IOMMU** (Intel VT-d arba AMD-Vi).
- Jūsų UEFI nustatymai turi leisti jums išvalyti Secure Boot raktus. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blade, to neleidžia ir dar negali naudoti Secure Boot.
- Paleiskite `omarchy-boot-backend`. Jei jis sako `limine`, vietoje toliau pateiktų veiksmų naudokite _Setup > Security > Secure Boot_ Omarchy meniu (`Super + Space`). Pirmiausia jūsų kompiuteris perkeliamas į systemd-boot, įkrovos tvarkyklę, kurios reikia Secure Boot; tam reikia dviejų perkrovimų ir to negalima atšaukti, tada jus žingsnis po žingsnio veda įjungiant Secure Boot. Perkėlimas ištrina jūsų senesnes momentines kopijas, o Windows gali išnykti iš įkrovos meniu, todėl prieš pradedant įsitikinkite, kad jūsų kompiuterio savas įkrovos meniu gali paleisti Windows. Jei to meniu elemento nėra, Secure Boot šiame įdiegtame variante nepasiekiamas.
- Hibernacija neveikia, kai Secure Boot įjungtas, ir kai kurių senesnių momentinių kopijų negalima atkurti.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris pasiruošęs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei nieko nespausdina, esate pasiruošę. Jei praneša apie problemą, ją ištaisykite (žr. [Trikčių šalinimas](#troubleshooting)) ir vėl paleiskite patikrinimą.

2. Jei jau esate nustatę Omarchy Secure Boot ir išsaugojote jo raktus arba tvarkote savo raktus su `sbctl`, pereikite prie 3 veiksmo. Jei pasikliaujate kitais pasirinktiniais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tuos raktus tvarko. Jų išvalymas gali sustabdyti kitos operacinės sistemos paleidimą. Priešingu atveju perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup`, išvalykite visus Secure Boot raktus, kaip parodyta toliau esančioje lentelėje, tada išsaugokite ir išeikite.

3. Grįžę į Omarchy, įjunkite Secure Boot ir perkraukite:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Dauguma kompiuterių po to Secure Boot įsijungia patys. Jei jūsų ne, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

5. Patikrinkite, ar tai veikia. Kiekviena eilutė turėtų sakyti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Pasirinkite parinktį, kuri išvalo **visus** raktus. Nesirinkite **Restore Factory Keys**, **Reset All Keys** arba **Reset BIOS Defaults**. Meniu pavadinimai skiriasi tarp modelių, todėl, jei nerandate, patikrinkite savo kompiuterio vadovą.

| Gamintojas | Kur rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Jei po to darbalaukyje su vaizdo plokšte ekranas paleidžiant lieka juodas, vietoje to prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** neišvalo jų visų. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei siūlo **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, tada patvirtinkite perkraudami. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Palikite **Enforce Secure Boot** įjungtą. |

### Windows ir BitLocker

Jei taip pat naudojate Windows su BitLocker, išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Prieš keisdami bet kokius UEFI nustatymus, atidarykite terminalą kaip administratorius Windows sistemoje ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio savo įkrovos meniu ir paleiskite tai administratoriaus terminale.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot išjungimas

1. Jei naudojate Windows su BitLocker, pirmiausia [jį sustabdykite](#windows-and-bitlocker).
2. Perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Disabled**.
3. Grįžę į Omarchy, paleiskite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jei sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Pataisymas |
|---|---|
| Patikrinimas mini DKMS modulius | Secure Boot negali įkelti tvarkyklių, kurias jūsų kompiuteris susikūrė pats. Pašalinkite nurodytą `-dkms` paketą ir jo likusį aplanką `/var/lib/dkms` arba pakeiskite jį Omarchy pasirašyta versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoje `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM) savo UEFI nustatymuose. Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU nepasiekiamas | Įjunkite **Intel VT-d** arba **AMD-Vi** savo UEFI nustatymuose. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy-boot-rebuild` ir perkraukite. |
| `immutable` rakto klaida registruojant | Jūsų mikroprograma galėjo išvalyti tik vieną raktą. Jei nustatote su naujais raktais, naudokite parinktį, kuri išvalo **visus** Secure Boot raktus. |
| `SecureBoot=0` po perkrovimo | Įjunkite **Secure Boot** savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy paleidimo failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, nurodytam `sbctl tracking` eilutėje. Jei klaida nurodo branduolį, iš naujo jį įdiekite su `sudo pacman -S linux-omarchy`. Jei nurodo įkrovos tvarkyklę, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy-boot-rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atstatymas arba momentinės kopijos atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |

## Pasirašymo raktai

Viešasis raktas visiems ISO parašams ir Omarchy repo paketui yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinkite openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` pakete taip pat yra šis raktas ir jis bus naudojamas bet kokiems galimiems atnaujinimams sklandžiai išleisti.

Bet kurio ISO leidimo parašą galite rasti pridėję `.sig` prie jo URL, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
