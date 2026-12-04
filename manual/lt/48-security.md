# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _tikram darbui_ _tikrame pasaulyje_. Kur prarastas nešiojamasis kompiuteris negali virsti saugumo ekstremalia situacija. Taigi štai ką darome:

1. *Viso disko šifravimas visada įjungtas*: tai svarbiausias žingsnis fiziškai apsaugant jūsų duomenis. Jei jūsų kompiuteris pametamas arba pavagiamas, duomenys yra visiškai užšifruoti naudojant standartinį LUKS (Linux Unified Key Setup).
2. *Ugniasienė įjungta pagal numatytuosius nustatymus*: visas gaunamas srautas pagal numatytuosius nustatymus blokuojamas, su keliomis išimtimis: prievadas 53317, skirtas [LocalSend](https://localsend.org/); DNS užklausos į paties kompiuterio vardų serverį Docker tilto adresu (172.17.0.1), priimamos iš privačių adresų diapazonų, kuriuos Docker skiria savo konteineriams; ir daugiaadresis DNS (prievadas 5353), kuris leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vieniems kitus, taip pat ten skelbia jūsų kompiuterio pavadinimą. Be to, ugniasienė išlaiko standartinius UFW leidimus ping, adresui gauti iš maršrutizatoriaus (DHCP) ir UPnP aptikimui. Net ssh yra išjungtas, kol jo neįjungsite per _Nustatymai > Saugumas > SSHD_, o tai autorizuoja jūsų SSH raktą, išjungia prisijungimą slaptažodžiu ir tik tada atidaro 22 prievadą (su greičio ribojimu nuo brutalios jėgos atakų). Mes net apribojame Docker prieigą naudodami [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai netyčia nebūtų pasiekiami iš pasaulio.
3. *Arch visada turi naujausius atnaujinimus*: Arch, pagrindinė distribucija, ant kurios sukurta Omarchy, yra slenkančio leidimo distribucija. Tai reiškia, kad bet koks aptiktas ir pataisytas saugumo pažeidžiamumas bet kuriame pakete greitai tampa prieinamas įdiegti naudojant `omarchy-update`. Taip visada naudojate naujausias, saugiasias visko versijas.
4. *Omarchy pati prižiūri savo paketus ir veidrodį*: Omarchy pagal numatytuosius nustatymus remiasi tik paketais iš pačios Arch core/extra/multilib saugyklų (ARM įrenginiuose – Arch Linux ARM) ir savo pačios Omarchy Package Repository. Programinę įrangą galite įdiegti tiesiai iš AUR, tačiau bazinis įdiegimas to nedaro – tik keli pasirenkami įdiegimai, pvz., trečiųjų šalių naršyklės, ima iš AUR.
5. *Cloudflare saugo mus nuo DDoS*: Omarchy platinimo infrastruktūra – ISO atvaizdai, Omarchy paketai, Arch veidrodis – yra apsaugota galingu Cloudflare DDoS skydu ir prieglobaujama jų CDN. Tai užtikrina puikų pasiekiamumą.

## Slaptažodžių keitimas

Šifruotame įdiegime turite du slaptažodžius: vieną, kuris paleidžiant atrakina diską, ir vieną, kuriuo prisijungiate ir naudojate `sudo`. Sąranka juos padaro vienodus. _Atnaujinimas > Slaptažodis_ Omarchy meniu pakeičia abu iš karto, todėl jie lieka vienodi: paprašo dabartinio disko slaptažodžio, tada naujo, pakeičia disko, o tada nustato jūsų prisijungimo slaptažodį, kad atitiktų. Be disko šifravimo keičiamas tik jūsų prisijungimo slaptažodis. Jei keitimas nutrūksta, vėl paleiskite _Atnaujinimas > Slaptažodis_: bus paprašyta slaptažodžio, kuris dabar atrakina diską, keitimas bus užbaigtas ir jūsų prisijungimo slaptažodis bus nustatytas į jį. Norėdami pakeisti kito šifruoto disko slaptažodį, terminale paleiskite `omarchy-drive-password`.

## Jau naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kitam žmogui, jums nereikia jo iš naujo įdiegti. Paleiskite _Pašalinimas > Gamyklinis atkūrimas_ Omarchy meniu, patvirtinimui įveskite `reset`, jei paprašys, įveskite disko šifravimo slaptažodį ir perkraukite. Tai ištrina visas naudotojų paskyras ir viską, kas yra `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote nuo įdiegimo, ir išvalo kompiuterio tapatybę – tinklo ryšius, pagrindinio kompiuterio raktus ir visa kita. Kas pasileidžia iš naujo, tai pirmojo paleidimo sąrankos vedlys, paruoštas naujam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis šifruotas.

Tai veikia atkuriant bazinį momentinį atvaizdą, kurį sukuria diegimo programa, todėl prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO. O diske, įdiegtame be šifravimo, kaip leisdavo senesnės diegimo programos, atkūrimas yra ištrynimas, o ne saugus išvalymas, todėl jei duomenys buvo jautrūs, vietoj to atlikite naują įdiegimą. Jei įjungėte Secure Boot, prieš atkūrimą [išjunkite jį](#turn-off-secure-boot). Kompiuteris, kuris dėl Secure Boot buvo perkeltas į systemd-boot, grįžta prie savo pradinės įkrovos tvarkyklės, todėl kitas jo savininkas Secure Boot susikonfigūruoja nuo pradžių.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų klausinėti, dažniausiai kai AI agentas už jus atlieka ilgą sistemos darbų atkarpą. _Nustatymai > Saugumas > Sudo be slaptažodžio_ paklausia, kiek laiko leisti prieigą: **15 minučių**, **1 valanda**, **1 diena** arba **Visam laikui**. Kol prieiga aktyvi, šalia kitų meniu juostos indikatorių rodoma raudona įspėjimo piktograma. Spustelėkite ją arba vėl paleiskite komandą, kad prieigą išjungtumėte. Taip pat galite nurodyti savo minučių skaičių (nuo 1 iki 1440) su `omarchy-sudo-passwordless 30` arba naudoti `omarchy-sudo-passwordless permanent`.

Laikina prieiga baigiasi automatiškai, įskaitant iš karto po pažadinimo iš miego režimo, kuris peržengė terminą. Kompiuterio paleidimas iš naujo ją užbaigia anksčiau. Nuolatinė prieiga išlieka po perkrovimų ir lieka įjungta, kol ją išjungsite.

Atnaujinant arba pašalinant Omarchy nustatymų paketą, bet koks laikinas leidimas užbaigiamas prieš pasikeičiant jo galiojimo palaikymui. Jei komanda praneša apie autorizacijos arba valymo klaidą, išspręskite ją prieš bandydami įjungti kitą leidimą; klaida nereiškia, kad prieiga be slaptažodžio yra neaktyvi.

Žiūrėkite į tai blaiviai: kol tai įjungta, viskas, kas veikia kaip jūsų naudotojas, gali daryti viską kaip root, nebūdama paklausta. Toks yra visas tikslas, ir tokia yra visa rizika.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi paleisti, kai šalia nėra nieko, kas įvestų disko slaptažodį: nuotolinis kompiuteris, namų serveris arba kompiuteris, kurį perdavėte agentui. _Nustatymai > Saugumas > Prisijungimas be slaptažodžio_ įdeda raktą, kuris atrakina diską, į įkrovos atvaizdą, todėl kompiuteris paleidžiamas tiesiai į jūsų darbalaukį – **Kitą paleidimą**, **Kitus 3 paleidimus** arba **Visada**. Pažadinus iš miego režimo, jūsų slaptažodžio taip pat nebeklausiama. Paleiskite tai vėl, kad išjungtumėte, o tai pašalina raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo kompiuterio nuo žmogaus, kuris jį paima: raktas keliauja kartu su juo. Įjunkite tai tik tiek laiko, kiek jums reikia.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį prieš paleidžiant patikrinti, ar įkrovos tvarkyklė ir branduolys yra pasirašyti. Kai kuriems žaidimams to reikia, pvz., [Fortnite](26-gaming.md#fortnite). Tai veikia daugumoje Intel ir AMD kompiuterių. Tai neprieinama ARM įrenginiuose (RTX Spark nešiojamuosiuose kompiuteriuose, DGX Spark, Snapdragon nešiojamuosiuose kompiuteriuose, Raspberry Pi), Mac kompiuteriuose, Steam Deck ar HP ZBook Ultra G3a 16. ZBook reikia miego režimo apėjimo, kuris konfliktuoja su Secure Boot.

### Prieš pradedant

- Jei taip pat naudojate Windows su BitLocker, prieš keisdami ką nors savo UEFI nustatymuose [sustabdykite BitLocker](#windows-and-bitlocker).
- Paleiskite `omarchy update` ir perkraukite, jei to paprašys.
- Savo UEFI nustatymuose įjunkite **TPM 2.0** (dažnai vadinamą Intel PTT arba AMD fTPM) ir **IOMMU** (Intel VT-d arba AMD-Vi).
- Jūsų UEFI nustatymai turi leisti jums išvalyti Secure Boot raktus. Kai kurie nešiojamieji kompiuteriai, pvz., daugelis Razer Blades, to neleidžia ir dar negali naudoti Secure Boot.
- Lengviausias būdas yra _Nustatymai > Saugumas > Secure Boot_ Omarchy meniu (`Super + Space`), kuris jus praves per viską, kas išdėstyta toliau, ir po kiekvieno perkrovimo vėl atsidarys. Jei to meniu punkto nėra, Secure Boot šiame įdiegime neprieinamas.
- Pirmiausia paleiskite `omarchy-boot-backend`. Jei jis pasako `limine`, turite naudoti meniu, nes jis pirmiausia perkelia jūsų kompiuterį į systemd-boot – įkrovos tvarkyklę, kurios reikia Secure Boot. Tam reikia dviejų perkrovimų ir to negalima atšaukti. Perkėlimas ištrina jūsų senesnius momentinius atvaizdus, o Windows gali iškristi iš įkrovos meniu, todėl prieš pradėdami įsitikinkite, kad jūsų kompiuterio nuosavas įkrovos meniu gali paleisti Windows.
- Hibernacija neveikia, kol Secure Boot įjungtas, o kai kurių senesnių momentinių atvaizdų negalima atkurti.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris paruoštas.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei jis nieko nespausdina, esate paruošti. Jei jis praneša apie problemą, ištaisykite ją (žr. [Trikčių šalinimas](#troubleshooting)) ir vėl paleiskite patikrą.

2. Jei jau susikonfigūravote Omarchy Secure Boot ir išsaugojote jo raktus arba savo raktus tvarkote su `sbctl`, pereikite prie 3 veiksmo. Jei remiatės kitais tinkintais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tuos raktus tvarko. Jų išvalymas gali sustabdyti kitos operacinės sistemos paleidimą. Kitu atveju perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup`, išvalykite visus Secure Boot raktus, kaip parodyta toliau esančioje lentelėje, tada išsaugokite ir išeikite.

3. Grįžę į Omarchy, įjunkite Secure Boot ir perkraukite:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Dauguma kompiuterių po to Secure Boot įsijungia patys. Jei jūsiškis ne, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

5. Patikrinkite, ar tai veikia. Kiekviena eilutė turėtų sakyti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Pasirinkite parinktį, kuri išvalo **visus** raktus. Nesirinkite **Restore Factory Keys**, **Reset All Keys** ar **Reset BIOS Defaults**. Meniu pavadinimai skiriasi tarp modelių, todėl pasitikrinkite savo kompiuterio vadovą, jei negalite to rasti.

| Gamintojas | Kur rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Jei po to paleidžiant ekranas lieka juodas staliniame kompiuteryje su vaizdo plokšte, vietoj to prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** neišvalo jų visų. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei pasiūlys **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, tada patvirtinkite, kai perkrausite. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Palikite **Enforce Secure Boot** įjungtą. |

### Windows ir BitLocker

Jei taip pat naudojate Windows su BitLocker, išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Prieš keisdami bet kokius UEFI nustatymus, atidarykite terminalą kaip administratorius Windows sistemoje ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio nuosavo įkrovos meniu ir paleiskite tai administratoriaus terminale.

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

| Problema | Sprendimas |
|---|---|
| Patikra mini DKMS modulius | Secure Boot negali įkelti tvarkyklių, kurias jūsų kompiuteris susikūrė pats. Pašalinkite jo nurodytą `-dkms` paketą ir jo likusį aplanką `/var/lib/dkms` arba pakeiskite jį pasirašyta Omarchy versija, pvz., `linux-omarchy-nvidia-open` vietoje `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM) savo UEFI nustatymuose. Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU neprieinamas | Įjunkite **Intel VT-d** arba **AMD-Vi** savo UEFI nustatymuose. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy-boot-rebuild` ir perkraukite. |
| `immutable` rakto klaida registruojant | Jūsų programinė aparatinė įranga galėjo išvalyti tik vieną raktą. Jei konfigūruojate su naujais raktais, naudokite parinktį, kuri išvalo **visus** Secure Boot raktus. |
| `SecureBoot=0` po perkrovimo | Įjunkite **Secure Boot** savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pvz., `sbctl sign`, iš naujo pasirašė Omarchy įkrovos failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, išvardytam `sbctl tracking` eilutėje. Jei klaida nurodo branduolį, iš naujo jį įdiekite su `sudo pacman -S linux-omarchy`. Jei ji nurodo įkrovos tvarkyklę, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy-boot-rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atkūrimas arba momentinio atvaizdo atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |

## Pasirašymo raktai

Viešasis raktas visiems ISO parašams ir Omarchy repo paketams yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinkite openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` jis taip pat yra ir bus naudojamas sklandžiai išleisti bet kokius galimus atnaujinimus.

Bet kurio ISO leidimo parašą rasite prie jo URL pridėję `.sig`, pvz., `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO vietoj to prasideda `omarchy-cn`, pvz., `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
