# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _tikram darbui_ _tikrame pasaulyje_, kur pametus nešiojamąjį kompiuterį tai netaptų saugumo krize. Iš karto, be jokio jūsų nustatymo:

- **Dabartinis Omarchy ISO šifruoja jūsų sistemą ir failus.** Jis naudoja LUKS, standartinį Linux disko šifravimą. Jūsų disko slaptažodis saugo jūsų failus, jei jūsų kompiuteris pametamas arba pavagiamas. Senesni diegimai galėjo būti nustatyti be šifravimo.
- **Užkarda įjungta.** Visas įeinantis srautas blokuojamas, išskyrus tą nedidelę dalį, kurios reikia namų tinklui. Žr. [užkardą](#the-firewall).
- **Saugumo pataisos atkeliauja greitai.** Arch, distribucija, kuria pagrįsta Omarchy, yra nuolat atnaujinama distribucija, todėl bet kurio pažeidžiamumo pataisa pasiekiama, kai tik ji supakuojama. Paleiskite `omarchy update` ir ją turėsite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusi šio skyriaus dalis yra apie tai, ką galite keisti: savo slaptažodžius, kada įrenginys jų prašo, kaip perduoti įrenginį kitam ir Secure Boot. Apie prisijungimą piršto atspaudu ir FIDO2 žr. [aparatinį autentifikavimą](38-hardware-authentication.md).

## Slaptažodžių keitimas

Šifruotas diegimas turi du slaptažodžius: vienas atrakina diską paleidimo metu, kitas skirtas prisijungimui ir `sudo`. Sąranka nustato juos vienodus, o _Update > Password_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie lieka vienodi. Ji paprašo dabartinio disko slaptažodžio, tada naujojo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį, kad jis sutaptų.

- Įrenginyje be disko šifravimo ji keičia tik jūsų prisijungimo slaptažodį.
- Jei keitimas pertraukiamas, paleiskite _Update > Password_ dar kartą. Ji paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį į jį.
- Norėdami pakeisti kito šifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų prašyti slaptažodžio, dažniausiai kai AI agentas už jus ilgai atlieka sistemos darbus. _Setup > Security > Passwordless Sudo_ tai įjungia, ir tai lieka įjungta, taip pat ir po perkrovimų, kol neišjungsite. Įspėjimo piktograma, daugumoje temų raudona, visą laiką būna viršutinėje juostoje šalia kitų indikatorių. Spustelėkite ją arba dar kartą paleiskite komandą, kad išjungtumėte sudo be slaptažodžio. Terminale tai yra `omarchy security passwordless sudo`.

Jei komanda praneša apie autorizavimo arba valymo klaidą, pašalinkite ją prieš bandydami dar kartą: klaida nereiškia, kad sudo be slaptažodžio išjungtas.

Būkite dėl šito dalyko blaivaus proto: kol tai įjungta, bet kas, veikiantis su jūsų naudotojo teisėmis, gali be klausimo daryti bet ką kaip root. Tai yra visas šio dalyko tikslas, ir tai taip pat yra visa rizika.

## Disko užraktas

Kompiuteryje su TPM 2.0 saugumo lustu _Setup > Security > Disk Lock_ susieja jūsų šifruotą diską su šiuo kompiuteriu. Paleidimo metu vis tiek įvedate tą patį disko slaptažodį, bet jis veikia tik kartu su lustu, todėl kas nors, kas išims diską arba jį nukopijuos, negalės jo atidaryti vien su slaptažodžiu. Naujas diegimas paprastai tai įsijungia pats, kai kompiuteris tai palaiko, bet palieka tai išjungta jūsų pačių paruoštame šifruotame diske.

Įjungiant tai, gaunate atkūrimo raktą, nebent diskas tokį jau turi. Saugokite jį savo slaptažodžių tvarkytuvėje: jis atidaro diską, jei lustas kada nors bus atstatytas arba pakeistas. Pasirinkite Disk Lock dar kartą, kad tai išjungtumėte, ir tai turėtumėte padaryti prieš perkeldami diską į kitą kompiuterį arba keisdami pagrindinę plokštę. Terminale tą patį daro `omarchy security tpm`.

## Prisijungimas be slaptažodžio

Kai kurie įrenginiai turi paleisti be nieko šalia, kas įvestų disko slaptažodį: nuotolinis įrenginys, namų serveris arba įrenginys, kurį perdavėte agentui. _Setup > Security > Passwordless Login_ į paleidimo atvaizdą įdeda raktą, kuris atrakina diską, todėl įrenginys paleidžiamas tiesiai į jūsų darbalaukį. Pabudimas iš miego taip pat nustoja prašyti jūsų slaptažodžio. Tai lieka įjungta, su įspėjimo piktograma viršutinėje juostoje, kol nespustelėsite tos piktogramos arba nepaleisite to dar kartą, kad išjungtumėte, o tai pašalina raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo įrenginio nuo to, kas jį paima: raktas keliauja kartu su juo. Įjunkite tai tik tiek laiko, kiek jums to reikia. (Apie tokių įrenginių diegimą be dalyvavimo žr. [diegimus be priežiūros](06-unattended-installs.md).)

## SSH raktai

Kiekvienas kompiuteris su TPM, saugumo lustu, įtaisytu daugumoje nešiojamųjų kompiuterių nuo 2016 m., gali turėti savo SSH raktą, susietą su tuo lustu. Niekas slapto niekada nekopijuojama tarp jūsų kompiuterių, o pametus nešiojamąjį kompiuterį reikia pašalinti vieną raktą. Paleiskite `omarchy security ssh key`, kad pamatytumėte šio kompiuterio viešąjį raktą. Pirmą kartą jis tokį sukuria.

Raktas veikia be slaptafrazės arba raginimo, o jo failas bet kuriame kitame įrenginyje yra nenaudingas, todėl jo negalima nukopijuoti ir naudoti kitur. Programa, veikianti jūsų vardu šiame kompiuteryje, vis tiek gali jį naudoti, kol ji veikia. TPM raktai yra ECDSA, o ne Ed25519, kuriuos priima ir GitHub, ir OpenSSH.

Kompiuteris be TPM, pavyzdžiui, Apple Silicon Mac, iš Omarchy rakto negauna. Atsineškite savo, su slaptafraze.

Norėdami naudoti raktą tarp savo kompiuterių, prisijunkite su `gh auth login`, kad SSH meniu matytumėte Publish ir Revoke.

1. Kiekviename kompiuteryje pasirinkite _Setup > Security > SSH > Publish Key to GitHub_ arba paleiskite `omarchy security ssh publish`. Jis sukuria raktą, jei tokio dar nėra, jį nukopijuoja ir atidaro GitHub puslapį jam pridėti. Pavadinkite jį kompiuterio vardu, kad galėtumėte juos atskirti. Tai taip pat leidžia jums `git push` per SSH.
2. Kompiuteryje, prie kurio norite prisijungti, pasirinkite _Setup > Security > SSH > Allow Logins_ ir pasirinkite paimti savo raktus iš GitHub.
3. Kai pridedate arba pašalinate kompiuterį, pasirinkite _Setup > Security > SSH > Sync Keys from GitHub_ (arba paleiskite `omarchy security ssh sync`) tuose kompiuteriuose, prie kurių jungiatės. Jis prideda nuo tada paskelbtus raktus ir pašalina tuos, kuriuos ištrynėte iš GitHub. Rankiniu būdu pridėti raktai paliekami ramybėje. Kiekviena paskyra susiejama su jos GitHub paskyros ID, todėl jei kas nors kitas kada nors perimtų jūsų naudotojo vardą, sinchronizavimas atsisakys, užuot įleidęs jų raktus. Pervadinę savo paskyrą, sinchronizuokite naują pavadinimą.

Norėdami pašalinti kompiuterį arba atjungti pamestą, pasirinkite _Setup > Security > SSH > Revoke Key on GitHub_ (arba paleiskite `omarchy security ssh revoke`). Jis atidaro GitHub puslapį su jūsų raktais ir parodo šio kompiuterio piršto atspaudą, kad galėtumėte ištrinti tinkamą, tada sinchronizuokite, kaip nurodyta 3 žingsnyje. Jei ištrinsite paskutinį raktą savo GitHub paskyroje, sinchronizavimas atsisakys, užuot jus užrakinęs lauke, todėl pašalinkite jo `github:` eilutę iš `~/.ssh/authorized_keys` rankiniu būdu.

Jei kiekvienas raktas sinchronizuotoje paskyroje jau turi vietinius SSH apribojimus, sinchronizavimas įrašo jos GitHub paskyros ID į `# omarchy-ssh-sync` komentarą faile `~/.ssh/authorized_keys`. Pašalinkite tą komentarą, kad nustotumėte sinchronizuoti, bet išsaugotumėte apribotus raktus.

GitHub pašalina raktus, kurie su juo nebuvo naudoti metus. Kompiuteris, kuris jungiasi tik prie kitų jūsų kompiuterių, taip iškris, o kitas sinchronizavimas pašalins jo prieigą.

## SSH agentas

Kompiuteryje su TPM Omarchy iš karto paleidžia SSH agentą: TPM agentą, kuris saugo šio kompiuterio raktą. Kiti raktai, kuriuos pridedate su `ssh-add`, toliau patenka į OpenSSH nuosavą agentą už jo, todėl vienas agentas aptarnauja abu, o rakto slaptafrazę įvedate vieną kartą per prisijungimą.

Jei anksčiau nustatėte senesnį gcr agentą, Omarchy jį paliko ramybėje. Pasirinkite _Setup > Security > SSH > Switch to TPM_, kad persikeltumėte, tada atsijunkite ir prisijunkite iš naujo. Jis sukuria šio kompiuterio raktą, o jei `~/.ssh/config` siunčia ssh į gcr, jis nukreipia tą eilutę į TPM agentą ir palieka seną failą kaip `~/.ssh/config.bak`. Paleiskite `ssh-add path/to/private-key` po kiekvieno prisijungimo, kad atrakintumėte raktą, kurį gcr atrakindavo iš jūsų raktų žiedo.

Jei SSH naudojate 1Password, jo `IdentityAgent` eilutė faile `~/.ssh/config` siunčia ssh pro šio kompiuterio raktą, ir `omarchy security ssh key` tai pasako. Pašalinkite tą eilutę, kad naudotumėte TPM raktą, arba palikite abu: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parodo, kaip leisti TPM agentui pasiekti ir 1Password raktus.

## Užkarda

Užkarda pagal numatytuosius nustatymus įjungta ir blokuoja visą įeinantį srautą, su keliomis išimtimis:

| Leidžiama įeiti | Kodėl |
| --- | --- |
| 53317 prievadas | [LocalSend](https://localsend.org/) failų bendrinimas |
| Multicast DNS (5353 prievadas) | Leidžia spausdintuvams ir kitiems įrenginiams jūsų tinkle rasti vieniems kitus. Ten taip pat skelbiamas jūsų kompiuterio pavadinimas. |
| Ping, DHCP ir UPnP aptikimas | Standartiniai UFW leidimai, įskaitant adreso gavimą iš jūsų maršruto parinktuvo |
| DNS užklausos iš Docker konteinerių | Priimamos tik Docker tilto adresu (172.17.0.1), paties kompiuterio vardų serverio, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai yra užrakinti, nors galėtumėte tikėtis, kad jie atviri:

- **SSH išjungtas**, kol jo neįjungsite per _Setup > Security > SSH > Allow Logins_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su spartos ribojimu prieš grubios jėgos atakas). _Stop Logins_ tame pačiame meniu jį vėl išjungia.
- **Docker negali netyčia atidaryti prievadų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų atviri.

## Iš kur gaunama jūsų programinė įranga

Pagal numatytuosius nustatymus Omarchy pasikliauja tik paketais iš nuosavų Arch core/extra/multilib saugyklų (ARM įrenginiuose – Arch Linux ARM) ir savo Omarchy Package Repository. Integruoti naršyklės ir redaktoriaus diegimo įrankiai taip pat naudoja šias saugyklas. Vis tiek galite diegti programinę įrangą iš AUR naudodami _Install > AUR_.

Omarchy platinimo infrastruktūra (ISO, Omarchy paketai, Arch veidrodis) talpinama Cloudflare CDN, už jo DDoS apsaugos, kuri išlaiko ją pasiekiamą. Viskas pasirašyta, žr. [pasirašymo raktus](#signing-keys).

## Jau naudoto įrenginio perdavimas kitam

Jei perduodate savo įrenginį kam nors kitam, jums nereikia jo iš naujo įdiegti. Omarchy meniu paleiskite _Remove > Factory Reset_, patvirtinimui įveskite `reset`, jei paprašys, įveskite disko šifravimo slaptažodį ir perkraukite.

Tai ištrina kiekvieną naudotojo paskyrą ir viską, esantį `/home`, atmeta visus paketus ir sistemos pakeitimus, kuriuos atlikote nuo diegimo, ir išvalo įrenginio tapatybę: tinklo ryšius, pagrindinio kompiuterio raktus ir visa kita. Tai, kas pasileidžia, yra sąrankos vedlys iš pirmojo paleidimo, pasiruošęs naujajam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis šifruotas.

Trys dalykai, kuriuos reikia žinoti iš anksto:

- Tai veikia atkuriant bazinį [momentinį vaizdą](48-system-snapshots.md), kurį diegimo programa padaro, todėl tai pasiekiama tik įrenginiuose, įdiegtuose iš Omarchy ISO.
- Gamyklinis atstatymas nėra saugus ištrynimas. Nešifruotame diske jis ištrina jūsų failus, o šifruotame – pakeičia slaptažodį iš naujo nešifruodamas to, kas ten buvo. Jei duomenys buvo jautrūs, prieš iš naujo įdiegdami ir perduodami įrenginį naudokite disko gamintojo saugaus ištrynimo procedūrą.
- Jei įjungėte Secure Boot, [išjunkite jį](#turn-off-secure-boot) prieš atstatymą. Įrenginys, kuris dėl Secure Boot buvo perkeltas į systemd-boot, grįžta prie savo pradinės paleidyklės, todėl kitas jo savininkas Secure Boot nustato nuo pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas pasirašytas, todėl galite patikrinti, ar tai, ką atsisiuntėte, yra tai, ką Omarchy paskelbė. Viešasis raktas visiems ISO parašams ir Omarchy saugyklos paketams yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinti openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` jis taip pat yra, ir per jį bet koks būsimo rakto pakeitimas pasiekia jūsų įrenginį.

Bet kurio ISO leidimo parašą galite rasti prie jo URL pridėję `.sig`, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO prasideda `omarchy-cn` vietoj to, pavyzdžiui, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį prieš paleidžiant patikrinti, ar paleidyklė (maža programa, kuri paleidžia Omarchy) ir branduolys yra pasirašyti, todėl paleidimo metu negali įsikrauti niekas suklastota. Kasdieniam naudojimui jums jo nereikia, bet kai kuriems žaidimams reikia, pavyzdžiui, [Fortnite](23-gaming.md#fortnite).

Jis veikia daugumoje Intel ir AMD kompiuterių ir UEFI ARM64 įrenginiuose su TPM 2.0, ARM SMMU ir pasirašytu ARM64 branduoliu (`linux-omarchy-efi-signed`, pavyzdžiui, palaikomuose Snapdragon nešiojamuosiuose kompiuteriuose). Jis nepasiekiamas Macs, Raspberry Pi, Steam Deck ar ARM įrenginiuose be TPM 2.0 ar UEFI Secure Boot raktų tvarkymo.

Lengviausias būdas jį nustatyti yra _Setup > Security > Secure Boot_ Omarchy meniu (`Super + Space`), kuris veda jus per nustatymą ir po kiekvieno perkrovimo vėl atsidaro. Jei to meniu elemento nėra, Secure Boot šiame diegime nepasiekiamas. Toliau pateikti veiksmai yra tas pats dalykas, atliktas rankiniu būdu. MSI plokštėse taip pat patikrinkite programinės aparatinės įrangos išankstinį nustatymą 4 žingsnyje skyriuje [Įjungti Secure Boot](#turn-on-secure-boot).

Keletas veiksmų atliekama jūsų UEFI nustatymuose, programinės aparatinės įrangos sąrankos ekrane, kuris anksčiau vadinosi BIOS. `systemctl reboot --firmware-setup` perkrauna tiesiai į jį.

### Prieš pradėdami

Žinokite, ko atsisakote:

- Hibernacija neveikia, kol Secure Boot įjungtas.
- Kai kurių senesnių momentinių vaizdų negalima atkurti.

Tada patikrinkite kiekvieną iš šių dalykų:

- **Windows su BitLocker?** [Sustabdykite BitLocker](#windows-and-bitlocker) prieš keisdami ką nors savo UEFI nustatymuose.
- **Atnaujinta?** Paleiskite `omarchy update` ir perkraukite, jei jis to paprašo.
- **TPM 2.0 ir IOMMU įjungti?** Savo UEFI nustatymuose įjunkite **TPM 2.0**, saugumo lustą jūsų kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM), ir **IOMMU**, kuris atitveria, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi tai leisti. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blades, to neleidžia ir dar negali naudoti Secure Boot.
- **Vis dar naudojate Limine su MBR disku?** Prieš Omarchy galėdama perjungti į systemd-boot dėl Secure Boot, diskas, kuriame yra jūsų EFI sistemos skaidinys, turi naudoti GPT. Perjungimas sustoja prieš darydamas pakeitimus, jei randa MBR (`dos`).
- **Kuri paleidyklė?** Paleiskite `omarchy boot backend`. Jei jis sako `limine`, turite naudoti meniu, o ne toliau pateiktus veiksmus, nes jis pirmiausia perkelia jūsų kompiuterį į systemd-boot, paleidyklę, kurios reikia Secure Boot. Tam reikia dviejų perkrovimų ir to negalima atšaukti. Perkėlimas ištrina jūsų senesnius momentinius vaizdus, o Windows gali iškristi iš paleidimo meniu, todėl prieš pradėdami įsitikinkite, kad jūsų kompiuterio nuosavas paleidimo meniu gali paleisti Windows.

### Įjungti Secure Boot

1. Patikrinkite, ar jūsų kompiuteris pasiruošęs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei jis nieko nespausdina, esate pasiruošę. Jei jis praneša apie problemą, ją pašalinkite (žr. [Trikčių šalinimą](#troubleshooting)) ir paleiskite patikrinimą dar kartą.

2. Jei jau nustatėte Omarchy Secure Boot ir išsaugojote jo raktus arba tvarkote savo raktus su `sbctl`, pereikite prie 3 žingsnio. Jei pasikliaujate kitais tinkintais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tuos raktus tvarko. Jų pakeitimas gali sustabdyti kitos operacinės sistemos paleidimą. Priešingu atveju perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup` ir atlikite toliau pateiktus veiksmus pagal savo programinę aparatinę įrangą, kad įjungtumėte Setup Mode. Išsaugokite galutinius pakeitimus ir paleiskite Omarchy.

3. Grįžę į Omarchy, įregistruokite Secure Boot raktus:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 įrenginyje perkraukite tiesiai į UEFI nustatymus su `systemctl reboot --firmware-setup` ir prieš paleisdami Omarchy nustatykite **Secure Boot** į **Enabled**. Pirmą kartą paleidžiant iškart po **Clear All Secure Boot Keys**, HP programinė aparatinė įranga gali vieną kartą ištrinti naujai įregistruotus raktus (net ir įeinant į UEFI tiesiogiai); jei UEFI vis dar rodo **Platform Key: Not Enrolled**, išeikite neišsaugodami, įregistruokite dar kartą, tada UEFI įjunkite **Secure Boot**. Kituose modeliuose perkraukite įprastai.

4. Dauguma kompiuterių po to Secure Boot įsijungia patys. Jei jūsiškis ne, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

   MSI plokštėse, jei jūsų UEFI nustatymuose yra **Secure Boot Preset** parinktis, įsitikinkite, kad ji nustatyta į **Maximum Security**, net jei Secure Boot įsijungė automatiškai. Padarykite tai prieš atnaujindami BitLocker, jei jį sustabdėte. **Hardware/OS Compatibility** išankstinis nustatymas gali leisti paleidimo komponentus, kurie neatitinka parašo patikrinimų.

5. Patikrinkite, ar jis veikia. Kiekvienoje eilutėje turi būti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Naudokite savo programinei aparatinai įrangai skirtus veiksmus, kad įjungtumėte Setup Mode. Kitų gamintojų atveju pasirinkite parinktį, kuri išvalo **visus** Secure Boot raktus. **Restore Factory Keys** rinkitės tik tada, kai tie veiksmai to reikalauja. Venkite **Reset All Keys** ir **Reset BIOS Defaults**. Meniu pavadinimai skirtinguose modeliuose skiriasi, todėl patikrinkite savo kompiuterio vadovą, jei nerandate parinkties.

| Gamintojas | Kur rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Modeliuose su InsydeH2O _Security_ meniu (pavyzdžiui, XPS 13 DX13260) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ įjunkite **Custom Mode** ir nustatykite **Delete all Keys** į **YES**; priimkite bet kokį patvirtinimo kodą, parodytą perkrovimo metu. Žr. [Trikčių šalinimą](#troubleshooting). Jei po to darbalaukyje su vaizdo plokšte ekranas paleidimo metu lieka juodas, prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** neišvalo jų visų. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei jis pasiūlys **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (arba _Boot Options_ OmniBook įrenginyje): **Clear All Secure Boot Keys**, tada patvirtinkite perkraudami. |
| **Framework** | _Security > Secure Boot > PK Options_: ištrinkite tik **Platform Key (PK)**. Palikite **Enforce Secure Boot** kaip yra, kol trináte PK. Venkite **Erase all Secure Boot Settings**, kuris paveiktoje programinėje aparatinėje įrangoje gali paslėpti Secure Boot būseną nuo Linux. Jei jau ištrynėte raktus, išjunkite **Enforce Secure Boot**, pasirinkite **Restore Secure Boot to Factory Settings**, tada išsaugokite ir vieną kartą paleiskite Omarchy. Grįžkite į programinę aparatinę įrangą, kad ištrintumėte PK, ir palikite **Enforce Secure Boot** išjungtą, kol Omarchy įregistruos savo raktus. Po įregistravimo ir perkrovimo vėl įjunkite **Enforce Secure Boot** UEFI, jei Secure Boot lieka išjungtas. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas, ir jis gali pareikalauti savo atkūrimo rakto, kai pasikeičia paleidimo sąranka. Todėl jei taip pat naudojate Windows su BitLocker, sustabdykite jį, kol nustatote Secure Boot. (Čia pakanka sustabdyti. Diegti Omarchy greta Windows yra kitaip: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Tada, prieš keisdami bet kokius UEFI nustatymus, Windows atidarykite terminalą kaip administratorius ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio nuosavo paleidimo meniu ir paleiskite tai administratoriaus terminale.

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
| Patikrinime minimi DKMS moduliai | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris sukūrė pats, ir Secure Boot negali jų įkelti. Pašalinkite nurodytą `-dkms` paketą ir jo likusį aplanką `/var/lib/dkms` arba pakeiskite jį pasirašyta Omarchy versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoj `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sustabdytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Savo UEFI nustatymuose įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM). Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU nepasiekiamas | Savo UEFI nustatymuose įjunkite **Intel VT-d** arba **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir perkraukite. |
| `immutable` rakto klaida registruojant | Esamas programinės aparatinės įrangos raktas gali blokuoti registravimą. Jei nustatote su naujais raktais, vadovaukitės [savo programinei aparatinai įrangai skirtomis instrukcijomis](#clearing-secure-boot-keys), kad įjungtumėte Setup Mode. |
| Sąranka vis prašo išvalyti raktus arba UEFI siūlo tik **Audit Mode** | Paveiktoje Dell programinėje aparatinėje įrangoje išvalykite visus Secure Boot raktus ir UEFI pasirinkite **Audit Mode**. XPS 13 DX13260 InsydeH2O programinėje aparatinėje įrangoje (_Security_ skirtuke) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ nustatykite **Custom Mode** į **Enabled** ir **Delete all Keys** į **YES** ir priimkite patvirtinimo kodą, parodytą perkrovimo metu. Secure Boot vykdymas lieka išjungtas, kol programinė aparatinė įranga veikia Audit Mode režimu. Paleiskite Omarchy ir atidarykite _Setup > Security > Secure Boot_. Pasirinkite **Re-enroll Secure Boot keys**, jei tai siūloma, tada patvirtinkite **Enable Secure Boot now?** ir vadovaukitės vedlio perkrovimo instrukcijomis. |
| `SecureBoot=0` po perkrovimo | Savo UEFI nustatymuose įjunkite **Secure Boot**. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy paleidimo failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, nurodytam `sbctl tracking` eilutėje. Jei klaida nurodo branduolį, iš naujo jį įdiekite su `sudo pacman -S linux-omarchy`. Jei ji nurodo paleidyklę, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atstatymas arba momentinio vaizdo atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |
