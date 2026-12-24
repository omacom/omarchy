# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _tikram darbui_ _tikrame pasaulyje_, kur nešiojamojo kompiuterio praradimas negali virsti saugumo krize. Vos įdiegus, jums nieko nenustatant:

- **Dabartinis Omarchy ISO šifruoja jūsų sistemą ir failus.** Jis naudoja LUKS, standartinį Linux disko šifravimą. Jūsų disko slaptažodis apsaugo jūsų failus, jei jūsų kompiuteris pametamas arba pavagiamas. Senesni diegimai galėjo būti nustatyti be šifravimo.
- **Ugniasienė įjungta.** Visas įeinantis srautas blokuojamas, išskyrus tą nedidelę dalį, kurios reikia namų tinklui. Žr. [ugniasienę](#the-firewall).
- **Saugos pataisos atkeliauja greitai.** Arch, platinimas, kuriuo pagrįsta Omarchy, yra nuolat atnaujinamas platinimas, todėl bet kurio pažeidžiamumo pataisa pasiekiama, kai tik ji supakuojama. Paleiskite `omarchy update` ir ją turėsite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusioje šio skyriaus dalyje aprašoma, ką galite keisti: savo slaptažodžius, kada kompiuteris jų prašo, kaip perduoti kompiuterį kitam ir Secure Boot. Apie prisijungimą piršto atspaudu ir FIDO2 žr. [aparatinį autentifikavimą](38-hardware-authentication.md).

## Slaptažodžių keitimas

Šifruotas diegimas turi du slaptažodžius: vienas atrakina diską įkrovos metu, kitas skirtas prisijungimui ir `sudo`. Sąranka juos padaro vienodus, o _Update > Password_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie lieka vienodi. Ji paprašo dabartinio disko slaptažodžio, tada naujo, pakeičia disko slaptažodį ir tada nustato jūsų prisijungimo slaptažodį, kad jis atitiktų.

- Kompiuteryje be disko šifravimo ji keičia tik jūsų prisijungimo slaptažodį.
- Jei keitimas nutrūksta, dar kartą paleiskite _Update > Password_. Ji paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį į jį.
- Norėdami pakeisti kito šifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų klausti, dažniausiai kai AI agentas už jus ilgai atlieka sistemos darbus. _Setup > Security > Passwordless Sudo_ tai įjungia, ir tai lieka įjungta, taip pat ir po perkrovimų, kol neišjungsite. Raudona įspėjimo piktograma visą laiką yra viršutinėje juostoje šalia kitų indikatorių. Spustelėkite ją arba dar kartą paleiskite komandą, kad išjungtumėte sudo be slaptažodžio. Iš terminalo tai yra `omarchy security passwordless sudo`.

Jei komanda praneša apie autorizavimo arba valymo klaidą, pašalinkite ją prieš bandydami dar kartą: klaida nereiškia, kad sudo be slaptažodžio išjungtas.

Būkite dėl to blaivūs: kol tai įjungta, viskas, kas veikia su jūsų naudotoju, gali daryti bet ką kaip root, nebūdama paklausta. Tam tai ir skirta, ir būtent tai yra visa rizika.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi paleisti, kai šalia nėra nieko, kas įvestų disko slaptažodį: nuotolinis kompiuteris, namų serveris arba kompiuteris, kurį perdavėte agentui. _Setup > Security > Passwordless Login_ į įkrovos atvaizdą įdeda raktą, kuris atrakina diską, todėl kompiuteris paleidžiamas tiesiai į jūsų darbalaukį. Pabudęs iš miego jis taip pat nustoja prašyti jūsų slaptažodžio. Tai lieka įjungta, su raudona įspėjimo piktograma viršutinėje juostoje, kol nespustelėsite tos piktogramos arba nepaleisite to dar kartą, kad išjungtumėte, o tai pašalina raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo kompiuterio nuo to, kas jį paima: raktas keliauja kartu su juo. Įjunkite tai tik tiek laiko, kiek jums to reikia. (Apie tokių kompiuterių diegimą be priežiūros žr. [diegimus be priežiūros](06-unattended-installs.md).)

## SSH raktai

Kiekvienas kompiuteris su TPM, saugumo lustu, įmontuotu į daugumą nešiojamųjų kompiuterių nuo 2016 m., gali turėti savo SSH raktą, susietą su tuo lustu. Jokia paslaptis niekada nekopijuojama tarp jūsų kompiuterių, o nešiojamojo kompiuterio praradimas reiškia vieno rakto pašalinimą. Paleiskite `omarchy security ssh key`, kad pamatytumėte šio kompiuterio viešąjį raktą. Pirmą kartą jis tokį sukuria.

Raktas veikia be slaptafrazės ar raginimo, o jo failas bevertis bet kuriame kitame kompiuteryje, todėl jo negalima nukopijuoti ir naudoti kitur. Programa, veikianti kaip jūs šiame kompiuteryje, vis tiek gali jį naudoti, kol veikia. TPM raktai yra ECDSA, o ne Ed25519, kuriuos priima ir GitHub, ir OpenSSH.

Kompiuteris be TPM, pavyzdžiui, Apple Silicon Mac, iš Omarchy rakto negauna. Atsineškite savo, su slaptafraze.

Norėdami naudoti raktą tarp savo kompiuterių, prisijunkite su `gh auth login`, kad SSH meniu būtų rodomi Publish ir Revoke.

1. Kiekviename kompiuteryje pasirinkite _Setup > Security > SSH > Publish SSH Key to GitHub_ arba paleiskite `omarchy security ssh publish`. Jei rakto dar nėra, jis jį sukuria, nukopijuoja ir atveria GitHub puslapį, kuriame jį galima pridėti. Pavadinkite jį kompiuterio vardu, kad galėtumėte juos atskirti. Tai taip pat leidžia jums atlikti `git push` per SSH.
2. Kompiuteryje, prie kurio norite prisijungti, pasirinkite _Setup > Security > SSH > Allow SSH Logins_ ir pasirinkite gauti savo raktus iš GitHub.
3. Kai pridedate arba nustojate naudoti kompiuterį, kompiuteriuose, prie kurių prisijungiate, pasirinkite _Setup > Security > SSH > Sync SSH Keys from GitHub_ (arba paleiskite `omarchy security ssh sync`). Jis prideda nuo to laiko paskelbtus raktus ir pašalina tuos, kuriuos ištrynėte iš GitHub. Rankiniu būdu pridėti raktai paliekami ramybėje. Kiekviena paskyra susiejama su jos GitHub paskyros ID, todėl jei kas nors kitas kada nors perimtų jūsų naudotojo vardą, sinchronizavimas atsisakys, užuot įleidęs jų raktus. Pervadinę savo paskyrą, sinchronizuokite naują vardą.

Norėdami nustoti naudoti kompiuterį arba atjungti prarastą, pasirinkite _Setup > Security > SSH > Revoke SSH Key on GitHub_ (arba paleiskite `omarchy security ssh revoke`). Jis atveria GitHub puslapį su jūsų raktais ir parodo šio kompiuterio piršto atspaudą, kad galėtumėte ištrinti tinkamą, tada sinchronizuokite, kaip atlikta 3 veiksme. Jei ištrinsite paskutinį raktą savo GitHub paskyroje, sinchronizavimas atsisakys, užuot užrakinęs jus lauke, todėl rankiniu būdu pašalinkite jo `github:` eilutę iš `~/.ssh/authorized_keys`.

Jei kiekvienas sinchronizuotos paskyros raktas jau turi vietinių SSH apribojimų, sinchronizavimas įrašo jos GitHub paskyros ID į `# omarchy-ssh-sync` komentarą faile `~/.ssh/authorized_keys`. Pašalinkite tą komentarą, kad nustotumėte sinchronizuoti, bet pasiliktumėte apribotus raktus.

GitHub pašalina raktus, kurie su juo nebuvo naudojami metus. Kompiuteris, kuris prisijungia tik prie kitų jūsų kompiuterių, taip iškris, o kitas sinchronizavimas pašalins jo prieigą.

## SSH agentas

Kompiuteryje su TPM Omarchy iš karto paleidžia SSH agentą: TPM agentą, kuris laiko šio kompiuterio raktą. Kiti raktai, kuriuos pridedate su `ssh-add`, patenka į už jo esantį paties OpenSSH agentą, todėl vienas agentas aptarnauja abu, o rakto slaptafrazę įvedate kartą per prisijungimą.

Jei anksčiau nustatėte senesnį gcr agentą, Omarchy jį paliko ramybėje. Pasirinkite _Setup > Security > SSH > Switch SSH to TPM_, kad pereitumėte, tada atsijunkite ir vėl prisijunkite. Jis sukuria šio kompiuterio raktą, o jei `~/.ssh/config` siunčia ssh į gcr, jis nukreipia tą eilutę į TPM agentą ir pasilieka seną failą kaip `~/.ssh/config.bak`. Po kiekvieno prisijungimo paleiskite `ssh-add path/to/private-key`, kad atrakintumėte raktą, kurį gcr atrakindavo iš jūsų raktų žiedo.

Jei SSH naudojate 1Password, jo `IdentityAgent` eilutė faile `~/.ssh/config` siunčia ssh pro šio kompiuterio raktą, ir `omarchy security ssh key` apie tai praneša. Pašalinkite tą eilutę, kad naudotumėte TPM raktą, arba pasilikite abu: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parodo, kaip leisti TPM agentui pasiekti ir 1Password raktus.

## Ugniasienė

Ugniasienė pagal numatytuosius nustatymus įjungta ir blokuoja visą įeinantį srautą, su keliomis išimtimis:

| Leidžiama įeinant | Kodėl |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failų bendrinimas |
| Multicast DNS (port 5353) | Leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vieniems kitus. Ji taip pat ten paskelbia jūsų kompiuterio vardą. |
| Ping, DHCP ir UPnP aptikimas | Standartiniai UFW leidimai, įskaitant adreso gavimą iš jūsų maršrutizatoriaus |
| DNS užklausos iš Docker konteinerių | Priimamos tik Docker tilto adresu (172.17.0.1), paties kompiuterio sprendiklyje, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai užrakinti, nors galėtumėte tikėtis, kad jie atviri:

- **SSH išjungtas**, kol jo neįjungsite per _Setup > Security > SSH > Allow SSH Logins_, kuris autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atveria port 22 (su greičio ribojimu nuo grubios jėgos atakų). _Stop SSH Logins_ tame pačiame meniu jį vėl išjungia.
- **Docker negali netyčia atverti portų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų atviri.

## Iš kur gaunama jūsų programinė įranga

Pagal numatytuosius nustatymus Omarchy pasikliauja tik paketais iš paties Arch core/extra/multilib saugyklų (ARM kompiuteriuose — Arch Linux ARM) ir savo Omarchy Package Repository. Galite įdiegti programinę įrangą iš AUR, bet bazinis diegimas to nedaro. Tik keli pasirenkami diegimai, pavyzdžiui, trečiųjų šalių naršyklės, gaunami iš AUR.

Omarchy platinimo infrastruktūra (ISO, Omarchy paketai, Arch veidrodis) talpinama Cloudflare CDN, už jo DDoS apsaugos, kuri išlaiko ją pasiekiamą. Viskas pasirašyta, žr. [pasirašymo raktus](#signing-keys).

## Naudoto kompiuterio perdavimas kitam asmeniui

Jei perduodate savo kompiuterį kam nors kitam, jums nereikia jo įdiegti iš naujo. Omarchy meniu paleiskite _Remove > Factory Reset_, įveskite `reset`, kad patvirtintumėte, įveskite disko šifravimo slaptažodį, jei būsite paprašyti, ir perkraukite.

Tai ištrina kiekvieną naudotojo paskyrą ir viską, kas yra `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote nuo įdiegimo, ir išvalo kompiuterio tapatybę: tinklo ryšius, pagrindinio kompiuterio raktus ir visa kita. Vėl įsijungs pirmojo paleidimo sąrankos vedlys, paruoštas naujam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis užšifruotas.

Pirmiausia žinokite tris dalykus:

- Tai veikia atkuriant bazinį [momentinį atvaizdą](48-system-snapshots.md), kurį padaro diegimo programa, todėl tai pasiekiama tik kompiuteriuose, įdiegtuose iš Omarchy ISO.
- Gamyklinis atkūrimas nėra saugus ištrynimas. Nešifruotame diske jis ištrina jūsų failus, o šifruotame pakeičia slaptažodį iš naujo nešifruodamas to, kas ten buvo. Jei duomenys buvo jautrūs, prieš įdiegdami iš naujo ir perduodami kompiuterį naudokite disko gamintojo saugaus ištrynimo procedūrą.
- Jei įjungėte Secure Boot, prieš atkūrimą [jį išjunkite](#turn-off-secure-boot). Kompiuteris, kuris dėl Secure Boot buvo perkeltas į systemd-boot, grįžta prie savo pradinio įkrovos įkėlimo programos, todėl kitas savininkas Secure Boot nustato nuo pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas yra pasirašytas, todėl galite patikrinti, ar tai, ką atsisiuntėte, yra tai, ką paskelbė Omarchy. Viešasis raktas visiems ISO parašams ir Omarchy repo paketams yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinkite openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` jis taip pat yra, ir taip bet koks būsimo rakto pakeitimas pasiekia jūsų kompiuterį.

Bet kurio ISO leidimo parašą galite rasti prie jo URL pridėję `.sig`, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO prasideda `omarchy-cn`, pavyzdžiui, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot priverčia jūsų kompiuterį prieš paleidžiant patikrinti, ar įkrovos įkėlimo programa (maža programa, kuri paleidžia Omarchy) ir branduolys yra pasirašyti, todėl įkrovos metu negali būti įkelta nieko suklastoto. Kasdieniam naudojimui jo nereikia, bet kai kuriems žaidimams reikia, pavyzdžiui, [Fortnite](23-gaming.md#fortnite).

Jis veikia daugumoje Intel ir AMD asmeninių kompiuterių ir UEFI ARM64 kompiuteriuose su TPM 2.0, ARM SMMU ir pasirašytu ARM64 branduoliu (`linux-omarchy-efi-signed`, pavyzdžiui, palaikomuose Snapdragon nešiojamuosiuose kompiuteriuose). Jis nepasiekiamas Mac kompiuteriuose, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 arba ARM kompiuteriuose be TPM 2.0 arba UEFI Secure Boot raktų valdymo. ZBook reikia miego režimo apėjimo, kuris konfliktuoja su Secure Boot.

Paprasčiausias būdas jį nustatyti yra _Setup > Security > Secure Boot_ Omarchy meniu (`Super + Space`), kuris veda jus per sąranką ir po kiekvieno perkrovimo vėl atsidaro. Jei to meniu elemento nėra, Secure Boot šiame diegime nepasiekiamas. Toliau pateikti veiksmai yra tas pats, atliekamas rankiniu būdu. MSI plokštėse taip pat patikrinkite programinės-aparatinės įrangos išankstinį nustatymą [Secure Boot įjungimo](#turn-on-secure-boot) 4 veiksme.

Keli veiksmai atliekami jūsų UEFI nustatymuose, programinės-aparatinės įrangos sąrankos ekrane, kuris anksčiau buvo vadinamas BIOS. `systemctl reboot --firmware-setup` perkrauna tiesiai į jį.

### Prieš pradedant

Žinokite, ko atsisakote:

- Hibernacija neveikia, kol Secure Boot įjungtas.
- Kai kurių senesnių momentinių atvaizdų negalima atkurti.

Tada patikrinkite kiekvieną iš šių dalykų:

- **Windows su BitLocker?** Prieš keisdami bet ką savo UEFI nustatymuose, [sustabdykite BitLocker](#windows-and-bitlocker).
- **Atnaujinta?** Paleiskite `omarchy update` ir perkraukite, jei jis to paprašo.
- **TPM 2.0 ir IOMMU įjungti?** Savo UEFI nustatymuose įjunkite **TPM 2.0**, saugumo lustą jūsų kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM), ir **IOMMU**, kuris atitveria, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi tai leisti. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blades, to neleidžia ir kol kas negali naudoti Secure Boot.
- **Vis dar naudojate Limine su MBR disku?** Prieš Omarchy galėdama perjungti į systemd-boot dėl Secure Boot, diskas, kuriame yra jūsų EFI sistemos skaidinys, turi naudoti GPT. Perjungimas sustoja prieš atlikdamas pakeitimus, jei randa MBR (`dos`).
- **Kuri įkrovos įkėlimo programa?** Paleiskite `omarchy boot backend`. Jei jis sako `limine`, turite naudoti meniu, o ne toliau pateiktus veiksmus, nes jis pirmiausia perkelia jūsų kompiuterį į systemd-boot, įkrovos įkėlimo programą, kurios reikia Secure Boot. Tam reikia dviejų perkrovimų ir to negalima atšaukti. Perkėlimas ištrina jūsų senesnius momentinius atvaizdus, o Windows gali iškristi iš įkrovos meniu, todėl prieš pradėdami įsitikinkite, kad jūsų kompiuterio įkrovos meniu gali paleisti Windows.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris paruoštas.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei jis nieko nespausdina, esate paruošti. Jei jis praneša apie problemą, ją pašalinkite (žr. [Trikčių šalinimą](#troubleshooting)) ir dar kartą paleiskite patikrinimą.

2. Jei jau nustatėte Omarchy Secure Boot ir pasilikote jo raktus arba tvarkote savo raktus su `sbctl`, pereikite prie 3 veiksmo. Jei pasikliaunate kitais pasirinktiniais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tvarko tuos raktus. Jų išvalymas gali neleisti kitai operacinei sistemai pasileisti. Kitu atveju perkraukite į savo UEFI nustatymus su `systemctl reboot --firmware-setup`, išvalykite visus Secure Boot raktus, kaip parodyta toliau pateiktoje lentelėje, tada išsaugokite ir išeikite.

3. Grįžę į Omarchy, įregistruokite Secure Boot raktus:

   ```bash
   sudo omarchy boot secure enable
   ```

   Kompiuteryje Snapdragon X2 HP OmniBook Ultra 14 perkraukite tiesiai į UEFI nustatymus su `systemctl reboot --firmware-setup` ir prieš paleisdami Omarchy nustatykite **Secure Boot** į **Enabled**. Pirmą kartą paleidžiant iškart po **Clear All Secure Boot Keys**, HP programinė-aparatinė įranga gali vieną kartą ištrinti naujai įregistruotus raktus (net ir tiesiogiai įėjus į UEFI); jei UEFI vis tiek rodo **Platform Key: Not Enrolled**, išeikite neišsaugodami, įregistruokite dar kartą, tada įjunkite **Secure Boot** UEFI. Kituose modeliuose perkraukite įprastai.

4. Dauguma kompiuterių po to Secure Boot įjungia patys. Jei jūsų ne, įjunkite jį savo UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

   MSI plokštėse, jei jūsų UEFI nustatymuose yra parinktis **Secure Boot Preset**, įsitikinkite, kad ji nustatyta į **Maximum Security**, net jei Secure Boot įsijungė automatiškai. Padarykite tai prieš tęsdami BitLocker, jei jį sustabdėte. Išankstinis nustatymas **Hardware/OS Compatibility** gali leisti įkrovos komponentus, kurie nepraeina parašo patikrinimų.

5. Patikrinkite, ar tai veikia. Kiekviena eilutė turėtų sakyti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Pasirinkite parinktį, kuri išvalo **visus** raktus. Nesirinkite **Restore Factory Keys**, **Reset All Keys** arba **Reset BIOS Defaults**. Meniu pavadinimai skiriasi tarp modelių, todėl, jei nerandate, patikrinkite savo kompiuterio vadovą.

| Gamintojas | Kur rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Modeliuose su InsydeH2O _Security_ meniu (pavyzdžiui, XPS 13 DX13260) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada dalyje _Expert Key Management_ įjunkite **Custom Mode** ir nustatykite **Delete all Keys** į **YES**; priimkite bet kokį patvirtinimo kodą, parodytą perkraunant. Žr. [Trikčių šalinimą](#troubleshooting). Jei po to darbalaukyje su vaizdo plokšte paleidžiant ekranas lieka juodas, prijunkite monitorių prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** neišvalo jų visų. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Atsakykite ne, jei jis pasiūlo **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (arba _Boot Options_ OmniBook kompiuteryje): **Clear All Secure Boot Keys**, tada patvirtinkite, kai perkrausite. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Palikite **Enforce Secure Boot** įjungtą. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas, ir jis gali pareikalauti savo atkūrimo rakto, kai pasikeičia įkrovos sąranka. Todėl, jei taip pat naudojate Windows su BitLocker, nustatydami Secure Boot jį sustabdykite. (Čia pakanka sustabdymo. Omarchy diegimas šalia Windows yra kitoks: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia išsaugokite savo 48 skaitmenų atkūrimo raktą kur nors kitur, ne šiame kompiuteryje. Tada, prieš keisdami bet kokius UEFI nustatymus, atidarykite terminalą kaip administratorius Windows ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasirengę vėl įjungti BitLocker, paleiskite Windows iš savo kompiuterio įkrovos meniu ir paleiskite tai administratoriaus terminale.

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
| Patikrinimas mini DKMS modulius | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris susikūrė pats, ir Secure Boot negali jų įkelti. Pašalinkite `-dkms` paketą, kurį jis įvardija, ir jo likusį aplanką `/var/lib/dkms` arba pakeiskite jį pasirašyta Omarchy versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoj `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | Savo UEFI nustatymuose įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM). Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU nepasiekiamas | Savo UEFI nustatymuose įjunkite **Intel VT-d** arba **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir perkraukite. |
| `immutable` rakto klaida registruojant | Jūsų programinė-aparatinė įranga galėjo išvalyti tik vieną raktą. Jei nustatote su naujais raktais, naudokite parinktį, kuri išvalo **visus** Secure Boot raktus. |
| Sąranka vis prašo išvalyti raktus arba UEFI siūlo tik **Audit Mode** | Pažeistoje Dell programinėje-aparatinėje įrangoje išvalykite visus Secure Boot raktus ir UEFI pasirinkite **Audit Mode**. XPS 13 DX13260 InsydeH2O programinėje-aparatinėje įrangoje (_Security_ skirtuke) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada dalyje _Expert Key Management_ nustatykite **Custom Mode** į **Enabled** ir **Delete all Keys** į **YES** ir priimkite perkraunant parodytą patvirtinimo kodą. Secure Boot vykdymas lieka išjungtas, kol programinė-aparatinė įranga veikia Audit Mode režimu. Paleiskite Omarchy ir atverkite _Setup > Security > Secure Boot_. Jei siūloma, pasirinkite **Re-enroll Secure Boot keys**, tada patvirtinkite **Enable Secure Boot now?** ir vykdykite vedlio perkrovimo nurodymus. |
| `SecureBoot=0` po perkrovimo | Savo UEFI nustatymuose įjunkite **Secure Boot**. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy įkrovos failus. Paleiskite `sudo omarchy boot secure status` ir kiekvienam keliui, išvardytam `sbctl tracking` eilutėje, naudokite `sudo sbctl remove-file <path>`. Jei klaida įvardija branduolį, įdiekite jį iš naujo su `sudo pacman -S linux-omarchy`. Jei ji įvardija įkėlimo programą, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atkūrimas arba momentinio atvaizdo atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |
