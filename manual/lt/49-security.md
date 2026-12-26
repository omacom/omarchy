# Saugumas

Omarchy į saugumą žiūri labai rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _tikram darbui_ _tikrame pasaulyje_, kur praradus nešiojamąjį kompiuterį negali kilti saugumo krizė. Iš karto, nieko jums nereikia nustatyti:

- **Dabartinis Omarchy ISO šifruoja jūsų sistemą ir failus.** Jis naudoja LUKS, standartinį Linux disko šifravimą. Jūsų disko slaptažodis apsaugo jūsų failus, jei jūsų kompiuteris pametamas arba pavagiamas. Senesnės instaliacijos galėjo būti nustatytos be šifravimo.
- **Ugniasienė įjungta.** Visas įeinantis srautas blokuojamas, išskyrus tą nedidelę dalį, kurios reikia namų tinklui. Žr. [ugniasienę](#the-firewall).
- **Saugumo pataisos pasiekia greitai.** Arch, distribucija, kuria remiasi Omarchy, yra nuolat atnaujinama distribucija, todėl bet kurio pažeidžiamumo pataisa prieinama iš karto, kai tik ji supakuojama. Paleiskite `omarchy update` ir ją turėsite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusi šio skyriaus dalis yra tai, ką galite keisti: jūsų slaptažodžiai, kada kompiuteris jų prašo, kaip perduoti kompiuterį kitam ir Secure Boot. Apie prisijungimą piršto atspaudu ir FIDO2 žr. [aparatinį autentifikavimą](38-hardware-authentication.md).

## Slaptažodžių keitimas

Užšifruota instaliacija turi du slaptažodžius: vienas atrakina diską paleidimo metu, kitas skirtas prisijungimui ir `sudo`. Nustatymo metu jie padaromi vienodi, o _Update > Password_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie lieka vienodi. Prašoma dabartinio disko slaptažodžio, tada naujojo, pakeičiamas disko slaptažodis ir tada jūsų prisijungimo slaptažodis nustatomas toks pat.

- Kompiuteryje be disko šifravimo keičiamas tik jūsų prisijungimo slaptažodis.
- Jei keitimas nutraukiamas, vėl paleiskite _Update > Password_. Bus prašoma slaptažodžio, kuris dabar atrakina diską, keitimas užbaigiamas ir jūsų prisijungimo slaptažodis nustatomas toks pat.
- Norėdami pakeisti kito užšifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų prašyti slaptažodžio, dažniausiai kai AI agentas už jus ilgai atlieka sistemos darbus. _Setup > Security > Passwordless Sudo_ tai įjungia, ir tai lieka įjungta, taip pat ir po perkrovimų, kol neišjungsite. Visą tą laiką viršutinėje juostoje šalia kitų indikatorių yra raudona įspėjimo piktograma. Spustelėkite ją arba vėl paleiskite komandą, kad išjungtumėte sudo be slaptažodžio. Iš terminalo tai yra `omarchy security passwordless sudo`.

Jei komanda praneša apie autorizavimo arba išvalymo klaidą, pašalinkite ją prieš bandydami dar kartą: klaida nereiškia, kad sudo be slaptažodžio išjungtas.

Įvertinkite tai blaiviai: kol tai įjungta, bet kas, kas veikia jūsų naudotojo teisėmis, gali be klausimų atlikti bet ką root teisėmis. Tai yra visas tikslas ir kartu visa rizika.

## Disko užraktas

Kompiuteryje su TPM 2.0 saugumo lustu _Setup > Security > Disk Lock_ susieja jūsų užšifruotą diską su šiuo kompiuteriu. Paleidimo metu vis tiek įvedate tą patį disko slaptažodį, bet jis veikia tik kartu su lustu, todėl kas nors, kas išims diską arba jį nukopijuos, negalės jo atidaryti vien su slaptažodžiu. Nauja instaliacija paprastai tai įjungia automatiškai, kai kompiuteris tai palaiko, bet palieka išjungta užšifruotame diske, kurį paruošėte patys.

Įjungus jums suteikiamas atkūrimo raktas, nebent diskas jį jau turi. Saugokite jį savo slaptažodžių tvarkyklėje: jis atidaro diską, jei lustas kada nors bus atstatytas arba pakeistas. Pasirinkite Disk Lock dar kartą, kad išjungtumėte, ką turėtumėte padaryti prieš perkeldami diską į kitą kompiuterį arba keisdami pagrindinę plokštę. Terminale tą patį atlieka `omarchy security tpm`.

## Prisijungimas be slaptažodžio

Kai kuriuos kompiuterius reikia paleisti, kai šalia nėra nieko, kas įvestų disko slaptažodį: nuotolinį kompiuterį, namų serverį arba tą, kurį perdavėte agentui. _Setup > Security > Passwordless Login_ į paleidimo atvaizdą įdeda raktą, kuris atrakina diską, todėl kompiuteris paleidžiamas tiesiai į jūsų darbalaukį. Pabudus iš miego režimo taip pat nebereikia jūsų slaptažodžio. Tai lieka įjungta, su raudona įspėjimo piktograma viršutinėje juostoje, kol nespustelėsite tos piktogramos arba nepaleisite to dar kartą, kad išjungtumėte, o tai pašalina raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo kompiuterio nuo to, kas jį paima: raktas keliauja kartu su juo. Įjunkite tik tiek laiko, kiek jums reikia. (Apie tokių kompiuterių diegimą be priežiūros žr. [diegimus be priežiūros](06-unattended-installs.md).)

## SSH raktai

Kiekvienas kompiuteris su TPM, saugumo lustu, įmontuotu į daugumą nešiojamųjų kompiuterių nuo 2016 m., gali turėti savo SSH raktą, susietą su tuo lustu. Jokia paslaptis niekada nekopijuojama tarp jūsų kompiuterių, o praradus nešiojamąjį kompiuterį tereikia pašalinti vieną raktą. Paleiskite `omarchy security ssh key`, kad pamatytumėte šio kompiuterio viešąjį raktą. Pirmą kartą jis sukuriamas.

Raktas veikia be slaptafrazės ar užklausos, o jo failas bevertis bet kuriame kitame kompiuteryje, todėl jo negalima nukopijuoti ir naudoti kitur. Programa, veikianti jūsų teisėmis šiame kompiuteryje, vis tiek gali juo naudotis, kol ji veikia. TPM raktai yra ECDSA, o ne Ed25519, kuriuos priima ir GitHub, ir OpenSSH.

Kompiuteris be TPM, pavyzdžiui, Apple Silicon Mac, iš Omarchy rakto negauna. Atsineškite savąjį, su slaptafraze.

Kad galėtumėte naudoti raktą tarp savo kompiuterių, prisijunkite su `gh auth login`, kad SSH meniu būtų rodomi Publish ir Revoke.

1. Kiekviename kompiuteryje pasirinkite _Setup > Security > SSH > Publish Key to GitHub_ arba paleiskite `omarchy security ssh publish`. Jei rakto dar nėra, jis sukuriamas, nukopijuojamas ir atidaromas GitHub puslapis jam pridėti. Pavadinkite jį kompiuterio vardu, kad galėtumėte juos atskirti. Tai taip pat leidžia jums atlikti `git push` per SSH.
2. Kompiuteryje, prie kurio norite prisijungti, pasirinkite _Setup > Security > SSH > Allow Logins_ ir pasirinkite paimti savo raktus iš GitHub.
3. Kai pridedate kompiuterį arba nustojate naudoti seną, pasirinkite _Setup > Security > SSH > Sync Keys from GitHub_ (arba paleiskite `omarchy security ssh sync`) tuose kompiuteriuose, prie kurių jungiatės. Pridedami nuo to laiko paskelbti raktai ir pašalinami tie, kuriuos ištrynėte iš GitHub. Rankiniu būdu pridėti raktai paliekami ramybėje. Kiekviena paskyra susiejama su jos GitHub paskyros ID, todėl jei kas nors kitas kada nors perims jūsų naudotojo vardą, sinchronizavimas atsisakys, o ne įleis jų raktus. Pervadinę savo paskyrą, sinchronizuokite naują pavadinimą.

Norėdami nustoti naudoti kompiuterį arba atjungti tą, kurį praradote, pasirinkite _Setup > Security > SSH > Revoke Key on GitHub_ (arba paleiskite `omarchy security ssh revoke`). Atidaromas GitHub jūsų raktų puslapis ir parodomas šio kompiuterio piršto atspaudas, kad galėtumėte ištrinti tinkamą raktą, tada sinchronizuokite kaip 3 veiksme. Jei ištrinsite paskutinį raktą savo GitHub paskyroje, sinchronizavimas atsisakys, o ne užrakins jus lauke, todėl pašalinkite jo `github:` eilutę iš `~/.ssh/authorized_keys` rankiniu būdu.

Jei kiekvienas sinchronizuotos paskyros raktas jau turi vietinių SSH apribojimų, sinchronizavimas įrašo jos GitHub paskyros ID į `# omarchy-ssh-sync` komentarą faile `~/.ssh/authorized_keys`. Pašalinkite tą komentarą, kad nustotumėte sinchronizuoti, bet pasiliktumėte savo apribotus raktus.

GitHub pašalina raktus, kurie nebuvo su juo naudoti metus. Kompiuteris, kuris jungiasi tik prie kitų jūsų kompiuterių, taip iškris, o kitas sinchronizavimas pašalins jo prieigą.

## SSH agentas

Kompiuteryje su TPM Omarchy iš karto paleidžia SSH agentą: TPM agentą, kuris saugo šio kompiuterio raktą. Kiti raktai, kuriuos pridedate su `ssh-add`, perduodami OpenSSH nuosavam agentui už jo, todėl vienas agentas aptarnauja abu, o rakto slaptafrazę įvedate vieną kartą per prisijungimą.

Jei anksčiau nustatėte senesnį gcr agentą, Omarchy paliko jį ramybėje. Pasirinkite _Setup > Security > SSH > Switch to TPM_, kad pereitumėte, tada atsijunkite ir vėl prisijunkite. Sukuriamas šio kompiuterio raktas, o jei `~/.ssh/config` siunčia ssh į gcr, ta eilutė nukreipiama į TPM agentą, o senas failas išsaugomas kaip `~/.ssh/config.bak`. Po kiekvieno prisijungimo paleiskite `ssh-add path/to/private-key`, kad atrakintumėte raktą, kurį gcr atrakindavo iš jūsų raktinės.

Jei SSH naudojate 1Password, jo `IdentityAgent` eilutė faile `~/.ssh/config` siunčia ssh pro šio kompiuterio raktą, ir `omarchy security ssh key` apie tai praneša. Pašalinkite tą eilutę, kad naudotumėte TPM raktą, arba pasilikite abu: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parodo, kaip leisti TPM agentui pasiekti ir 1Password raktus.

## Ugniasienė

Ugniasienė įjungta pagal numatytuosius nustatymus ir blokuoja visą įeinantį srautą, su keliomis išimtimis:

| Leidžiama | Kodėl |
| --- | --- |
| 53317 prievadas | [LocalSend](https://localsend.org/) failų bendrinimas |
| Daugiaadresis DNS (5353 prievadas) | Leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vieniems kitus. Ten taip pat skelbiamas jūsų kompiuterio pavadinimas. |
| Ping, DHCP ir UPnP aptikimas | Standartiniai UFW leidimai, įskaitant adreso gavimą iš jūsų maršrutizatoriaus |
| DNS užklausos iš Docker konteinerių | Priimama tik Docker tilto adresu (172.17.0.1), paties kompiuterio rezolveriu, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai užrakinti, kurių galbūt tikitės atvirų:

- **SSH išjungtas**, kol jo neįjungsite per _Setup > Security > SSH > Allow Logins_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su greičio apribojimu prieš grubios jėgos atakas). _Stop Logins_ tame pačiame meniu vėl jį išjungia.
- **Docker negali netyčia atidaryti prievadų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų pasiekiami iš išorės.

## Iš kur gaunama jūsų programinė įranga

Pagal numatytuosius nustatymus Omarchy remiasi tik paketais iš Arch nuosavų core/extra/multilib saugyklų (ARM kompiuteriuose – Arch Linux ARM) ir savo Omarchy Package Repository. Galite diegti programinę įrangą iš AUR, bet bazinė instaliacija to nedaro. Tik kelios pasirenkamos instaliacijos, pavyzdžiui, trečiųjų šalių naršyklės, gaunamos iš AUR.

Omarchy platinimo infrastruktūra (ISO, Omarchy paketai, Arch veidrodis) talpinama Cloudflare CDN, už jo DDoS apsaugos, kuri užtikrina jos prieinamumą. Viskas pasirašyta, žr. [pasirašymo raktus](#signing-keys).

## Naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kam nors kitam, jums nereikia jo diegti iš naujo. Paleiskite _Remove > Factory Reset_ Omarchy meniu, įveskite `reset` patvirtinimui, įveskite disko šifravimo slaptažodį, jei prašoma, ir perkraukite.

Tai ištrina kiekvieną naudotojo paskyrą ir viską, kas yra `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote nuo diegimo, ir išvalo kompiuterio tapatybę: tinklo ryšius, pagrindinio kompiuterio raktus ir viską. Vėl pasirodo pirmojo paleidimo nustatymo vedlys, pasiruošęs naujajam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis užšifruotas.

Trys dalykai, kuriuos reikia žinoti iš anksto:

- Tai veikia atkuriant bazinį [momentinį atvaizdą](48-system-snapshots.md), kurį sukuria diegimo programa, todėl prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO.
- Gamyklinis atstatymas nėra saugus ištrynimas. Neužšifruotame diske jis ištrina jūsų failus, o užšifruotame diske jis pakeičia slaptažodį neperšifruodamas to, kas ten buvo. Jei duomenys buvo jautrūs, prieš diegdami iš naujo ir perduodami kompiuterį naudokite disko gamintojo saugaus ištrynimo procedūrą.
- Jei įjungėte Secure Boot, [išjunkite jį](#turn-off-secure-boot) prieš atstatymą. Kompiuteris, kuris dėl Secure Boot buvo perkeltas į systemd-boot, grįžta prie savo pradinės paleidyklės, todėl jo kitas savininkas Secure Boot nustato nuo pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas pasirašytas, todėl galite patikrinti, ar tai, ką atsisiuntėte, yra tai, ką paskelbė Omarchy. Viešasis raktas visiems ISO parašams ir Omarchy saugyklos paketams yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinti openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` jis taip pat yra, ir taip bet kuris būsimo rakto pakeitimas pasiekia jūsų kompiuterį.

Bet kurios ISO versijos parašą galite rasti pridėję `.sig` prie jo URL, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO prasideda `omarchy-cn`, pavyzdžiui, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį patikrinti, ar paleidyklė (maža programa, kuri paleidžia Omarchy) ir branduolys pasirašyti, prieš juos paleidžiant, todėl paleidimo metu negali būti įkelta nieko suklastoto. Kasdieniam naudojimui jo nereikia, bet kai kuriems žaidimams reikia, pavyzdžiui, [Fortnite](23-gaming.md#fortnite).

Jis veikia daugumoje Intel ir AMD kompiuterių ir UEFI ARM64 kompiuteriuose su TPM 2.0, ARM SMMU ir pasirašytu ARM64 branduoliu (`linux-omarchy-efi-signed`, pavyzdžiui, palaikomuose Snapdragon nešiojamuosiuose kompiuteriuose). Jis nepasiekiamas Mac kompiuteriuose, Raspberry Pi, Steam Deck arba ARM kompiuteriuose be TPM 2.0 ar UEFI Secure Boot raktų valdymo.

Lengviausias būdas jį nustatyti yra _Setup > Security > Secure Boot_ Omarchy meniu (`Super + Space`), kuris veda jus per nustatymą ir vėl atsidaro po kiekvieno perkrovimo. Jei to meniu elemento nėra, Secure Boot šioje instaliacijoje nepasiekiamas. Toliau pateikti veiksmai yra tas pats, atliekamas rankiniu būdu. MSI plokštėse taip pat patikrinkite programinės-aparatinės įrangos išankstinį nustatymą 4 veiksme, esančiame [Secure Boot įjungimas](#turn-on-secure-boot).

Keli veiksmai atliekami jūsų UEFI nustatymuose, programinės-aparatinės įrangos nustatymo ekrane, kuris anksčiau buvo vadinamas BIOS. `systemctl reboot --firmware-setup` perkrauna tiesiai į jį.

### Prieš pradedant

Žinokite, ko atsisakote:

- Hibernacija neveikia, kol įjungtas Secure Boot.
- Kai kurių senesnių momentinių atvaizdų negalima atkurti.

Tada patikrinkite kiekvieną iš šių:

- **Windows su BitLocker?** [Sustabdykite BitLocker](#windows-and-bitlocker) prieš keisdami ką nors savo UEFI nustatymuose.
- **Atnaujinta?** Paleiskite `omarchy update` ir perkraukite, jei prašoma.
- **TPM 2.0 ir IOMMU įjungti?** Savo UEFI nustatymuose įjunkite **TPM 2.0**, saugumo lustą jūsų kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM), ir **IOMMU**, kuris riboja, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi tai leisti. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blades, to neleidžia ir dar negali naudoti Secure Boot.
- **Vis dar naudojate Limine su MBR disku?** Prieš Omarchy galėdama perjungti į systemd-boot dėl Secure Boot, diskas, kuriame yra jūsų EFI sistemos skaidinys, turi naudoti GPT. Perjungimas sustoja prieš atlikdamas pakeitimus, jei randa MBR (`dos`).
- **Kuri paleidyklė?** Paleiskite `omarchy boot backend`. Jei parašyta `limine`, turite naudoti meniu, o ne toliau pateiktus veiksmus, nes jis pirmiausia perkelia jūsų kompiuterį į systemd-boot, paleidyklę, kurios reikia Secure Boot. Tai užima du perkrovimus ir negali būti atšaukta. Perėjimas ištrina jūsų senesnius momentinius atvaizdus, o Windows gali išnykti iš paleidimo meniu, todėl prieš pradedami įsitikinkite, kad jūsų kompiuterio nuosavas paleidimo meniu gali paleisti Windows.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris paruoštas.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei nieko neišspausdinama, esate paruošti. Jei pranešama apie problemą, ištaisykite ją (žr. [Trikčių šalinimas](#troubleshooting)) ir vėl paleiskite patikrinimą.

2. Jei jau nustatėte Omarchy Secure Boot ir pasilikote jo raktus arba tvarkote savo raktus su `sbctl`, pereikite prie 3 veiksmo. Jei remiatės kitais pasirinktiniais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tuos raktus tvarko. Jų išvalymas gali neleisti paleisti kitos operacinės sistemos. Kitu atveju perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup`, išvalykite visus Secure Boot raktus, kaip parodyta toliau esančioje lentelėje, tada išsaugokite ir išeikite.

3. Grįžę į Omarchy, įrašykite Secure Boot raktus:

   ```bash
   sudo omarchy boot secure enable
   ```

   Su Snapdragon X2 HP OmniBook Ultra 14 perkraukite tiesiai į UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Enabled** prieš paleisdami Omarchy. Pirmojo paleidimo metu iškart po **Clear All Secure Boot Keys** HP programinė-aparatinė įranga gali vieną kartą ištrinti naujai įrašytus raktus (net ir tiesiogiai įėjus į UEFI); jei UEFI vis tiek rodo **Platform Key: Not Enrolled**, išeikite neišsaugodami, įrašykite dar kartą, tada UEFI įjunkite **Secure Boot**. Kituose modeliuose perkraukite įprastai.

4. Dauguma kompiuterių po to Secure Boot įsijungia patys. Jei jūsiškis ne, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

   MSI plokštėse, jei jūsų UEFI nustatymuose yra **Secure Boot Preset** parinktis, įsitikinkite, kad ji nustatyta į **Maximum Security**, net jei Secure Boot įsijungė automatiškai. Padarykite tai prieš tęsdami BitLocker, jei jį sustabdėte. **Hardware/OS Compatibility** išankstinis nustatymas gali leisti paleidimo komponentus, kurie neatitinka parašo patikrinimų.

5. Patikrinkite, ar tai veikia. Kiekviena eilutė turėtų rodyti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Pasirinkite parinktį, kuri išvalo **visus** raktus. Nesirinkite **Restore Factory Keys**, **Reset All Keys** arba **Reset BIOS Defaults**. Meniu pavadinimai skiriasi tarp modelių, todėl, jei negalite rasti, patikrinkite savo kompiuterio vadovą.

| Gamintojas | Kur rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Modeliuose su InsydeH2O _Security_ meniu (pavyzdžiui, XPS 13 DX13260) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ įjunkite **Custom Mode** ir nustatykite **Delete all Keys** į **YES**; priimkite bet kurį patvirtinimo kodą, parodytą perkrovimo metu. Žr. [Trikčių šalinimas](#troubleshooting). Jei po to paleidimo metu ekranas lieka juodas staliniame kompiuteryje su vaizdo plokšte, prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** neišvalo jų visų. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei siūloma **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (arba _Boot Options_ OmniBook įrenginiuose): **Clear All Secure Boot Keys**, tada patvirtinkite perkraudami. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Palikite **Enforce Secure Boot** įjungtą. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas, ir jis gali reikalauti savo atkūrimo rakto, kai pasikeičia paleidimo sąranka. Todėl, jei taip pat naudojate Windows su BitLocker, sustabdykite jį, kol nustatote Secure Boot. (Sustabdymo čia pakanka. Omarchy diegimas šalia Windows yra kitoks: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, o ne šiame kompiuteryje. Tada, prieš keisdami bet kokius UEFI nustatymus, atidarykite terminalą administratoriaus teisėmis Windows sistemoje ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio nuosavo paleidimo meniu ir paleiskite tai administratoriaus terminale.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot išjungimas

1. Jei naudojate Windows su BitLocker, [pirmiausia jį sustabdykite](#windows-and-bitlocker).
2. Perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Disabled**.
3. Grįžę į Omarchy, paleiskite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jei sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Sprendimas |
|---|---|
| Patikrinime minimi DKMS moduliai | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris sukūrė pats, ir Secure Boot negali jų įkelti. Pašalinkite `-dkms` paketą, kurį jis įvardija, ir jo likusį aplanką aplanke `/var/lib/dkms`, arba pakeiskite jį Omarchy pasirašyta versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoje `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM) savo UEFI nustatymuose. Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU nepasiekiamas | Įjunkite **Intel VT-d** arba **AMD-Vi** savo UEFI nustatymuose. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir perkraukite. |
| `immutable` rakto klaida įrašymo metu | Jūsų programinė-aparatinė įranga galėjo išvalyti tik vieną raktą. Jei nustatote su naujais raktais, naudokite parinktį, kuri išvalo **visus** Secure Boot raktus. |
| Sąranka nuolat prašo išvalyti raktus arba UEFI siūlo tik **Audit Mode** | Paveiktoje Dell programinėje-aparatinėje įrangoje išvalykite visus Secure Boot raktus ir UEFI pasirinkite **Audit Mode**. XPS 13 DX13260 InsydeH2O programinėje-aparatinėje įrangoje (_Security_ skirtuke) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ nustatykite **Custom Mode** į **Enabled** ir **Delete all Keys** į **YES**, ir priimkite patvirtinimo kodą, parodytą perkrovimo metu. Secure Boot vykdymas lieka išjungtas, kol programinė-aparatinė įranga veikia Audit Mode. Paleiskite Omarchy ir atidarykite _Setup > Security > Secure Boot_. Pasirinkite **Re-enroll Secure Boot keys**, jei siūloma, tada patvirtinkite **Enable Secure Boot now?** ir vykdykite vedlio perkrovimo nurodymus. |
| `SecureBoot=0` po perkrovimo | Įjunkite **Secure Boot** savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy paleidimo failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, nurodytam `sbctl tracking` eilutėje. Jei klaida įvardija branduolį, įdiekite jį iš naujo su `sudo pacman -S linux-omarchy`. Jei ji įvardija įkroviklį, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atstatymas arba momentinio atvaizdo atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |
