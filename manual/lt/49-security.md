# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _tikram darbui_ _tikrame pasaulyje_, kur prarastas nešiojamasis kompiuteris negali sukelti saugumo krizės. Iš karto, be jokios sąrankos iš jūsų pusės:

- **Dabartinis Omarchy ISO šifruoja jūsų sistemą ir failus.** Jis naudoja LUKS, standartinį Linux disko šifravimą. Jūsų disko slaptažodis saugo failus, jei kompiuteris pametamas arba pavagiamas. Senesni įdiegimai galėjo būti parengti be šifravimo.
- **Ugniasienė įjungta.** Visas gaunamas srautas blokuojamas, išskyrus tą truputį, kurio reikia namų tinklui. Žr. [ugniasienę](#the-firewall).
- **Saugumo pataisos atkeliauja greitai.** Arch, distribucija, kuria pagrįsta Omarchy, yra nuolat atnaujinama distribucija, todėl bet kurio pažeidžiamumo pataisa pasiekiama vos tik ji supakuojama. Paleiskite `omarchy update` ir ją turėsite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusi šio skyriaus dalis yra apie tai, ką galite keisti: savo slaptažodžius, kada kompiuteris jų prašo, kaip perduoti kompiuterį kitam ir Secure Boot. Apie prisijungimą piršto atspaudu ir FIDO2 žr. [aparatinį autentifikavimą](38-hardware-authentication.md).

## Slaptažodžių keitimas

Šifruotas įdiegimas turi du slaptažodžius: vienas atrakina diską įkrovos metu, kitas skirtas prisijungimui ir `sudo`. Sąranka juos nustato vienodus, o _Naujinimas > Slaptažodis_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie lieka vienodi. Jis paprašo dabartinio disko slaptažodžio, tada naujo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį tokį patį.

- Kompiuteryje be disko šifravimo jis keičia tik jūsų prisijungimo slaptažodį.
- Jei keitimas nutrūksta, paleiskite _Naujinimas > Slaptažodis_ dar kartą. Jis paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį tokį patį.
- Norėdami pakeisti kito šifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## sudo be slaptažodžio

Kartais norisi, kad `sudo` nustotų prašyti slaptažodžio, dažniausiai kai DI agentas už jus ilgai atlieka sistemos darbus. _Sąranka > Saugumas > sudo be slaptažodžio_ paklausia, kiek laiko leisti prieigą: **15 minučių**, **1 Hour**, **1 Day** arba **Permanently**. Kol prieiga aktyvi, viršutinėje juostoje šalia kitų indikatorių rodoma raudona įspėjimo piktograma. Spustelėkite ją arba paleiskite komandą dar kartą, kad prieigą išjungtumėte. Taip pat galite nurodyti savo minučių skaičių (nuo 1 iki 1440) su `omarchy security passwordless sudo 30` arba naudoti `omarchy security passwordless sudo permanent`.

Laikina prieiga baigiasi automatiškai, taip pat ir iš karto po pabudimo iš pristabdymo, kuris peržengė terminą. Kompiuterio paleidimas iš naujo ją užbaigia anksčiau. Nuolatinė prieiga išlieka po perkrovimų ir lieka įjungta, kol ją išjungsite.

Omarchy naujinimas gali laikiną prieigą užbaigti anksčiau. O jei komanda praneša apie autorizacijos arba valymo klaidą, pašalinkite ją prieš bandydami dar kartą: klaida nereiškia, kad prieiga be slaptažodžio išjungta.

Žiūrėkite į tai blaiviai: kol ši funkcija įjungta, viskas, kas veikia su jūsų vartotojo teisėmis, gali viską daryti kaip root, neprašoma slaptažodžio. Tai ir yra visa esmė, ir kartu visa rizika.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi įsijungti, kai šalia nėra kam įvesti disko slaptažodžio: nuotolinis kompiuteris, namų serveris arba kompiuteris, kurį perdavėte agentui. _Sąranka > Saugumas > Prisijungimas be slaptažodžio_ įdeda raktą, kuris atrakina diską, į įkrovos atvaizdą, todėl kompiuteris paleidžiamas tiesiai į jūsų darbalaukį: **Next boot**, **Next 3 boots** arba **Always**. Pabudus iš miego taip pat nebe prašoma jūsų slaptažodžio. Paleiskite tai dar kartą, kad išjungtumėte, ir tai pašalina raktą iš disko.

Kol ši funkcija įjungta, šifravimas nebesaugo kompiuterio nuo to, kas jį paima: raktas keliauja kartu su juo. Įjunkite ją tik tiek laiko, kiek jums reikia. (Apie tokių kompiuterių diegimą be priežiūros žr. [diegimus be priežiūros](06-unattended-installs.md).)

## SSH raktai

Kiekvienas kompiuteris su TPM, saugumo lustu, įmontuotu į daugumą nešiojamųjų kompiuterių nuo 2016 m., gali turėti savo SSH raktą, susietą su tuo lustu. Niekas slapto niekada nekopijuojama tarp jūsų kompiuterių, o praradus nešiojamąjį kompiuterį tereikia pašalinti vieną raktą. Paleiskite `omarchy security ssh key`, kad pamatytumėte šio kompiuterio viešąjį raktą. Pirmą kartą jis tokį sukuria.

Raktas veikia be slaptafrazės ar raginimo, o jo failas bevertis bet kuriame kitame kompiuteryje, todėl jo negalima nukopijuoti ir naudoti kitur. Programa, veikianti kaip jūs šiame kompiuteryje, vis tiek gali juo naudotis, kol ji veikia. TPM raktai yra ECDSA, o ne Ed25519, o tai priima ir GitHub, ir OpenSSH.

Kompiuteris be TPM, pavyzdžiui, Apple Silicon Mac, iš Omarchy rakto negauna. Atsineškite savą, su slaptafraze.

Norėdami naudoti raktą tarp savo kompiuterių, prisijunkite su `gh auth login`, kad SSH meniu atsirastų Publish ir Revoke.

1. Kiekviename kompiuteryje pasirinkite _Sąranka > Saugumas > SSH > Publish SSH Key to GitHub_ arba paleiskite `omarchy security ssh publish`. Jei rakto dar nėra, jis sukuriamas, nukopijuojamas ir atidaromas GitHub puslapis jam pridėti. Pavadinkite jį kompiuterio vardu, kad galėtumėte juos atskirti. Tai taip pat leidžia jums daryti `git push` per SSH.
2. Kompiuteryje, prie kurio norite prisijungti, pasirinkite _Sąranka > Saugumas > SSH > Allow SSH Logins_ ir pasirinkite paimti savo raktus iš GitHub.
3. Kai pridedate arba nebenaudojate kompiuterio, pasirinkite _Sąranka > Saugumas > SSH > Sync SSH Keys from GitHub_ (arba paleiskite `omarchy security ssh sync`) tuose kompiuteriuose, prie kurių jungiatės. Tai prideda nuo to laiko paskelbtus raktus ir pašalina tuos, kuriuos ištrynėte iš GitHub. Raktai, kuriuos pridėjote rankiniu būdu, paliekami ramybėje. Kiekviena paskyra susiejama su jos GitHub paskyros ID, todėl jei kas nors kitas kada nors perims jūsų vartotojo vardą, sinchronizavimas atsisakys veikti, užuot įleidęs jų raktus. Pervadinę savo paskyrą, sinchronizuokite naują vardą.

Norėdami nebenaudoti kompiuterio arba atjungti prarastą, pasirinkite _Sąranka > Saugumas > SSH > Revoke SSH Key on GitHub_ (arba paleiskite `omarchy security ssh revoke`). Tai atidaro GitHub puslapį su jūsų raktais ir parodo šio kompiuterio piršto atspaudą, kad galėtumėte ištrinti tinkamą, tada sinchronizuokite kaip 3 veiksme. Jei ištrinsite paskutinį raktą savo GitHub paskyroje, sinchronizavimas atsisakys veikti, kad neužsirakintumėte, todėl rankiniu būdu pašalinkite jo `github:` eilutę iš `~/.ssh/authorized_keys`.

Jei kiekvienas sinchronizuotos paskyros raktas jau turi vietinių SSH apribojimų, sinchronizavimas įrašo jos GitHub paskyros ID į `# omarchy-ssh-sync` komentarą faile `~/.ssh/authorized_keys`. Pašalinkite tą komentarą, kad nustotumėte sinchronizuoti, bet išsaugotumėte apribotus raktus.

GitHub pašalina raktus, kurie su juo nebuvo naudojami metus. Kompiuteris, kuris jungiasi tik prie kitų jūsų kompiuterių, taip iškris, o kitas sinchronizavimas pašalins jo prieigą.

## SSH agentas

Kompiuteryje su TPM Omarchy iš karto paleidžia SSH agentą: TPM agentą, kuris saugo šio kompiuterio raktą. Kiti raktai, kuriuos pridedate su `ssh-add`, patenka į už jo esantį paties OpenSSH agentą, todėl vienas agentas aptarnauja abu, o rakto slaptafrazę įvedate kartą per prisijungimą.

Jei anksčiau susikonfigūravote senesnį gcr agentą, Omarchy jį paliko ramybėje. Pasirinkite _Sąranka > Saugumas > SSH > Switch SSH to TPM_, kad pereitumėte, tada atsijunkite ir vėl prisijunkite. Tai sukuria šio kompiuterio raktą, o jei `~/.ssh/config` siunčia ssh į gcr, tą eilutę nukreipia į TPM agentą ir išsaugo seną failą kaip `~/.ssh/config.bak`. Po kiekvieno prisijungimo paleiskite `ssh-add path/to/private-key`, kad atrakintumėte raktą, kurį gcr atrakindavo iš jūsų raktų žiedo.

Jei naudojate 1Password SSH funkcijai, jo `IdentityAgent` eilutė faile `~/.ssh/config` siunčia ssh pro šio kompiuterio raktą, ir `omarchy security ssh key` apie tai praneša. Pašalinkite tą eilutę, kad naudotumėte TPM raktą, arba palikite abu: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parodo, kaip leisti TPM agentui pasiekti ir 1Password raktus.

## Ugniasienė

Ugniasienė įjungta pagal numatytuosius nustatymus ir blokuoja visą gaunamą srautą, su keliomis išimtimis:

| Leidžiama į vidų | Kodėl |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failų bendrinimas |
| Multicast DNS (port 5353) | Leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vienas kitą. Ji taip pat ten skelbia jūsų kompiuterio vardą. |
| Ping, DHCP ir UPnP aptikimas | Standartiniai UFW leidimai, įskaitant adreso gavimą iš jūsų maršruto parinktuvo |
| DNS užklausos iš Docker konteinerių | Priimama tik Docker tilto adresu (172.17.0.1), paties kompiuterio rezolveriu, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai užrakinti, nors galbūt tikėtumėtės, kad jie atviri:

- **SSH išjungtas**, kol jo neįjungsite per _Sąranka > Saugumas > SSH > Allow SSH Logins_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su greičio ribojimu nuo brutalios jėgos atakų). _Stop SSH Logins_ tame pačiame meniu jį vėl išjungia.
- **Docker negali netyčia atidaryti prievadų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų pasiekiami iš išorės.

## Iš kur gaunama jūsų programinė įranga

Pagal numatytuosius nustatymus Omarchy remiasi tik paketais iš pačios Arch core/extra/multilib saugyklų (ARM kompiuteriuose Arch Linux ARM) ir savo Omarchy Package Repository. Programinę įrangą galite įdiegti iš AUR, bet bazinis įdiegimas to nedaro. Tik keli pasirenkami įdiegimai, pavyzdžiui, trečiųjų šalių naršyklės, gaunami iš AUR.

Omarchy platinimo infrastruktūra (ISO, Omarchy paketai, Arch veidrodis) talpinama Cloudflare CDN, už jo DDoS apsaugos, kuri išlaiko ją pasiekiamą. Viskas pasirašyta, žr. [pasirašymo raktus](#signing-keys).

## Jau naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kitam žmogui, jums nereikia jo diegti iš naujo. Omarchy meniu paleiskite _Remove > Factory Reset_, patvirtinimui įveskite `reset`, jei prašoma, įveskite disko šifravimo slaptažodį ir perkraukite.

Tai ištrina kiekvieną vartotojo paskyrą ir viską, kas yra `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote nuo įdiegimo, ir išvalo kompiuterio tapatybę: tinklo ryšius, pagrindinio kompiuterio raktus ir visa kita. Kas pasileidžia, tai pirmosios įkrovos sąrankos vedlys, pasirengęs naujam savininkui įvesti savo vardą ir slaptažodį, kuriuo taip pat atrakinamas diskas, jei jis šifruotas.

Trys dalykai, kuriuos verta žinoti iš anksto:

- Tai veikia atkuriant pradinę [momentinę kopiją](48-system-snapshots.md), kurią padaro diegimo programa, todėl prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO.
- Gamyklinis atstatymas nėra saugus ištrynimas. Nešifruotame diske jis ištrina jūsų failus, o šifruotame pakeičia slaptažodį neperšifruodamas to, kas ten buvo. Jei duomenys buvo jautrūs, prieš diegdami iš naujo ir perduodami kompiuterį naudokite disko gamintojo saugaus ištrynimo procedūrą.
- Jei įjungėte Secure Boot, [išjunkite jį](#turn-off-secure-boot) prieš atstatymą. Kompiuteris, kuris dėl Secure Boot buvo perkeltas į systemd-boot, grįš prie pradinės įkrovos programos, todėl jo kitas savininkas Secure Boot susikonfigūruos nuo pat pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas yra pasirašytas, todėl galite patikrinti, kad tai, ką atsisiuntėte, yra tai, ką paskelbė Omarchy. Visų ISO parašų ir Omarchy repo paketų viešasis raktas yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinkite openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Jį taip pat turi paketas `omarchy/omarchy-keyring`, ir būtent taip bet koks būsimo rakto pakeitimas pasiekia jūsų kompiuterį.

Bet kurio ISO leidimo parašą rasite prie jo URL pridėję `.sig`, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO vietoj to prasideda `omarchy-cn`, pavyzdžiui, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį patikrinti, kad įkrovos programa (maža programa, kuri paleidžia Omarchy) ir branduolys būtų pasirašyti, prieš juos paleidžiant, todėl įkrovos metu negali būti įkelta nieko suklastoto. Kasdieniam naudojimui jo nereikia, bet kai kuriems žaidimams reikia, pavyzdžiui, [Fortnite](23-gaming.md#fortnite).

Jis veikia daugumoje Intel ir AMD kompiuterių ir UEFI ARM64 kompiuteriuose su TPM 2.0, ARM SMMU ir pasirašytu ARM64 branduoliu (`linux-omarchy-efi-signed`, pavyzdžiui, palaikomuose Snapdragon nešiojamuosiuose kompiuteriuose). Jis nepasiekiamas Mac kompiuteriuose, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 arba ARM kompiuteriuose be TPM 2.0 ar UEFI Secure Boot raktų valdymo. ZBook reikia miego režimo apėjimo, kuris konfliktuoja su Secure Boot.

Lengviausia jį susikonfigūruoti per _Sąranka > Saugumas > Secure Boot_ Omarchy meniu (`Super + Space`), kuris veda jus per sąranką ir vėl atsidaro po kiekvieno perkrovimo. Jei to meniu punkto nėra, Secure Boot šiame įdiegtame kompiuteryje nepasiekiamas. Toliau pateikti veiksmai yra tas pats dalykas, atliekamas rankiniu būdu. MSI plokštėse taip pat patikrinkite programinės-aparatinės įrangos išankstinį nustatymą 4 veiksme dalyje [Secure Boot įjungimas](#turn-on-secure-boot).

Keletas veiksmų atliekama jūsų UEFI nustatymuose, programinės-aparatinės įrangos sąrankos ekrane, kuris anksčiau buvo vadinamas BIOS. `systemctl reboot --firmware-setup` perkrauna tiesiai į jį.

### Prieš pradedant

Žinokite, ko atsisakote:

- Žiemos miegas neveikia, kol Secure Boot įjungtas.
- Kai kurių senesnių momentinių kopijų negalima atkurti.

Tada patikrinkite kiekvieną iš šių dalykų:

- **Windows su BitLocker?** [Pristabdykite BitLocker](#windows-and-bitlocker) prieš keisdami ką nors savo UEFI nustatymuose.
- **Atnaujinta?** Paleiskite `omarchy update` ir perkraukite, jei jis to prašo.
- **TPM 2.0 ir IOMMU įjungti?** Savo UEFI nustatymuose įjunkite **TPM 2.0**, saugumo lustą jūsų kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM), ir **IOMMU**, kuris aptveria, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi tai leisti. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blades, to neleidžia ir kol kas negali naudoti Secure Boot.
- **Vis dar naudojate Limine su MBR disku?** Prieš Omarchy galėdama perjungti į systemd-boot, skirtą Secure Boot, diskas, kuriame yra jūsų EFI sistemos skaidinys, turi naudoti GPT. Perjungimas sustoja prieš atlikdamas pakeitimus, jei randa MBR (`dos`).
- **Kokia įkrovos programa?** Paleiskite `omarchy boot backend`. Jei jis atsako `limine`, turite naudoti meniu, o ne toliau pateiktus veiksmus, nes jis pirmiausia perkelia jūsų kompiuterį į systemd-boot, įkrovos programą, kurios reikia Secure Boot. Tai reikalauja dviejų perkrovimų ir negali būti atšaukta. Perkėlimas ištrina jūsų senesnes momentines kopijas, o Windows gali dingti iš įkrovos meniu, todėl prieš pradėdami įsitikinkite, kad jūsų kompiuterio paties įkrovos meniu gali paleisti Windows.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris pasirengęs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei jis nieko neišspausdina, esate pasirengę. Jei jis praneša apie problemą, pašalinkite ją (žr. [Trikčių šalinimą](#troubleshooting)) ir paleiskite patikrą dar kartą.

2. Jei jau susikonfigūravote Omarchy Secure Boot ir išsaugojote jo raktus arba tvarkote savo raktus su `sbctl`, pereikite prie 3 veiksmo. Jei pasikliaujate kitais pasirinktiniais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tuos raktus tvarko. Jų išvalymas gali sustabdyti kitos operacinės sistemos įkrovą. Priešingu atveju perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup`, išvalykite visus Secure Boot raktus, kaip parodyta lentelėje žemiau, tada išsaugokite ir išeikite.

3. Grįžę į Omarchy, įrašykite Secure Boot raktus:

   ```bash
   sudo omarchy boot secure enable
   ```

   Kompiuteryje Snapdragon X2 HP OmniBook Ultra 14 perkraukite tiesiai į UEFI nustatymus su `systemctl reboot --firmware-setup` ir prieš paleidžiant Omarchy nustatykite **Secure Boot** į **Enabled**. Pirmosios įkrovos metu iš karto po **Clear All Secure Boot Keys** HP programinė-aparatinė įranga gali vieną kartą ištrinti naujai įrašytus raktus (net kai į UEFI patenkate tiesiogiai); jei UEFI vis tiek rodo **Platform Key: Not Enrolled**, išeikite neišsaugodami, įrašykite raktus dar kartą, tada UEFI įjunkite **Secure Boot**. Kituose modeliuose perkraukite įprastai.

4. Daugelis kompiuterių po to Secure Boot įsijungia patys. Jei jūsų kompiuteris to nepadaro, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

   MSI plokštėse, jei jūsų UEFI nustatymuose yra parinktis **Secure Boot Preset**, įsitikinkite, kad ji nustatyta į **Maximum Security**, net jei Secure Boot įsijungė automatiškai. Padarykite tai prieš atnaujindami BitLocker, jei jį pristabdėte. **Hardware/OS Compatibility** išankstinis nustatymas gali leisti įkrovos komponentus, kurie nepraeina parašo patikrų.

5. Patikrinkite, kad tai veikia. Kiekviena eilutė turėtų sakyti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei pristabdėte BitLocker, paleiskite Windows ir [įjunkite jį atgal](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Pasirinkite parinktį, kuri išvalo **visus** raktus. Nesirinkite **Restore Factory Keys**, **Reset All Keys** arba **Reset BIOS Defaults**. Meniu pavadinimai skiriasi tarp modelių, todėl patikrinkite savo kompiuterio vadovą, jei nerandate.

| Prekių ženklas | Kur rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Modeliuose su InsydeH2O _Security_ meniu (pavyzdžiui, XPS 13 DX13260) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ įjunkite **Custom Mode** ir nustatykite **Delete all Keys** į **YES**; priimkite bet kokį patvirtinimo kodą, rodomą perkrovus. Žr. [Trikčių šalinimą](#troubleshooting). Jei po to paleidžiant ekranas lieka juodas staliniame kompiuteryje su vaizdo plokšte, prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** neišvalo jų visų. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei siūloma **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (arba _Boot Options_ OmniBook kompiuteryje): **Clear All Secure Boot Keys**, tada patvirtinkite, kai perkrausite. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Palikite **Enforce Secure Boot** įjungtą. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas, ir jis gali pareikalauti savo atkūrimo rakto, kai pasikeičia įkrovos sąranka. Todėl jei taip pat naudojate Windows su BitLocker, pristabdykite jį, kol konfigūruojate Secure Boot. (Pristabdymo čia pakanka. Omarchy diegimas šalia Windows yra kitoks: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Tada, prieš keisdami bet kokius UEFI nustatymus, atidarykite terminalą kaip administratorius Windows sistemoje ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasirengę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio paties įkrovos meniu ir paleiskite tai administratoriaus terminale.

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

4. Jei pristabdėte BitLocker, paleiskite Windows ir [įjunkite jį atgal](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Pataisymas |
|---|---|
| Patikra mini DKMS modulius | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris susikūrė pats, ir Secure Boot negali jų įkelti. Pašalinkite jo nurodytą `-dkms` paketą ir jo likusį aplanką `/var/lib/dkms` arba pakeiskite jį pasirašyta Omarchy versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoj `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo naujinimų. |
| Trūksta TPM 2.0 | Įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM) savo UEFI nustatymuose. Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU nepasiekiamas | Įjunkite **Intel VT-d** arba **AMD-Vi** savo UEFI nustatymuose. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir perkraukite. |
| `immutable` rakto klaida įrašymo metu | Jūsų programinė-aparatinė įranga galėjo išvalyti tik vieną raktą. Jei konfigūruojate su naujais raktais, naudokite parinktį, kuri išvalo **visus** Secure Boot raktus. |
| Sąranka vis prašo išvalyti raktus arba UEFI siūlo tik **Audit Mode** | Paveiktoje Dell programinėje-aparatinėje įrangoje išvalykite visus Secure Boot raktus ir UEFI pasirinkite **Audit Mode**. XPS 13 DX13260 InsydeH2O programinėje-aparatinėje įrangoje (_Security_ skirtuke) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ nustatykite **Custom Mode** į **Enabled** ir **Delete all Keys** į **YES** ir priimkite perkrovus rodomą patvirtinimo kodą. Secure Boot priverstinis tikrinimas lieka išjungtas, kol programinė-aparatinė įranga veikia Audit Mode režimu. Paleiskite Omarchy ir atidarykite _Sąranka > Saugumas > Secure Boot_. Pasirinkite **Re-enroll Secure Boot keys**, jei siūloma, tada patvirtinkite **Enable Secure Boot now?** ir vykdykite vedlio perkrovimo nurodymus. |
| `SecureBoot=0` perkrovus | Įjunkite **Secure Boot** savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy įkrovos failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, nurodytam `sbctl tracking` eilutėje. Jei klaida nurodo branduolį, įdiekite jį iš naujo su `sudo pacman -S linux-omarchy`. Jei ji nurodo įkrovos programą, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atstatymas arba momentinės kopijos atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |
