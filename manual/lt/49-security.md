# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti atlikti _Tikrą Darbą_ _Tikrame Pasaulyje_, kur nešiojamojo kompiuterio praradimas negali virsti saugumo krize. Iš karto, nieko jums nenustatant:

- **Dabartinis Omarchy ISO šifruoja jūsų sistemą ir failus.** Jis naudoja LUKS, standartinį Linux disko šifravimą. Jūsų disko slaptažodis saugo jūsų failus, jei jūsų kompiuteris pametamas arba pavagiamas. Senesni diegimai galėjo būti nustatyti be šifravimo.
- **Užkarda įjungta.** Visas įeinantis srautas blokuojamas, išskyrus tą nedidelę dalį, kurios reikia namų tinklui. Žr. [užkardą](#the-firewall).
- **Saugumo pataisymai pasirodo greitai.** Arch, distribucija, kuria pagrįsta Omarchy, yra nuolat atnaujinama distribucija, todėl bet kurio pažeidžiamumo pataisymas pasiekiamas vos tik jis supakuojamas. Paleiskite `omarchy update` ir jį turėsite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusi šio skyriaus dalis yra apie tai, ką galite keisti: savo slaptažodžius, kada kompiuteris jų prašo, kaip perduoti kompiuterį kitam ir Secure Boot. Apie prisijungimą piršto atspaudu ir FIDO2 žr. [aparatinės įrangos autentifikavimą](38-hardware-authentication.md).

## Slaptažodžių keitimas

Užšifruotas diegimas turi du slaptažodžius: vienas atrakina diską įkrovos metu, kitas skirtas prisijungimui ir `sudo`. Sąranka juos padaro vienodus, o _Update > Password_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie lieka vienodi. Jis paprašo dabartinio disko slaptažodžio, tada naujojo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį, kad jis sutaptų.

- Kompiuteryje be disko šifravimo jis keičia tik jūsų prisijungimo slaptažodį.
- Jei keitimas nutrūksta, vėl paleiskite _Update > Password_. Jis paprašo slaptažodžio, kuris dabar atrakina diską, užbaigia keitimą ir nustato jūsų prisijungimo slaptažodį tokį pat.
- Norėdami pakeisti kito užšifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų prašyti slaptažodžio, dažniausiai kai AI agentas už jus atlieka ilgą sistemos darbo atkarpą. _Setup > Security > Passwordless Sudo_ tai įjungia, ir tai lieka įjungta, taip pat ir po perkrovimų, kol tai išjungsite. Visą tą laiką viršutinėje juostoje šalia kitų indikatorių yra raudona įspėjimo piktograma. Spustelėkite ją arba vėl paleiskite komandą, kad išjungtumėte sudo be slaptažodžio. Iš terminalo tai yra `omarchy security passwordless sudo`.

Jei komanda praneša apie autorizacijos arba valymo klaidą, pašalinkite ją prieš bandydami dar kartą: klaida nereiškia, kad sudo be slaptažodžio yra išjungtas.

Į šį dalyką žiūrėkite blaiviai: kol tai įjungta, viskas, kas veikia jūsų naudotojo teisėmis, gali daryti bet ką kaip root, ir niekas neprašys leidimo. Tai yra visa esmė, ir tai taip pat yra visa rizika.

## Disko užraktas

Kompiuteryje su TPM 2.0 saugumo lustu _Setup > Security > Disk Lock_ susieja jūsų užšifruotą diską su šiuo kompiuteriu. Paleidimo metu vis tiek įvedate tą patį disko slaptažodį, bet jis veikia tik kartu su lustu, todėl asmuo, kuris išima diską arba jį nukopijuoja, negali jo atidaryti vien su slaptažodžiu. Naujas diegimas paprastai tai įjungia savaime, kai kompiuteris tai palaiko, bet palieka tai išjungtą užšifruotame diske, kurį paruošėte patys.

Tai įjungus gaunate atkūrimo raktą, nebent diskas tokį jau turi. Išsaugokite jį savo slaptažodžių tvarkytuvėje: jis atidaro diską, jei lustas kada nors būtų nustatytas iš naujo arba pakeistas. Vėl pasirinkite Disk Lock, kad tai išjungtumėte, ir tai turėtumėte padaryti prieš perkeldami diską į kitą kompiuterį arba keisdami pagrindinę plokštę. Terminale tą patį daro `omarchy security tpm`.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi paleisti, kai šalia nėra nieko, kas įvestų disko slaptažodį: nuotolinis kompiuteris, namų serveris arba toks, kurį perdavėte agentui. _Setup > Security > Passwordless Login_ įdeda raktą, kuris atrakina diską, į įkrovos atvaizdą, todėl kompiuteris įsikrauna tiesiai į jūsų darbalaukį. Pabudus iš miego taip pat nebeprašoma jūsų slaptažodžio. Tai lieka įjungta, su raudona įspėjimo piktograma viršutinėje juostoje, kol spustelėsite tą piktogramą arba vėl tai paleisite, kad išjungtumėte, o tai pašalina raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo kompiuterio nuo asmens, kuris jį paima: raktas keliauja kartu su juo. Įjunkite tai tik tiek laiko, kiek jums to reikia. (Apie tokių kompiuterių diegimą be priežiūros žr. [diegimus be priežiūros](06-unattended-installs.md).)

## SSH raktai

Kiekvienas kompiuteris su TPM, saugumo lustu, įmontuotu į daugumą nešiojamųjų kompiuterių nuo 2016 m., gali turėti savo SSH raktą, susietą su tuo lustu. Niekas slapto niekada nekopijuojama tarp jūsų kompiuterių, o nešiojamojo kompiuterio praradimas reiškia vieno rakto pašalinimą. Paleiskite `omarchy security ssh key`, kad pamatytumėte šio kompiuterio viešąjį raktą. Pirmą kartą jis tokį sukuria.

Raktas veikia be slaptafrazės ir be raginimo, o jo failas yra bevertis bet kuriame kitame kompiuteryje, todėl jo negalima nukopijuoti ir naudoti kitur. Programa, veikianti jūsų teisėmis šiame kompiuteryje, vis tiek gali jį naudoti, kol ji veikia. TPM raktai yra ECDSA, o ne Ed25519, ir juos priima tiek GitHub, tiek OpenSSH.

Kompiuteris be TPM, pavyzdžiui, Apple Silicon Mac, iš Omarchy rakto negauna. Atsineškite savo, su slaptafraze.

Norėdami naudoti raktą tarp savo kompiuterių, prisijunkite su `gh auth login`, kad SSH meniu atsirastų Publish ir Revoke.

1. Kiekviename kompiuteryje pasirinkite _Setup > Security > SSH > Publish SSH Key to GitHub_ arba paleiskite `omarchy security ssh publish`. Tai sukuria raktą, jei tokio dar nėra, jį nukopijuoja ir atidaro GitHub puslapį, skirtą jam pridėti. Pavadinkite jį kompiuterio vardu, kad galėtumėte juos atskirti. Tai taip pat leidžia jums atlikti `git push` per SSH.
2. Kompiuteryje, prie kurio norite prisijungti, pasirinkite _Setup > Security > SSH > Allow SSH Logins_ ir pasirinkite gauti savo raktus iš GitHub.
3. Kai pridedate arba nustojate naudoti kompiuterį, kompiuteriuose, prie kurių jungiatės, pasirinkite _Setup > Security > SSH > Sync SSH Keys from GitHub_ (arba paleiskite `omarchy security ssh sync`). Tai prideda nuo to laiko paskelbtus raktus ir pašalina tuos, kuriuos ištrynėte iš GitHub. Raktai, kuriuos pridėjote rankiniu būdu, paliekami ramybėje. Kiekviena paskyra yra prisegta prie savo GitHub paskyros ID, todėl jei kas nors kitas kada nors perimtų jūsų naudotojo vardą, sinchronizavimas atsisakys veikti, užuot įleidęs jų raktus. Pervadinę savo paskyrą, sinchronizuokite naują vardą.

Norėdami nustoti naudoti kompiuterį arba atkirsti tą, kurį pametėte, pasirinkite _Setup > Security > SSH > Revoke SSH Key on GitHub_ (arba paleiskite `omarchy security ssh revoke`). Tai atidaro GitHub puslapį su jūsų raktais ir parodo šio kompiuterio piršto atspaudą, kad galėtumėte ištrinti tinkamą, o tada sinchronizuokite, kaip nurodyta 3 veiksme. Jei ištrinsite paskutinį raktą savo GitHub paskyroje, sinchronizavimas atsisakys veikti, užuot jus užrakinęs lauke, todėl rankiniu būdu pašalinkite jo `github:` eilutę iš `~/.ssh/authorized_keys`.

Jei kiekvienas raktas sinchronizuotoje paskyroje jau turi vietinių SSH apribojimų, sinchronizavimas įrašo jos GitHub paskyros ID į `# omarchy-ssh-sync` komentarą faile `~/.ssh/authorized_keys`. Pašalinkite tą komentarą, kad sustabdytumėte sinchronizavimą, bet pasiliktumėte savo apribotus raktus.

GitHub pašalina raktus, kurie su juo nebuvo naudoti metus. Kompiuteris, kuris jungiasi tik prie kitų jūsų kompiuterių, tokiu būdu atkris, o kitas sinchronizavimas pašalins jo prieigą.

## SSH agentas

Kompiuteryje su TPM Omarchy iš karto paleidžia SSH agentą: TPM agentą, kuris saugo šio kompiuterio raktą. Kiti raktai, kuriuos pridedate su `ssh-add`, patenka į už jo esantį paties OpenSSH agentą, todėl vienas agentas aptarnauja abu, o rakto slaptafrazę įvedate kartą per prisijungimą.

Jei anksčiau nustatėte senesnį gcr agentą, Omarchy jį paliko ramybėje. Pasirinkite _Setup > Security > SSH > Switch SSH to TPM_, kad persikeltumėte, tada atsijunkite ir vėl prisijunkite. Tai sukuria šio kompiuterio raktą, o jei `~/.ssh/config` siunčia ssh į gcr, tai nukreipia tą eilutę į TPM agentą ir išsaugo seną failą kaip `~/.ssh/config.bak`. Po kiekvieno prisijungimo paleiskite `ssh-add path/to/private-key`, kad atrakintumėte raktą, kurį gcr atrakindavo iš jūsų raktinės.

Jei SSH naudojate 1Password, jo `IdentityAgent` eilutė faile `~/.ssh/config` siunčia ssh pro šio kompiuterio raktą, ir `omarchy security ssh key` apie tai praneša. Pašalinkite tą eilutę, kad naudotumėte TPM raktą, arba pasilikite abu: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parodo, kaip leisti TPM agentui pasiekti ir 1Password raktus.

## Užkarda

Užkarda pagal numatytuosius nustatymus yra įjungta ir blokuoja visą įeinantį srautą, su keliomis išimtimis:

| Leidžiama įeiti | Kodėl |
| --- | --- |
| 53317 prievadas | [LocalSend](https://localsend.org/) failų bendrinimas |
| Multicast DNS (5353 prievadas) | Leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vienas kitą. Tai taip pat ten skelbia jūsų kompiuterio vardą. |
| Ping, DHCP ir UPnP aptikimas | Standartiniai UFW leidimai, įskaitant adreso gavimą iš jūsų maršrutizatoriaus |
| DNS užklausos iš Docker konteinerių | Priimamos tik Docker tilto adresu (172.17.0.1), paties kompiuterio vardų serverio, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai yra užrakinti, nors galėtumėte tikėtis, kad jie atviri:

- **SSH yra išjungtas**, kol jo neįjungsite per _Setup > Security > SSH > Allow SSH Logins_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su greičio ribojimu nuo grubios jėgos atakų). _Stop SSH Logins_ tame pačiame meniu jį vėl išjungia.
- **Docker negali netyčia atidaryti prievadų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų atskleisti.

## Iš kur gaunama jūsų programinė įranga

Pagal numatytuosius nustatymus Omarchy remiasi tik paketais iš paties Arch core/extra/multilib saugyklų (ARM kompiuteriuose – Arch Linux ARM) ir savo Omarchy Package Repository. Galite įdiegti programinę įrangą iš AUR, bet bazinis diegimas to nedaro. Tik keli pasirenkami diegimai, pavyzdžiui, trečiųjų šalių naršyklės, gaunami iš AUR.

Omarchy platinimo infrastruktūra (ISO, Omarchy paketai, Arch veidrodis) yra talpinama Cloudflare CDN, už jos DDoS apsaugos, kuri palaiko jos pasiekiamumą. Viskas yra pasirašyta, žr. [pasirašymo raktus](#signing-keys).

## Jau naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kam nors kitam, jums nereikia jo diegti iš naujo. Omarchy meniu paleiskite _Remove > Factory Reset_, įveskite `reset` patvirtinimui, įveskite savo disko šifravimo slaptažodį, jei prašoma, ir perkraukite.

Tai išvalo kiekvieną naudotojo paskyrą ir viską, kas yra `/home`, išmeta visus paketus ir sistemos pakeitimus, kuriuos padarėte nuo diegimo, ir išvalo kompiuterio tapatybę: tinklo ryšius, pagrindinio kompiuterio raktus ir visa kita. Tai, kas pasileidžia, yra sąrankos vedlys iš pirmosios įkrovos, paruoštas naujam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis užšifruotas.

Trys dalykai, kuriuos reikia žinoti iš anksto:

- Tai veikia atkuriant bazinę [momentinę kopiją](48-system-snapshots.md), kurią padaro diegimo programa, todėl tai pasiekiama tik kompiuteriuose, įdiegtuose iš Omarchy ISO.
- Gamyklinis nustatymas iš naujo nėra saugus ištrynimas. Neužšifruotame diske jis ištrina jūsų failus, o užšifruotame pakeičia slaptažodį iš naujo nešifruodamas to, kas ten buvo. Jei duomenys buvo jautrūs, prieš diegdami iš naujo ir perduodami kompiuterį naudokite disko gamintojo saugaus ištrynimo procedūrą.
- Jei įjungėte Secure Boot, prieš nustatymą iš naujo [jį išjunkite](#turn-off-secure-boot). Kompiuteris, kuris dėl Secure Boot buvo perkeltas į systemd-boot, grįžta prie savo pradinės įkrovos tvarkyklės, todėl kitas jo savininkas nustato Secure Boot nuo pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas yra pasirašytas, todėl galite patikrinti, kad tai, ką atsisiuntėte, yra tai, ką paskelbė Omarchy. Viešasis raktas visiems ISO parašams ir Omarchy saugyklos paketams yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinkite openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` jis taip pat yra, ir taip bet koks būsimo rakto pakeitimas pasiekia jūsų kompiuterį.

Bet kurio ISO leidimo parašą galite rasti pridėję `.sig` prie jo URL, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO vietoj to prasideda `omarchy-cn`, pavyzdžiui, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį patikrinti, kad įkrovos tvarkyklė (maža programa, kuri paleidžia Omarchy) ir branduolys yra pasirašyti, prieš juos paleidžiant, todėl įkrovos metu negali įsikelti niekas, kas buvo pakeista. Kasdieniam naudojimui jums to nereikia, bet kai kuriems žaidimams reikia, pavyzdžiui, [Fortnite](23-gaming.md#fortnite).

Tai veikia daugumoje Intel ir AMD kompiuterių ir UEFI ARM64 kompiuteriuose su TPM 2.0, ARM SMMU ir pasirašytu ARM64 branduoliu (`linux-omarchy-efi-signed`, pavyzdžiui, palaikomuose Snapdragon nešiojamuosiuose kompiuteriuose). Tai nepasiekiama Mac kompiuteriuose, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 arba ARM kompiuteriuose be TPM 2.0 arba UEFI Secure Boot raktų valdymo. ZBook reikia miego režimo apėjimo sprendimo, kuris konfliktuoja su Secure Boot.

Lengviausias būdas tai nustatyti yra _Setup > Security > Secure Boot_ Omarchy meniu (`Super + Space`), kuris veda jus per sąranką ir vėl atsidaro po kiekvieno perkrovimo. Jei to meniu elemento nėra, Secure Boot šiame diegime nepasiekiamas. Toliau pateikti veiksmai yra tas pats dalykas, atliekamas rankiniu būdu. MSI plokštėse taip pat patikrinkite mikroprogramos išankstinį nustatymą 4 veiksme skyriuje [Secure Boot įjungimas](#turn-on-secure-boot).

Keli veiksmai atliekami jūsų UEFI nustatymuose, mikroprogramos sąrankos ekrane, kuris anksčiau buvo vadinamas BIOS. `systemctl reboot --firmware-setup` perkrauna tiesiai į jį.

### Prieš pradedant

Žinokite, ko atsisakote:

- Hibernacija neveikia, kol Secure Boot įjungtas.
- Kai kurių senesnių momentinių kopijų negalima atkurti.

Tada patikrinkite kiekvieną iš šių dalykų:

- **Windows su BitLocker?** Prieš keisdami ką nors savo UEFI nustatymuose, [sustabdykite BitLocker](#windows-and-bitlocker).
- **Atnaujinta?** Paleiskite `omarchy update` ir perkraukite, jei to prašoma.
- **TPM 2.0 ir IOMMU įjungti?** Savo UEFI nustatymuose įjunkite **TPM 2.0**, saugumo lustą jūsų kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM), ir **IOMMU**, kuris atitveria, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi jums tai leisti. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blades, to neleidžia ir dar negali naudoti Secure Boot.
- **Vis dar naudojate Limine su MBR disku?** Prieš Omarchy galėdama perjungti į systemd-boot dėl Secure Boot, diskas, kuriame yra jūsų EFI sistemos skaidinys, turi naudoti GPT. Perjungimas sustoja prieš atlikdamas pakeitimus, jei randa MBR (`dos`).
- **Kuri įkrovos tvarkyklė?** Paleiskite `omarchy boot backend`. Jei jis sako `limine`, turite naudoti meniu, o ne toliau pateiktus veiksmus, nes jis pirmiausia perkelia jūsų kompiuterį į systemd-boot, įkrovos tvarkyklę, kurios reikia Secure Boot. Tam reikia dviejų perkrovimų ir to negalima atšaukti. Perkėlimas ištrina jūsų senesnes momentines kopijas, o Windows gali iškristi iš įkrovos meniu, todėl prieš pradėdami įsitikinkite, kad jūsų kompiuterio paties įkrovos meniu gali paleisti Windows.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris paruoštas.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei jis nieko nespausdina, esate pasiruošę. Jei jis praneša apie problemą, ją pašalinkite (žr. [Trikčių šalinimą](#troubleshooting)) ir vėl paleiskite patikrinimą.

2. Jei jau nustatėte Omarchy Secure Boot ir pasilikote jo raktus arba valdote savo raktus su `sbctl`, praleiskite ir eikite prie 3 veiksmo. Jei remiatės kitais tinkintais Secure Boot raktais, sustokite čia ir pasitarkite su asmeniu, kuris valdo tuos raktus. Jų išvalymas gali sustabdyti kitos operacinės sistemos įkrovą. Priešingu atveju perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup`, išvalykite visus Secure Boot raktus, kaip parodyta toliau pateiktoje lentelėje, tada išsaugokite ir išeikite.

3. Vėl Omarchy sistemoje įregistruokite Secure Boot raktus:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 kompiuteryje perkraukite tiesiai į UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Enabled** prieš įkraudami Omarchy. Pirmosios įkrovos metu iš karto po **Clear All Secure Boot Keys** HP mikroprograma gali vieną kartą ištrinti naujai įregistruotus raktus (net kai į UEFI patenkama tiesiogiai); jei UEFI vis tiek rodo **Platform Key: Not Enrolled**, išeikite neišsaugodami, dar kartą įregistruokite, tada įjunkite **Secure Boot** UEFI. Kituose modeliuose perkraukite įprastai.

4. Dauguma kompiuterių po to Secure Boot įjungia savaime. Jei jūsų to nepadaro, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

   MSI plokštėse, jei jūsų UEFI nustatymuose yra parinktis **Secure Boot Preset**, įsitikinkite, kad ji nustatyta į **Maximum Security**, net jei Secure Boot įsijungė automatiškai. Padarykite tai prieš atnaujindami BitLocker, jei jį sustabdėte. **Hardware/OS Compatibility** išankstinis nustatymas gali leisti įkrovos komponentus, kurie nepraeina parašo patikrinimų.

5. Patikrinkite, kad tai veikia. Kiekviena eilutė turi rašyti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei sustabdėte BitLocker, įkraukite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Pasirinkite parinktį, kuri išvalo **visus** raktus. Nesirinkite **Restore Factory Keys**, **Reset All Keys** arba **Reset BIOS Defaults**. Meniu pavadinimai skirtinguose modeliuose skiriasi, todėl, jei nerandate, patikrinkite savo kompiuterio vadovą.

| Prekės ženklas | Kur tai rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Modeliuose su InsydeH2O _Security_ meniu (pavyzdžiui, XPS 13 DX13260) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ įjunkite **Custom Mode** ir nustatykite **Delete all Keys** į **YES**; priimkite bet kokį patvirtinimo kodą, parodytą perkrovimo metu. Žr. [Trikčių šalinimą](#troubleshooting). Jei po to paleidimo metu ekranas lieka juodas staliniame kompiuteryje su vaizdo plokšte, vietoj to prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** neišvalo jų visų. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei siūloma **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (arba _Boot Options_ OmniBook kompiuteryje): **Clear All Secure Boot Keys**, tada patvirtinkite, kai perkrausite. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Palikite **Enforce Secure Boot** įjungtą. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas, ir jis gali reikalauti savo atkūrimo rakto, kai pasikeičia įkrovos sąranka. Todėl, jei taip pat naudojate Windows su BitLocker, sustabdykite jį, kol nustatote Secure Boot. (Čia pakanka sustabdyti. Omarchy diegimas šalia Windows yra kitoks: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Tada, prieš keisdami bet kokius UEFI nustatymus, atidarykite terminalą kaip administratorius Windows sistemoje ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio paties įkrovos meniu ir paleiskite tai administratoriaus terminale.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot išjungimas

1. Jei naudojate Windows su BitLocker, pirmiausia [jį sustabdykite](#windows-and-bitlocker).
2. Perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Disabled**.
3. Vėl Omarchy sistemoje paleiskite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jei sustabdėte BitLocker, įkraukite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Pataisymas |
|---|---|
| Patikrinime minimi DKMS moduliai | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris susikūrė pats, ir Secure Boot negali jų įkelti. Pašalinkite `-dkms` paketą, kurį jis įvardija, ir jo likusį aplanką `/var/lib/dkms`, arba pakeiskite jį pasirašyta Omarchy versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoj `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM) savo UEFI nustatymuose. Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU nepasiekiamas | Įjunkite **Intel VT-d** arba **AMD-Vi** savo UEFI nustatymuose. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir perkraukite. |
| `immutable` rakto klaida registruojant | Jūsų mikroprograma galėjo išvalyti tik vieną raktą. Jei nustatote su naujais raktais, naudokite parinktį, kuri išvalo **visus** Secure Boot raktus. |
| Sąranka vis prašo išvalyti raktus arba UEFI siūlo tik **Audit Mode** | Paveiktoje Dell mikroprogramoje išvalykite visus Secure Boot raktus ir pasirinkite **Audit Mode** UEFI. XPS 13 DX13260 InsydeH2O mikroprogramoje (_Security_ skirtuke) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ nustatykite **Custom Mode** į **Enabled** ir **Delete all Keys** į **YES** ir priimkite patvirtinimo kodą, parodytą perkrovimo metu. Secure Boot vykdymas lieka išjungtas, kol mikroprograma yra Audit Mode režime. Įkraukite Omarchy ir atidarykite _Setup > Security > Secure Boot_. Pasirinkite **Re-enroll Secure Boot keys**, jei siūloma, tada patvirtinkite **Enable Secure Boot now?** ir vykdykite vedlio perkrovimo instrukcijas. |
| `SecureBoot=0` po perkrovimo | Įjunkite **Secure Boot** savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy įkrovos failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, nurodytam `sbctl tracking` eilutėje. Jei klaida įvardija branduolį, įdiekite jį iš naujo su `sudo pacman -S linux-omarchy`. Jei ji įvardija įkrovos programą, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis nustatymas iš naujo arba momentinės kopijos atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |
