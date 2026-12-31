# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti atlikdami _Tikrą Darbą_ _Tikrame Pasaulyje_, kur nešiojamojo kompiuterio praradimas negali virsti saugumo krize. Iš karto, be jokio nustatymo jūsų pusėje:

- **Dabartinis Omarchy ISO šifruoja jūsų sistemą ir failus.** Jis naudoja LUKS, standartinį Linux disko šifravimą. Jūsų disko slaptažodis apsaugo jūsų failus, jei jūsų kompiuteris pasimeta arba yra pavagiamas. Senesni įdiegimai galėjo būti parengti be šifravimo.
- **Ugniasienė įjungta.** Visas gaunamas srautas blokuojamas, išskyrus tą mažą dalį, kurios reikia namų tinklui. Žr. [ugniasienę](#the-firewall).
- **Saugumo pataisos atkeliauja greitai.** Arch, distribucija, kuria remiasi Omarchy, yra nuolat atnaujinama distribucija, todėl bet kurios pažeidžiamybės pataisa prieinama vos tik ji supakuojama. Paleiskite `omarchy update` ir ją turėsite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusioje šio skyriaus dalyje aprašoma tai, ką galite keisti: jūsų slaptažodžiai, kada kompiuteris jų prašo, kaip perduoti kompiuterį kitam ir Secure Boot. Apie prisijungimą piršto atspaudu ir FIDO2 žr. [aparatinį autentifikavimą](38-hardware-authentication.md).

## Slaptažodžių keitimas

Šifruotas įdiegimas turi du slaptažodžius: vienas atrakina diską įkrovos metu, kitas skirtas prisijungimui ir `sudo`. Sąranka nustato juos vienodus, o _Update > Password_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie išlieka vienodi. Ji paprašo dabartinio disko slaptažodžio, tada naujojo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį tokį pat.

- Kompiuteryje be disko šifravimo ji keičia tik jūsų prisijungimo slaptažodį.
- Jei keitimas nutrūksta, vėl paleiskite _Update > Password_. Ji paprašys slaptažodžio, kuriuo dabar atrakinamas diskas, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį tokį pat.
- Norėdami pakeisti kito šifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## `sudo` be slaptažodžio

Kartais norite, kad `sudo` liautųsi klausinėti, dažniausiai kai AI agentas už jus atlieka ilgą sistemos darbo atkarpą. _Setup > Security > Passwordless Sudo_ tai įjungia ir tai lieka įjungta, taip pat ir po perkrovimų, kol to neišjungsite. Įspėjimo piktograma, daugumoje temų raudona, visą tą laiką yra viršutinėje juostoje šalia kitų indikatorių. Spustelėkite ją arba vėl paleiskite komandą, kad išjungtumėte `sudo` be slaptažodžio. Terminale tai yra `omarchy security passwordless sudo`.

Jei komanda praneša apie autorizacijos arba valymo klaidą, pašalinkite ją prieš bandydami dar kartą: klaida nereiškia, kad `sudo` be slaptažodžio yra išjungtas.

Žiūrėkite į tai blaiviai: kol tai įjungta, bet kas, kas veikia jūsų naudotojo teisėmis, gali be klausimų daryti bet ką kaip root. Toks yra visas tikslas ir tokia yra visa rizika.

## Disko užraktas

Kompiuteryje su TPM 2.0 saugumo lustu _Setup > Security > Disk Lock_ susieja jūsų šifruotą diską su šiuo kompiuteriu. Paleidimo metu vis tiek įvedate tą patį disko slaptažodį, bet jis veikia tik kartu su lustu, todėl kas nors, kas išims diską arba jį nukopijuos, negalės jo atidaryti vien su slaptažodžiu. Naujas įdiegimas paprastai įjungia tai savaime, kai kompiuteris tai palaiko, bet palieka tai išjungta jūsų pačių parengtame šifruotame diske.

Tai įjungus, gaunate atkūrimo raktą, nebent diskas jį jau turi. Išsaugokite jį savo slaptažodžių tvarkyklėje: jis atidaro diską, jei lustas kada nors bus nustatytas iš naujo arba pakeistas. Pasirinkite Disk Lock dar kartą, kad tai išjungtumėte; tai turėtumėte padaryti prieš perkeldami diską į kitą kompiuterį arba keisdami pagrindinę plokštę. Terminale tą patį daro `omarchy security tpm`.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi paleisti be nieko šalia, kas įvestų disko slaptažodį: nuotolinis kompiuteris, namų serveris arba kompiuteris, kurį perdavėte agentui. _Setup > Security > Passwordless Login_ įkelia raktą, kuris atrakina diską, į įkrovos atvaizdą, todėl kompiuteris paleidžiamas tiesiai į jūsų darbalaukį. Pabudus iš miego režimo arba iš tuščiosios eigos ekrano, jūsų slaptažodžio taip pat nebeklausiama, todėl jo prašoma tik tada, kai ekraną užrakinote patys. Tai lieka įjungta, su įspėjimo piktograma viršutinėje juostoje, kol nespustelėsite tos piktogramos arba nepaleisite to dar kartą, kad tai išjungtumėte, o tai pašalina raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo kompiuterio nuo to, kas jį paima: raktas keliauja kartu su juo. Įjunkite tai tik tiek laiko, kiek jums reikia. (Apie tokių kompiuterių įdiegimą be žmogaus dalyvavimo žr. [įdiegimus be priežiūros](06-unattended-installs.md).)

## SSH raktai

Kiekvienas kompiuteris su TPM, saugumo lustu, įmontuotu į daugumą nešiojamųjų kompiuterių nuo 2016 m., gali turėti savo SSH raktą, susietą su tuo lustu. Joks slaptas dalykas niekada nekopijuojamas tarp jūsų kompiuterių, o nešiojamojo kompiuterio praradimas reiškia vieno rakto pašalinimą. Paleiskite `omarchy security ssh key`, kad pamatytumėte šio kompiuterio viešąjį raktą. Pirmą kartą jis tokį sukuria.

Raktas veikia be slaptafrazės ir be raginimo, o jo failas bet kuriame kitame kompiuteryje yra nenaudingas, todėl jo negalima nukopijuoti ir naudoti kitur. Programa, veikianti jūsų teisėmis šiame kompiuteryje, vis tiek gali juo naudotis, kol ji veikia. TPM raktai yra ECDSA, o ne Ed25519, kuriuos priima ir GitHub, ir OpenSSH.

Kompiuteris be TPM, pavyzdžiui, Apple Silicon Mac, iš Omarchy rakto negauna. Atsineškite savo, su slaptafraze.

Norėdami naudoti raktą tarp savo kompiuterių, prisijunkite su `gh auth login`, kad SSH meniu būtų rodomi Publish ir Revoke.

1. Kiekviename kompiuteryje pasirinkite _Setup > Security > SSH > Publish Key to GitHub_ arba paleiskite `omarchy security ssh publish`. Ji sukuria raktą, jei jo dar nėra, nukopijuoja jį ir atidaro GitHub puslapį jam pridėti. Pavadinkite jį kompiuterio vardu, kad galėtumėte juos atskirti. Tai taip pat leidžia jums atlikti `git push` per SSH.
2. Kompiuteryje, prie kurio norite prisijungti, pasirinkite _Setup > Security > SSH > Allow Logins_ ir pasirinkite paimti savo raktus iš GitHub.
3. Kai pridedate arba pašalinate kompiuterį, kompiuteriuose, prie kurių prisijungiate, pasirinkite _Setup > Security > SSH > Sync Keys from GitHub_ (arba paleiskite `omarchy security ssh sync`). Ji prideda nuo to laiko paskelbtus raktus ir pašalina tuos, kuriuos ištrynėte iš GitHub. Rankiniu būdu pridėti raktai paliekami ramybėje. Kiekviena paskyra susiejama su jos GitHub paskyros ID, todėl jei kas nors kitas kada nors perimtų jūsų naudotojo vardą, sinchronizavimas atsisakys veikti, užuot įleidęs jų raktus. Pervadinę savo paskyrą, sinchronizuokite naująjį vardą.

Norėdami pašalinti kompiuterį arba atjungti prarastą, pasirinkite _Setup > Security > SSH > Revoke Key on GitHub_ (arba paleiskite `omarchy security ssh revoke`). Ji atidaro GitHub puslapį su jūsų raktais ir parodo šio kompiuterio piršto atspaudą, kad galėtumėte ištrinti tinkamą, tada sinchronizuokite, kaip nurodyta 3 veiksme. Jei ištrinsite paskutinį raktą savo GitHub paskyroje, sinchronizavimas atsisakys veikti, užuot užrakinęs jus lauke, todėl rankiniu būdu pašalinkite jo `github:` eilutę iš `~/.ssh/authorized_keys`.

Jei kiekvienas sinchronizuotos paskyros raktas jau turi vietinių SSH apribojimų, sinchronizavimas įrašo jos GitHub paskyros ID į `# omarchy-ssh-sync` komentarą faile `~/.ssh/authorized_keys`. Pašalinkite tą komentarą, kad sustabdytumėte sinchronizavimą, išlaikydami savo apribotus raktus.

GitHub pašalina raktus, kurie su juo nebuvo naudoti metus. Kompiuteris, kuris jungiasi tik prie kitų jūsų kompiuterių, tokiu būdu iškris, o kitas sinchronizavimas pašalins jo prieigą.

## SSH agentas

Kompiuteryje su TPM Omarchy iš karto paleidžia SSH agentą: TPM agentą, kuris saugo šio kompiuterio raktą. Kiti raktai, kuriuos pridedate su `ssh-add`, patenka į OpenSSH nuosavą agentą už jo, todėl vienas agentas aptarnauja abu, o rakto slaptafrazę įvedate kartą per prisijungimą.

Jei anksčiau buvote nustatę senesnį gcr agentą, Omarchy paliko jį ramybėje. Pasirinkite _Setup > Security > SSH > Switch to TPM_, kad pereitumėte, tada atsijunkite ir vėl prisijunkite. Ji sukuria šio kompiuterio raktą, o jei `~/.ssh/config` siunčia ssh į gcr, ji nukreipia tą eilutę į TPM agentą ir išsaugo seną failą kaip `~/.ssh/config.bak`. Po kiekvieno prisijungimo paleiskite `ssh-add path/to/private-key`, kad atrakintumėte raktą, kurį gcr atrakindavo iš jūsų raktinės.

Jei SSH naudojate 1Password, jo `IdentityAgent` eilutė faile `~/.ssh/config` siunčia ssh pro šio kompiuterio raktą, ir `omarchy security ssh key` apie tai praneša. Pašalinkite tą eilutę, kad naudotumėte TPM raktą, arba palikite abu: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parodo, kaip leisti TPM agentui pasiekti ir 1Password raktus.

## Ugniasienė

Ugniasienė pagal numatytuosius nustatymus yra įjungta ir blokuoja visą gaunamą srautą, su keliomis išimtimis:

| Leidžiama įeinant | Kodėl |
| --- | --- |
| 53317 prievadas | [LocalSend](https://localsend.org/) failų bendrinimas |
| Daugiasrautis DNS (5353 prievadas) | Leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vieniems kitus. Ten jis taip pat praneša jūsų kompiuterio pavadinimą. |
| Ping, DHCP ir UPnP aptikimas | Standartiniai UFW leidimai, įskaitant adreso gavimą iš jūsų maršrutizatoriaus |
| DNS užklausos iš Docker konteinerių | Priimamos tik Docker tilto adresu (172.17.0.1), kompiuterio nuosavame rezolveryje, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai yra užrakinti, nors galbūt tikėtumėtės, kad jie bus atviri:

- **SSH yra išjungtas**, kol jo neįjungsite per _Setup > Security > SSH > Allow Logins_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su greičio ribojimu prieš brutalios jėgos atakas). _Stop Logins_ tame pačiame meniu jį vėl išjungia.
- **Docker negali netyčia atidaryti prievadų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų atviri.

## Iš kur gaunama jūsų programinė įranga

Pagal numatytuosius nustatymus Omarchy remiasi tik paketais iš pačios Arch core/extra/multilib saugyklų (ARM kompiuteriuose – Arch Linux ARM) ir savo Omarchy Package Repository. Įmontuotos naršyklės ir redaktoriaus diegimo priemonės taip pat naudoja šias saugyklas. Vis tiek galite įdiegti programinę įrangą iš AUR naudodami _Install > AUR_.

Omarchy platinimo infrastruktūra (ISO, Omarchy paketai, Arch veidrodis) talpinama Cloudflare CDN, už jo DDoS apsaugos, kuri išlaiko ją prieinamą. Viskas pasirašyta, žr. [pasirašymo raktus](#signing-keys).

## Naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kam nors kitam, jums nereikia jo iš naujo įdiegti. Paleiskite _Remove > Factory Reset_ Omarchy meniu, įveskite `reset`, kad patvirtintumėte, įveskite disko šifravimo slaptažodį, jei prašoma, ir perkraukite.

Tai ištrina kiekvieną naudotojo paskyrą ir viską, kas yra `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos padarėte nuo įdiegimo, ir išvalo kompiuterio tapatybę: tinklo ryšius, pagrindinio kompiuterio raktus ir visa kita. Tai, kas paleidžiama iš naujo, yra sąrankos vedlys iš pirmosios įkrovos, pasiruošęs naujajam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis šifruotas.

Trys dalykai, kuriuos reikia žinoti iš anksto:

- Ji veikia atkurdama pradinę [momentinę kopiją](48-system-snapshots.md), kurią padaro diegimo programa, todėl prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO.
- Gamyklinis atkūrimas nėra saugus ištrynimas. Nešifruotame diske jis ištrina jūsų failus, o šifruotame diske jis pakeičia slaptažodį neperšifruodamas to, kas ten buvo. Jei duomenys buvo jautrūs, prieš iš naujo įdiegdami ir perduodami kompiuterį, naudokite disko gamintojo saugaus ištrynimo procedūrą.
- Jei įjungėte Secure Boot, prieš atkūrimą [jį išjunkite](#turn-off-secure-boot). Kompiuteris, kuris dėl Secure Boot buvo perkeltas į systemd-boot, grįžta prie pradinės įkrovos tvarkyklės, todėl kitas jo savininkas nustato Secure Boot nuo pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas yra pasirašytas, todėl galite patikrinti, ar tai, ką atsisiuntėte, yra tai, ką Omarchy paskelbė. Viešasis raktas visiems ISO parašams ir Omarchy saugyklos paketams yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinkite openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketas `omarchy/omarchy-keyring` taip pat jį turi ir per jį bet koks būsimo rakto pakeitimas pasiekia jūsų kompiuterį.

Bet kurios ISO laidos parašą galite rasti pridėję `.sig` prie jos URL, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO vietoj to prasideda `omarchy-cn`, pavyzdžiui, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį prieš paleisdamas patikrinti, ar įkrovos tvarkyklė (maža programa, kuri paleidžia Omarchy) ir branduolys yra pasirašyti, todėl niekas, kas buvo pakeista, negali būti įkelta įkrovos metu. Kasdieniam naudojimui jums jo nereikia, bet kai kuriems žaidimams jo reikia, pavyzdžiui, [Fortnite](23-gaming.md#fortnite).

Tai veikia daugumoje Intel ir AMD asmeninių kompiuterių ir UEFI ARM64 kompiuteriuose su TPM 2.0, ARM SMMU ir pasirašytu ARM64 branduoliu (`linux-omarchy-efi-signed`, pavyzdžiui, palaikomuose Snapdragon nešiojamuosiuose kompiuteriuose). Tai neprieinama Mac kompiuteriuose, Raspberry Pi, Steam Deck arba ARM kompiuteriuose be TPM 2.0 ar UEFI Secure Boot raktų valdymo.

Lengviausias būdas tai nustatyti yra _Setup > Security > Secure Boot_ Omarchy meniu (`Super + Space`), kuris veda jus per sąranką ir po kiekvieno perkrovimo vėl atsidaro. Jei to meniu elemento nėra, Secure Boot šiame įdiegime neprieinamas. Toliau nurodyti veiksmai yra tas pats dalykas, atliekamas rankiniu būdu. MSI plokštėse taip pat patikrinkite programinės įrangos išankstinį nustatymą [Įjungti Secure Boot](#turn-on-secure-boot) 4 veiksme.

Keli veiksmai atliekami jūsų UEFI nustatymuose, programinės įrangos sąrankos ekrane, kuris anksčiau vadinosi BIOS. `systemctl reboot --firmware-setup` paleidžia tiesiai į jį iš naujo.

### Prieš pradedant

Žinokite, ko atsisakote:

- Užmigdymas neveikia, kol Secure Boot yra įjungtas.
- Kai kurių senesnių momentinių kopijų negalima atkurti.

Tada patikrinkite kiekvieną iš šių:

- **Windows su BitLocker?** Prieš keisdami ką nors savo UEFI nustatymuose, [pristabdykite BitLocker](#windows-and-bitlocker).
- **Atnaujinta?** Paleiskite `omarchy update` ir perkraukite, jei jis prašo tai padaryti.
- **TPM 2.0 ir IOMMU įjungti?** Savo UEFI nustatymuose įjunkite **TPM 2.0**, saugumo lustą jūsų kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM), ir **IOMMU**, kuris apriboja, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi tai leisti. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blades, to neleidžia ir dar negali naudoti Secure Boot.
- **Vis dar naudojate Limine su MBR disku?** Prieš Omarchy galėdama perjungti į systemd-boot dėl Secure Boot, diskas, kuriame yra jūsų EFI sistemos skaidinys, turi naudoti GPT. Perjungimas sustoja prieš darydamas pakeitimus, jei randa MBR (`dos`).
- **Kuri įkrovos tvarkyklė?** Paleiskite `omarchy boot backend`. Jei ji sako `limine`, turite naudoti meniu, o ne toliau nurodytus veiksmus, nes ji pirmiausia perkelia jūsų kompiuterį į systemd-boot, įkrovos tvarkyklę, kurios reikia Secure Boot. Tam reikia dviejų perkrovimų ir to negalima atšaukti. Perkėlimas ištrina jūsų senesnes momentines kopijas, o Windows gali iškristi iš įkrovos meniu, todėl prieš pradėdami įsitikinkite, kad jūsų kompiuterio nuosavas įkrovos meniu gali paleisti Windows.

### Įjungti Secure Boot

1. Patikrinkite, ar jūsų kompiuteris pasiruošęs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei ji nieko nespausdina, esate pasiruošę. Jei ji praneša apie problemą, pašalinkite ją (žr. [Trikčių šalinimą](#troubleshooting)) ir vėl paleiskite patikrinimą.

2. Jei jau nustatėte Omarchy Secure Boot ir išsaugojote jo raktus, arba valdote savo raktus su `sbctl`, pereikite prie 3 veiksmo. Jei pasikliaunate kitais pasirenkamais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tuos raktus valdo. Jų pakeitimas gali sustabdyti kitos operacinės sistemos paleidimą. Priešingu atveju perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup` ir atlikite toliau nurodytus veiksmus pagal savo programinę įrangą, kad įjungtumėte Setup Mode. Išsaugokite galutinius pakeitimus ir paleiskite Omarchy.

3. Grįžę į Omarchy, užregistruokite Secure Boot raktus:

   ```bash
   sudo omarchy boot secure enable
   ```

   Kompiuteryje Snapdragon X2 HP OmniBook Ultra 14 perkraukite tiesiai į UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Enabled** prieš paleisdami Omarchy. Pirmosios įkrovos metu iš karto po **Clear All Secure Boot Keys** HP programinė įranga gali vieną kartą ištrinti naujai užregistruotus raktus (net ir tiesiogiai įeinant į UEFI); jei UEFI vis tiek rodo **Platform Key: Not Enrolled**, išeikite neišsaugodami, užregistruokite dar kartą, tada įjunkite **Secure Boot** UEFI. Kituose modeliuose perkraukite įprastai.

4. Dauguma kompiuterių po to Secure Boot įjungia savaime. Jei jūsų kompiuteris to nepadaro, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

   MSI plokštėse, jei jūsų UEFI nustatymuose yra parinktis **Secure Boot Preset**, įsitikinkite, kad ji nustatyta į **Maximum Security**, net jei Secure Boot įsijungė automatiškai. Padarykite tai prieš atnaujindami BitLocker, jei jį pristabdėte. **Hardware/OS Compatibility** išankstinis nustatymas gali leisti įkrovos komponentus, kurie neatitinka parašo patikrinimų.

5. Patikrinkite, ar tai veikia. Kiekvienoje eilutėje turėtų būti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei pristabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Naudokite savo programinei įrangai skirtus veiksmus, kad įjungtumėte Setup Mode. Kitų prekės ženklų atveju pasirinkite parinktį, kuri išvalo **visus** Secure Boot raktus. **Restore Factory Keys** rinkitės tik tada, kai tie veiksmai to reikalauja. Venkite **Reset All Keys** ir **Reset BIOS Defaults**. Meniu pavadinimai skiriasi priklausomai nuo modelio, todėl, jei negalite rasti parinkties, patikrinkite savo kompiuterio vadovą.

| Prekės ženklas | Kur tai rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Modeliuose su InsydeH2O _Security_ meniu (pavyzdžiui, XPS 13 DX13260) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ įjunkite **Custom Mode** ir nustatykite **Delete all Keys** į **YES**; priimkite bet kokį patvirtinimo kodą, parodytą perkrovimo metu. Žr. [Trikčių šalinimą](#troubleshooting). Jei po to staliniame kompiuteryje su vaizdo plokšte ekranas paleidimo metu lieka juodas, vietoj to prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** jų visų neišvalo. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei siūloma **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (arba _Boot Options_ OmniBook kompiuteryje): **Clear All Secure Boot Keys**, tada patvirtinkite, kai perkrausite. |
| **Framework** | _Security > Secure Boot > PK Options_: ištrinkite tik **Platform Key (PK)**. Ištrindami PK, palikite **Enforce Secure Boot** kaip yra. Venkite **Erase all Secure Boot Settings**, kuris paveiktoje programinėje įrangoje gali paslėpti Secure Boot būseną nuo Linux. Jei jau ištrynėte raktus, išjunkite **Enforce Secure Boot**, pasirinkite **Restore Secure Boot to Factory Settings**, tada išsaugokite ir vieną kartą paleiskite Omarchy. Grįžkite į programinę įrangą, kad ištrintumėte PK, ir palikite **Enforce Secure Boot** išjungtą, kol Omarchy užregistruos savo raktus. Užregistravę ir perkrovę, vėl įjunkite **Enforce Secure Boot** UEFI, jei Secure Boot lieka išjungtas. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas ir jis gali pareikalauti savo atkūrimo rakto, kai pasikeičia įkrovos sąranka. Taigi, jei taip pat naudojate Windows su BitLocker, pristabdykite jį, kol nustatote Secure Boot. (Čia pakanka pristabdyti. Omarchy diegimas šalia Windows yra kitoks: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Tada, prieš keisdami bet kokius UEFI nustatymus, atidarykite terminalą kaip administratorius Windows ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio nuosavo įkrovos meniu ir paleiskite tai administratoriaus terminale.

```powershell
manage-bde -protectors -enable C:
```

### Išjungti Secure Boot

1. Jei naudojate Windows su BitLocker, pirmiausia [jį pristabdykite](#windows-and-bitlocker).
2. Perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Disabled**.
3. Grįžę į Omarchy, paleiskite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jei pristabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Pataisymas |
|---|---|
| Patikrinimas mini DKMS modulius | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris susikūrė pats, ir Secure Boot negali jų įkelti. Pašalinkite jo nurodytą `-dkms` paketą ir jo likusį aplanką `/var/lib/dkms` arba pakeiskite jį pasirašyta Omarchy versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoj `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Savo UEFI nustatymuose įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM). Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU neprieinamas | Savo UEFI nustatymuose įjunkite **Intel VT-d** arba **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir perkraukite. |
| `immutable` rakto klaida registruojant | Esamas programinės įrangos raktas gali blokuoti registravimą. Jei nustatote su naujais raktais, vadovaukitės [savo programinei įrangai skirtais nurodymais](#clearing-secure-boot-keys), kad įjungtumėte Setup Mode. |
| Sąranka vis prašo išvalyti raktus, arba UEFI siūlo tik **Audit Mode** | Paveiktoje Dell programinėje įrangoje išvalykite visus Secure Boot raktus ir UEFI pasirinkite **Audit Mode**. XPS 13 DX13260 InsydeH2O programinėje įrangoje (_Security_ skirtuke) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ nustatykite **Custom Mode** į **Enabled** ir **Delete all Keys** į **YES** ir priimkite patvirtinimo kodą, parodytą perkrovimo metu. Secure Boot vykdymas lieka išjungtas, kol programinė įranga veikia Audit Mode režimu. Paleiskite Omarchy ir atidarykite _Setup > Security > Secure Boot_. Pasirinkite **Re-enroll Secure Boot keys**, jei siūloma, tada patvirtinkite **Enable Secure Boot now?** ir vadovaukitės vedlio perkrovimo nurodymais. |
| `SecureBoot=0` po perkrovimo | Įjunkite **Secure Boot** savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy įkrovos failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, nurodytam `sbctl tracking` eilutėje. Jei klaida nurodo branduolį, iš naujo įdiekite jį su `sudo pacman -S linux-omarchy`. Jei ji nurodo įkrovos programą, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atkūrimas arba momentinės kopijos atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |
