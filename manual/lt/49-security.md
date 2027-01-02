# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _tikram darbui_ _tikrame pasaulyje_, kur nešiojamojo kompiuterio praradimas negali sukelti saugumo krizės. Iš karto, nieko jums nenustatant:

- **Dabartinis Omarchy ISO šifruoja jūsų sistemą ir failus.** Jis naudoja LUKS – standartinį Linux disko šifravimą. Jūsų disko slaptažodis apsaugo jūsų failus, jei kompiuteris pametamas arba pavogiamas. Senesni diegimai galėjo būti sukurti be šifravimo.
- **Ugniasienė įjungta.** Visas įeinantis srautas blokuojamas, išskyrus tą nedidelę dalį, kurios reikia namų tinklui. Žr. [ugniasienę](#the-firewall).
- **Saugumo pataisos atkeliauja greitai.** Arch, distribucija, kuria pagrįsta Omarchy, yra slenkančio leidimo distribucija, todėl bet kurios pažeidžiamybės pataisa prieinama vos tik ji supakuojama. Paleiskite `omarchy update` ir ją turėsite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusi šio skyriaus dalis – tai, ką galite keisti: jūsų slaptažodžiai, kada kompiuteris jų prašo, kaip perduoti kompiuterį kitam ir Secure Boot. Apie prisijungimą piršto atspaudu ir FIDO2 žr. [aparatinį autentifikavimą](38-hardware-authentication.md).

## Slaptažodžių keitimas

Šifruotas diegimas turi du slaptažodžius: vienas atrakina diską įkrovos metu, kitas skirtas prisijungimui ir `sudo`. Sąranka juos padaro vienodus, o _Atnaujinimas > Slaptažodis_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie lieka vienodi. Jis paprašo dabartinio disko slaptažodžio, paskui naujojo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį tokį patį.

- Kompiuteryje be disko šifravimo jis keičia tik jūsų prisijungimo slaptažodį.
- Jei keitimas nutrūksta, paleiskite _Atnaujinimas > Slaptažodis_ dar kartą. Jis paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį tokį patį.
- Norėdami pakeisti kito šifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## Bendras kompiuterio naudojimas

_Sąranka > Vartotojai > Pridėti_ suteikia kitam žmogui paskyrą jūsų kompiuteryje. Kiekvienas pasirenka savo slaptažodį, ir to slaptažodžio pakanka pasakyti, kas esate: įveskite savąjį, kai kompiuteris paleidžiamas, ir atsidarys jūsų darbalaukis, įveskite jų slaptažodį ir atsidarys jų darbalaukis. Prisijungimo ekranas veikia taip pat.

Norėdami pakeisti žmogų, užrakinkite ekraną ir leiskite tam žmogui įvesti savo slaptažodį. Jūsų darbalaukis lieka atidarytas už jų darbalaukio ir grįžta toks, kokį palikote, kai užrakinate jų ekraną ir įvedate savąjį. Žmonių piktograma dešiniajame viršutinės juostos gale rodo, kas prisijungęs, ir kiek vietos užima kiekvieno failai; pasirinkus ten žmogų, ekranas užrakinamas jums. Išjungimas arba paleidimas iš naujo įspėja jus, kai kas nors kitas vis dar prisijungęs.

- **Administratoriai** gali keisti sistemą ir pridėti arba šalinti žmones. **Standartiniai** vartotojai negali.
- Kiekvienas slaptažodis turi skirtis nuo visų kitų slaptažodžių. Administratorius gali nustatyti naują slaptažodį bet kam skiltyje _Sąranka > Vartotojai_. Standartiniai vartotojai savąjį keičia skiltyje _Atnaujinimas > Slaptažodis_, nebent kompiuteris šifruotas – tada tai daro administratorius.
- Šifruotame kompiuteryje kiekvieno žmogaus slaptažodis atrakina diską, todėl diskas yra tiek saugus, kiek silpniausias iš jų. Paskyros kasdieniame naudojime neleidžia žmonėms patekti į vienas kito failus, bet žmogus, galintis atrakinti diską ir mokantis tai daryti, gali perskaityti viską, kas jame yra, todėl dalykitės kompiuteriu su žmonėmis, kuriais pasitikite.
- Disko užraktas (toliau) veikia vienam žmogui. Pridėjus antrą, jis išsijungia kartu su savo atkūrimo raktu.
- Kai ką nors pašalinate, to žmogaus slaptažodis nustoja atrakinti diską. Galite pasilikti to žmogaus failus, kurie tada tampa jūsų.

## `sudo` be slaptažodžio

Kartais norite, kad `sudo` nustotų klausti, dažniausiai kai dirbtinio intelekto agentas už jus atlieka ilgą sistemos darbo atkarpą. _Sąranka > Saugumas > Sudo be slaptažodžio_ tai įjungia, ir tai lieka įjungta, taip pat po paleidimų iš naujo, kol patys neišjungsite. Įspėjimo piktograma, daugumoje temų raudona, visą tą laiką yra viršutinėje juostoje šalia kitų indikatorių. Spustelėkite ją arba paleiskite komandą dar kartą, kad išjungtumėte `sudo` be slaptažodžio. Iš terminalo tai yra `omarchy security passwordless sudo`.

Jei komanda praneša apie autorizavimo arba valymo klaidą, išspręskite ją prieš bandydami dar kartą: klaida nereiškia, kad `sudo` be slaptažodžio išjungtas.

Žiūrėkite į tai blaiviai: kol tai įjungta, viskas, kas veikia su jūsų vartotojo teisėmis, gali daryti viską kaip root, nebūdama paprašyta. Tai ir yra visa esmė, ir tai taip pat yra visa rizika.

## Disko užraktas

Kompiuteryje su TPM 2.0 saugumo lustu _Sąranka > Saugumas > Disko užraktas_ susieja jūsų šifruotą diską su šiuo kompiuteriu. Paleidimo metu vis tiek įvedate tą patį disko slaptažodį, bet jis veikia tik kartu su lustu, todėl žmogus, išėmęs diską arba jį nukopijavęs, negali jo atrakinti vien slaptažodžiu. Naujas diegimas paprastai įjungia tai pats, kai kompiuteris tai palaiko, bet palieka tai išjungta jūsų pačių paruoštame šifruotame diske.

Įjungus tai, gaunate atkūrimo raktą, nebent diskas tokį jau turi. Išsaugokite jį savo slaptažodžių tvarkyklėje: jis atrakina diską, jei lustas kada nors atstatomas arba pakeičiamas. Pasirinkite Disko užraktą dar kartą, kad jį išjungtumėte – tai turėtumėte padaryti prieš perkeldami diską į kitą kompiuterį arba keisdami pagrindinę plokštę. Terminale tą patį daro `omarchy security tpm`.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi paleisti, kai šalia nėra nieko, kas įvestų disko slaptažodį: nuotolinis kompiuteris, namų serveris arba kompiuteris, kurį perdavėte agentui. _Sąranka > Saugumas > Prisijungimas be slaptažodžio_ įdeda raktą, atrakinantį diską, į įkrovos atvaizdą, todėl kompiuteris įsikrauna tiesiai į jūsų darbalaukį. Pabudimas iš miego arba iš neveiklumo ekrano taip pat nustoja prašyti jūsų slaptažodžio, todėl jūsų prašoma tik tada, kai patys užrakinote ekraną. Tai lieka įjungta, su įspėjimo piktograma viršutinėje juostoje, kol spustelėsite tą piktogramą arba paleisite tai dar kartą, kad išjungtumėte, o tai pašalina raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo kompiuterio nuo žmogaus, kuris jį paima: raktas keliauja kartu su juo. Įjunkite tai tik tiek laiko, kiek jums to reikia. (Apie tokių kompiuterių diegimą be priežiūros žr. [diegimus be priežiūros](06-unattended-installs.md).)

## SSH raktai

Kiekvienas kompiuteris su TPM, saugumo lustu, įmontuotu į daugumą nešiojamųjų kompiuterių nuo 2016 m., gali turėti savo SSH raktą, susietą su tuo lustu. Niekas slapto niekada nekopijuojama tarp jūsų kompiuterių, o nešiojamojo kompiuterio praradimas reiškia vieno rakto pašalinimą. Paleiskite `omarchy security ssh key`, kad pamatytumėte šio kompiuterio viešąjį raktą. Pirmą kartą jis tokį sukuria.

Raktas veikia be slaptafrazės ar raginimo, o jo failas bet kuriame kitame kompiuteryje yra bevertis, todėl jo negalima nukopijuoti ir naudoti kitur. Programa, veikianti su jūsų teisėmis šiame kompiuteryje, vis tiek gali juo naudotis, kol veikia. TPM raktai yra ECDSA, o ne Ed25519, kuriuos priima ir GitHub, ir OpenSSH.

Kompiuteris be TPM, pavyzdžiui, Apple Silicon Mac, iš Omarchy rakto negauna. Atsineškite savąjį, su slaptafraze.

Norėdami naudoti raktą tarp savo kompiuterių, prisijunkite su `gh auth login`, kad SSH meniu atsirastų Paskelbti ir Atšaukti.

1. Kiekviename kompiuteryje pasirinkite _Sąranka > Saugumas > SSH > Paskelbti raktą GitHub_ arba paleiskite `omarchy security ssh publish`. Tai sukuria raktą, jei jo dar nėra, nukopijuoja jį ir atidaro GitHub puslapį jam pridėti. Pavadinkite jį kompiuterio pavadinimu, kad galėtumėte juos atskirti. Tai taip pat leidžia jums atlikti `git push` per SSH.
2. Kompiuteryje, prie kurio norite prisijungti, pasirinkite _Sąranka > Saugumas > SSH > Leisti prisijungimus_ ir pasirinkite paimti savo raktus iš GitHub.
3. Kai pridedate arba atjungiate kompiuterį, kompiuteriuose, prie kurių jungiatės, pasirinkite _Sąranka > Saugumas > SSH > Sinchronizuoti raktus iš GitHub_ (arba paleiskite `omarchy security ssh sync`). Tai prideda nuo to laiko paskelbtus raktus ir pašalina tuos, kuriuos ištrynėte iš GitHub. Rankiniu būdu pridėti raktai paliekami ramybėje. Kiekviena paskyra susiejama su jos GitHub paskyros ID, todėl, jei kas nors kitas kada nors perimtų jūsų vartotojo vardą, sinchronizavimas atsisako veikti, užuot įleidęs to žmogaus raktus. Pervadinę savo paskyrą, sinchronizuokite naują pavadinimą.

Norėdami atjungti kompiuterį arba atkirsti prarastąjį, pasirinkite _Sąranka > Saugumas > SSH > Atšaukti raktą GitHub_ (arba paleiskite `omarchy security ssh revoke`). Tai atidaro GitHub puslapį su jūsų raktais ir parodo šio kompiuterio piršto atspaudą, kad galėtumėte ištrinti tinkamą, paskui sinchronizuokite, kaip nurodyta 3 veiksme. Jei ištrinsite paskutinį raktą savo GitHub paskyroje, sinchronizavimas atsisako veikti, užuot jus užrakinęs, todėl pašalinkite jo `github:` eilutę iš `~/.ssh/authorized_keys` rankiniu būdu.

Jei kiekvienas sinchronizuotos paskyros raktas jau turi vietinių SSH apribojimų, sinchronizavimas įrašo jos GitHub paskyros ID į `# omarchy-ssh-sync` komentarą faile `~/.ssh/authorized_keys`. Pašalinkite tą komentarą, kad nustotumėte sinchronizuoti, išsaugodami apribotus raktus.

GitHub pašalina raktus, kurie su juo nebuvo naudoti metus. Kompiuteris, kuris jungiasi tik prie kitų jūsų kompiuterių, tokiu būdu iškris, o kitas sinchronizavimas pašalins jo prieigą.

## SSH agentas

Kompiuteryje su TPM Omarchy iš karto paleidžia SSH agentą: TPM agentą, kuriame laikomas šio kompiuterio raktas. Kiti raktai, kuriuos pridedate su `ssh-add`, patenka į paties OpenSSH agentą už jo, todėl vienas agentas aptarnauja abu, o rakto slaptafrazę įvedate kartą per prisijungimą.

Jei anksčiau nustatėte senesnį gcr agentą, Omarchy paliko jį ramybėje. Pasirinkite _Sąranka > Saugumas > SSH > Perjungti į TPM_, kad persikeltumėte, paskui atsijunkite ir vėl prisijunkite. Tai sukuria šio kompiuterio raktą, o jei `~/.ssh/config` siunčia ssh į gcr, nukreipia tą eilutę į TPM agentą ir išsaugo seną failą kaip `~/.ssh/config.bak`. Po kiekvieno prisijungimo paleiskite `ssh-add path/to/private-key`, kad atrakintumėte raktą, kurį gcr atrakindavo iš jūsų raktinės.

Jei SSH naudojate 1Password, jo `IdentityAgent` eilutė faile `~/.ssh/config` siunčia ssh pro šio kompiuterio raktą, ir `omarchy security ssh key` apie tai pasako. Pašalinkite tą eilutę, kad naudotumėte TPM raktą, arba palikite abu: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parodo, kaip leisti TPM agentui pasiekti ir 1Password raktus.

## Ugniasienė

Ugniasienė įjungta pagal numatytuosius nustatymus ir blokuoja visą įeinantį srautą, su keliomis išimtimis:

| Leidžiama įeinantiems | Kodėl |
| --- | --- |
| 53317 prievadas | [LocalSend](https://localsend.org/) failų bendrinimas |
| Daugiaadresis DNS (5353 prievadas) | Leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vienam kitą. Jis taip pat ten paskelbia jūsų kompiuterio pavadinimą. |
| Ping, DHCP ir UPnP aptikimas | Standartiniai UFW leidimai, įskaitant adreso gavimą iš maršruto parinktuvo |
| DNS užklausos iš Docker konteinerių | Priimama tik Docker tilto adresu (172.17.0.1), paties kompiuterio vardų serverio, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai užrakinti, nors galėtumėte tikėtis, kad jie atviri:

- **SSH išjungtas**, kol jo neįjungsite per _Sąranka > Saugumas > SSH > Leisti prisijungimus_, o tai autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su spartos ribojimu prieš grubios jėgos atakas). _Stabdyti prisijungimus_ tame pačiame meniu jį vėl išjungia.
- **Docker negali netyčia atidaryti prievadų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų atviri.

## Iš kur gaunama jūsų programinė įranga

Pagal numatytuosius nustatymus Omarchy remiasi tik paketais iš pačių Arch core/extra/multilib saugyklų (ARM kompiuteriuose – Arch Linux ARM) ir savo Omarchy paketų saugyklos. Integruotos naršyklės ir redaktoriaus diegimo programos taip pat naudoja šias saugyklas. Vis tiek galite įdiegti programinę įrangą iš AUR naudodami _Diegimas > AUR_.

Omarchy platinimo infrastruktūra (ISO, Omarchy paketai, Arch veidrodis) talpinama Cloudflare CDN, už jo DDoS apsaugos, kuri išlaiko ją prieinamą. Viskas pasirašyta, žr. [pasirašymo raktus](#signing-keys).

## Jau naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kam nors kitam, jums nereikia jo diegti iš naujo. Omarchy meniu paleiskite _Pašalinimas > Gamyklinis atstatymas_, įveskite `reset` patvirtinimui, įveskite disko šifravimo slaptažodį, jei prašoma, ir paleiskite iš naujo.

Tai ištrina kiekvieną vartotojo paskyrą ir viską, kas yra `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote nuo diegimo, ir išvalo kompiuterio tapatybę: tinklo ryšius, pagrindinio kompiuterio raktus ir visa kita. Tai, kas paleidžiama, yra pirmojo įkrovimo sąrankos vedlys, paruoštas naujam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis šifruotas.

Trys dalykai, kuriuos reikia žinoti iš anksto:

- Tai veikia atkuriant bazinę [momentinę kopiją](48-system-snapshots.md), kurią padaro diegimo programa, todėl tai prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO.
- Gamyklinis atstatymas nėra saugus ištrynimas. Nešifruotame diske jis ištrina jūsų failus, o šifruotame – pakeičia slaptažodį, iš naujo nešifruodamas to, kas ten buvo. Jei duomenys buvo jautrūs, prieš diegdami iš naujo ir perduodami kompiuterį naudokite disko gamintojo saugaus ištrynimo procedūrą.
- Jei įjungėte Secure Boot, [išjunkite jį](#turn-off-secure-boot) prieš atstatymą. Kompiuteris, kuris dėl Secure Boot buvo perkeltas į systemd-boot, grįžta prie savo pradinės įkrovos tvarkyklės, todėl jo kitas savininkas Secure Boot nustato nuo pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas yra pasirašytas, todėl galite patikrinti, ar tai, ką atsisiuntėte, yra tai, ką paskelbė Omarchy. Visų ISO parašų ir Omarchy saugyklos paketų viešasis raktas yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinkite openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` jis taip pat yra, ir taip bet koks būsimo rakto pakeitimas pasiekia jūsų kompiuterį.

Bet kurio ISO leidimo parašą galite rasti prie jo URL pridėję `.sig`, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO vietoj to prasideda `omarchy-cn`, pavyzdžiui, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį prieš paleidžiant patikrinti, ar įkrovos tvarkyklė (maža programa, kuri paleidžia Omarchy) ir branduolys yra pasirašyti, todėl įkrovos metu negali įsikrauti niekas suklastota. Kasdieniam naudojimui jums to nereikia, bet kai kuriems žaidimams reikia, pavyzdžiui, [Fortnite](23-gaming.md#fortnite).

Tai veikia daugumoje Intel ir AMD kompiuterių ir UEFI ARM64 kompiuteriuose su TPM 2.0, ARM SMMU ir pasirašytu ARM64 branduoliu (`linux-omarchy-efi-signed`, pavyzdžiui, palaikomuose Snapdragon nešiojamuosiuose kompiuteriuose). Tai neprieinama Mac kompiuteriuose, Raspberry Pi, Steam Deck ar ARM kompiuteriuose be TPM 2.0 arba UEFI Secure Boot raktų valdymo.

Lengviausias būdas tai nustatyti – _Sąranka > Saugumas > Secure Boot_ Omarchy meniu (`Super + Space`), kuris veda jus per sąranką ir vėl atsidaro po kiekvieno paleidimo iš naujo. Jei to meniu elemento nėra, Secure Boot šiame diegime neprieinamas. Toliau pateikti veiksmai yra tas pats, atliekamas rankiniu būdu. MSI plokštėse taip pat patikrinkite programinės aparatinės įrangos išankstinį nustatymą [Secure Boot įjungimo](#turn-on-secure-boot) 4 veiksme.

Keletas veiksmų atliekama jūsų UEFI nustatymuose, programinės aparatinės įrangos sąrankos ekrane, kuris anksčiau vadinosi BIOS. `systemctl reboot --firmware-setup` paleidžia tiesiai į jį.

### Prieš pradedant

Žinokite, ko atsisakote:

- Užmigdymas neveikia, kol įjungtas Secure Boot.
- Kai kurių senesnių momentinių kopijų negalima atkurti.

Paskui patikrinkite kiekvieną iš šių dalykų:

- **Windows su BitLocker?** [Sustabdykite BitLocker](#windows-and-bitlocker) prieš keisdami ką nors savo UEFI nustatymuose.
- **Atnaujinta?** Paleiskite `omarchy update` ir paleiskite iš naujo, jei to prašoma.
- **TPM 2.0 ir IOMMU įjungti?** Savo UEFI nustatymuose įjunkite **TPM 2.0**, saugumo lustą savo kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM), ir **IOMMU**, kuris aptveria, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi tai leisti. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blades, to neleidžia ir kol kas negali naudoti Secure Boot.
- **Vis dar naudojate Limine su MBR disku?** Prieš Omarchy galint perjungti į systemd-boot dėl Secure Boot, diskas, kuriame yra jūsų EFI sistemos skaidinys, turi naudoti GPT. Perjungimas sustoja prieš atlikdamas pakeitimus, jei randa MBR (`dos`).
- **Kuri įkrovos tvarkyklė?** Paleiskite `omarchy boot backend`. Jei jis sako `limine`, turite naudoti meniu, o ne toliau pateiktus veiksmus, nes jis pirmiausia perkelia jūsų kompiuterį į systemd-boot, įkrovos tvarkyklę, kurios reikia Secure Boot. Tai užima du paleidimus iš naujo ir negali būti atšaukta. Perkėlimas ištrina jūsų senesnes momentines kopijas, o Windows gali iškristi iš įkrovos meniu, todėl prieš pradėdami įsitikinkite, kad paties kompiuterio įkrovos meniu gali paleisti Windows.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris paruoštas.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei jis nieko nespausdina, esate pasiruošę. Jei jis praneša apie problemą, pašalinkite ją (žr. [trikčių šalinimą](#troubleshooting)) ir paleiskite patikrinimą dar kartą.

2. Jei jau nustatėte Omarchy Secure Boot ir išsaugojote jo raktus arba tvarkote savo raktus su `sbctl`, pereikite prie 3 veiksmo. Jei pasikliaunate kitais pasirinktiniais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tvarko tuos raktus. Jų pakeitimas gali sustabdyti kitos operacinės sistemos įkrovą. Priešingu atveju paleiskite iš naujo į savo UEFI nustatymus su `systemctl reboot --firmware-setup` ir atlikite toliau pateiktus savo programinei aparatinei įrangai skirtus veiksmus, kad įeitumėte į Setup Mode. Išsaugokite galutinius pakeitimus ir paleiskite Omarchy.

3. Grįžę į Omarchy, įrašykite Secure Boot raktus:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 kompiuteryje paleiskite tiesiai į UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Enabled** prieš paleisdami Omarchy. Pirmojo įkrovimo metu iš karto po **Clear All Secure Boot Keys** HP programinė aparatinė įranga gali vieną kartą ištrinti naujai įrašytus raktus (net įeinant į UEFI tiesiogiai); jei UEFI vis tiek rodo **Platform Key: Not Enrolled**, išeikite neišsaugodami, įrašykite dar kartą, paskui įjunkite **Secure Boot** UEFI. Kituose modeliuose paleiskite įprastai.

4. Dauguma kompiuterių po to Secure Boot įjungia patys. Jei jūsiškis ne, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

   MSI plokštėse, jei jūsų UEFI nustatymuose yra parinktis **Secure Boot Preset**, įsitikinkite, kad ji nustatyta į **Maximum Security**, net jei Secure Boot įsijungė automatiškai. Padarykite tai prieš atnaujindami BitLocker, jei jį sustabdėte. Išankstinis nustatymas **Hardware/OS Compatibility** gali leisti įkrovos komponentus, kurie neišlaiko parašo patikrinimų.

5. Patikrinkite, ar tai veikia. Kiekvienoje eilutėje turėtų būti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei sustabdėte BitLocker, paleiskite Windows ir [įjunkite jį atgal](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Naudokite savo programinei aparatinei įrangai skirtus veiksmus, kad įeitumėte į Setup Mode. Kitų gamintojų atveju pasirinkite parinktį, kuri išvalo **visus** Secure Boot raktus. **Restore Factory Keys** rinkitės tik tada, kai tie veiksmai to reikalauja. Venkite **Reset All Keys** ir **Reset BIOS Defaults**. Meniu pavadinimai skiriasi tarp modelių, todėl patikrinkite savo kompiuterio vadovą, jei nerandate parinkties.

| Gamintojas | Kur tai rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, paskui **Delete All Keys**. Palikite Custom Mode įjungtą. Modeliuose su InsydeH2O _Security_ meniu (pavyzdžiui, XPS 13 DX13260) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, paskui skiltyje _Expert Key Management_ įjunkite **Custom Mode** ir nustatykite **Delete all Keys** į **YES**; priimkite bet kokį patvirtinimo kodą, parodytą paleidžiant iš naujo. Žr. [trikčių šalinimą](#troubleshooting). Jei po to paleidimo metu ekranas lieka juodas staliniame kompiuteryje su vaizdo plokšte, prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** neišvalo jų visų. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, paskui _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, paskui _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, paskui _Key Management > Reset to Setup Mode_. Atsakykite ne, jei siūloma **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, paskui _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (arba _Boot Options_ OmniBook kompiuteryje): **Clear All Secure Boot Keys**, paskui patvirtinkite, kai paleidžiate iš naujo. |
| **Framework** | _Security > Secure Boot > PK Options_: ištrinkite tik **Platform Key (PK)**. Trindami PK palikite **Enforce Secure Boot** tokį, koks jis yra. Venkite **Erase all Secure Boot Settings**, kuris paveiktoje programinėje aparatinėje įrangoje gali paslėpti Secure Boot būseną nuo Linux. Jei jau ištrynėte raktus, išjunkite **Enforce Secure Boot**, pasirinkite **Restore Secure Boot to Factory Settings**, paskui išsaugokite ir vieną kartą paleiskite Omarchy. Grįžkite į programinę aparatinę įrangą, kad ištrintumėte PK, ir palikite **Enforce Secure Boot** išjungtą, kol Omarchy įrašys savo raktus. Įrašę ir paleidę iš naujo, vėl įjunkite **Enforce Secure Boot** UEFI, jei Secure Boot lieka išjungtas. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas, ir jis gali pareikalauti savo atkūrimo rakto, kai pasikeičia įkrovos sąranka. Todėl, jei taip pat naudojate Windows su BitLocker, sustabdykite jį, kol nustatote Secure Boot. (Sustabdymo čia pakanka. Omarchy diegimas šalia Windows yra kitoks: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Paskui, prieš keisdami bet kokius UEFI nustatymus, atidarykite terminalą kaip administratorius sistemoje Windows ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš paties kompiuterio įkrovos meniu ir paleiskite tai administratoriaus terminale.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot išjungimas

1. Jei naudojate Windows su BitLocker, [pirmiausia jį sustabdykite](#windows-and-bitlocker).
2. Paleiskite iš naujo į savo UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Disabled**.
3. Grįžę į Omarchy, paleiskite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jei sustabdėte BitLocker, paleiskite Windows ir [įjunkite jį atgal](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Pataisymas |
|---|---|
| Patikrinimas mini DKMS modulius | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris susikūrė pats, o Secure Boot negali jų įkrauti. Pašalinkite jo įvardytą `-dkms` paketą ir jo likusį aplanką `/var/lib/dkms` arba pakeiskite jį pasirašyta Omarchy versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoj `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Savo UEFI nustatymuose įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM). Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU neprieinamas | Savo UEFI nustatymuose įjunkite **Intel VT-d** arba **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir paleiskite iš naujo. |
| `immutable` rakto klaida įrašymo metu | Esamas programinės aparatinės įrangos raktas gali blokuoti įrašymą. Jei nustatote su naujais raktais, vadovaukitės [savo programinės aparatinės įrangos instrukcijomis](#clearing-secure-boot-keys), kad įeitumėte į Setup Mode. |
| Sąranka vis prašo išvalyti raktus arba UEFI siūlo tik **Audit Mode** | Paveiktoje Dell programinėje aparatinėje įrangoje išvalykite visus Secure Boot raktus ir UEFI pasirinkite **Audit Mode**. XPS 13 DX13260 InsydeH2O programinėje aparatinėje įrangoje (skirtukas _Security_) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, paskui skiltyje _Expert Key Management_ nustatykite **Custom Mode** į **Enabled** ir **Delete all Keys** į **YES** bei priimkite patvirtinimo kodą, parodytą paleidžiant iš naujo. Secure Boot vykdymas lieka išjungtas, kol programinė aparatinė įranga yra Audit Mode. Paleiskite Omarchy ir atidarykite _Sąranka > Saugumas > Secure Boot_. Pasirinkite **Re-enroll Secure Boot keys**, jei siūloma, paskui patvirtinkite **Enable Secure Boot now?** ir vadovaukitės vedlio paleidimo iš naujo instrukcijomis. |
| `SecureBoot=0` po paleidimo iš naujo | Savo UEFI nustatymuose įjunkite **Secure Boot**. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy įkrovos failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, išvardytam eilutėje `sbctl tracking`. Jei klaida įvardija branduolį, įdiekite jį iš naujo su `sudo pacman -S linux-omarchy`. Jei ji įvardija įkrovos programą, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Paskui paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atstatymas arba momentinės kopijos atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |
