# Trikčių šalinimas

Šis skyrius skirtas atvejams, kai kažkas sugedo. Toliau suraskite savo požymį. Klausimus „kaip man...“ žr. [DUK](51-faq.md).

Jei jūsų problemos čia nėra, terminale paleiskite `omarchy debug`. Pasirinkite _Įkelti žurnalą_ ir pasidalykite nuoroda #omarchy-help kanale [Discord](https://omarchy.org/discord). Jei esate atsijungę nuo interneto, pasirinkite _Išsaugoti dabartiniame kataloge_ ir pasidalykite žurnalu, kai vėl prisijungsite.

## Diegimas ir paleidimas

### USB laikmena nepasileidžia

Prieš paleisdami iš laikmenos, UEFI nustatymuose (programinės aparatinės įrangos nustatymų ekrane, dar vadinamame BIOS) išjunkite **Secure Boot**, bet palikite įjungtą **TPM 2.0**. Diegimo programa negali paleistis, kai Secure Boot įjungtas. Įdiegę Omarchy, [Secure Boot vėl nustatysite](49-security.md#secure-boot). Žr. [Omarchy diegimą](02-getting-started.md).

### Negaliu paleidžiant įvesti disko slaptažodžio

Tikriausiai naudojate Bluetooth klaviatūrą. Paleidžiant disko slaptažodžio iš tokios klaviatūros įvesti negalima, lygiai kaip negalima Bluetooth klaviatūra įvesti BIOS kompiuteryje. Naudokite klaviatūrą su laidu arba 2.4GHz raktu. Žr. [Omarchy diegimą](02-getting-started.md).

### Windows dingo iš įkrovos meniu

Paleiskite `omarchy boot backend`, kad pamatytumėte, kokią įkrovos tvarkyklę turite. Su `systemd-boot` paleisdami kompiuterį laikykite `Space`, kad būtų parodytas meniu, o jei Windows sąraše nėra, vietoj to iš paties kompiuterio įkrovos meniu pasirinkite Windows Boot Manager. Su `limine` paleiskite `limine-scan`, kad pridėtumėte Windows. Žr. [dvigubą įkrovą](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows prašo BitLocker atkūrimo rakto

Taip nutinka, kai Windows su BitLocker paleidžiama iš Omarchy įkrovos meniu. Vietoj to paleiskite ją iš paties kompiuterio įkrovos meniu. Žr. [dvigubą įkrovą](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot nustatymas nepavyksta arba rodo klaidą

Žr. [Secure Boot trikčių šalinimo lentelę](49-security.md#troubleshooting).

## Atnaujinimai

### Atnaujinimas sugadino mano sistemą

Grįžkite į momentinę kopiją, padarytą prieš pat atnaujinimą: žr. [sistemos momentines kopijas](48-system-snapshots.md). Jei tai nepadeda, paleiskite `omarchy debug`, pasirinkite _Įkelti žurnalą_ ir pasidalykite nuoroda #omarchy-help kanale [Discord](https://omarchy.org/discord). Kraštutiniu atveju `omarchy reinstall` grąžina kiekvieną numatytąjį paketą ir konfigūraciją bei perrašo jūsų pačių konfigūracijos pakeitimus. Žr. [numatytųjų nuostatų atkūrimą](44-dotfiles.md#resetting-to-the-defaults).

## Prisijungimas

### Mano slaptažodis atmetamas jungiantis arba naudojant sudo

Tikriausiai dešimt kartų įvedėte jį neteisingai ir buvote užrakinti. Užrakinimas savaime išnyksta po dviejų minučių.

Jei turite kitą administratoriaus paskyrą, paspauskite `Ctrl + Alt + F2`, kad prisijungtumėte prie jos tekstinėje konsolėje, ir paleiskite `sudo faillock --reset --user <your-username>`. Priešingu atveju palaukite, kol užrakinimas išnyks, ir tik tada bandykite dar kartą.

### Mano slaptažodis priimamas, bet grįžtu į prisijungimo ekraną

Sugadintas seanso aplinkos failas gali neleisti darbalaukiui paleistis net tada, kai jūsų slaptažodis teisingas. Tai ypač verta patikrinti po `~/.config/uwsm/env.d/` redagavimo.

Paspauskite `Ctrl + Alt + F2`, prisijunkite įprastu vartotojo vardu ir slaptažodžiu bei patikrinkite dabartinio paleidimo vartotojo žurnalą:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Ieškokite klaidos, kurioje įvardytas vienas iš jūsų aplinkos failų, pavyzdžiui, `bad substitution`, prieš pat pranešimą, kad aplinkos išvesties žyma nerasta. Prieš bandydami prisijungti dar kartą, perkelkite tą failą iš `env.d`. Pavyzdžiui, jei klaidoje įvardyta `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, darbalaukį paleidžianti seanso tvarkyklė, praleidžia failą su sintaksės klaida, bet lemtinga klaida, pasirodanti tik failui vykdant, pavyzdžiui, `bad substitution`, vis tiek gali neleisti darbalaukiui paleistis. Sistemos momentinės kopijos atkūrimas šių failų nepataiso, nes `/home` nėra atkuriama.

Kai galėsite prisijungti, prieš perkeldami išsaugotą kopiją atgal, ją pataisykite. `sh -n` pagauna sintaksės klaidas nepaleisdama failo, bet negali pagauti kiekvienos klaidos, įvykstančios, kai failas įkeliamas kaip šaltinis. Bandydami pakeitimus laikykite atidarytą veikiantį terminalą.

### Darbalaukis nepasileidžia arba kompiuteriui jam neužtenka atminties

Tiny yra Omarchy, iš kurios pašalinta viskas, išskyrus langų tvarkyklę. Gaunate Hyprland su savo sparčiaisiais klavišais ir tikrais langais, mažą būsenos juostą su darbo sritimis, laikrodžiu ir baterija bei mažą paleidyklę ant `Super + Space`, kuri atidaro programas ir paleidžia iš naujo arba išjungia. Viršutinė juosta, skydeliai, pranešimai ir animacijos lieka išjungti.

Jos norėtumėte dviem atvejais: kaip būdo grįžti, kai visas darbalaukis nepasileidžia, arba norėdami naudoti kompiuterį su labai mažai atminties (2 GB nešiojamąjį kompiuterį, Raspberry Pi) arba tokį, kuris visą savo atmintį turėtų atiduoti vienai užduočiai, pavyzdžiui, vietiniam modeliui.

Norėdami patekti vienam paleidimui, kai darbalaukis sugedęs:

1. Kompiuteriui paleidžiant iškvieskite įkrovos meniu. Su systemd-boot laikykite `Space`. Su Limine paspauskite bet kurį klavišą, kai tik jis pasirodo. (`omarchy boot backend` jums pasakė, kurią turite, tada, kai viskas dar veikė; jei nežinote, išbandykite abu.)
2. Su systemd-boot pasirinkite _Tiny Omarchy_. Su Limine Omarchy įraše paspauskite `e` ir branduolio komandinės eilutės pabaigoje pridėkite `omarchy.tiny`.
3. Prisijunkite, atidarykite terminalą ir pataisykite tai, kas sugedo. Kitas paleidimas vėl bus visas darbalaukis.

Norėdami likti Tiny, kol patys nepasakysite kitaip:

1. Atidarykite Sistemos meniu (`Super + Escape`), laikykite `Ctrl`, ir _Paleisti iš naujo_ virsta _Paleisti iš naujo į Tiny_. Arba paleiskite `omarchy system tiny on`.
2. Norėdami grįžti, paleiskite `omarchy system tiny off`, ir kompiuteris bus paleistas iš naujo į visą darbalaukį.

`omarchy system tiny status` pasako, kuriame režime esate ir kuris bus kito paleidimo metu.

Kai kurie dalykai Tiny veikia kitaip, nes dalys, kurios paprastai tai daro, neveikia:

- Užrakinimas su `Super + Ctrl + L`, dangčio uždarymas arba sustabdymas atjungia jus į prisijungimo ekraną. Kai kompiuteris stovi nenaudojamas, niekas neužsirakina, bet nešiojamajame kompiuteryje ekranas išsijungia po dešimties minučių nerašant ir nejudinant žymeklio (vien slinkimas, spustelėjimas arba lietimas neskaičiuojama), o bet kuris klavišas jį vėl įjungia. Vaizdo įrašai ir žaidimai jį laiko įjungtą.
- Pranešimų nėra.
- Wi-Fi ir Bluetooth nustatomi iš terminalo: `nmtui` skirta Wi-Fi, o `omarchy bluetooth start` įjungia Bluetooth prieš naudojant `omarchy bluetooth`.
- Viskam, kas iškeltų slaptažodžio raginimą, vietoj to terminale reikia `sudo`.
- Temos keičiamos su `omarchy theme set`.

## Klaviatūra ir ekranas

### Nustojo veikti visi mano Super spartieji klavišai

Kai kuriuose ASUS ROG ir TUF nešiojamuosiuose kompiuteriuose `Fn + Super` yra lengvai nepastebimas derinys, kuris perjungia programinės aparatinės įrangos Windows klavišo užraktą (skirtą žaidimams, kad netyčia neišeitumėte iš žaidimo). Nieko ekrane jums nepasako, kad tai nutiko. Kol užraktas įjungtas, Super nieko nesiunčia, todėl kiekvienas Omarchy spartusis klavišas, naudojantis Super, tiesiog nustoja veikti, ir atrodo, kad sugedo Hyprland.

Prieš kasdamiesi po `~/.config/hypr/`, vieną kartą paspauskite `Fn + Super`, o jei tai negrąžina Super, paspauskite dar kartą, kad nepaliktumėte užrakto įjungto. Tai nėra Fn užraktas, kuris keičia tik tai, ką daro F klavišų eilutė.

### Kai kurios programos mano ekrane yra milžiniškos

GTK ir X11 programos iš pradžių piešiamos 2x ekranui. Jei naudojate 1x ekraną, ekrano skydelyje (`Super + Ctrl + D`) jam pasirinkite 1x, tada iš naujo paleiskite kiekvieną per didelę programą. Žr. [monitorius](34-monitors.md#when-some-apps-come-out-oversized).

Spotify programoje galite naudoti `Ctrl + Minus`, kad sumažintumėte sąsają (ir `Ctrl + Plus`, kad ją padidintumėte).

## Aparatinė įranga

### Ar visa mano aparatinė įranga veikia?

Terminale paleiskite `omarchy rollcall`. Ji patikrina dalykus, kurių naujoje arba neįprastoje aparatinėje įrangoje paprastai trūksta, ir apie kiekvieną su priežastimi pasako: sėkminga, nesėkminga arba praleista:

| Patikra | Sėkminga, kai |
| --- | --- |
| `wifi` | Wi-Fi adapteris turi tvarkyklę ir NetworkManager gali jį naudoti |
| `bluetooth` | Bluetooth valdiklis turi tvarkyklę ir yra įjungtas |
| `audio-output` | Garsiakalbiai arba ausinės pasiekia garso sistemą |
| `audio-input` | Įtaisytasis mikrofonas taip pat (nešiojamieji kompiuteriai) |
| `panel` | Įtaisytasis ekranas prijungtas (nešiojamieji kompiuteriai) |
| `backlight` | Galima nustatyti įtaisytojo ekrano ryškumą (nešiojamieji kompiuteriai) |
| `touchpad` | Aptinkamas įtaisytasis jutiklinis kilimėlis (nešiojamieji kompiuteriai) |
| `graphics` | Darbalaukį piešia GPU, o ne CPU |
| `battery` | Galima nuskaityti baterijos įkrovą ir būklę |
| `services` | Nė viena sistemos tarnyba nesugedo |

Aparatinė įranga, kurios jūsų kompiuteris neturi, praleidžiama, kaip ir radijas, kurį patys išjungėte. Aparatinė įranga, kuri yra, bet neturi veikiančios tvarkyklės, yra nesėkmė.

Įvardykite patikras, kad paleistumėte tik kai kurias, pavyzdžiui, `omarchy rollcall wifi bluetooth`. Ji nieko nekeičia ir jai nereikia slaptažodžio.

Ataskaitoje nėra nieko asmeninio, pavyzdžiui, tinklų pavadinimų, serijos numerių ir jūsų vartotojo vardo, todėl galite ją įklijuoti tiesiai į [GitHub pranešimą apie problemą](https://github.com/omacom/omarchy/issues) arba #omarchy-help kanale Discord.

### Wi-Fi, Bluetooth, garsas arba jutiklinis kilimėlis tiesiog nustojo veikti

Prieš paleisdami iš naujo pabandykite atskirai iš naujo paleisti kaltą dalį. _Atnaujinimas > Aparatinė įranga_ Omarchy meniu (`Super + Space`) turi Wi-Fi, Bluetooth, Garsą ir Jutiklinį kilimėlį, o vieno iš jų įkėlimas iš naujo išsprendžia daugumą situacijų „veikė prieš penkias minutes“: Bluetooth ausines, kurios nebenori prisijungti iš naujo, jutiklinį kilimėlį, kuris nustojo veikti po sustabdymo, garsą, kuris dingo atjungus monitorių.

### Mano išoriniai garsiakalbiai negroja

Tikriausiai todėl, kad jie nenustatyti kaip pagrindinė išvestis. Spustelėkite garsiakalbio piktogramą dešinėje viršutinės juostos pusėje, ir ji atidarys garsumo skydelį, kuriame galėsite pasirinkti išvesties įrenginį (ir taip pat maišyti atskirų programų garsumus).

### Mano nešiojamojo kompiuterio garsiakalbiai skamba keistai

Kai kuriuose nešiojamuosiuose kompiuteriuose Omarchy automatiškai pritaiko garsiakalbių derinimą, kuris pataiso įtaisytųjų garsiakalbių dažnių atsaką. `omarchy audio tuning status` pasako, ar toks derinimas jūsų kompiuteryje aktyvus, o `omarchy audio tuning off` jį išjungia, jei verčiau klausytumėte garsiakalbių be pataisymų.

### Sustabdymas arba hibernacija neveikia patikimai

Ne visa aparatinė įranga gerai miega. Sustabdymą galite paslėpti su `omarchy toggle suspend`, o hibernaciją pašalinti su `omarchy hibernation remove`. Žr. [maitinimą, miegą ir hibernaciją](37-system-sleep.md).

### Kamera mano Intel Mac kompiuteryje nerodoma

Jos programinė aparatinė įranga atsisiunčiama, kai Mac pabūna prisijungęs prie interneto. Žr. [FaceTime HD kamerą](05-mac-support.md#the-facetime-hd-camera).

## Programos

### Nerodomi 1Password autorizacijos raginimai SSH agentui arba CLI

Yra dvi galimos priežastys:

1. Aparatinės įrangos spartinimas išjungtas. Kad būtų parodytas išsamus patvirtinimo raginimas, 1Password turi būti įjungta _Nustatymai > Išplėstiniai > Use Hardware Acceleration_. Kad pradėtų veikti, reikia paleisti iš naujo.
2. Nuo paleidimo dar nepaleidote 1Password. Paleiskite ją, ir raginimai atsiras.

![1Password išplėstiniai nustatymai su pažymėtu Use Hardware Acceleration](images/troubleshooting-1password.webp)
