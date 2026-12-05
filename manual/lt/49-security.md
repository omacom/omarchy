# Saugumas

Omarchy į saugumą žiūri ypač rimtai. Tai turi būti operacinė sistema, kurią galite naudoti tikram darbui tikrame pasaulyje, kur pamestas nešiojamasis kompiuteris negali sukelti saugumo krizės. Iš karto, be jokio nustatymo iš jūsų pusės:

- **Dabartinė Omarchy ISO šifruoja jūsų sistemą ir failus.** Ji naudoja LUKS, standartinį Linux disko šifravimą. Jūsų disko slaptažodis apsaugo jūsų failus, jei jūsų kompiuteris pametamas arba pavagiamas. Senesnės instaliacijos galėjo būti įdiegtos be šifravimo.
- **Užkarda įjungta.** Visas įeinantis srautas blokuojamas, išskyrus nedidelę dalį, kurios reikia namų tinklui. Žr. [užkardą](#the-firewall).
- **Saugumo pataisos pasiekia greitai.** Arch, distribucija, kuria pagrįsta Omarchy, yra nuolat atnaujinama distribucija, todėl bet kurio pažeidžiamumo pataisa prieinama iš karto, kai tik ji supakuojama. Paleiskite `omarchy update` ir ją turėsite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusioje šio skyriaus dalyje aprašoma, ką galite keisti: savo slaptažodžius, kada kompiuteris jų prašo, kaip perduoti kompiuterį kitam ir Secure Boot. Apie autentifikavimą piršto antspaudu ir FIDO2 žr. [aparatūros autentifikavimas](38-hardware-authentication.md).

## Slaptažodžių keitimas

Šifruota instaliacija turi du slaptažodžius: vienas atrakina diską paleidimo metu, kitas skirtas prisijungimui ir `sudo`. Nustatymo metu jie padaromi vienodi, o _Update > Password_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie išlieka vienodi. Jis paprašo dabartinio disko slaptažodžio, paskui naujojo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį tokį patį.

- Kompiuteryje be disko šifravimo jis keičia tik jūsų prisijungimo slaptažodį.
- Jei keitimas pertraukiamas, paleiskite _Update > Password_ dar kartą. Jis paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį tokį, kaip tas.
- Norėdami pakeisti kito šifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų prašyti slaptažodžio, dažniausiai tada, kai AI agentas už jus atlieka ilgą sistemos darbo atkarpą. _Setup > Security > Passwordless Sudo_ paklausia, kiek laiko leisti prieigą: **15 minutes**, **1 Hour**, **1 Day** arba **Permanently**. Kol prieiga aktyvi, viršutinėje juostoje šalia kitų indikatorių rodomas raudonas įspėjimo ženklas. Spustelėkite jį arba paleiskite komandą dar kartą, kad prieigą išjungtumėte. Taip pat galite nurodyti savo minučių skaičių (nuo 1 iki 1440) su `omarchy sudo passwordless 30` arba naudoti `omarchy sudo passwordless permanent`.

Laikina prieiga baigiasi automatiškai, taip pat iš karto po darbo atnaujinimo iš pristabdymo, peržengusio terminą. Kompiuterio paleidimas iš naujo ją užbaigia anksčiau. Nuolatinė prieiga išlieka po paleidimų iš naujo ir lieka įjungta, kol ją išjungsite.

Omarchy atnaujinimas gali užbaigti laikiną prieigą anksčiau. O jei komanda praneša apie autorizavimo ar valymo klaidą, pašalinkite ją prieš bandydami dar kartą: klaida nereiškia, kad prieiga be slaptažodžio išjungta.

Vertinkite tai blaiviai: kol tai įjungta, viskas, kas veikia kaip jūsų naudotojas, gali daryti viską kaip root, nebūdama paklausta. Tai yra visa esmė, ir tai taip pat yra visa rizika.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi paleistis, kai šalia nėra nieko, kas įvestų disko slaptažodį: nuotolinis kompiuteris, namų serveris arba tas, kurį perdavėte agentui. _Setup > Security > Passwordless Login_ įdeda raktą, kuris atrakina diską, į paleidimo atvaizdą, todėl kompiuteris paleidžiamas tiesiai į jūsų darbalaukį, **Next boot**, **Next 3 boots** arba **Always**. Pažadinus iš miego režimo, jūsų slaptažodžio taip pat nebeklausiama. Paleiskite tai dar kartą, kad išjungtumėte; tai pašalina raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo kompiuterio nuo žmogaus, kuris jį paima: raktas keliauja kartu su juo. Įjunkite tai tik tiek laiko, kiek jums reikia. (Apie tokių kompiuterių diegimą be dalyvavimo žr. [diegimai be dalyvavimo](06-unattended-installs.md).)

## SSH agentas

Jei jūsų SSH raktas turi slaptafrazę, jos jūsų prašoma kiekvieną kartą, kai atliekate `ssh` arba `git push`. SSH agentas laiko atrakintą raktą už jus, todėl slaptafrazę įvedate vieną kartą. Omarchy iš karto jo nepaleidžia, bet jį įjungti tetrunka vieną veiksmą:

1. Omarchy meniu pasirinkite _Setup > Security > SSH Agent_.
2. Atsijunkite ir prisijunkite iš naujo, kad kiekviena programa apie jį žinotų.

Pirmą kartą naudojant raktą su slaptafraze, dialogo langas jos paprašys, su galimybe įsiminti ją jūsų raktinėje, kad jūsų nebeprašytų dar kartą.

Norėdami jį išjungti, pasirinkite _Remove > Services > SSH Agent_ ir atsijunkite bei prisijunkite iš naujo.

Jei savo SSH raktams naudojate 1Password, jums šito nereikia. 1Password turi savo agentą.

## Užkarda

Užkarda pagal numatytuosius nustatymus įjungta ir blokuoja visą įeinantį srautą, su keliomis išimtimis:

| Leidžiama į | Kodėl |
| --- | --- |
| Prievadas 53317 | [LocalSend](https://localsend.org/) failų bendrinimas |
| Multicast DNS (prievadas 5353) | Leidžia spausdintuvams ir kitiems įrenginiams jūsų tinkle rasti vienas kitą. Taip pat ten skelbia jūsų kompiuterio pavadinimą. |
| Ping, DHCP ir UPnP aptikimas | Standartiniai UFW leidimai, įskaitant adreso gavimą iš jūsų maršruto parinktuvo |
| DNS užklausos iš Docker konteinerių | Priimamos tik Docker tilto adresu (172.17.0.1), paties kompiuterio sprendiklyje, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai užrakinti, nors galėtumėte tikėtis, kad jie atviri:

- **SSH išjungtas**, kol jo neįjungsite per _Setup > Security > SSHD_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su dažnio ribojimu prieš brutalios jėgos atakas).
- **Docker negali netyčia atidaryti prievadų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų atskleisti.

## Iš kur gaunama jūsų programinė įranga

Pagal numatytuosius nustatymus Omarchy remiasi tik paketais iš pačios Arch core/extra/multilib saugyklų (ARM kompiuteriuose – Arch Linux ARM) ir savo pačios Omarchy Package Repository. Galite įdiegti programinę įrangą iš AUR, bet bazinė instaliacija to nedaro. Tik keli pasirenkami diegimai, pavyzdžiui, trečiųjų šalių naršyklės, gaunami iš AUR.

Omarchy platinimo infrastruktūra (ISO, Omarchy paketai, Arch veidrodis) talpinama Cloudflare CDN, už jos DDoS apsaugos, kuri išlaiko ją prieinamą. Viskas pasirašyta, žr. [pasirašymo raktai](#signing-keys).

## Jau naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kam nors kitam, jums nereikia jo įdiegti iš naujo. Omarchy meniu paleiskite _Remove > Factory Reset_, įveskite `reset`, kad patvirtintumėte, įveskite disko šifravimo slaptažodį, jei prašoma, ir paleiskite iš naujo.

Tai ištrina kiekvieną naudotojo paskyrą ir viską, kas yra `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote nuo įdiegimo, ir išvalo kompiuterio tapatybę: tinklo ryšius, pagrindinio kompiuterio raktus ir visa kita. Tai, kas pasileidžia, yra pirmojo paleidimo nustatymo vedlys, paruoštas naujam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jeigu jis šifruotas.

Trys dalykai, kuriuos reikia žinoti iš anksto:

- Tai veikia atkuriant pradinę [momentinę kopiją](48-system-snapshots.md), kurią padaro diegimo programa, todėl prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO.
- Gamyklinis atstatymas nėra saugus ištrynimas. Nešifruotame diske jis ištrina jūsų failus, o šifruotame – pakeičia slaptažodį iš naujo nešifruodamas to, kas ten buvo. Jei duomenys buvo jautrūs, prieš diegdami iš naujo ir perduodami kompiuterį naudokite disko gamintojo saugaus ištrynimo procedūrą.
- Jei įjungėte Secure Boot, [išjunkite jį](#turn-off-secure-boot) prieš atstatymą. Kompiuteris, kuris dėl Secure Boot buvo perkeltas prie systemd-boot, grįžta prie savo pradinės paleidyklės, todėl jo kitas savininkas Secure Boot nustato nuo pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas yra pasirašytas, todėl galite patikrinti, ar tai, ką atsisiuntėte, yra tai, ką paskelbė Omarchy. Viešasis raktas visiems ISO parašams ir Omarchy repo paketams yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinti openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` jis taip pat yra, ir būtent taip bet koks būsimo rakto pakeitimas pasiekia jūsų kompiuterį.

Bet kurio ISO leidimo parašą galite rasti pridėdami `.sig` prie jo URL, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO vietoj to prasideda `omarchy-cn`, pavyzdžiui, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį patikrinti, ar paleidyklė (maža programa, kuri paleidžia Omarchy) ir branduolys yra pasirašyti, prieš jiems paleidžiantis, todėl paleidimo metu negali būti įkelta nieko, kas buvo modifikuota. Kasdieniam naudojimui jums jo nereikia, bet kai kuriems žaidimams reikia, pavyzdžiui, [Fortnite](23-gaming.md#fortnite).

Jis veikia daugumoje Intel ir AMD asmeninių kompiuterių. Jis neprieinamas ARM kompiuteriuose (RTX Spark nešiojamuosiuose kompiuteriuose, DGX Spark, Snapdragon nešiojamuosiuose kompiuteriuose, Raspberry Pi), Mac kompiuteriuose, Steam Deck ar HP ZBook Ultra G3a 16. ZBook reikia miego režimo apėjimo sprendimo, kuris konfliktuoja su Secure Boot.

Lengviausias būdas jį nustatyti yra _Setup > Security > Secure Boot_ Omarchy meniu (`Super + Space`), kuris jus praveda per viską, kas aprašyta toliau, ir po kiekvieno paleidimo iš naujo atsidaro vėl. Jei to meniu punkto nėra, Secure Boot šioje instaliacijoje neprieinamas. Toliau pateikti veiksmai yra tas pats dalykas, atliktas rankiniu būdu.

Keli veiksmai atliekami jūsų UEFI nustatymuose, programinės aparatinės įrangos nustatymo ekrane, kuris anksčiau buvo vadinamas BIOS. `systemctl reboot --firmware-setup` paleidžia tiesiai į jį.

### Prieš pradedant

Žinokite, ko atsisakote:

- Hibernacija neveikia, kol Secure Boot įjungtas.
- Kai kurių senesnių momentinių kopijų negalima atkurti.

Tada patikrinkite kiekvieną iš šių dalykų:

- **Windows su BitLocker?** [Sustabdykite BitLocker](#windows-and-bitlocker) prieš keisdami ką nors savo UEFI nustatymuose.
- **Atnaujinta?** Paleiskite `omarchy update` ir paleiskite iš naujo, jei jūsų to paprašoma.
- **TPM 2.0 ir IOMMU įjungta?** Savo UEFI nustatymuose įjunkite **TPM 2.0**, saugumo lustą jūsų kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM), ir **IOMMU**, kuris atitveria, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi tai leisti. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blades, to neleidžia ir dar negali naudoti Secure Boot.
- **Kuri paleidyklė?** Paleiskite `omarchy boot backend`. Jei jis pasako `limine`, turite naudoti meniu, o ne toliau pateiktus veiksmus, nes jis pirmiausia perkelia jūsų kompiuterį prie systemd-boot, paleidyklės, kurios reikia Secure Boot. Tam reikia dviejų paleidimų iš naujo ir to negalima atšaukti. Perkėlimas ištrina jūsų senesnes momentines kopijas, o Windows gali išnykti iš paleidimo meniu, todėl prieš pradėdami įsitikinkite, kad jūsų kompiuterio paties paleidimo meniu gali paleisti Windows.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris paruoštas.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei jis nieko nespausdina, esate pasiruošę. Jei jis praneša apie problemą, ištaisykite ją (žr. [Trikčių šalinimas](#troubleshooting)) ir paleiskite patikrą dar kartą.

2. Jei jau nustatėte Omarchy Secure Boot ir pasilikote jo raktus arba savo raktus valdote su `sbctl`, pereikite prie 3 veiksmo. Jei pasikliaunate kitais pasirinktiniais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tuos raktus valdo. Jų išvalymas gali sustabdyti kitos operacinės sistemos paleidimą. Priešingu atveju paleiskite į savo UEFI nustatymus su `systemctl reboot --firmware-setup`, išvalykite visus Secure Boot raktus, kaip parodyta toliau pateiktoje lentelėje, tada įrašykite ir išeikite.

3. Grįžę į Omarchy, įjunkite Secure Boot ir paleiskite iš naujo:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Daugelis kompiuterių po to patys įjungia Secure Boot. Jei jūsiškis neįjungia, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

5. Patikrinkite, ar jis veikia. Kiekviena eilutė turi rašyti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei sustabdėte BitLocker, paleiskite į Windows ir [įjunkite jį vėl](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Pasirinkite parinktį, kuri išvalo **visus** raktus. Nesirinkite **Restore Factory Keys**, **Reset All Keys** ar **Reset BIOS Defaults**. Meniu pavadinimai skirtinguose modeliuose skiriasi, todėl, jei negalite jo rasti, patikrinkite savo kompiuterio vadovą.

| Gamintojas | Kur jį rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Jei po to staliniame kompiuteryje su vaizdo plokšte ekranas paleidimo metu lieka juodas, įjunkite monitorių į pagrindinę plokštę. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** jų visų neišvalo. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite neigiamai, jei siūloma **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, tada patvirtinkite, kai paleisite iš naujo. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Palikite **Enforce Secure Boot** įjungtą. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas, ir jis gali pareikalauti savo atkūrimo rakto, kai pasikeičia paleidimo sąranka. Todėl, jei taip pat naudojate Windows su BitLocker, sustabdykite jį, kol nustatote Secure Boot. (Sustabdymo čia pakanka. Omarchy diegimas šalia Windows yra kitoks: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia įrašykite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Tada, prieš keisdami bet kokius UEFI nustatymus, atidarykite terminalą kaip administratorius Windows sistemoje ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio paties paleidimo meniu ir paleiskite tai administratoriaus terminale.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot išjungimas

1. Jei naudojate Windows su BitLocker, pirmiausia [sustabdykite jį](#windows-and-bitlocker).
2. Paleiskite į savo UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Disabled**.
3. Grįžę į Omarchy, paleiskite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jei sustabdėte BitLocker, paleiskite į Windows ir [įjunkite jį vėl](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Sprendimas |
|---|---|
| Patikra mini DKMS modulius | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris sukūrė pats, ir Secure Boot negali jų įkelti. Pašalinkite jo įvardytą `-dkms` paketą ir jo likusį aplanką `/var/lib/dkms` arba pakeiskite jį Omarchy pasirašyta versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoj `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM) savo UEFI nustatymuose. Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU neprieinamas | Įjunkite **Intel VT-d** arba **AMD-Vi** savo UEFI nustatymuose. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir paleiskite iš naujo. |
| `immutable` rakto klaida registruojant | Jūsų programinė aparatinė įranga galėjo išvalyti tik vieną raktą. Jei nustatote su naujais raktais, naudokite parinktį, kuri išvalo **visus** Secure Boot raktus. |
| `SecureBoot=0` paleidus iš naujo | Įjunkite **Secure Boot** savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy paleidimo failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, išvardytam `sbctl tracking` eilutėje. Jei klaida įvardija branduolį, įdiekite jį iš naujo su `sudo pacman -S linux-omarchy`. Jei ji įvardija paleidyklę, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atstatymas arba momentinės kopijos atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |
