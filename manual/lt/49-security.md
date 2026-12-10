# Sauga

Omarchy į saugą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _Tikram Darbui_ _Tikrame Pasaulyje_, kur prarastas nešiojamasis kompiuteris negali virsti saugos krize. Iš karto, nieko jums nereikia nustatyti:

- **Dabartinis Omarchy ISO šifruoja jūsų sistemą ir failus.** Jis naudoja LUKS, standartinį Linux disko šifravimą. Jūsų disko slaptažodis saugo jūsų failus, jei jūsų kompiuteris prarandamas arba pavagiamas. Senesni diegimai galėjo būti nustatyti be šifravimo.
- **Užkarda įjungta.** Visas įeinantis srautas blokuojamas, išskyrus tą nedidelę dalį, kurios reikia namų tinklui. Žr. [užkardą](#the-firewall).
- **Saugos pataisymai atkeliauja greitai.** Arch, platinimas, kuriuo pagrįsta Omarchy, yra nuolat atnaujinamas platinimas, todėl bet kurios pažeidžiamybės pataisymas pasiekiamas vos tik jis supakuojamas. Paleiskite `omarchy update` ir jį turėsite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusi šio skyriaus dalis yra apie tai, ką galite keisti: savo slaptažodžius, kada įrenginys jų prašo, kaip perduoti įrenginį kitam ir Secure Boot. Apie prisijungimą piršto atspaudu ir FIDO2 žr. [aparatinės įrangos autentifikavimą](38-hardware-authentication.md).

## Slaptažodžių keitimas

Užšifruotame diegime yra du slaptažodžiai: vienas atrakina diską paleidimo metu, kitas skirtas prisijungimui ir `sudo`. Diegimo metu jie nustatomi vienodi, o _Update > Password_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie išlieka vienodi. Jis paprašo dabartinio disko slaptažodžio, tada naujojo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį tokį pat.

- Įrenginyje be disko šifravimo jis pakeičia tik jūsų prisijungimo slaptažodį.
- Jei keitimas nutrūksta, dar kartą paleiskite _Update > Password_. Jis paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį tokį pat.
- Norėdami pakeisti kito užšifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų prašyti slaptažodžio, dažniausiai kai AI agentas už jus ilgą laiką atlieka sistemos darbus. _Setup > Security > Passwordless Sudo_ paklausia, kiek laiko leisti prieigą: **15 minutes**, **1 Hour**, **1 Day** arba **Permanently**. Kol prieiga aktyvi, viršutinėje juostoje šalia kitų indikatorių rodoma raudona įspėjimo piktograma. Spustelėkite ją arba dar kartą paleiskite komandą, kad prieigą išjungtumėte. Taip pat galite nurodyti savo minučių skaičių (nuo 1 iki 1440) su `omarchy security passwordless sudo 30` arba naudoti `omarchy security passwordless sudo permanent`.

Laikina prieiga baigiasi automatiškai, įskaitant iš karto po atnaujinimo iš pristabdymo, kuris peržengė terminą. Kompiuterio paleidimas iš naujo ją užbaigia anksčiau. Nuolatinė prieiga išlieka po perkrovimų ir lieka įjungta, kol ją išjungsite.

Omarchy atnaujinimas gali užbaigti laikiną prieigą anksčiau. O jei komanda praneša apie autorizacijos arba valymo klaidą, išspręskite ją prieš bandydami dar kartą: klaida nereiškia, kad prieiga be slaptažodžio išjungta.

Žiūrėkite į tai blaiviai: kol ji įjungta, viskas, kas veikia jūsų naudotojo teisėmis, gali daryti bet ką kaip root, nieko nepaklaususi. Tai ir yra visa esmė, ir kartu visa rizika.

## Prisijungimas be slaptažodžio

Kai kurie įrenginiai turi paleistis, kai šalia nėra nieko, kas įvestų disko slaptažodį: nuotolinis įrenginys, namų serveris arba įrenginys, kurį perdavėte agentui. _Setup > Security > Passwordless Login_ į paleidimo atvaizdą įdeda raktą, atrakinantį diską, todėl įrenginys paleidžiamas tiesiai į jūsų darbalaukį, skirtą **Next boot**, **Next 3 boots** arba **Always**. Pabudus iš miego, jūsų slaptažodžio taip pat nebeklausiama. Paleiskite tai dar kartą, kad išjungtumėte, ir raktas bus pašalintas iš disko.

Kol ji įjungta, šifravimas nebesaugo įrenginio nuo to, kas jį paima: raktas keliauja kartu su juo. Įjunkite ją tik tiek laiko, kiek reikia. (Apie tokių įrenginių diegimą be priežiūros žr. [diegimus be priežiūros](06-unattended-installs.md).)

## SSH raktai

Kiekvienas kompiuteris su TPM, saugos lustu, įmontuotu į daugumą nešiojamųjų kompiuterių nuo 2016 m., gali turėti savo SSH raktą, susietą su tuo lustu. Jokia paslaptis niekada nekopijuojama tarp jūsų kompiuterių, o praradus nešiojamąjį kompiuterį tereikia pašalinti vieną raktą. Paleiskite `omarchy security ssh key`, kad pamatytumėte šio kompiuterio viešąjį raktą. Pirmą kartą jis tokį raktą sukuria.

Raktas veikia be slaptafražės ar raginimo, o jo failas bet kuriame kitame įrenginyje yra bevertis, todėl jo negalima nukopijuoti ir naudoti kitur. Programa, veikianti jūsų teisėmis šiame kompiuteryje, vis tiek gali juo naudotis, kol veikia. TPM raktai yra ECDSA, o ne Ed25519, o tai priima ir GitHub, ir OpenSSH.

Kompiuteris be TPM, pavyzdžiui, Apple Silicon Mac, iš Omarchy rakto negauna. Atsineškite savąjį, su slaptafraze.

Norėdami naudoti raktą tarp savo kompiuterių, prisijunkite su `gh auth login`, kad SSH meniu būtų rodomi Publish ir Revoke.

1. Kiekviename kompiuteryje pasirinkite _Setup > Security > SSH > Publish SSH Key to GitHub_ arba paleiskite `omarchy security ssh publish`. Jei rakto dar nėra, jis jį sukuria, nukopijuoja ir atidaro GitHub puslapį jam pridėti. Pavadinkite jį kompiuterio vardu, kad galėtumėte juos atskirti. Tai taip pat leidžia jums atlikti `git push` per SSH.
2. Kompiuteryje, prie kurio norite prisijungti, pasirinkite _Setup > Security > SSH > Allow SSH Logins_ ir pasirinkite atsisiųsti savo raktus iš GitHub.
3. Kai pridedate arba nebenaudojate kompiuterio, tuose kompiuteriuose, prie kurių jungiatės, pasirinkite _Setup > Security > SSH > Sync SSH Keys from GitHub_ (arba paleiskite `omarchy security ssh sync`). Jis prideda nuo tada paskelbtus raktus ir pašalina tuos, kuriuos ištrynėte iš GitHub. Rankiniu būdu pridėti raktai paliekami ramybėje. Kiekviena paskyra susieta su jos GitHub account ID, todėl jei kas nors kitas kada nors perims jūsų naudotojo vardą, sinchronizavimas bus atmestas, užuot įleidęs jų raktus. Pervadinę savo paskyrą, sinchronizuokite naująjį vardą.

Norėdami nebenaudoti kompiuterio arba atjungti prarastąjį, pasirinkite _Setup > Security > SSH > Revoke SSH Key on GitHub_ (arba paleiskite `omarchy security ssh revoke`). Jis atidaro GitHub puslapį su jūsų raktais ir parodo šio kompiuterio piršto atspaudą, kad galėtumėte ištrinti tinkamą raktą, o tada sinchronizuokite, kaip nurodyta 3 veiksme. Jei ištrinsite paskutinį raktą savo GitHub paskyroje, sinchronizavimas bus atmestas, užuot jus užrakinęs, todėl rankiniu būdu pašalinkite jo `github:` eilutę iš `~/.ssh/authorized_keys`.

Jei kiekvienas sinchronizuojamos paskyros raktas jau turi vietinius SSH apribojimus, sinchronizavimas įrašo jos GitHub account ID į `# omarchy-ssh-sync` komentarą faile `~/.ssh/authorized_keys`. Pašalinkite tą komentarą, kad sustabdytumėte sinchronizavimą ir kartu išsaugotumėte apribotus raktus.

GitHub pašalina raktus, kurie su juo nebuvo naudoti metus. Kompiuteris, kuris jungiasi tik prie kitų jūsų kompiuterių, taip iškris, o kitas sinchronizavimas pašalins jo prieigą.

## SSH agentas

Kompiuteryje su TPM Omarchy iš karto paleidžia SSH agentą: TPM agentą, kuris saugo šio kompiuterio raktą. Kiti raktai, kuriuos pridedate su `ssh-add`, patenka į už jo esantį paties OpenSSH agentą, todėl vienas agentas aptarnauja abu, o rakto slaptafražę įvedate kartą per prisijungimą.

Jei anksčiau nustatėte senesnį gcr agentą, Omarchy jį paliko ramybėje. Pasirinkite _Setup > Security > SSH > Switch SSH to TPM_, kad persikeltumėte, tada atsijunkite ir vėl prisijunkite. Jis sukuria šio kompiuterio raktą, o jei `~/.ssh/config` nukreipia ssh į gcr, tą eilutę nukreipia į TPM agentą ir senąjį failą išsaugo kaip `~/.ssh/config.bak`. Po kiekvieno prisijungimo paleiskite `ssh-add path/to/private-key`, kad atrakintumėte raktą, kurį gcr atrakindavo iš jūsų raktinės.

Jei SSH naudojate 1Password, jo `IdentityAgent` eilutė faile `~/.ssh/config` nukreipia ssh pro šio kompiuterio raktą, ir `omarchy security ssh key` apie tai praneša. Pašalinkite tą eilutę, kad naudotumėte TPM raktą, arba palikite abu: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parodo, kaip leisti TPM agentui pasiekti ir 1Password raktus.

## Užkarda

Užkarda pagal numatytuosius nustatymus įjungta ir blokuoja visą įeinantį srautą, su keliomis išimtimis:

| Kas įleidžiama | Kodėl |
| --- | --- |
| 53317 prievadas | [LocalSend](https://localsend.org/) failų bendrinimas |
| Multicast DNS (5353 prievadas) | Leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vieniems kitus. Ten taip pat skelbiamas jūsų kompiuterio vardas. |
| Ping, DHCP ir UPnP aptikimas | Standartiniai UFW leidimai, įskaitant adreso gavimą iš jūsų maršruto parinktuvo |
| DNS užklausos iš Docker konteinerių | Priimamos tik Docker tilto adresu (172.17.0.1), paties kompiuterio sprendiklyje, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai užrakinti, nors galbūt tikėtumėtės, kad jie bus atviri:

- **SSH išjungtas**, kol jo neįjungsite per _Setup > Security > SSH > Allow SSH Logins_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su spartos ribojimu nuo brute force atakų). _Stop SSH Logins_ tame pačiame meniu jį vėl išjungia.
- **Docker negali netyčia atidaryti prievadų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų atskleisti.

## Iš kur gaunama jūsų programinė įranga

Pagal numatytuosius nustatymus Omarchy remiasi tik paketais iš paties Arch core/extra/multilib saugyklų (ARM įrenginiuose – Arch Linux ARM) ir savo Omarchy Package Repository. Galite diegti programinę įrangą iš AUR, bet bazinis diegimas to nedaro. Tik keli pasirenkami diegimai, pavyzdžiui, trečiųjų šalių naršyklės, atsisiunčia iš AUR.

Omarchy platinimo infrastruktūra (ISO atvaizdai, Omarchy paketai, Arch veidrodis) talpinama Cloudflare CDN, už jo DDoS apsaugos, kuri užtikrina jos pasiekiamumą. Viskas pasirašyta, žr. [pasirašymo raktus](#signing-keys).

## Jau naudoto įrenginio perdavimas kitam

Jei perduodate savo įrenginį kam nors kitam, jums nereikia jo diegti iš naujo. Omarchy meniu paleiskite _Remove > Factory Reset_, įveskite `reset` patvirtinimui, jei bus paprašyta, įveskite disko šifravimo slaptažodį ir perkraukite.

Tai ištrina kiekvieną naudotojo paskyrą ir viską, kas yra `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos padarėte nuo diegimo, ir išvalo įrenginio tapatybę: tinklo ryšius, host raktus ir visa kita. Paleidus iš naujo pasirodo pirmojo paleidimo sąrankos vedlys, pasiruošęs naujajam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis užšifruotas.

Pirmiausia žinokite tris dalykus:

- Tai veikia atkuriant bazinę [momentinę kopiją](48-system-snapshots.md), kurią diegimo programa padaro, todėl tai pasiekiama tik įrenginiuose, įdiegtuose iš Omarchy ISO.
- Gamyklinis atkūrimas nėra saugus ištrynimas. Neužšifruotame diske jis ištrina jūsų failus, o užšifruotame – pakeičia slaptažodį, iš naujo nešifruodamas to, kas ten buvo. Jei duomenys buvo jautrūs, prieš diegdami iš naujo ir perduodami įrenginį naudokite disko gamintojo saugaus ištrynimo procedūrą.
- Jei įjungėte Secure Boot, prieš atkūrimą [išjunkite jį](#turn-off-secure-boot). Įrenginys, kuris dėl Secure Boot buvo perkeltas į systemd-boot, grįžta prie pradinės paleidyklės, todėl kitas savininkas Secure Boot nustato nuo pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas yra pasirašytas, todėl galite patikrinti, ar tai, ką atsisiuntėte, yra tai, ką Omarchy paskelbė. Viešasis raktas visiems ISO parašams ir Omarchy repo paketams yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinti openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` jis taip pat yra, ir taip bet koks būsimo rakto pakeitimas pasiekia jūsų įrenginį.

Bet kurios ISO laidos parašą galite rasti prie jo URL pridėję `.sig`, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO vietoj to prasideda `omarchy-cn`, pavyzdžiui, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį prieš paleidimą patikrinti, ar paleidyklė (maža programa, kuri paleidžia Omarchy) ir branduolys yra pasirašyti, todėl paleidimo metu negali būti įkelta nieko suklastoto. Kasdieniam naudojimui jo nereikia, bet kai kuriems žaidimams reikia, pavyzdžiui, [Fortnite](23-gaming.md#fortnite).

Jis veikia daugumoje Intel ir AMD kompiuterių, taip pat UEFI ARM64 įrenginiuose su TPM 2.0, ARM SMMU ir pasirašytu ARM64 branduoliu (`linux-omarchy-efi-signed`, pavyzdžiui, palaikomuose Snapdragon nešiojamuosiuose kompiuteriuose). Jis nepasiekiamas Mac kompiuteriuose, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 arba ARM įrenginiuose be TPM 2.0 ar UEFI Secure Boot raktų valdymo. ZBook reikia miego režimo apėjimo, kuris nesuderinamas su Secure Boot.

Lengviausias būdas jį nustatyti – _Setup > Security > Secure Boot_ Omarchy meniu (`Super + Space`), kuris veda jus per viską, kas aprašyta toliau, ir po kiekvieno perkrovimo vėl atsidaro. Jei to meniu elemento nėra, Secure Boot šiame diegime nepasiekiamas. Toliau pateikti veiksmai yra tas pats, atliekamas rankiniu būdu.

Keletas veiksmų atliekama jūsų UEFI nustatymuose, programinės aparatinės įrangos sąrankos ekrane, kuris anksčiau vadinosi BIOS. `systemctl reboot --firmware-setup` perkrauna tiesiai į jį.

### Prieš pradedant

Žinokite, ko atsisakote:

- Užmigdymas neveikia, kol Secure Boot įjungtas.
- Kai kurių senesnių momentinių kopijų negalima atkurti.

Tada patikrinkite kiekvieną iš šių dalykų:

- **Windows su BitLocker?** [Pristabdykite BitLocker](#windows-and-bitlocker) prieš keisdami ką nors savo UEFI nustatymuose.
- **Atnaujinta?** Paleiskite `omarchy update` ir perkraukite, jei jūsų to paprašys.
- **TPM 2.0 ir IOMMU įjungti?** Savo UEFI nustatymuose įjunkite **TPM 2.0**, saugos lustą jūsų kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM), ir **IOMMU**, kuris atitveria, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi tai leisti. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blades, to neleidžia ir dar negali naudoti Secure Boot.
- **Vis dar naudojate Limine su MBR disku?** Prieš Omarchy galėdama perjungti į systemd-boot dėl Secure Boot, diskas, kuriame yra jūsų EFI sistemos skaidinys, turi naudoti GPT. Perjungimas sustoja prieš atlikdamas pakeitimus, jei aptinka MBR (`dos`).
- **Kuri paleidyklė?** Paleiskite `omarchy boot backend`. Jei jis rodo `limine`, turite naudoti meniu, o ne toliau pateiktus veiksmus, nes jis pirmiausia perkelia jūsų kompiuterį į systemd-boot, paleidyklę, kurios reikia Secure Boot. Tam reikia dviejų perkrovimų ir to negalima atšaukti. Perkėlimas ištrina jūsų senesnes momentines kopijas, o Windows gali išnykti iš paleidimo meniu, todėl prieš pradėdami įsitikinkite, kad jūsų kompiuterio nuosavas paleidimo meniu gali paleisti Windows.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris pasiruošęs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei jis nieko nespausdina, esate pasiruošę. Jei jis praneša apie problemą, ištaisykite ją (žr. [Trikčių šalinimą](#troubleshooting)) ir dar kartą paleiskite patikrinimą.

2. Jei jau nustatėte Omarchy Secure Boot ir išsaugojote jo raktus arba tvarkote savo raktus su `sbctl`, pereikite prie 3 veiksmo. Jei pasikliaujate kitais pasirinktiniais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tuos raktus tvarko. Jų išvalymas gali sustabdyti kitos operacinės sistemos paleidimą. Kitu atveju perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup`, išvalykite visus Secure Boot raktus, kaip parodyta toliau esančioje lentelėje, tada išsaugokite ir išeikite.

3. Grįžę į Omarchy, užregistruokite Secure Boot raktus:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 įrenginyje perkraukite tiesiai į UEFI nustatymus su `systemctl reboot --firmware-setup` ir prieš paleisdami Omarchy nustatykite **Secure Boot** į **Enabled**. Pirmojo paleidimo metu iš karto po **Clear All Secure Boot Keys** HP programinė aparatinė įranga gali vieną kartą ištrinti naujai užregistruotus raktus (net ir tiesiogiai įėjus į UEFI); jei UEFI vis tiek rodo **Platform Key: Not Enrolled**, išeikite neišsaugodami, užregistruokite dar kartą ir tada įjunkite **Secure Boot** UEFI. Kituose modeliuose perkraukite įprastai.

4. Dauguma kompiuterių po to Secure Boot įjungia patys. Jei jūsiškis to nepadaro, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

5. Patikrinkite, ar jis veikia. Kiekvienoje eilutėje turi būti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei pristabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Pasirinkite parinktį, kuri išvalo **visus** raktus. Nesirinkite **Restore Factory Keys**, **Reset All Keys** arba **Reset BIOS Defaults**. Meniu pavadinimai skirtinguose modeliuose skiriasi, todėl jei nerandate, patikrinkite savo kompiuterio vadovą.

| Gamintojas | Kur jį rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Jei po to paleidimo metu ekranas staliniame kompiuteryje su vaizdo plokšte lieka juodas, vietoj to prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** neišvalo jų visų. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei siūloma **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (arba _Boot Options_ OmniBook įrenginyje): **Clear All Secure Boot Keys**, tada perkraudami patvirtinkite. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Palikite **Enforce Secure Boot** įjungtą. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas, ir jis gali pareikalauti atkūrimo rakto, kai pasikeičia paleidimo sąranka. Todėl jei taip pat naudojate Windows su BitLocker, pristabdykite jį, kol nustatote Secure Boot. (Čia pakanka pristabdyti. Omarchy diegimas šalia Windows yra kitoks: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Tada, prieš keisdami bet kokius UEFI nustatymus, atidarykite terminalą kaip administratorius Windows sistemoje ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio nuosavo paleidimo meniu ir paleiskite tai administratoriaus terminale.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot išjungimas

1. Jei naudojate Windows su BitLocker, pirmiausia [pristabdykite jį](#windows-and-bitlocker).
2. Perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Disabled**.
3. Grįžę į Omarchy, paleiskite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jei pristabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Sprendimas |
|---|---|
| Patikrinimas mini DKMS modulius | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris susikūrė pats, ir Secure Boot negali jų įkelti. Pašalinkite jo nurodytą `-dkms` paketą ir jo likusį aplanką `/var/lib/dkms` arba pakeiskite jį pasirašyta Omarchy versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoj `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM) savo UEFI nustatymuose. Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU nepasiekiamas | Įjunkite **Intel VT-d** arba **AMD-Vi** savo UEFI nustatymuose. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir perkraukite. |
| `immutable` rakto klaida registruojant | Jūsų programinė aparatinė įranga galėjo išvalyti tik vieną raktą. Jei nustatote su naujais raktais, naudokite parinktį, kuri išvalo **visus** Secure Boot raktus. |
| `SecureBoot=0` po perkrovimo | Įjunkite **Secure Boot** savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy paleidimo failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, nurodytam `sbctl tracking` eilutėje. Jei klaida nurodo branduolį, įdiekite jį iš naujo su `sudo pacman -S linux-omarchy`. Jei ji nurodo įkroviklį, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atkūrimas arba momentinės kopijos atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |
