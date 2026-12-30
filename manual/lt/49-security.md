# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _Tikram Darbui_ _Tikrame Pasaulyje_, kur nešiojamojo kompiuterio praradimas negali virsti saugumo krize. Iš karto, be jokio papildomo jūsų nustatymo:

- **Dabartinis Omarchy ISO šifruoja jūsų sistemą ir failus.** Jis naudoja LUKS, standartinį Linux disko šifravimą. Jūsų disko slaptažodis saugo jūsų failus, jei jūsų kompiuteris pasimeta ar pavagiamas. Senesni įdiegimai galėjo būti nustatyti be šifravimo.
- **Užkarda įjungta.** Visas įeinantis srautas blokuojamas, išskyrus tą nedidelę dalį, kurios reikia namų tinklui. Žr. [užkardą](#the-firewall).
- **Saugumo pataisos pasirodo greitai.** Arch, distribucija, kuria paremta Omarchy, yra nuolat atnaujinama distribucija, todėl bet kurios pažeidžiamumo pataisa tampa prieinama, kai tik ji supakuojama. Paleiskite `omarchy update` ir ją turėsite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusi šio skyriaus dalis yra tai, ką galite keisti: jūsų slaptažodžiai, kada mašina jų prašo, kaip perduoti mašiną kitam ir Secure Boot. Dėl pirštų atspaudų ir FIDO2 prisijungimo žr. [aparatinės įrangos autentifikavimą](38-hardware-authentication.md).

## Slaptažodžių keitimas

Užšifruotas įdiegimas turi du slaptažodžius: vienas atrakina diską įkrovos metu, kitas skirtas prisijungimui ir `sudo`. Nustatymo metu jie padaromi vienodi, o _Update > Password_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie išlieka vienodi. Jis paprašo dabartinio disko slaptažodžio, tada naujojo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį, kad atitiktų.

- Kompiuteryje be disko šifravimo jis pakeičia tik jūsų prisijungimo slaptažodį.
- Jei keitimas nutrūksta, vėl paleiskite _Update > Password_. Jis paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį į jį.
- Norėdami pakeisti kito užšifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų klausti, dažniausiai kai dirbtinio intelekto agentas už jus atlieka ilgą sistemos darbų atkarpą. _Setup > Security > Passwordless Sudo_ tai įjungia, ir tai lieka įjungta, taip pat ir po perkrovimų, kol neišjungsite. Įspėjimo piktograma, daugumoje temų raudona, visą laiką yra šalia kitų indikatorių viršutinėje juostoje. Spustelėkite ją arba vėl paleiskite komandą, kad išjungtumėte sudo be slaptažodžio. Iš terminalo tai yra `omarchy security passwordless sudo`.

Jei komanda praneša apie autorizacijos arba valymo klaidą, išspręskite ją prieš bandydami dar kartą: klaida nereiškia, kad sudo be slaptažodžio išjungtas.

Žiūrėkite į tai blaiviai: kol tai įjungta, viskas, kas veikia jūsų vartotojo teisėmis, gali daryti bet ką kaip root, neprašydama leidimo. Tai ir yra visa esmė, ir tai yra visa rizika.

## Disko užraktas

Kompiuteryje su TPM 2.0 saugumo lustu _Setup > Security > Disk Lock_ susieja jūsų užšifruotą diską su šiuo kompiuteriu. Jūs vis tiek paleidimo metu įvedate tą patį disko slaptažodį, bet jis veikia tik kartu su lustu, todėl kas nors, kas išima diską arba jį nukopijuoja, negali jo atidaryti vien su slaptažodžiu. Naujas įdiegimas paprastai tai įjungia pats, kai kompiuteris tai palaiko, bet palieka išjungtą užšifruotame diske, kurį paruošėte patys.

Įjungus tai, gaunate atkūrimo raktą, nebent diskas jį jau turi. Išsaugokite jį savo slaptažodžių tvarkyklėje: jis atidaro diską, jei lustas kada nors atstatomas arba pakeičiamas. Pasirinkite Disk Lock dar kartą, kad tai išjungtumėte, ką turėtumėte padaryti prieš perkeldami diską į kitą kompiuterį arba keisdami pagrindinę plokštę. Terminale tą patį daro `omarchy security tpm`.

## Prisijungimas be slaptažodžio

Kai kurios mašinos turi paleisti, kai šalia nėra nieko, kas įvestų disko slaptažodį: nuotolinė mašina, namų serveris arba ta, kurią perdavėte agentui. _Setup > Security > Passwordless Login_ įdeda raktą, atrakinantį diską, į įkrovos atvaizdą, todėl mašina paleidžiama tiesiai į jūsų darbalaukį. Pabudimas iš miego taip pat nustoja prašyti jūsų slaptažodžio. Tai lieka įjungta, su įspėjimo piktograma viršutinėje juostoje, kol nespustelėsite tos piktogramos arba nepaleisite to dar kartą, kad išjungtumėte, o tai pašalina raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo mašinos nuo to, kas ją paima: raktas keliauja kartu su ja. Įjunkite tai tik tiek laiko, kiek jums reikia. (Dėl tokių mašinų įdiegimų be priežiūros žr. [įdiegimus be priežiūros](06-unattended-installs.md).)

## SSH raktai

Kiekvienas kompiuteris su TPM, saugumo lustu, įmontuotu į daugumą nešiojamųjų kompiuterių nuo 2016 m., gali turėti savo SSH raktą, susietą su tuo lustu. Niekas slapto niekada nekopijuojama tarp jūsų kompiuterių, o nešiojamojo kompiuterio praradimas reiškia vieno rakto pašalinimą. Paleiskite `omarchy security ssh key`, kad pamatytumėte šio kompiuterio viešąjį raktą. Pirmą kartą jis jį sukuria.

Raktas veikia be slaptafrazės arba raginimo, o jo failas nenaudingas jokioje kitoje mašinoje, todėl jo negalima nukopijuoti ir naudoti kitur. Programa, veikianti jūsų teisėmis šiame kompiuteryje, vis tiek gali juo naudotis, kol ji veikia. TPM raktai yra ECDSA, o ne Ed25519, kuriuos priima ir GitHub, ir OpenSSH.

Kompiuteris be TPM, pavyzdžiui, Apple Silicon Mac, iš Omarchy rakto negauna. Atsineškite savo, su slaptafraze.

Norėdami naudoti raktą tarp savo kompiuterių, prisijunkite su `gh auth login`, kad SSH meniu atsirastų Publish ir Revoke.

1. Kiekviename kompiuteryje pasirinkite _Setup > Security > SSH > Publish Key to GitHub_ arba paleiskite `omarchy security ssh publish`. Jis sukuria raktą, jei jo dar nėra, jį nukopijuoja ir atidaro GitHub puslapį jam pridėti. Pavadinkite jį kompiuterio vardu, kad galėtumėte juos atskirti. Tai taip pat leidžia jums atlikti `git push` per SSH.
2. Kompiuteryje, prie kurio norite prisijungti, pasirinkite _Setup > Security > SSH > Allow Logins_ ir pasirinkite paimti savo raktus iš GitHub.
3. Kai pridedate arba pašalinate kompiuterį, kompiuteriuose, prie kurių jungiatės, pasirinkite _Setup > Security > SSH > Sync Keys from GitHub_ (arba paleiskite `omarchy security ssh sync`). Jis prideda nuo to laiko paskelbtus raktus ir pašalina tuos, kuriuos ištrynėte iš GitHub. Rankiniu būdu pridėti raktai paliekami ramybėje. Kiekviena paskyra susieta su jos GitHub paskyros ID, todėl jei kas nors kitas kada nors perima jūsų vartotojo vardą, sinchronizavimas atsisako, užuot įleidęs jų raktus. Pervadinę savo paskyrą, sinchronizuokite naują vardą.

Norėdami pašalinti kompiuterį arba atkirsti tą, kurį praradote, pasirinkite _Setup > Security > SSH > Revoke Key on GitHub_ (arba paleiskite `omarchy security ssh revoke`). Jis atidaro GitHub puslapį su jūsų raktais ir parodo šio kompiuterio piršto atspaudą, kad galėtumėte ištrinti tinkamą, tada sinchronizuokite, kaip nurodyta 3 veiksme. Jei ištrinate paskutinį raktą savo GitHub paskyroje, sinchronizavimas atsisako, užuot jus užrakinęs lauke, todėl rankiniu būdu pašalinkite jo `github:` eilutę iš `~/.ssh/authorized_keys`.

Jei kiekvienas sinchronizuotos paskyros raktas jau turi vietinius SSH apribojimus, sinchronizavimas įrašo jos GitHub paskyros ID į `# omarchy-ssh-sync` komentarą faile `~/.ssh/authorized_keys`. Pašalinkite tą komentarą, kad sustabdytumėte sinchronizavimą, išsaugodami savo apribotus raktus.

GitHub pašalina raktus, kurie su ja nebuvo naudojami metus. Kompiuteris, kuris jungiasi tik prie jūsų kitų kompiuterių, tokiu būdu atkris, o kitas sinchronizavimas pašalins jo prieigą.

## SSH agentas

Kompiuteryje su TPM Omarchy iš karto paleidžia SSH agentą: TPM agentą, kuris laiko šio kompiuterio raktą. Kiti raktai, kuriuos pridedate su `ssh-add`, keliauja į už jo esantį OpenSSH agentą, todėl vienas agentas aptarnauja abu, o rakto slaptafrazę įvedate kartą per prisijungimą.

Jei anksčiau nustatėte senesnį gcr agentą, Omarchy jį paliko ramybėje. Pasirinkite _Setup > Security > SSH > Switch to TPM_, kad persikeltumėte, tada atsijunkite ir vėl prisijunkite. Jis sukuria šio kompiuterio raktą, o jei `~/.ssh/config` siunčia ssh į gcr, jis nukreipia tą eilutę į TPM agentą ir išsaugo seną failą kaip `~/.ssh/config.bak`. Po kiekvieno prisijungimo paleiskite `ssh-add path/to/private-key`, kad atrakintumėte raktą, kurį gcr atrakindavo iš jūsų raktų žiedo.

Jei SSH naudojate 1Password, jos `IdentityAgent` eilutė faile `~/.ssh/config` siunčia ssh pro šio kompiuterio raktą, ir `omarchy security ssh key` tai pasako. Pašalinkite tą eilutę, kad naudotumėte TPM raktą, arba palikite abu: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parodo, kaip leisti TPM agentui pasiekti ir 1Password raktus.

## Užkarda

Užkarda pagal numatytuosius nustatymus įjungta ir blokuoja visą įeinantį srautą, su keliomis išimtimis:

| Leidžiama įeiti | Kodėl |
| --- | --- |
| 53317 prievadas | [LocalSend](https://localsend.org/) failų bendrinimas |
| Multicast DNS (5353 prievadas) | Leidžia spausdintuvams ir kitiems įrenginiams jūsų tinkle rasti vienas kitą. Ten taip pat skelbiamas jūsų kompiuterio vardas. |
| Ping, DHCP ir UPnP aptikimas | Standartiniai UFW leidimai, įskaitant adreso gavimą iš jūsų maršruto parinktuvo |
| DNS užklausos iš Docker konteinerių | Priimamos tik Docker tilto adresu (172.17.0.1), kompiuterio nuosavu sprendikliu, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai užrakinti, nors galėtumėte tikėtis, kad jie atviri:

- **SSH išjungtas**, kol jo neįjungsite per _Setup > Security > SSH > Allow Logins_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su spartos ribojimu nuo brutalios jėgos atakų). _Stop Logins_ tame pačiame meniu vėl jį išjungia.
- **Docker negali netyčia atidaryti prievadų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų atviri.

## Iš kur gaunama jūsų programinė įranga

Pagal numatytuosius nustatymus Omarchy remiasi tik paketais iš pačios Arch core/extra/multilib saugyklų (ARM mašinose – Arch Linux ARM) ir savo Omarchy Package Repository. Galite įdiegti programinę įrangą iš AUR, bet bazinis įdiegimas to nedaro. Tik keli pasirenkami įdiegimai, pavyzdžiui, trečiųjų šalių naršyklės, traukia iš AUR.

Omarchy platinimo infrastruktūra (ISO, Omarchy paketai, Arch veidrodis) talpinama Cloudflare CDN, už jos DDoS apsaugos, kuri išlaiko ją prieinamą. Viskas pasirašyta, žr. [pasirašymo raktus](#signing-keys).

## Jau naudotos mašinos perdavimas

Jei perduodate savo mašiną kam nors kitam, jums nereikia jos iš naujo įdiegti. Paleiskite _Remove > Factory Reset_ Omarchy meniu, įveskite `reset` patvirtinimui, įveskite savo disko šifravimo slaptažodį, jei prašoma, ir perkraukite.

Tai išvalo kiekvieną vartotojo paskyrą ir viską, kas yra `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote nuo įdiegimo, ir išvalo mašinos tapatybę: tinklo ryšius, pagrindinio kompiuterio raktus ir visa kita. Kas pasileidžia iš naujo, yra nustatymo vedlys iš pirmosios įkrovos, pasiruošęs naujam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis užšifruotas.

Trys dalykai, kuriuos reikia žinoti iš anksto:

- Tai veikia atkuriant bazinę [momentinę kopiją](48-system-snapshots.md), kurią padaro diegimo programa, todėl tai prieinama tik mašinose, įdiegtose iš Omarchy ISO.
- Gamyklinis atstatymas nėra saugus ištrynimas. Neužšifruotame diske jis ištrina jūsų failus, o užšifruotame – pakeičia slaptažodį, iš naujo nešifruodamas to, kas ten buvo. Jei duomenys buvo jautrūs, prieš iš naujo įdiegdami ir perduodami mašiną naudokite disko gamintojo saugaus ištrynimo procedūrą.
- Jei įjungėte Secure Boot, [išjunkite jį](#turn-off-secure-boot) prieš atstatymą. Mašina, kuri dėl Secure Boot buvo perkelta į systemd-boot, grįžta prie savo pradinės įkrovos tvarkyklės, todėl kitas jos savininkas Secure Boot nustato nuo pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas pasirašytas, todėl galite patikrinti, ar tai, ką atsisiuntėte, yra tai, ką Omarchy paskelbė. Visų ISO parašų ir Omarchy saugyklos paketų viešasis raktas yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinti openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` jis taip pat yra, ir taip bet koks būsimo rakto pakeitimas pasiekia jūsų mašiną.

Bet kurios ISO versijos parašą galite rasti pridėję `.sig` prie jos URL, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO prasideda `omarchy-cn`, pavyzdžiui, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot leidžia jūsų kompiuteriui patikrinti, ar įkrovos tvarkyklė (maža programa, kuri paleidžia Omarchy) ir branduolys pasirašyti prieš juos paleidžiant, todėl įkrovos metu negali įsikelti niekas suklastota. Kasdieniam naudojimui jo nereikia, bet kai kuriems žaidimams reikia, pavyzdžiui, [Fortnite](23-gaming.md#fortnite).

Jis veikia daugumoje Intel ir AMD kompiuterių bei UEFI ARM64 mašinose su TPM 2.0, ARM SMMU ir pasirašytu ARM64 branduoliu (`linux-omarchy-efi-signed`, pavyzdžiui, palaikomuose Snapdragon nešiojamuosiuose kompiuteriuose). Jis neprieinamas Mac kompiuteriuose, Raspberry Pi, Steam Deck arba ARM mašinose be TPM 2.0 ar UEFI Secure Boot raktų valdymo.

Lengviausia jį nustatyti per _Setup > Security > Secure Boot_ Omarchy meniu (`Super + Space`), kuris veda jus per nustatymą ir vėl atsidaro po kiekvieno perkrovimo. Jei to meniu elemento nėra, Secure Boot šiame įdiegime neprieinamas. Toliau pateikti veiksmai yra tas pats, daromas rankiniu būdu. MSI plokštėse taip pat patikrinkite programinės-aparatinės įrangos išankstinį nustatymą 4 veiksme skyriuje [Secure Boot įjungimas](#turn-on-secure-boot).

Keli veiksmai atliekami jūsų UEFI nustatymuose, programinės-aparatinės įrangos nustatymo ekrane, kuris anksčiau buvo vadinamas BIOS. `systemctl reboot --firmware-setup` perkrauna tiesiai į jį.

### Prieš pradedant

Žinokite, ko atsisakote:

- Užmigdymas neveikia, kol įjungtas Secure Boot.
- Kai kurių senesnių momentinių kopijų negalima atkurti.

Tada patikrinkite kiekvieną iš šių:

- **Windows su BitLocker?** [Pristabdykite BitLocker](#windows-and-bitlocker) prieš keisdami ką nors savo UEFI nustatymuose.
- **Atnaujinta?** Paleiskite `omarchy update` ir perkraukite, jei to prašoma.
- **TPM 2.0 ir IOMMU įjungti?** Savo UEFI nustatymuose įjunkite **TPM 2.0**, saugumo lustą jūsų kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM), ir **IOMMU**, kuris atitveria, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi tai leisti. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blades, to neleidžia ir dar negali naudoti Secure Boot.
- **Vis dar naudojate Limine su MBR disku?** Prieš Omarchy galėdama perjungti į systemd-boot dėl Secure Boot, diskas, kuriame yra jūsų EFI sistemos skaidinys, turi naudoti GPT. Perjungimas sustoja prieš atlikdamas pakeitimus, jei randa MBR (`dos`).
- **Kuri įkrovos tvarkyklė?** Paleiskite `omarchy boot backend`. Jei jis sako `limine`, turite naudoti meniu, o ne toliau pateiktus veiksmus, nes jis pirmiausia perkelia jūsų kompiuterį į systemd-boot, įkrovos tvarkyklę, kurios reikia Secure Boot. Tai užtrunka du perkrovimus ir negali būti atšaukta. Perkėlimas ištrina jūsų senesnes momentines kopijas, o Windows gali iškristi iš įkrovos meniu, todėl prieš pradėdami įsitikinkite, kad jūsų kompiuterio nuosavas įkrovos meniu gali paleisti Windows.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris pasiruošęs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei jis nieko nespausdina, esate pasiruošę. Jei jis praneša apie problemą, ištaisykite ją (žr. [Trikčių šalinimą](#troubleshooting)) ir vėl paleiskite patikrinimą.

2. Jei jau nustatėte Omarchy Secure Boot ir išsaugojote jo raktus arba tvarkote savo raktus su `sbctl`, pereikite prie 3 veiksmo. Jei pasikliaunate kitais pasirinktiniais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tuos raktus tvarko. Jų pakeitimas gali sustabdyti kitos operacinės sistemos įkrovą. Priešingu atveju perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup` ir atlikite toliau pateiktus veiksmus pagal savo programinę-aparatinę įrangą, kad įeitumėte į Setup Mode. Išsaugokite galutinius pakeitimus ir paleiskite Omarchy.

3. Grįžę į Omarchy, įrašykite Secure Boot raktus:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 atveju perkraukite tiesiai į UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Enabled** prieš paleisdami Omarchy. Pirmosios įkrovos metu iškart po **Clear All Secure Boot Keys** HP programinė-aparatinė įranga gali vieną kartą ištrinti naujai įrašytus raktus (net ir tiesiogiai įeinant į UEFI); jei UEFI vis tiek rodo **Platform Key: Not Enrolled**, išeikite neišsaugodami, įrašykite dar kartą, tada įjunkite **Secure Boot** UEFI. Kituose modeliuose perkraukite įprastai.

4. Dauguma kompiuterių po to Secure Boot įjungia patys. Jei jūsų ne, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

   MSI plokštėse, jei jūsų UEFI nustatymuose yra **Secure Boot Preset** parinktis, įsitikinkite, kad ji nustatyta į **Maximum Security**, net jei Secure Boot įsijungė automatiškai. Padarykite tai prieš atnaujindami BitLocker, jei jį pristabdėte. **Hardware/OS Compatibility** išankstinis nustatymas gali leisti įkrovos komponentus, kurie nepraeina parašo patikrinimų.

5. Patikrinkite, ar jis veikia. Kiekviena eilutė turėtų sakyti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei pristabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Naudokite savo programinei-aparatinei įrangai skirtus veiksmus, kad įeitumėte į Setup Mode. Kitų prekės ženklų atveju pasirinkite parinktį, kuri išvalo **visus** Secure Boot raktus. **Restore Factory Keys** rinkitės tik tada, kai to reikalauja tie veiksmai. Venkite **Reset All Keys** ir **Reset BIOS Defaults**. Meniu pavadinimai skiriasi tarp modelių, todėl, jei nerandate parinkties, patikrinkite savo kompiuterio vadovą.

| Prekės ženklas | Kur rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Modeliuose su InsydeH2O _Security_ meniu (pavyzdžiui, XPS 13 DX13260) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ įjunkite **Custom Mode** ir nustatykite **Delete all Keys** į **YES**; priimkite bet kokį patvirtinimo kodą, rodomą perkrovimo metu. Žr. [Trikčių šalinimą](#troubleshooting). Jei po to paleidimo metu ekranas lieka juodas staliniame kompiuteryje su vaizdo plokšte, vietoj to prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** neišvalo jų visų. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei siūloma **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (arba _Boot Options_ OmniBook atveju): **Clear All Secure Boot Keys**, tada patvirtinkite, kai perkrausite. |
| **Framework** | _Security > Secure Boot > PK Options_: ištrinkite tik **Platform Key (PK)**. Palikite **Enforce Secure Boot** kaip yra, kol trinamas PK. Venkite **Erase all Secure Boot Settings**, kuris paveiktoje programinėje-aparatinėje įrangoje gali paslėpti Secure Boot būseną nuo Linux. Jei jau ištrynėte raktus, išjunkite **Enforce Secure Boot**, pasirinkite **Restore Secure Boot to Factory Settings**, tada išsaugokite ir vieną kartą paleiskite Omarchy. Grįžkite į programinę-aparatinę įrangą, kad ištrintumėte PK, ir palikite **Enforce Secure Boot** išjungtą, kol Omarchy įrašys savo raktus. Įrašę ir perkrovę, vėl įjunkite **Enforce Secure Boot** UEFI, jei Secure Boot lieka išjungtas. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas, ir jis gali pareikalauti savo atkūrimo rakto, kai pasikeičia įkrovos sąranka. Todėl, jei taip pat naudojate Windows su BitLocker, pristabdykite jį, kol nustatote Secure Boot. (Pristabdymo čia pakanka. Omarchy diegimas šalia Windows yra kitoks: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Tada, prieš keisdami bet kokius UEFI nustatymus, atidarykite terminalą kaip administratorius sistemoje Windows ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio nuosavo įkrovos meniu ir paleiskite tai administratoriaus terminale.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot išjungimas

1. Jei naudojate Windows su BitLocker, pirmiausia [jį pristabdykite](#windows-and-bitlocker).
2. Perakraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Disabled**.
3. Grįžę į Omarchy, paleiskite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jei pristabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Pataisymas |
|---|---|
| Patikrinimas mini DKMS modulius | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris susikūrė pats, ir Secure Boot negali jų įkelti. Pašalinkite jo nurodytą `-dkms` paketą ir jo likusį aplanką `/var/lib/dkms` arba pakeiskite jį Omarchy pasirašyta versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoj `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM) savo UEFI nustatymuose. Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU neprieinamas | Įjunkite **Intel VT-d** arba **AMD-Vi** savo UEFI nustatymuose. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir perkraukite. |
| `immutable` rakto klaida įrašymo metu | Esamas programinės-aparatinės įrangos raktas gali blokuoti įrašymą. Jei nustatote su naujais raktais, vadovaukitės [savo programinei-aparatinei įrangai skirtomis instrukcijomis](#clearing-secure-boot-keys), kad įeitumėte į Setup Mode. |
| Nustatymas vis prašo išvalyti raktus arba UEFI siūlo tik **Audit Mode** | Paveiktoje Dell programinėje-aparatinėje įrangoje išvalykite visus Secure Boot raktus ir UEFI pasirinkite **Audit Mode**. XPS 13 DX13260 InsydeH2O programinėje-aparatinėje įrangoje (skirtuke _Security_) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ nustatykite **Custom Mode** į **Enabled** ir **Delete all Keys** į **YES** ir priimkite perkrovimo metu rodomą patvirtinimo kodą. Secure Boot priverstinis taikymas lieka išjungtas, kol programinė-aparatinė įranga yra Audit Mode. Paleiskite Omarchy ir atidarykite _Setup > Security > Secure Boot_. Pasirinkite **Re-enroll Secure Boot keys**, jei siūloma, tada patvirtinkite **Enable Secure Boot now?** ir vadovaukitės vedlio perkrovimo instrukcijomis. |
| `SecureBoot=0` po perkrovimo | Įjunkite **Secure Boot** savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy įkrovos failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, nurodytam `sbctl tracking` eilutėje. Jei klaida nurodo branduolį, iš naujo įdiekite jį su `sudo pacman -S linux-omarchy`. Jei ji nurodo įkrovos programą, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atstatymas arba momentinės kopijos atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |
