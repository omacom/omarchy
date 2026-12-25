# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai skirta būti operacine sistema, kurią galite naudoti dirbdami _tikrą darbą_ _tikrame pasaulyje_, kur praradus nešiojamąjį kompiuterį negali kilti saugumo ekstremali situacija. Iš karto, be jokios jūsų sąrankos:

- **Dabartinis Omarchy ISO šifruoja jūsų sistemą ir failus.** Jis naudoja LUKS, standartinį Linux disko šifravimą. Jūsų disko slaptažodis apsaugo jūsų failus, jei jūsų kompiuteris pamestas ar pavogtas. Senesni diegimai galėjo būti nustatyti be šifravimo.
- **Ugniasienė įjungta.** Visas gaunamas srautas blokuojamas, išskyrus tą mažą dalį, kurios reikia namų tinklui. Žr. [ugniasienę](#the-firewall).
- **Saugos pataisos pasiekia greitai.** Arch, distribucija, kuria remiasi Omarchy, yra slenkančio leidimo distribucija, todėl bet kurio pažeidžiamumo pataisa pasiekiama vos tik ji supakuojama. Paleiskite `omarchy update` ir ją turite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusi šio skyriaus dalis yra tai, ką galite keisti: jūsų slaptažodžiai, kada kompiuteris jų prašo, kaip perduoti kompiuterį ir Secure Boot. Dėl prisijungimo piršto atspaudu ir FIDO2 žr. [aparatinės įrangos autentifikavimą](38-hardware-authentication.md).

## Slaptažodžių keitimas

Šifruotas diegimas turi du slaptažodžius: vienas atrakina diską paleidimo metu, kitas skirtas prisijungimui ir `sudo`. Sąranka nustato juos vienodus, o _Update > Password_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie lieka vienodi. Jis prašo dabartinio disko slaptažodžio, tada naujojo, pakeičia disko, o tada nustato jūsų prisijungimo slaptažodį, kad atitiktų.

- Kompiuteryje be disko šifravimo jis keičia tik jūsų prisijungimo slaptažodį.
- Jei keitimas nutrūksta, paleiskite _Update > Password_ dar kartą. Jis paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį į jį.
- Norėdami pakeisti kito šifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų klausti, dažniausiai kai AI agentas už jus atlieka ilgą sistemos darbo atkarpą. _Setup > Security > Passwordless Sudo_ tai įjungia, ir tai lieka įjungta, taip pat ir po paleidimų iš naujo, kol neišjungsite. Raudona įspėjimo piktograma visą laiką yra viršutinėje juostoje šalia kitų indikatorių. Spustelėkite ją arba paleiskite komandą dar kartą, kad išjungtumėte sudo be slaptažodžio. Iš terminalo tai yra `omarchy security passwordless sudo`.

Jei komanda praneša apie autorizavimo ar valymo klaidą, išspręskite ją prieš bandydami dar kartą: klaida nereiškia, kad sudo be slaptažodžio išjungtas.

Apsvarstykite tai blaiviai: kol tai įjungta, viskas, kas veikia kaip jūsų naudotojas, gali daryti bet ką kaip root, nepaklausta. Tam tai ir skirta, ir tai yra visa rizika.

## Disko užraktas

Kompiuteryje su TPM 2.0 saugos lustu _Setup > Security > Disk Lock_ susieja jūsų šifruotą diską su šiuo kompiuteriu. Paleidimo metu vis tiek įvedate tą patį disko slaptažodį, bet jis veikia tik kartu su lustu, todėl kažkas, kas išima diską arba jį nukopijuoja, negali jo atidaryti vien su slaptažodžiu. Naujas diegimas paprastai tai įjungia pats, kai kompiuteris tai palaiko, bet palieka išjungta jūsų pačių paruoštame šifruotame diske.

Įjungus gaunate atkūrimo raktą, nebent diskas tokį jau turi. Saugokite jį savo slaptažodžių tvarkyklėje: jis atidaro diską, jei lustas kada nors nustatomas iš naujo ar pakeičiamas. Pasirinkite Disk Lock dar kartą, kad jį išjungtumėte, ką turėtumėte padaryti prieš perkeldami diską į kitą kompiuterį ar keisdami pagrindinę plokštę. Terminale tą patį daro `omarchy security tpm`.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi paleisti be nieko, kas įvestų disko slaptažodį: nuotolinis kompiuteris, namų serveris arba tas, kurį perdavėte agentui. _Setup > Security > Passwordless Login_ į paleidimo atvaizdą įdeda raktą, kuris atrakina diską, todėl kompiuteris paleidžiamas tiesiai į jūsų darbalaukį. Pažadinus iš miego taip pat nebeprašoma jūsų slaptažodžio. Tai lieka įjungta, su raudona įspėjimo piktograma viršutinėje juostoje, kol nespustelėsite tos piktogramos arba nepaleisite to dar kartą, kad išjungtumėte, o tai pašalina raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo kompiuterio nuo kažko, kas jį paima: raktas keliauja kartu su juo. Įjunkite tai tik tiek laiko, kiek jums reikia. (Dėl tokių kompiuterių diegimo be priežiūros žr. [diegimus be priežiūros](06-unattended-installs.md).)

## SSH raktai

Kiekvienas kompiuteris su TPM, saugos lustu, įmontuotu į daugumą nešiojamųjų kompiuterių nuo 2016 m., gali turėti savo SSH raktą, susietą su tuo lustu. Jokia paslaptis niekada nekopijuojama tarp jūsų kompiuterių, o pamesti nešiojamąjį kompiuterį reiškia pašalinti vieną raktą. Paleiskite `omarchy security ssh key`, kad pamatytumėte šio kompiuterio viešąjį raktą. Pirmą kartą jis tokį sukuria.

Raktas veikia be slaptafrazės ar raginimo, o jo failas bevertis bet kuriame kitame kompiuteryje, todėl jo negalima nukopijuoti ir naudoti kitur. Programa, veikianti kaip jūs šiame kompiuteryje, vis tiek gali jį naudoti, kol veikia. TPM raktai yra ECDSA, o ne Ed25519, kuriuos priima ir GitHub, ir OpenSSH.

Kompiuteris be TPM, pavyzdžiui, Apple Silicon Mac, rakto iš Omarchy negauna. Atsineškite savo, su slaptafraze.

Norėdami naudoti raktą tarp savo kompiuterių, prisijunkite su `gh auth login`, kad SSH meniu atsirastų Publish ir Revoke.

1. Kiekviename kompiuteryje pasirinkite _Setup > Security > SSH > Publish Key to GitHub_ arba paleiskite `omarchy security ssh publish`. Jis sukuria raktą, jei jo dar nėra, jį nukopijuoja ir atidaro GitHub puslapį jam pridėti. Pavadinkite jį kompiuterio pavadinimu, kad galėtumėte juos atskirti. Tai taip pat leidžia jums atlikti `git push` per SSH.
2. Kompiuteryje, prie kurio norite prisijungti, pasirinkite _Setup > Security > SSH > Allow Logins_ ir pasirinkite paimti savo raktus iš GitHub.
3. Kai pridedate arba išleidžiate į pensiją kompiuterį, tuose, prie kurių jungiatės, pasirinkite _Setup > Security > SSH > Sync Keys from GitHub_ (arba paleiskite `omarchy security ssh sync`). Jis prideda nuo to laiko paskelbtus raktus ir pašalina tuos, kuriuos ištrynėte iš GitHub. Raktai, kuriuos pridėjote rankiniu būdu, paliekami ramybėje. Kiekviena paskyra susieta su jos GitHub paskyros ID, todėl jei kas nors kitas kada nors perimtų jūsų naudotojo vardą, sinchronizavimas atsisakys, užuot įleidęs jų raktus. Pervadinę savo paskyrą, sinchronizuokite naują pavadinimą.

Norėdami išleisti kompiuterį į pensiją arba atjungti pamestąjį, pasirinkite _Setup > Security > SSH > Revoke Key on GitHub_ (arba paleiskite `omarchy security ssh revoke`). Jis atidaro GitHub puslapį su jūsų raktais ir parodo šio kompiuterio piršto atspaudą, kad galėtumėte ištrinti tinkamą, tada sinchronizuokite, kaip nurodyta 3 veiksme. Jei ištrinate paskutinį raktą savo GitHub paskyroje, sinchronizavimas atsisakys, užuot jus užrakinęs, todėl pašalinkite jo `github:` eilutę iš `~/.ssh/authorized_keys` rankiniu būdu.

Jei kiekvienas sinchronizuotos paskyros raktas jau turi vietinius SSH apribojimus, sinchronizavimas įrašo jos GitHub paskyros ID į `# omarchy-ssh-sync` komentarą faile `~/.ssh/authorized_keys`. Pašalinkite tą komentarą, kad sustabdytumėte sinchronizavimą, išsaugodami savo apribotus raktus.

GitHub pašalina raktus, kurie nebuvo su juo naudojami metus. Kompiuteris, kuris jungiasi tik prie kitų jūsų kompiuterių, tokiu būdu nukris, o kitas sinchronizavimas pašalins jo prieigą.

## SSH agentas

Kompiuteryje su TPM Omarchy iš karto paleidžia SSH agentą: TPM agentą, kuris saugo šio kompiuterio raktą. Kiti raktai, kuriuos pridedate su `ssh-add`, patenka į paties OpenSSH agentą už jo, todėl vienas agentas aptarnauja abu, o rakto slaptafrazę įvedate kartą per prisijungimą.

Jei anksčiau nustatėte senesnį gcr agentą, Omarchy jį paliko ramybėje. Pasirinkite _Setup > Security > SSH > Switch to TPM_, kad pereitumėte, tada atsijunkite ir vėl prisijunkite. Jis sukuria šio kompiuterio raktą, o jei `~/.ssh/config` siunčia ssh į gcr, jis nukreipia tą eilutę į TPM agentą ir išsaugo seną failą kaip `~/.ssh/config.bak`. Po kiekvieno prisijungimo paleiskite `ssh-add path/to/private-key`, kad atrakintumėte raktą, kurį gcr atrakindavo iš jūsų raktų pakabuko.

Jei naudojate 1Password SSH, jo `IdentityAgent` eilutė faile `~/.ssh/config` siunčia ssh pro šio kompiuterio raktą, ir `omarchy security ssh key` tai pasako. Pašalinkite tą eilutę, kad naudotumėte TPM raktą, arba palikite abu: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parodo, kaip leisti TPM agentui pasiekti ir 1Password raktus.

## Ugniasienė

Ugniasienė įjungta pagal numatymą ir blokuoja visą gaunamą srautą, su keliomis išimtimis:

| Kas leidžiama į vidų | Kodėl |
| --- | --- |
| Prievadas 53317 | [LocalSend](https://localsend.org/) failų bendrinimas |
| Multicast DNS (prievadas 5353) | Leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vieniems kitus. Jis taip pat ten praneša jūsų kompiuterio pavadinimą. |
| Ping, DHCP ir UPnP aptikimas | UFW standartiniai leidimai, įskaitant adreso gavimą iš jūsų maršrutizatoriaus |
| DNS užklausos iš Docker konteinerių | Priimama tik Docker tilto adresu (172.17.0.1), paties kompiuterio rezolveryje, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai užrakinti, kurių galbūt tikitės atvirų:

- **SSH išjungtas**, kol jo neįjungsite per _Setup > Security > SSH > Allow Logins_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (bandymų perrinkti greitis ribojamas). _Stop Logins_ tame pačiame meniu jį vėl išjungia.
- **Docker negali netyčia atidaryti prievadų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų atskleisti.

## Iš kur gaunama jūsų programinė įranga

Pagal numatymą Omarchy remiasi tik paketais iš pačių Arch core/extra/multilib saugyklų (ARM kompiuteriuose – Arch Linux ARM) ir savo Omarchy paketų saugyklos. Galite įdiegti programinę įrangą iš AUR, bet bazinis diegimas to nedaro. Tik keli pasirenkami diegimai, pavyzdžiui, trečiųjų šalių naršyklės, traukia iš AUR.

Omarchy platinimo infrastruktūra (ISO, Omarchy paketai, Arch veidrodis) talpinama Cloudflare CDN, už jo DDoS apsaugos, kuri išlaiko ją pasiekiamą. Viskas pasirašyta, žr. [pasirašymo raktus](#signing-keys).

## Naudoto kompiuterio perdavimas

Jei perduodate savo kompiuterį kam nors kitam, neturite jo diegti iš naujo. Paleiskite _Remove > Factory Reset_ Omarchy meniu, įveskite `reset` patvirtinimui, įveskite disko šifravimo slaptažodį, jei prašoma, ir paleiskite iš naujo.

Tai ištrina kiekvieną naudotojo paskyrą ir viską, kas yra `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos padarėte nuo diegimo, ir išvalo kompiuterio tapatybę: tinklo ryšius, pagrindinio kompiuterio raktus ir viską. Kas pasileidžia, tai pirmojo paleidimo sąrankos vedlys, pasiruošęs naujajam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis šifruotas.

Trys dalykai, kuriuos reikia žinoti iš anksto:

- Tai veikia atkuriant bazinę [momentinę kopiją](48-system-snapshots.md), kurią daro diegimo programa, todėl tai pasiekiama tik kompiuteriuose, įdiegtuose iš Omarchy ISO.
- Gamyklinis atkūrimas nėra saugus ištrynimas. Nešifruotame diske jis ištrina jūsų failus, o šifruotame pakeičia slaptažodį iš naujo nešifruodamas to, kas ten buvo. Jei duomenys buvo jautrūs, prieš diegdami iš naujo ir perduodami kompiuterį naudokite disko gamintojo saugaus ištrynimo procedūrą.
- Jei įjungėte Secure Boot, [išjunkite jį](#turn-off-secure-boot) prieš atkūrimą. Kompiuteris, kuris dėl Secure Boot buvo perkeltas į systemd-boot, grįžta prie savo pradinės paleidimo įkrovos programos, todėl jo kitas savininkas nustato Secure Boot nuo pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas yra pasirašytas, todėl galite patikrinti, kad tai, ką atsisiuntėte, yra tai, ką Omarchy paskelbė. Visų ISO parašų ir Omarchy saugyklos paketų viešasis raktas yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinkite openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` jis taip pat yra, ir per jį bet koks būsimas rakto pakeitimas pasieks jūsų kompiuterį.

Bet kurio ISO leidimo parašą galite rasti prie jo URL pridėję `.sig`, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO vietoj to prasideda `omarchy-cn`, pavyzdžiui, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot verčia jūsų kompiuterį patikrinti, kad paleidimo įkrovos programa (maža programa, kuri paleidžia Omarchy) ir branduolys yra pasirašyti, prieš juos paleidžiant, todėl niekas suklastota negali būti įkelta paleidimo metu. Kasdieniam naudojimui jums jo nereikia, bet kai kuriems žaidimams reikia, pavyzdžiui, [Fortnite](23-gaming.md#fortnite).

Jis veikia daugumoje Intel ir AMD PC, ir UEFI ARM64 kompiuteriuose su TPM 2.0, ARM SMMU ir pasirašytu ARM64 branduoliu (`linux-omarchy-efi-signed`, pavyzdžiui, palaikomuose Snapdragon nešiojamuosiuose kompiuteriuose). Jis nepasiekiamas Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 arba ARM kompiuteriuose be TPM 2.0 arba UEFI Secure Boot raktų valdymo. ZBook reikia miego apėjimo, kuris prieštarauja Secure Boot.

Paprasčiausias būdas jį nustatyti yra _Setup > Security > Secure Boot_ Omarchy meniu (`Super + Space`), kuris veda jus per sąranką ir vėl atsidaro po kiekvieno paleidimo iš naujo. Jei to meniu elemento nėra, Secure Boot šiame diegime nepasiekiamas. Toliau pateikti veiksmai yra tas pats, atliekamas rankiniu būdu. MSI plokštėse taip pat patikrinkite programinės-aparatinės įrangos išankstinį nustatymą 4 veiksme skyriuje [Secure Boot įjungimas](#turn-on-secure-boot).

Keli veiksmai atliekami jūsų UEFI nustatymuose, programinės-aparatinės įrangos sąrankos ekrane, kuris anksčiau buvo vadinamas BIOS. `systemctl reboot --firmware-setup` paleidžia tiesiai į jį.

### Prieš pradedant

Žinokite, ko atsisakote:

- Užmigdymas neveikia, kol įjungtas Secure Boot.
- Kai kurių senesnių momentinių kopijų negalima atkurti.

Tada patikrinkite kiekvieną iš šių:

- **Windows su BitLocker?** [Sustabdykite BitLocker](#windows-and-bitlocker) prieš keisdami ką nors savo UEFI nustatymuose.
- **Atnaujinta?** Paleiskite `omarchy update` ir paleiskite iš naujo, jei jis to prašo.
- **TPM 2.0 ir IOMMU įjungti?** Savo UEFI nustatymuose įjunkite **TPM 2.0**, saugos lustą jūsų kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM), ir **IOMMU**, kuris atitveria tai, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi jums tai leisti. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blades, to neleidžia ir kol kas negali naudoti Secure Boot.
- **Vis dar naudojate Limine su MBR disku?** Prieš Omarchy galėdama perjungti į systemd-boot dėl Secure Boot, diskas, kuriame yra jūsų EFI sistemos skaidinys, turi naudoti GPT. Perjungimas sustoja prieš darydamas pakeitimus, jei randa MBR (`dos`).
- **Kuri paleidimo įkrovos programa?** Paleiskite `omarchy boot backend`. Jei jis sako `limine`, turite naudoti meniu, o ne toliau pateiktus veiksmus, nes jis pirmiausia perkelia jūsų kompiuterį į systemd-boot, paleidimo įkrovos programą, kurios reikia Secure Boot. Tam reikia dviejų paleidimų iš naujo ir to negalima atšaukti. Perkėlimas ištrina jūsų senesnes momentines kopijas, o Windows gali iškristi iš paleidimo meniu, todėl prieš pradėdami įsitikinkite, kad jūsų kompiuterio paties paleidimo meniu gali paleisti Windows.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris pasiruošęs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei jis nieko nespausdina, esate pasiruošę. Jei jis praneša apie problemą, ją ištaisykite (žr. [Trikčių šalinimą](#troubleshooting)) ir paleiskite patikrinimą dar kartą.

2. Jei jau nustatėte Omarchy Secure Boot ir išsaugojote jo raktus arba valdote savo raktus su `sbctl`, pereikite prie 3 veiksmo. Jei remiatės kitais pasirinktiniais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tuos raktus valdo. Jų išvalymas gali sustabdyti kitos operacinės sistemos paleidimą. Kitu atveju paleiskite iš naujo į savo UEFI nustatymus su `systemctl reboot --firmware-setup`, išvalykite visus Secure Boot raktus, kaip parodyta toliau pateiktoje lentelėje, tada išsaugokite ir išeikite.

3. Grįžę į Omarchy, įrašykite Secure Boot raktus:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 kompiuteryje paleiskite tiesiai į UEFI nustatymus su `systemctl reboot --firmware-setup` ir prieš paleisdami Omarchy nustatykite **Secure Boot** į **Enabled**. Pirmojo paleidimo metu iškart po **Clear All Secure Boot Keys** HP programinė-aparatinė įranga gali vieną kartą ištrinti naujai įrašytus raktus (net ir įeinant į UEFI tiesiogiai); jei UEFI vis tiek rodo **Platform Key: Not Enrolled**, išeikite neišsaugodami, įrašykite dar kartą, tada UEFI įjunkite **Secure Boot**. Kituose modeliuose paleiskite įprastai iš naujo.

4. Dauguma kompiuterių po to Secure Boot įjungia patys. Jei jūsiškis to nedaro, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

   MSI plokštėse, jei jūsų UEFI nustatymuose yra parinktis **Secure Boot Preset**, įsitikinkite, kad ji nustatyta į **Maximum Security**, net jei Secure Boot įsijungė automatiškai. Padarykite tai prieš atnaujindami BitLocker, jei jį sustabdėte. Išankstinis nustatymas **Hardware/OS Compatibility** gali leisti paleidimo komponentus, kurie nepraeina parašo patikrinimų.

5. Patikrinkite, kad jis veikia. Kiekviena eilutė turėtų sakyti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Pasirinkite parinktį, kuri išvalo **visus** raktus. Nesirinkite **Restore Factory Keys**, **Reset All Keys** arba **Reset BIOS Defaults**. Meniu pavadinimai skiriasi tarp modelių, todėl patikrinkite savo kompiuterio vadovą, jei nerandate.

| Gamintojas | Kur rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Modeliuose su InsydeH2O _Security_ meniu (pavyzdžiui, XPS 13 DX13260) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ įjunkite **Custom Mode** ir nustatykite **Delete all Keys** į **YES**; priimkite bet kokį patvirtinimo kodą, parodytą paleidžiant iš naujo. Žr. [Trikčių šalinimą](#troubleshooting). Jei po to paleidimo metu ekranas lieka juodas staliniame kompiuteryje su vaizdo plokšte, vietoj to prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** neišvalo jų visų. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei jis siūlo **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (arba _Boot Options_ OmniBook): **Clear All Secure Boot Keys**, tada patvirtinkite, kai paleidžiate iš naujo. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Palikite **Enforce Secure Boot** įjungtą. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas, ir jis gali reikalauti savo atkūrimo rakto, kai pasikeičia paleidimo sąranka. Todėl jei taip pat naudojate Windows su BitLocker, sustabdykite jį, kol nustatote Secure Boot. (Sustabdymo čia pakanka. Omarchy diegimas šalia Windows yra kitoks: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Tada, prieš keisdami bet kokius UEFI nustatymus, atidarykite terminalą kaip administratorius Windows ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio paties paleidimo meniu ir paleiskite tai administratoriaus terminale.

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

4. Jei sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Sprendimas |
|---|---|
| Patikrinimas mini DKMS modulius | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris sukūrė pats, o Secure Boot negali jų įkelti. Pašalinkite `-dkms` paketą, kurį jis įvardija, ir jo likusį aplanką `/var/lib/dkms`, arba pakeiskite jį Omarchy pasirašyta versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoj `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM) savo UEFI nustatymuose. Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU nepasiekiamas | Įjunkite **Intel VT-d** arba **AMD-Vi** savo UEFI nustatymuose. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir paleiskite iš naujo. |
| `immutable` rakto klaida įrašymo metu | Jūsų programinė-aparatinė įranga galėjo išvalyti tik vieną raktą. Jei nustatote su naujais raktais, naudokite parinktį, kuri išvalo **visus** Secure Boot raktus. |
| Sąranka vis prašo išvalyti raktus arba UEFI siūlo tik **Audit Mode** | Pažeistoje Dell programinėje-aparatinėje įrangoje išvalykite visus Secure Boot raktus ir UEFI pasirinkite **Audit Mode**. XPS 13 DX13260 InsydeH2O programinėje-aparatinėje įrangoje (_Security_ skirtukas) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ nustatykite **Custom Mode** į **Enabled** ir **Delete all Keys** į **YES** ir priimkite patvirtinimo kodą, parodytą paleidžiant iš naujo. Secure Boot vykdymas lieka išjungtas, kol programinė-aparatinė įranga yra Audit Mode. Paleiskite Omarchy ir atidarykite _Setup > Security > Secure Boot_. Pasirinkite **Re-enroll Secure Boot keys**, jei siūloma, tada patvirtinkite **Enable Secure Boot now?** ir vykdykite vedlio paleidimo iš naujo instrukcijas. |
| `SecureBoot=0` po paleidimo iš naujo | Įjunkite **Secure Boot** savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy paleidimo failus. Paleiskite `sudo omarchy boot secure status` ir naudokite `sudo sbctl remove-file <path>` kiekvienam keliui, nurodytam `sbctl tracking` eilutėje. Jei klaida įvardija branduolį, įdiekite jį iš naujo su `sudo pacman -S linux-omarchy`. Jei ji įvardija įkrovos programą, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atkūrimas arba momentinės kopijos atkūrimas atsisako veikti | [Pirmiausia išjunkite Secure Boot](#turn-off-secure-boot). |
