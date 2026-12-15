# Saugumas

Omarchy į saugumą žiūri itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti tikram darbui tikrame pasaulyje, kur pamestas nešiojamasis kompiuteris negali sukelti saugumo avarinės padėties. Iš karto, be jokios sąrankos iš jūsų pusės:

- **Dabartinis Omarchy ISO šifruoja jūsų sistemą ir failus.** Jis naudoja LUKS – standartinį Linux disko šifravimą. Jūsų disko slaptažodis apsaugo jūsų failus, jei kompiuteris pametamas ar pavagiamas. Senesni diegimai galėjo būti sukurti be šifravimo.
- **Ugniasienė įjungta.** Visas įeinantis srautas blokuojamas, išskyrus tą nedidelę dalį, kurios reikia namų tinklui. Žr. [ugniasienę](#the-firewall).
- **Saugumo pataisos atkeliauja greitai.** Arch, distribucija, kuria pagrįsta Omarchy, yra slenkančio atnaujinimo distribucija, todėl bet kokio pažeidžiamumo pataisa pasiekiama vos tik ji supakuojama. Paleiskite `omarchy update` ir jau ją turite.
- **Jūsų programinė įranga gaunama iš trumpo šaltinių sąrašo.** Žr. [iš kur gaunama jūsų programinė įranga](#where-your-software-comes-from).

Likusi šio skyriaus dalis – apie tai, ką galite keisti: savo slaptažodžius, kada kompiuteris jų prašo, kaip perduoti kompiuterį kitam ir Secure Boot. Apie prisijungimą piršto atspaudu ir FIDO2 žr. [aparatinį autentifikavimą](38-hardware-authentication.md).

## Slaptažodžių keitimas

Šifruotas diegimas turi du slaptažodžius: vienas atrakina diską įkrovos metu, kitas skirtas prisijungimui ir `sudo`. Sąranka juos nustato vienodus, o _Update > Password_ Omarchy meniu (`Super + Space`) keičia abu kartu, todėl jie lieka vienodi. Jis paprašo dabartinio disko slaptažodžio, tada naujojo, pakeičia disko slaptažodį, o tada nustato jūsų prisijungimo slaptažodį tokį pat.

- Kompiuteryje be disko šifravimo jis pakeičia tik jūsų prisijungimo slaptažodį.
- Jei keitimas nutrūksta, dar kartą paleiskite _Update > Password_. Jis paprašys slaptažodžio, kuris dabar atrakina diską, užbaigs keitimą ir nustatys jūsų prisijungimo slaptažodį tokį pat.
- Norėdami pakeisti kito šifruoto disko slaptažodį, terminale paleiskite `omarchy drive password`.

## Sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų prašyti slaptažodžio – dažniausiai kai AI agentas už jus atlieka ilgą sistemos darbo atkarpą. _Setup > Security > Passwordless Sudo_ paklausia, kiek laiko leisti prieigą: **15 minučių**, **1 valandą**, **1 dieną** arba **Visam laikui**. Kol prieiga aktyvi, viršutinėje juostoje šalia kitų indikatorių matomas raudonas įspėjimo ženklas. Spustelėkite jį arba dar kartą paleiskite komandą, kad prieigą išjungtumėte. Taip pat galite nurodyti savo minučių skaičių (nuo 1 iki 1440) komanda `omarchy security passwordless sudo 30` arba naudoti `omarchy security passwordless sudo permanent`.

Laikina prieiga baigiasi automatiškai, taip pat iškart po atnaujinimo iš miego režimo, kai pertrauka kerta terminą. Kompiuterio perkrovimas ją nutraukia anksčiau. Nuolatinė prieiga išlieka po perkrovimų ir lieka įjungta, kol ją išjungsite.

Omarchy atnaujinimas gali laikina prieigą nutraukti anksčiau. O jei komanda praneša apie autorizavimo ar valymo klaidą, ją pašalinkite prieš bandydami dar kartą: klaida nereiškia, kad prieiga be slaptažodžio išjungta.

Žiūrėkite į tai blaiviai: kol ši funkcija įjungta, bet kas, kas veikia su jūsų naudotojo teisėmis, gali be klausimų daryti bet ką su root teisėmis. Tai visa esmė, ir tai visa rizika.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi įsijungti, kai šalia nėra nieko, kas įvestų disko slaptažodį: nutolęs kompiuteris, namų serveris arba kompiuteris, kurį perdavėte agentui. _Setup > Security > Passwordless Login_ įdeda raktą, atrakinantį diską, į įkrovos atvaizdą, todėl kompiuteris įsikrauna tiesiai į jūsų darbalaukį **Kitai įkrovai**, **Kitoms 3 įkrovoms** arba **Visada**. Pažadinus iš miego, jis taip pat nustoja prašyti jūsų slaptažodžio. Paleiskite šią funkciją dar kartą, kad ją išjungtumėte – taip raktas pašalinamas iš disko.

Kol ši funkcija įjungta, šifravimas nebesaugo kompiuterio nuo žmogaus, kuris jį paima: raktas keliauja kartu su kompiuteriu. Įjunkite ją tik tiek laiko, kiek reikia. (Apie tokių kompiuterių diegimą be dalyvavimo žr. [diegimus be priežiūros](06-unattended-installs.md).)

## SSH raktai

Kiekvienas kompiuteris su TPM – saugumo lustu, įmontuotu daugumoje nešiojamųjų kompiuterių nuo 2016 m. – gali turėti savo SSH raktą, susietą su tuo lustu. Jokia paslaptis niekada nekopijuojama tarp jūsų kompiuterių, o pametus nešiojamąjį kompiuterį tereikia pašalinti vieną raktą. Paleiskite `omarchy security ssh key`, kad pamatytumėte šio kompiuterio viešąjį raktą. Pirmą kartą komanda tokį raktą sukuria.

Raktas veikia be slaptafrazės ar užklausos, o jo failas bet kuriame kitame kompiuteryje bevertis, todėl jo negalima nukopijuoti ir naudoti kitur. Programa, veikianti jūsų vardu šiame kompiuteryje, vis tiek gali juo naudotis, kol veikia. TPM raktai yra ECDSA, o ne Ed25519, o juos priima ir GitHub, ir OpenSSH.

Kompiuteris be TPM, pavyzdžiui, Apple Silicon Mac, iš Omarchy rakto negauna. Atsineškite savo, su slaptafraze.

Norėdami naudoti raktą tarp savo kompiuterių, prisijunkite su `gh auth login`, kad SSH meniu atsirastų Publish ir Revoke.

1. Kiekviename kompiuteryje pasirinkite _Setup > Security > SSH > Publish SSH Key to GitHub_ arba paleiskite `omarchy security ssh publish`. Komanda sukuria raktą, jei jo dar nėra, jį nukopijuoja ir atidaro GitHub puslapį jam pridėti. Pavadinkite jį kompiuterio vardu, kad galėtumėte juos atskirti. Tai taip pat leidžia jums atlikti `git push` per SSH.
2. Kompiuteryje, prie kurio norite prisijungti, pasirinkite _Setup > Security > SSH > Allow SSH Logins_ ir pasirinkite paimti savo raktus iš GitHub.
3. Kai pridedate ar išleidžiate į pensiją kompiuterį, kompiuteriuose, prie kurių jungiatės, pasirinkite _Setup > Security > SSH > Sync SSH Keys from GitHub_ (arba paleiskite `omarchy security ssh sync`). Tai prideda nuo tada paskelbtus raktus ir pašalina tuos, kuriuos ištrynėte iš GitHub. Rankiniu būdu pridėti raktai paliekami ramybėje. Kiekviena paskyra susiejama su jos GitHub paskyros ID, todėl jei kas nors kitas kada nors perims jūsų naudotojo vardą, sinchronizavimas atsisakys veikti, užuot įleidęs jų raktus. Pervadinę savo paskyrą, sinchronizuokite naująjį vardą.

Norėdami išleisti kompiuterį į pensiją arba atjungti pamestą, pasirinkite _Setup > Security > SSH > Revoke SSH Key on GitHub_ (arba paleiskite `omarchy security ssh revoke`). Tai atidaro jūsų GitHub raktų puslapį ir parodo šio kompiuterio piršto atspaudą, kad galėtumėte ištrinti tinkamą raktą, o tada sinchronizuokite kaip 3 žingsnyje. Jei ištrinsite paskutinį raktą savo GitHub paskyroje, sinchronizavimas atsisakys veikti, užuot jus užrakinęs, todėl rankiniu būdu pašalinkite jo `github:` eilutę iš `~/.ssh/authorized_keys`.

Jei kiekvienas sinchronizuotos paskyros raktas jau turi vietinių SSH apribojimų, sinchronizavimas įrašo jos GitHub paskyros ID į `# omarchy-ssh-sync` komentarą faile `~/.ssh/authorized_keys`. Pašalinkite tą komentarą, kad nustotumėte sinchronizuoti, bet pasiliktumėte apribotus raktus.

GitHub pašalina raktus, kurie su juo nebuvo naudoti metus. Kompiuteris, kuris jungiasi tik prie kitų jūsų kompiuterių, taip iškris, o kitas sinchronizavimas pašalins jo prieigą.

## SSH agentas

Kompiuteryje su TPM Omarchy iš karto paleidžia SSH agentą: TPM agentą, kuris saugo šio kompiuterio raktą. Kiti raktai, kuriuos pridedate su `ssh-add`, keliauja į paties OpenSSH agentą už jo, todėl vienas agentas aptarnauja abu, o rakto slaptafrazę įvedate kartą per prisijungimą.

Jei anksčiau nustatėte senesnį gcr agentą, Omarchy jį paliko ramybėje. Pasirinkite _Setup > Security > SSH > Switch SSH to TPM_, kad persikeltumėte, tada atsijunkite ir prisijunkite iš naujo. Tai sukuria šio kompiuterio raktą, o jei `~/.ssh/config` siunčia ssh į gcr, tą eilutę nukreipia į TPM agentą ir išsaugo seną failą kaip `~/.ssh/config.bak`. Po kiekvieno prisijungimo paleiskite `ssh-add path/to/private-key`, kad atrakintumėte raktą, kurį gcr atrakindavo iš jūsų raktinės.

Jei SSH naudojate 1Password, jo `IdentityAgent` eilutė faile `~/.ssh/config` siunčia ssh pro šio kompiuterio raktą, ir `omarchy security ssh key` apie tai praneša. Pašalinkite tą eilutę, kad naudotumėte TPM raktą, arba pasilikite abu: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` parodo, kaip leisti TPM agentui pasiekti ir 1Password raktus.

## Ugniasienė

Ugniasienė pagal numatytuosius nustatymus įjungta ir blokuoja visą įeinantį srautą, su keliomis išimtimis:

| Leidžiama įeinant | Kodėl |
| --- | --- |
| Prievadas 53317 | [LocalSend](https://localsend.org/) failų bendrinimas |
| Multicast DNS (prievadas 5353) | Leidžia spausdintuvams ir kitiems jūsų tinklo įrenginiams rasti vieniems kitus. Ten taip pat paskelbiamas jūsų kompiuterio pavadinimas. |
| Ping, DHCP ir UPnP aptikimas | Standartiniai UFW leidimai, įskaitant adreso gavimą iš jūsų maršrutizatoriaus |
| DNS užklausos iš Docker konteinerių | Priimamos tik Docker tilto adresu (172.17.0.1), paties kompiuterio vardų serveryje, iš privačių adresų diapazonų, kuriuos Docker suteikia savo konteineriams |

Dar du dalykai užrakinti, nors galėtumėte tikėtis, kad jie atviri:

- **SSH išjungtas**, kol jo neįjungsite per _Setup > Security > SSH > Allow SSH Logins_ – tai autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su spartos ribojimu prieš brute force atakas). _Stop SSH Logins_ tame pačiame meniu jį vėl išjungia.
- **Docker negali netyčia atverti prievadų pasauliui.** Omarchy naudoja [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai nebūtų atviri.

## Iš kur gaunama jūsų programinė įranga

Pagal numatytuosius nustatymus Omarchy remiasi tik paketais iš pačios Arch core/extra/multilib saugyklų (ARM kompiuteriuose – Arch Linux ARM) ir savo pačios Omarchy Package Repository. Programinę įrangą galite diegti iš AUR, bet bazinis diegimas to nedaro. Tik keli pasirenkami diegimai, pavyzdžiui, trečiųjų šalių naršyklės, siunčiasi iš AUR.

Omarchy platinimo infrastruktūra (ISO atvaizdai, Omarchy paketai, Arch veidrodis) talpinama Cloudflare CDN, už jos DDoS apsaugos, kuri užtikrina pasiekiamumą. Viskas pasirašyta, žr. [pasirašymo raktus](#signing-keys).

## Jau naudoto kompiuterio perdavimas kitam

Jei perduodate savo kompiuterį kam nors kitam, jums nereikia jo diegti iš naujo. Omarchy meniu paleiskite _Remove > Factory Reset_, įveskite `reset` patvirtinimui, paprašius įveskite disko šifravimo slaptažodį ir perkraukite kompiuterį.

Tai ištrina kiekvieną naudotojo paskyrą ir viską, kas yra `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote nuo diegimo, ir išvalo kompiuterio tapatybę: tinklo ryšius, pagrindinio kompiuterio raktus ir visa kita. Kas pakyla – tai sąrankos vedlys iš pirmosios įkrovos, pasiruošęs naujajam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis šifruotas.

Trys dalykai, kuriuos verta žinoti iš anksto:

- Tai veikia atkuriant bazinę [momentinę kopiją](48-system-snapshots.md), kurią sukuria diegimo programa, todėl prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO.
- Gamyklinis atstatymas nėra saugus trynimas. Nešifruotame diske jis ištrina jūsų failus, o šifruotame pakeičia slaptažodį neperšifruodamas to, kas ten buvo. Jei duomenys buvo jautrūs, prieš diegdami iš naujo ir perduodami kompiuterį naudokite disko gamintojo saugaus trynimo procedūrą.
- Jei įjungėte Secure Boot, prieš atstatymą [jį išjunkite](#turn-off-secure-boot). Kompiuteris, kuris dėl Secure Boot buvo perkeltas į systemd-boot, grįžta prie pradinės įkrovos programos, todėl kitas savininkas Secure Boot nustato nuo pradžių.

## Pasirašymo raktai

Kiekvienas Omarchy ISO ir paketas pasirašytas, todėl galite patikrinti, ar tai, ką atsisiuntėte, yra tai, ką Omarchy paskelbė. Viešasis raktas visiems ISO parašams ir Omarchy repo paketams yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinti openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Jį taip pat turi paketas `omarchy/omarchy-keyring`, ir būtent taip bet koks būsimo rakto pakeitimas pasiekia jūsų kompiuterį.

Bet kurio ISO leidimo parašą rasite prie jo URL pridėję `.sig`, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kinijos leidimo ISO prasideda `omarchy-cn`, pavyzdžiui, `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot priverčia kompiuterį, prieš paleisdamas įkrovos programą (mažą programą, kuri paleidžia Omarchy) ir branduolį, patikrinti, ar jie pasirašyti, todėl įkrovos metu negali įsikrauti niekas suklastota. Kasdieniam naudojimui jo nereikia, bet kai kuriems žaidimams reikia, pavyzdžiui, [Fortnite](23-gaming.md#fortnite).

Jis veikia daugumoje Intel ir AMD kompiuterių bei UEFI ARM64 kompiuteriuose su TPM 2.0, ARM SMMU ir pasirašytu ARM64 branduoliu (`linux-omarchy-efi-signed`, pavyzdžiui, palaikomuose Snapdragon nešiojamuosiuose kompiuteriuose). Jis nepasiekiamas Mac kompiuteriuose, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 arba ARM kompiuteriuose be TPM 2.0 ar UEFI Secure Boot raktų valdymo. ZBook reikia apeigos miegui, kuri konfliktuoja su Secure Boot.

Lengviausias būdas jį nustatyti – _Setup > Security > Secure Boot_ Omarchy meniu (`Super + Space`); jis nuveda jus per viską, kas aprašyta toliau, ir po kiekvieno perkrovimo atsidaro iš naujo. Jei to meniu punkto nėra, šiame diegime Secure Boot nepasiekiamas. Toliau pateikti veiksmai – tas pats, tik atlikta rankiniu būdu.

Keli veiksmai atliekami jūsų UEFI nustatymuose – programinės aparatinės įrangos sąrankos ekrane, kuris anksčiau vadinosi BIOS. `systemctl reboot --firmware-setup` perkrauna tiesiai į jį.

### Prieš pradedant

Žinokite, ko atsisakote:

- Hibernacija neveikia, kai įjungtas Secure Boot.
- Kai kurių senesnių momentinių kopijų negalima atkurti.

Tada patikrinkite kiekvieną iš šių dalykų:

- **Windows su BitLocker?** Prieš keisdami ką nors UEFI nustatymuose, [laikinai sustabdykite BitLocker](#windows-and-bitlocker).
- **Viskas atnaujinta?** Paleiskite `omarchy update` ir, jei paprašys, perkraukite kompiuterį.
- **TPM 2.0 ir IOMMU įjungti?** Savo UEFI nustatymuose įjunkite **TPM 2.0** – saugumo lustą jūsų kompiuteryje (dažnai vadinamą Intel PTT arba AMD fTPM) – ir **IOMMU**, kuris apriboja, ką įrenginiai gali pasiekti atmintyje (Intel VT-d arba AMD-Vi).
- **Ar galite išvalyti Secure Boot raktus?** Jūsų UEFI nustatymai turi tai leisti. Kai kurie nešiojamieji kompiuteriai, pavyzdžiui, daugelis Razer Blade, to neleidžia ir kol kas negali naudoti Secure Boot.
- **Vis dar naudojate Limine su MBR disku?** Prieš Omarchy galėdama perjungti į systemd-boot dėl Secure Boot, diskas, kuriame yra jūsų EFI sistemos skaidinys, turi naudoti GPT. Perjungimas sustoja dar prieš atlikdamas pakeitimus, jei randa MBR (`dos`).
- **Kuri įkrovos programa?** Paleiskite `omarchy boot backend`. Jei jis atsako `limine`, turite naudoti meniu, o ne toliau pateiktus veiksmus, nes jis pirmiausia perkelia jūsų kompiuterį į systemd-boot – įkrovos programą, kurios reikia Secure Boot. Tai užima du perkrovimus ir negali būti atšaukta. Perkėlimas ištrina jūsų senesnes momentines kopijas, o Windows gali iškristi iš įkrovos meniu, todėl prieš pradėdami įsitikinkite, kad paties kompiuterio įkrovos meniu gali paleisti Windows.

### Secure Boot įjungimas

1. Patikrinkite, ar jūsų kompiuteris pasiruošęs.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jei jis nieko nespausdina, esate pasiruošę. Jei praneša apie problemą, ją pašalinkite (žr. [Trikčių šalinimą](#troubleshooting)) ir patikrinimą paleiskite dar kartą.

2. Jei jau nustatėte Omarchy Secure Boot ir pasilikote jo raktus arba raktus tvarkote su `sbctl`, pereikite prie 3 žingsnio. Jei pasikliaujate kitais tinkintais Secure Boot raktais, sustokite čia ir pasitarkite su tuo, kas tvarko tuos raktus. Jų išvalymas gali neleisti paleisti kitos operacinės sistemos. Kitu atveju perkraukite į UEFI nustatymus su `systemctl reboot --firmware-setup`, išvalykite visus Secure Boot raktus, kaip parodyta toliau pateiktoje lentelėje, tada išsaugokite ir išeikite.

3. Grįžę į Omarchy, užregistruokite Secure Boot raktus:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 kompiuteryje perkraukite tiesiai į UEFI nustatymus su `systemctl reboot --firmware-setup` ir prieš paleisdami Omarchy nustatykite **Secure Boot** į **Enabled**. Pirmosios įkrovos metu, iškart po **Clear All Secure Boot Keys**, HP programinė aparatinė įranga gali vieną kartą ištrinti naujai užregistruotus raktus (net jei į UEFI patenkate tiesiogiai); jei UEFI vis dar rodo **Platform Key: Not Enrolled**, išeikite neišsaugodami, užregistruokite dar kartą, tada UEFI įjunkite **Secure Boot**. Kituose modeliuose perkraukite įprastai.

4. Daugelis kompiuterių po to patys įjungia Secure Boot. Jei jūsiškis to nepadaro, įjunkite jį UEFI nustatymuose. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**.

5. Patikrinkite, ar jis veikia. Kiekviena eilutė turi rašyti `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jei laikinai sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Secure Boot raktų išvalymas

Pasirinkite parinktį, kuri išvalo **visus** raktus. Nesirinkite **Restore Factory Keys**, **Reset All Keys** ar **Reset BIOS Defaults**. Meniu pavadinimai skiriasi pagal modelius, todėl, jei nerandate, žiūrėkite savo kompiuterio vadovą.

| Gamintojas | Kur rasti |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: įjunkite **Custom Mode**, tada **Delete All Keys**. Palikite Custom Mode įjungtą. Modeliuose su InsydeH2O _Security_ meniu (pavyzdžiui, XPS 13 DX13260) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ įjunkite **Custom Mode** ir nustatykite **Delete all Keys** į **YES**; perkrovimo metu priimkite bet kokį parodytą patvirtinimo kodą. Žr. [Trikčių šalinimą](#troubleshooting). Jei po to darbalaukyje su vaizdo plokšte ekranas paleidimo metu lieka juodas, monitorių prijunkite prie pagrindinės plokštės. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Kai kuriuose modeliuose **Reset to Setup Mode** neišvalo jų visų. |
| **ASUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, išjunkite **Provision Factory Default Keys**, tada _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Reset to Setup Mode_. Jei pasiūlys **Reset without saving**, atsakykite ne. |
| **ASRock** | _Security > Secure Boot_: nustatykite **Secure Boot Mode** į **Custom**, tada _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (arba _Boot Options_ OmniBook): **Clear All Secure Boot Keys**, tada perkrovimo metu patvirtinkite. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Palikite **Enforce Secure Boot** įjungtą. |

### Windows ir BitLocker

BitLocker yra Windows disko šifravimas, ir jis gali pareikalauti atkūrimo rakto, kai keičiasi įkrovos sąranka. Todėl, jei taip pat naudojate Windows su BitLocker, nustatydami Secure Boot jį laikinai sustabdykite. (Čia pakanka laikino sustabdymo. Omarchy diegimas šalia Windows yra kitoks: tam BitLocker turi būti [visiškai išjungtas](04-dual-boot-install.md#bitlocker).)

Pirmiausia savo 48 skaitmenų atkūrimo raktą išsaugokite kur nors kitur, ne šiame kompiuteryje. Tada, prieš keisdami bet kokius UEFI nustatymus, Windows atidarykite terminalą administratoriaus teisėmis ir paleiskite:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kai būsite pasiruošę vėl įjungti BitLocker, paleiskite Windows iš paties kompiuterio įkrovos meniu ir administratoriaus terminale paleiskite šią komandą.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot išjungimas

1. Jei naudojate Windows su BitLocker, pirmiausia [jį laikinai sustabdykite](#windows-and-bitlocker).
2. Perkraukite į UEFI nustatymus su `systemctl reboot --firmware-setup` ir nustatykite **Secure Boot** į **Disabled**.
3. Grįžę į Omarchy, paleiskite:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jei laikinai sustabdėte BitLocker, paleiskite Windows ir [vėl jį įjunkite](#windows-and-bitlocker).

### Trikčių šalinimas

| Problema | Sprendimas |
|---|---|
| Patikrinimas mini DKMS modulius | DKMS moduliai yra tvarkyklės, kurias jūsų kompiuteris susikūrė pats, ir Secure Boot jų negali įkelti. Pašalinkite jo įvardytą `-dkms` paketą ir jo likusią aplanką `/var/lib/dkms` arba pakeiskite jį pasirašyta Omarchy versija, pavyzdžiui, `linux-omarchy-nvidia-open` vietoje `nvidia-open-dkms`. Xbox valdikliams paleiskite `omarchy install gaming xbox-controllers`. Pasirašytoms tvarkyklėms reikia, kad `linux-omarchy` būtų jūsų vienintelis branduolys ir nebūtų sulaikytas nuo atnaujinimų. |
| Trūksta TPM 2.0 | UEFI nustatymuose įjunkite **TPM 2.0** (Intel PTT arba AMD fTPM). Jei yra PCR banko nustatymas, pasirinkite **SHA-256**. |
| IOMMU nepasiekiama | UEFI nustatymuose įjunkite **Intel VT-d** arba **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Paleiskite `sudo omarchy boot rebuild` ir perkraukite kompiuterį. |
| `immutable` rakto klaida registruojant | Jūsų programinė aparatinė įranga galėjo išvalyti tik vieną raktą. Jei nustatote su naujais raktais, naudokite parinktį, kuri išvalo **visus** Secure Boot raktus. |
| Sąranka vis prašo išvalyti raktus arba UEFI siūlo tik **Audit Mode** | Pažeistoje Dell programinėje aparatinėje įrangoje išvalykite visus Secure Boot raktus ir UEFI pasirinkite **Audit Mode**. XPS 13 DX13260 InsydeH2O programinėje aparatinėje įrangoje (skirtukas _Security_) nustatykite **Secure Boot** į **Enabled**, **Select Secure Mode** į **Audit Mode**, tada skiltyje _Expert Key Management_ nustatykite **Custom Mode** į **Enabled** ir **Delete all Keys** į **YES** bei perkrovimo metu priimkite parodytą patvirtinimo kodą. Kol programinė aparatinė įranga veikia Audit Mode režimu, Secure Boot vykdymas lieka išjungtas. Paleiskite Omarchy ir atidarykite _Setup > Security > Secure Boot_. Jei siūloma, pasirinkite **Re-enroll Secure Boot keys**, tada patvirtinkite **Enable Secure Boot now?** ir vykdykite vedlio nurodymus dėl perkrovimo. |
| `SecureBoot=0` po perkrovimo | UEFI nustatymuose įjunkite **Secure Boot**. ASUS plokštėse taip pat nustatykite **OS Type** į **Windows UEFI Mode**. |
| `extra signature` klaida | Kitas įrankis, pavyzdžiui, `sbctl sign`, iš naujo pasirašė Omarchy įkrovos failus. Paleiskite `sudo omarchy boot secure status` ir kiekvienam keliui, nurodytam `sbctl tracking` eilutėje, naudokite `sudo sbctl remove-file <path>`. Jei klaida įvardija branduolį, jį iš naujo įdiekite su `sudo pacman -S linux-omarchy`. Jei ji įvardija įkrovos programą, paleiskite `sudo pacman -S systemd-boot-omarchy-signed`. Tada paleiskite `sudo omarchy boot rebuild`. Nenaudokite `sbctl sign` Omarchy failams. |
| Gamyklinis atstatymas arba momentinės kopijos atkūrimas atsisako veikti | Pirmiausia [išjunkite Secure Boot](#turn-off-secure-boot). |
