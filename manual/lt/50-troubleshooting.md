# Trikčių šalinimas

Šis skyrius skirtas atvejams, kai kažkas sugedo. Toliau suraskite savo požymį. Į klausimus „kaip padaryti...“ žr. [DUK](51-faq.md).

Jei jūsų problemos čia nėra, terminale paleiskite `omarchy debug`. Pasirinkite _Upload log_ ir pasidalykite nuoroda #omarchy-help kanale [Discord](https://omarchy.org/discord). Jei esate atsijungę nuo interneto, pasirinkite _Save in current directory_ ir pasidalykite žurnalu, kai vėl prisijungsite.

## Diegimas ir paleidimas

### USB atmintinė nepasileidžia

Prieš paleisdami atmintinę, UEFI nustatymuose (programinės aparatinės įrangos sąrankos ekrane, dar vadinamame BIOS) išjunkite **Secure Boot**, bet palikite **TPM 2.0** įjungtą. Diegimo programa negali būti paleista, kai Secure Boot įjungtas. Kai Omarchy bus įdiegta, vėl [nustatysite Secure Boot](49-security.md#secure-boot). Žr. [Omarchy diegimas](02-getting-started.md).

### Paleidimo metu negaliu įvesti disko slaptažodžio

Greičiausiai naudojate Bluetooth klaviatūrą. Paleidimo metu disko slaptažodžio iš tokios klaviatūros įvesti negalima, lygiai kaip negalima naudoti Bluetooth klaviatūros BIOS įvesti asmeniniame kompiuteryje. Naudokite klaviatūrą su laidu arba 2.4GHz adapteriu. Žr. [Omarchy diegimas](02-getting-started.md).

### Windows dingo iš paleidimo meniu

Paleiskite `omarchy boot backend`, kad pamatytumėte, kokią įkrovos tvarkyklę turite. Jei naudojate `systemd-boot`, kompiuteriui paleidžiantis laikykite nuspaudę `Space`, kad būtų parodytas meniu, o jei Windows sąraše nėra, vietoj to pasirinkite Windows Boot Manager iš paties kompiuterio įkrovos meniu. Jei naudojate `limine`, paleiskite `limine-scan`, kad pridėtumėte Windows. Žr. [dviguba įkrova](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows prašo BitLocker atkūrimo rakto

Taip nutinka, kai Windows su BitLocker paleidžiama iš Omarchy įkrovos meniu. Vietoj to paleiskite ją iš paties kompiuterio įkrovos meniu. Žr. [dviguba įkrova](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot sąranka nepavyksta arba praneša apie klaidą

Žr. [Secure Boot trikčių šalinimo lentelę](49-security.md#troubleshooting).

## Atnaujinimai

### Atnaujinimas sugadino mano sistemą

Grįžkite į momentinę kopiją, padarytą prieš pat atnaujinimą: žr. [sistemos momentinės kopijos](48-system-snapshots.md). Jei tai nepataiso problemos, paleiskite `omarchy debug`, pasirinkite _Upload log_ ir pasidalykite nuoroda #omarchy-help kanale [Discord](https://omarchy.org/discord). Kraštutiniu atveju `omarchy reinstall` grąžina kiekvieną numatytąjį paketą ir konfigūraciją bei perrašo jūsų pačių konfigūracijos pakeitimus. Žr. [numatytųjų nustatymų atkūrimas](44-dotfiles.md#resetting-to-the-defaults).

## Prisijungimas

### Mano slaptažodis atmetamas prisijungiant arba naudojant sudo

Greičiausiai dešimt kartų neteisingai jį įvedėte ir buvote užrakinti. Užraktas savaime išnyksta po dviejų minučių.

Jei turite kitą administratoriaus paskyrą, paspauskite `Ctrl + Alt + F2`, kad prisijungtumėte prie jos tekstinėje konsolėje, ir paleiskite `sudo faillock --reset --user <your-username>`. Priešingu atveju palaukite, kol užraktas išnyks, ir tik tada bandykite dar kartą.

### Mano slaptažodis priimamas, bet grįžtu į prisijungimo ekraną

Sugadintas seanso aplinkos failas gali neleisti darbalaukiui paleistis net ir tada, kai jūsų slaptažodis teisingas. Tai ypač verta patikrinti po to, kai redagavote `~/.config/uwsm/env.d/`.

Paspauskite `Ctrl + Alt + F2`, prisijunkite savo įprastu vartotojo vardu ir slaptažodžiu bei peržiūrėkite dabartinio paleidimo vartotojo žurnalą:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Ieškokite klaidos, kurioje nurodytas vienas iš jūsų aplinkos failų, pavyzdžiui, `bad substitution`, pateiktos prieš pat pranešimą, kad env išvesties žymės rasti nepavyko. Prieš bandydami prisijungti dar kartą, perkelkite tą failą iš `env.d`. Pavyzdžiui, jei klaidoje nurodyta `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, seanso tvarkyklė, kuri paleidžia darbalaukį, praleidžia failą su sintaksės klaida, tačiau lemtinga klaida, pasirodanti tik failui vykdant, pavyzdžiui, `bad substitution`, vis tiek gali neleisti darbalaukiui paleistis. Sistemos momentinės kopijos atkūrimas šių failų nepataiso, nes `/home` nėra atkuriama.

Kai galėsite prisijungti, prieš perkeldami išsaugotą kopiją atgal, ją pataisykite. `sh -n` aptinka sintaksės klaidas nepaleisdamas failo, tačiau negali aptikti kiekvienos klaidos, atsirandančios, kai failas įtraukiamas. Bandydami pakeitimus laikykite atidarytą veikiantį terminalą.

### Darbalaukis nepasileidžia arba kompiuteris tam turi per mažai atminties

Tiny yra Omarchy, iš kurios pašalinta viskas, išskyrus langų tvarkyklę. Gaunate Hyprland su savo sparčiaisiais klavišais ir tikrais langais, mažą būsenos juostą su darbo sritimis, laikrodžiu ir baterija bei mažą paleidyklę paspaudus `Super + Space`, kuri atidaro programas ir paleidžia kompiuterį iš naujo arba jį išjungia. Viršutinė juosta, skydeliai, pranešimai ir animacijos lieka išjungti.

Jos norėtumėte dviem atvejais: kaip būdo grįžti, kai visas darbalaukis nepasileidžia, arba norėdami naudoti kompiuterį su labai maža atmintimi (2 GB nešiojamąjį kompiuterį, Raspberry Pi) arba kompiuterį, kuris visą savo atmintį turėtų skirti vienai užduočiai, pavyzdžiui, vietiniam modeliui.

Norėdami vieną kartą paleisti šį režimą, kai darbalaukis sugedęs:

1. Kai kompiuteris paleidžiamas, iškvieskite įkrovos meniu. Naudodami systemd-boot, laikykite nuspaudę `Space`. Naudodami Limine, paspauskite bet kurį klavišą, kai tik jis pasirodo. (`omarchy boot backend` jums pasakė, kurią turite, dar tada, kai viskas veikė; jei nežinote, išbandykite abu būdus.)
2. Naudodami systemd-boot, pasirinkite _Tiny Omarchy_. Naudodami Limine, Omarchy įraše paspauskite `e` ir branduolio komandinės eilutės pabaigoje pridėkite `omarchy.tiny`.
3. Prisijunkite, atidarykite terminalą ir pataisykite tai, kas sugedo. Kitą kartą paleidus bus vėl visas darbalaukis.

Norėdami likti Tiny, kol patys nenuspręsite kitaip:

1. Atidarykite Sistemos meniu (`Super + Escape`), laikykite nuspaudę `Ctrl`, ir _Reboot_ pavirs į _Reboot into Tiny_. Arba paleiskite `omarchy system tiny on`.
2. Norėdami grįžti, paleiskite `omarchy system tiny off`, kuris iš naujo paleis visą darbalaukį.

`omarchy system tiny status` pasako, kuriame režime esate ir kuris bus paleistas kitą kartą.

Kai kas Tiny veikia kitaip, nes dalys, kurios paprastai tai atlieka, neveikia:

- Užrakinimas paspaudus `Super + Ctrl + L`, dangčio uždarymas arba užmigdymas atjungia jus į prisijungimo ekraną. Kai kompiuteris stovi nenaudojamas, niekas neužrakinama.
- Pranešimų nėra.
- Wi-Fi ir Bluetooth nustatomi iš terminalo: `nmtui` skirta Wi-Fi, o `omarchy bluetooth start` įjungia Bluetooth prieš naudojant `omarchy bluetooth`.
- Viskam, kas įprastai parodytų slaptažodžio užklausą, vietoj to terminale reikia `sudo`.
- Temos keičiamos su `omarchy theme set`.

## Klaviatūra ir ekranas

### Visi mano Super spartieji klavišai nustojo veikti

Kai kuriuose ASUS ROG ir TUF nešiojamuosiuose kompiuteriuose `Fn + Super` yra lengvai nepastebimas klavišų derinys, perjungiantis programinės aparatinės įrangos Windows klavišo užraktą (skirtą žaidimams, kad netyčia neišeitumėte iš žaidimo). Ekrane niekas nepraneša, kad tai įvyko. Kai užraktas įjungtas, Super apskritai nieko nesiunčia, todėl kiekvienas Omarchy spartusis klavišas, naudojantis Super, tiesiog nustoja veikti, ir atrodo, kad sugedo Hyprland.

Prieš kapstydamiesi `~/.config/hypr/`, vieną kartą paspauskite `Fn + Super`, o jei tai negrąžina Super, paspauskite dar kartą, kad nepaliktumėte užrakto įjungto. Tai nėra Fn-lock, kuris keičia tik tai, ką daro F klavišų eilė.

### Kai kurios programos mano ekrane yra milžiniškos

GTK ir X11 programos iš pradžių piešiamos 2x ekranui. Jei naudojate 1x ekraną, ekrano skydelyje (`Super + Ctrl + D`) jam pasirinkite 1x, tada iš naujo paleiskite kiekvieną per didelę programą. Žr. [monitoriai](34-monitors.md#when-some-apps-come-out-oversized).

Spotify atveju galite naudoti `Ctrl + Minus`, kad sumažintumėte vartotojo sąsają (ir `Ctrl + Plus`, kad ją padidintumėte).

## Aparatinė įranga

### Ar visa mano aparatinė įranga veikia?

Terminale paleiskite `omarchy rollcall`. Ji patikrina dalykus, kurių dažniausiai trūksta naujoje arba neįprastoje aparatinėje įrangoje, ir kiekvienam nurodo pass, fail arba skip bei priežastį:

| Patikra | Sėkminga, kai |
| --- | --- |
| `wifi` | Wi-Fi adapteris turi tvarkyklę ir NetworkManager gali jį naudoti |
| `bluetooth` | Bluetooth valdiklis turi tvarkyklę ir yra įjungtas |
| `audio-output` | Garsiakalbiai arba ausinės pasiekia garso sistemą |
| `audio-input` | Tas pats galioja įmontuotam mikrofonui (nešiojamieji kompiuteriai) |
| `panel` | Įmontuotas ekranas yra prijungtas (nešiojamieji kompiuteriai) |
| `backlight` | Galima nustatyti įmontuoto ekrano ryškumą (nešiojamieji kompiuteriai) |
| `touchpad` | Aptinkamas įmontuotas jutiklinis kilimėlis (nešiojamieji kompiuteriai) |
| `graphics` | Darbalaukį piešia GPU, o ne CPU |
| `battery` | Galima nuskaityti baterijos įkrovą ir būklę |
| `services` | Nė viena sistemos tarnyba nesugedo |

Aparatinė įranga, kurios jūsų kompiuteris neturi, praleidžiama, taip pat praleidžiamas radijo ryšys, kurį patys išjungėte. Aparatinė įranga, kuri yra, bet neturi veikiančios tvarkyklės, laikoma nesėkme.

Nurodykite patikras, jei norite paleisti tik kai kurias, pavyzdžiui, `omarchy rollcall wifi bluetooth`. Ji nieko nekeičia ir slaptažodžio nereikia.

Ataskaitoje praleidžiama visa asmeninė informacija, pavyzdžiui, tinklų pavadinimai, serijos numeriai ir jūsų vartotojo vardas, todėl galite ją tiesiogiai įklijuoti į [GitHub pranešimą apie problemą](https://github.com/omacom/omarchy/issues) arba #omarchy-help kanale Discord.

### Wi-Fi, Bluetooth, garsas arba jutiklinis kilimėlis tiesiog nustojo veikti

Prieš paleisdami iš naujo, pabandykite iš naujo paleisti tik sugedusią dalį. Omarchy meniu (`Super + Space`) esančiame _Update > Hardware_ yra Wi-Fi, Bluetooth, Audio ir Trackpad, o vieno iš jų įkėlimas iš naujo išsprendžia daugumą situacijų „prieš penkias minutes veikė“: Bluetooth ausines, kurios nenori vėl prisijungti, jutiklinį kilimėlį, kuris nustojo veikti po užmigdymo, garsą, kuris dingo atjungus monitorių.

### Mano išoriniai garsiakalbiai negroja

Greičiausiai todėl, kad jie nenustatyti kaip pagrindinė išvestis. Spustelėkite garsiakalbio piktogramą dešinėje viršutinės juostos pusėje; atsivers garso skydelis, kuriame galėsite pasirinkti išvesties įrenginį (ir taip pat reguliuoti kiekvienos programos garsumą atskirai).

### Mano nešiojamojo kompiuterio garsiakalbiai skamba keistai

Kai kuriuose nešiojamuosiuose kompiuteriuose Omarchy automatiškai pritaiko garsiakalbių derinimą, kuris koreguoja įmontuotų garsiakalbių dažnių atsaką. `omarchy audio tuning status` pasako, ar toks derinimas jūsų kompiuteryje aktyvus, o `omarchy audio tuning off` jį išjungia, jei verčiau klausytumėte garsiakalbių be jokio derinimo.

### Užmigdymas arba hibernacija neveikia patikimai

Ne visa aparatinė įranga gerai miega. Užmigdymą galite paslėpti su `omarchy toggle suspend`, o hibernaciją pašalinti su `omarchy hibernation remove`. Žr. [maitinimas, miegas ir hibernacija](37-system-sleep.md).

### Mano Intel Mac kamera nepasirodo

Jos programinė aparatinė įranga atsisiunčiama, kai Mac prisijungia prie interneto. Žr. [FaceTime HD kamera](05-mac-support.md#the-facetime-hd-camera).

## Programos

### 1Password autorizacijos užklausos SSH agentui arba CLI nepasirodo

Tam yra dvi galimos priežastys:

1. Aparatinis spartinimas išjungtas. Kad būtų parodyta išsami patvirtinimo užklausa, 1Password turi būti įjungta _Settings > Advanced > Use Hardware Acceleration_. Kad tai pradėtų veikti, reikia paleisti kompiuterį iš naujo.
2. Nepaleidote 1Password nuo kompiuterio paleidimo. Paleiskite ją, ir užklausos pasirodys.

![1Password išplėstiniai nustatymai su pažymėta Use Hardware Acceleration](images/troubleshooting-1password.webp)
