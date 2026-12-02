# Saugumas

Omarchy saugumą vertina itin rimtai. Tai turi būti operacinė sistema, kurią galite naudoti _tikram darbui_ _tikrame pasaulyje_. Kur pamestas nešiojamasis kompiuteris negali virsti saugumo krize. Taigi štai ką mes darome:

1. *Viso disko šifravimas visada įjungtas*: tai svarbiausias veiksmas fizinei jūsų duomenų apsaugai užtikrinti. Jei kompiuteris pametamas arba pavagiamas, duomenys yra visiškai užšifruoti naudojant standartinį LUKS (Linux Unified Key Setup).
2. *Užkarda įjungta pagal numatytuosius nustatymus*: pagal numatytuosius nustatymus blokuojamas visas įeinantis srautas, su keliomis išimtimis: 53317 prievadas, skirtas [LocalSend](https://localsend.org/); DNS užklausos į paties kompiuterio vardų serverį Docker tilto adresu (172.17.0.1), priimamos iš privačių adresų diapazonų, kuriuos Docker skiria savo konteineriams; ir daugiaadresis DNS (5353 prievadas), leidžiantis spausdintuvams bei kitiems jūsų tinklo įrenginiams rasti vieniems kitus ir taip pat paskelbiantis ten jūsų kompiuterio pavadinimą. Be to, užkarda išlaiko standartinius UFW leidimus, skirtus ping, adresui iš jūsų maršruto parinktuvo gauti (DHCP) ir UPnP aptikimui. Net ssh yra išjungtas, kol jo neįjungiate per _Setup > Security > SSHD_: tai autorizuoja jūsų SSH raktą, išjungia prisijungimus slaptažodžiu ir tik tada atidaro 22 prievadą (su spartinimo ribojimu nuo grubios jėgos atakų). Mes net apribojame Docker prieigą naudodami [ufw-docker](https://github.com/chaifeng/ufw-docker) sąranką, kad jūsų konteineriai netyčia nebūtų atviri pasauliui.
3. *Arch visada turi naujausius atnaujinimus*: Arch, pagrindinė distribucija, kuria remiasi Omarchy, yra nuolat atnaujinama distribucija. Tai reiškia, kad bet koks aptiktas ir bet kuriame pakete ištaisytas saugumo pažeidžiamumas greitai tampa prieinamas įdiegti naudojant `omarchy-update`. Taip visada naudojate naujausias ir saugiausias visko versijas.
4. *Omarchy prižiūri savo paketus ir veidrodį*: pagal numatytuosius nustatymus Omarchy remiasi tik paketais iš savų Arch core/extra/multilib saugyklų (ARM įrenginiuose – Arch Linux ARM) ir savo Omarchy Package Repository. Programinę įrangą galite diegti tiesiai iš AUR, bet bazinis diegimas to nedaro – tik keli pasirenkami diegimai, pavyzdžiui, trečiųjų šalių naršyklės, siunčiasi iš AUR.
5. *Cloudflare saugo mus nuo DDoS*: Omarchy platinimo infrastruktūra – ISO atvaizdai, Omarchy paketai, Arch veidrodis – yra apsaugota už didžiulio Cloudflare DDoS skydo ir talpinama jų CDN. Tai užtikrina puikų pasiekiamumą.

## Slaptažodžių keitimas

Šifruotame diegime turite du slaptažodžius: vieną, kuris atrakina diską paleidimo metu, ir vieną, kuriuo prisijungiate ir naudojate `sudo`. Sąranka juos padaro vienodus. _Update > Password_ Omarchy meniu pakeičia abu vienu metu, todėl jie lieka vienodi: paprašo dabartinio disko slaptažodžio, tada naujojo, pakeičia disko slaptažodį ir tuomet nustato tokį patį jūsų prisijungimo slaptažodį. Be disko šifravimo pakeičiamas tik jūsų prisijungimo slaptažodis. Jei keitimas nutrūksta, vėl paleiskite _Update > Password_: bus paprašyta slaptažodžio, kuris dabar atrakina diską, keitimas bus užbaigtas ir jūsų prisijungimo slaptažodis bus nustatytas toks pat. Norėdami pakeisti kito užšifruoto disko slaptažodį, terminale paleiskite `omarchy-drive-password`.

## Jau naudoto kompiuterio perdavimas kitam asmeniui

Jei perduodate kompiuterį kitam žmogui, jums nereikia jo diegti iš naujo. Omarchy meniu paleiskite _Remove > Factory Reset_, patvirtinimui įveskite `reset`, paprašius įveskite disko šifravimo slaptažodį ir paleiskite iš naujo. Tai ištrina visas naudotojų paskyras ir viską iš `/home`, pašalina visus paketus ir sistemos pakeitimus, kuriuos atlikote po diegimo, ir išvalo kompiuterio tapatybę – tinklo ryšius, pagrindinio kompiuterio raktus ir viską kitą. Paleidus pasirodys pirmojo paleidimo sąrankos vedlys, pasiruošęs naujajam savininkui įvesti savo vardą ir slaptažodį, kuris taip pat atrakina diską, jei jis užšifruotas.

Tai veikia atkuriant pradinę momentinę kopiją, kurią diegimo programa sukuria, todėl prieinama tik kompiuteriuose, įdiegtuose iš Omarchy ISO. O diske, įdiegtame be šifravimo, kaip leido senesnės diegimo programos, atstatymas yra ištrynimas, o ne saugus išvalymas, todėl, jei duomenys buvo jautrūs, verčiau atlikite naują diegimą.

## sudo be slaptažodžio

Kartais norite, kad `sudo` nustotų prašyti slaptažodžio, dažniausiai kai AI agentas už jus atlieka ilgą sistemos darbo atkarpą. _Setup > Security > Passwordless Sudo_ klausia, kiek laiko leisti prieigą: **15 minučių**, **1 valandą**, **1 dieną** arba **Visam laikui**. Kol prieiga aktyvi, šalia kitų meniu juostos indikatorių rodoma raudona įspėjamoji piktograma. Spustelėkite ją arba vėl paleiskite komandą, kad prieigą išjungtumėte. Taip pat galite perduoti savo minučių skaičių (nuo 1 iki 1440) su `omarchy-sudo-passwordless 30` arba naudoti `omarchy-sudo-passwordless permanent`.

Prieiga su nustatytu laiku baigiasi automatiškai, taip pat iškart po atnaujinimo iš miego režimo, kuris peržengė terminą. Kompiuterio paleidimas iš naujo ją užbaigia anksčiau. Nuolatinė prieiga išlieka po perkrovimų ir lieka įjungta, kol jos neišjungiate.

Atnaujinant arba pašalinant Omarchy nustatymų paketą, bet koks laikinas leidimas užbaigiamas dar prieš pasikeičiant jo galiojimo pabaigos palaikymui. Jei komanda praneša apie autorizavimo arba valymo klaidą, išspręskite ją prieš bandydami įjungti kitą leidimą; klaida nereiškia, kad prieiga be slaptažodžio yra neaktyvi.

Būkite dėl šito atviri: kol tai įjungta, viskas, kas veikia kaip jūsų naudotojas, gali daryti viską kaip root, nieko neprašoma. Tai ir yra visa esmė, ir kartu visa rizika.

## Prisijungimas be slaptažodžio

Kai kurie kompiuteriai turi paleisti, kai šalia nėra nieko, kas įvestų disko slaptažodį: nuotolinis kompiuteris, namų serveris arba kompiuteris, kurį perdavėte agentui. _Setup > Security > Passwordless Login_ į paleidimo atvaizdą įdeda raktą, kuris atrakina diską, todėl kompiuteris paleidžiamas tiesiai į jūsų darbalaukį – **Kitam paleidimui**, **Kitiams 3 paleidimams** arba **Visada**. Pabudus iš miego režimo taip pat nebereikės jūsų slaptažodžio. Paleiskite tai dar kartą, kad išjungtumėte; tai pašalins raktą iš disko.

Kol tai įjungta, šifravimas nebesaugo kompiuterio nuo žmogaus, kuris jį paima: raktas keliauja kartu su juo. Įjunkite tik tiek laiko, kiek jums reikia.

## Secure Boot

Omarchy siūlo pasirenkamą UEFI Secure Boot x86_64 sistemose su Omarchy pasirašytomis paleidyklėmis ir branduoliais. Jums nereikia generuoti, saugoti ar rotuoti branduolio pasirašymo raktų savo kompiuteryje: Omarchy paleidyklę ir branduolį pasirašo centralizuotai, o `omarchy-boot-secure` kartu su Microsoft raktais įregistruoja viešąjį Omarchy Root CA.

Prieš įjungdami Secure Boot, patvirtinkite, kad jūsų kompiuteris atitinka šiuos reikalavimus:

- **x86_64 UEFI programinė-aparatinė įranga** su **TPM 2.0** ir **aparatinės įrangos IOMMU** (Intel VT-d arba AMD-Vi), įjungtu UEFI nustatymuose. BIOS/paveldo paleidimas, Intel ir T2 Mac, Steam Deck, HP ZBook Ultra G3a 16 ir ARM (`aarch64`) šiuo metu nepalaikomi.
- **Aktyvus `systemd-boot`:** patikrinkite su `omarchy-boot-backend`. Jei jūsų kompiuteris naudoja Limine, pirmiausia persijunkite per _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`): užbaigimui reikia dviejų sėkmingų paleidimų, ir patvirtinkite `Switch: active` su `omarchy-boot-switch status`. Perjungimas pašalina Limine momentines kopijas ir gali iš paleidimo meniu pašalinti kitų OS įrašus.
- **Jokių aktyvių DKMS modulių:** esant branduolio lockdown, vietoje sukurti nepasirašyti DKMS moduliai negali būti įkelti. Pašalinkite visus `*-dkms` paketus ir likusius medžius iš `/var/lib/dkms` arba persijunkite į iš anksto sukurtus Omarchy tvarkyklių paketus (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (arba esami `sbctl` raktai):** jūsų programinė-aparatinė įranga turi leisti išvalyti Secure Boot raktus į Setup Mode, kad `omarchy-boot-secure` galėtų įregistruoti Omarchy Root CA. Nešiojamieji kompiuteriai, kurių programinė-aparatinė įranga slepia Secure Boot raktų valdymą (pavyzdžiui, daugelis Razer Blade modelių), negali įregistruoti tinkintų CA, kol Omarchy nepateiks Microsoft pasirašyto shim.
- **Hibernacijos kompromisas:** branduolio lockdown blokuoja nepatikrintų hibernacijos atvaizdų atnaujinimą, todėl, kol įjungtas Secure Boot, hibernacija negalima.

### Secure Boot įjungimas

1. Paleiskite `omarchy update` ir, jei buvo įdiegtas naujas branduolys, paleiskite iš naujo.

2. Įdiekite sąrankos įrankį ir patikrinkite kompiuterį prieš liesdami UEFI nustatymus:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Jei dvigubai paleidžiate Windows su **BitLocker**, pakeltų teisių Windows PowerShell sustabdykite BitLocker **prieš** keisdami bet kokius Secure Boot raktus ar nustatymus (įskaitant User Mode raktų atnaujinimus) ir turėkite po ranka savo 48 skaitmenų BitLocker atkūrimo raktą:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Įjunkite UEFI Setup Mode (vienkartinis BIOS veiksmas).** Praleiskite šį veiksmą, jei raktus jau tvarkote su `sbctl` User Mode režime arba jei Omarchy Root CA jau įregistruotas. Sukurkite atsarginę visų tinkintų raktų, kuriuos norite išsaugoti, kopiją, su `systemctl reboot --firmware-setup` paleiskite į UEFI nustatymus ir išvalykite **visus** Secure Boot raktus (nesirinkite _Restore Factory Keys_, Dell _Reset All Keys_ arba _Reset BIOS Defaults_):

   | Programinė-aparatinė įranga / gamintojas | Kur įjungti Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (palikite _Enforce Secure Boot_ įjungtą). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Palikite _Custom Mode_ įjungtą ir venkite _Reset All Keys_. Dell XPS staliniuose kompiuteriuose su diskrečiais GPU (pavyzdžiui, XPS 8950/8960), jei ištrynus raktus POST ekranas lieka tuščias, perjunkite monitorių į integruotą vaizdo išvestį. |
   | **ThinkPad / Lenovo** | Naudokite konkrečiam modeliui skirtą parinktį _Security > Secure Boot_, kuri išvalo **visus** Secure Boot raktus. Išvalius tik `PK`, `KEK` ir `db` gali likti nekintami. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, staliniai kompiuteriai)** | _Security_ arba _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (arba _Delete all Secure Boot variables_). |

5. Paleiskite atgal į Omarchy ir įjunkite Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Paleiskite iš naujo. Daugelis plokščių po įregistravimo Secure Boot įjungia automatiškai; jei jūsų plokštė jo neįjungia, atidarykite UEFI nustatymus ir nustatykite **Secure Boot** į **Enabled**. Paleidę atgal į Omarchy, patikrinkite, ar visi 14 patikrinimų praeina:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Jei dvigubai paleidžiate Windows, paleiskite Windows per savo programinės-aparatinės įrangos paleidimo meniu ir įsitikinkite, kad ji švariai paleidžiama. Jei 3 veiksme BitLocker buvo sustabdytas, patikrinkite, ar `Confirm-SecureBootUEFI` pakeltų teisių PowerShell grąžina `True`, ir atnaujinkite BitLocker, kad jis būtų iš naujo užplombuotas pagal atnaujintą Secure Boot duomenų bazę:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Niekada nevykdykite `sbctl sign` Omarchy branduoliui ar `systemd-boot` – abu pateikiami Omarchy iš anksto pasirašyti, o `omarchy-boot-secure` vietoje iš naujo pasirašytas kopijas atmeta.

### Secure Boot išjungimas

1. Jei dvigubai paleidžiate Windows su BitLocker, sustabdykite BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) prieš keisdami UEFI Secure Boot nustatymus arba atkurdami gamyklinius raktus.
2. Paleiskite į UEFI programinės-aparatinės įrangos nustatymus ir nustatykite **Secure Boot** į **Disabled**.
3. Paleiskite atgal į Omarchy ir vykdykite:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` atsisako veikti, kol programinė-aparatinė įranga vis dar praneša, kad Secure Boot įjungtas, todėl negalite netyčia palikti kompiuterio nepaleidžiamo. Išjungę, BIOS galite pasirinktinai atkurti gamyklinius raktus ir tada paleisti Windows, kad atnaujintumėte BitLocker.

### Trikčių šalinimas

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** pašalinkite nurodytą `*-dkms` paketą ir likusį katalogą iš `/var/lib/dkms` arba persijunkite į iš anksto sukurtą pasirašytą paketą, pavyzdžiui, `linux-omarchy-nvidia-open` arba `linux-omarchy-nvidia-580xx`, tada vėl paleiskite `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` arba `db-...`:** buvo išvalytas tik `PK`. Naudokite programinės-aparatinės įrangos parinktį, kuri išvalo **visus** Secure Boot raktus, paleiskite iš naujo ir bandykite dar kartą `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` arba `Signed systemd-boot loader has an extra signature`:** nustokite sekti nurodytą kelią su `sudo sbctl remove-file <path>`, iš naujo įdiekite `linux-omarchy` arba `systemd-boot-omarchy-signed`, paleiskite `sudo omarchy-boot-rebuild` ir bandykite dar kartą.
- **`Omarchy Secure Boot is enabled` gamyklinio atstatymo arba senos momentinės kopijos atkūrimo metu:** pirmiausia programinėje-aparatinėje įrangoje išjunkite Secure Boot ir paleiskite `sudo omarchy-boot-secure disable`.

## Pasirašymo raktai

Viešasis visų ISO parašų ir Omarchy repo paketų raktas yra `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([patikrinkite openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakete `omarchy/omarchy-keyring` jis taip pat yra, ir per jį bus sklandžiai išleidžiami visi galimi atnaujinimai.

Parašą bet kuriam ISO leidimui rasite pridėję `.sig` prie jo URL, pavyzdžiui, `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` arba `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
