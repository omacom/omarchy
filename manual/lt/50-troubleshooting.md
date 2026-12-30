# Trikčių šalinimas

Šis skyrius skirtas atvejams, kai kas nors sugedo. Toliau suraskite savo požymį. Klausimus „kaip man...“ žr. [DUK](51-faq.md).

Jei jūsų problemos čia nėra, terminale paleiskite `omarchy debug`. Pasirinkite _Įkelti žurnalą_ ir pasidalykite nuoroda #omarchy-help kanale [Discord](https://omarchy.org/discord) platformoje. Jei esate neprisijungę, pasirinkite _Išsaugoti dabartiniame kataloge_ ir pasidalykite žurnalu, kai vėl būsite prisijungę.

## Diegimas ir paleidimas

### USB atmintinė nepasikrauna

Prieš kraudami iš atmintinės, UEFI nustatymuose (mikroprograminės įrangos sąrankos ekrane, dar vadinamame BIOS) išjunkite **Secure Boot**, bet **TPM 2.0** palikite įjungtą. Su įjungtu Secure Boot diegimo programa negali pasileisti. Įdiegę Omarchy, [vėl nustatysite Secure Boot](49-security.md#secure-boot). Žr. [Omarchy diegimą](02-getting-started.md).

### Paleidžiant negaliu įvesti disko slaptažodžio

Veikiausiai naudojate Bluetooth klaviatūrą. Paleidžiant iš tokios klaviatūros negalima įvesti disko slaptažodžio, lygiai kaip kompiuteryje negalima Bluetooth klaviatūra įeiti į BIOS. Naudokite klaviatūrą su laidu arba 2.4GHz adapteriu. Žr. [Omarchy diegimą](02-getting-started.md).

### Windows dingo iš įkrovos meniu

Paleiskite `omarchy boot backend`, kad pamatytumėte, kokią įkrovos tvarkyklę turite. Naudodami `systemd-boot`, kompiuteriui startuojant laikykite `Space`, kad pasirodytų meniu, o jei Windows sąraše nėra, vietoj to iš paties kompiuterio įkrovos meniu pasirinkite Windows Boot Manager. Naudodami `limine`, paleiskite `limine-scan`, kad pridėtumėte Windows. Žr. [dvigubą įkrovą](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows prašo BitLocker atkūrimo rakto

Taip nutinka, kai Windows su BitLocker paleidžiama iš Omarchy įkrovos meniu. Vietoj to paleiskite ją iš paties kompiuterio įkrovos meniu. Žr. [dvigubą įkrovą](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot sąranka nepavyksta arba praneša apie klaidą

Žr. [Secure Boot trikčių šalinimo lentelę](49-security.md#troubleshooting).

## Atnaujinimai

### Atnaujinimas sugadino mano sistemą

Grįžkite prie momentinės kopijos, padarytos prieš pat atnaujinimą: žr. [sistemos momentines kopijas](48-system-snapshots.md). Jei tai nepadeda, paleiskite `omarchy debug`, pasirinkite _Įkelti žurnalą_ ir pasidalykite nuoroda #omarchy-help kanale [Discord](https://omarchy.org/discord) platformoje. Kraštutiniu atveju `omarchy reinstall` grąžina kiekvieną numatytąjį paketą ir konfigūraciją bei perrašo jūsų pačių konfigūracijos pakeitimus. Žr. [numatytųjų reikšmių atkūrimą](44-dotfiles.md#resetting-to-the-defaults).

## Prisijungimas

### Mano slaptažodis atmetamas prisijungiant arba naudojant sudo

Veikiausiai dešimt kartų jį įvedėte neteisingai ir buvote užrakinti. Užrakinimas savaime išnyksta po dviejų minučių.

Jei turite kitą administratoriaus paskyrą, paspauskite `Ctrl + Alt + F2`, kad prisijungtumėte prie jos tekstinėje konsolėje, ir paleiskite `sudo faillock --reset --user <your-username>`. Priešingu atveju palaukite, kol užrakinimas išnyks, ir tik tada bandykite dar kartą.

### Slaptažodis priimamas, bet grįžtu į prisijungimo ekraną

Sugadintas seanso aplinkos failas gali neleisti darbalaukiui pasileisti net tada, kai slaptažodis teisingas. Tai ypač verta patikrinti po to, kai redagavote `~/.config/uwsm/env.d/`.

Paspauskite `Ctrl + Alt + F2`, prisijunkite savo įprastu vartotojo vardu ir slaptažodžiu bei patikrinkite dabartinės įkrovos vartotojo žurnalą:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Ieškokite klaidos, kurioje minimas vienas iš jūsų aplinkos failų, ir prieš vėl bandydami prisijungti perkelkite tą failą iš `env.d`. Pavyzdžiui, jei klaidoje minimas `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Kritinė klaida, kai vykdomas perrašymo failas, gali neleisti darbalaukiui pasileisti. Grįžimas prie sistemos momentinės kopijos palieka šiuos failus `/home` tokius, kokie jie yra.

Kai galėsite prisijungti, prieš perkeldami išsaugotą kopiją atgal, ją pataisykite. `bash -n` pagauna sintaksės klaidas nepaleisdamas failo. Bandydami pakeitimus laikykite atidarytą veikiantį terminalą.

### Darbalaukis nepasileidžia arba kompiuteryje jam per mažai atminties

Tiny – tai Omarchy, iš kurios atimta viskas, išskyrus langų tvarkyklę. Gaunate Hyprland su savo sparčiaisiais klavišais ir tikrais langais, mažą būsenos juostą su darbo sritimis, laikrodžiu ir akumuliatoriumi bei mažą paleidyklę ant `Super + Space`, kuri atidaro programas ir paleidžia iš naujo arba išjungia. Viršutinė juosta, skydeliai, pranešimai ir animacijos lieka išjungti.

Jos norėsite dviem atvejais: kaip kelio atgal, kai visas darbalaukis nepakyla, arba norėdami naudoti kompiuterį su labai maža atmintimi (2 GB nešiojamąjį kompiuterį, Raspberry Pi) ar tokį, kuris visą savo atmintį turėtų atiduoti vienam darbui, pavyzdžiui, vietiniam modeliui.

Kad įeitumėte vienai įkrovai, kai darbalaukis sugadintas:

1. Kompiuteriui startuojant atidarykite įkrovos meniu. Naudodami systemd-boot, laikykite `Space`. Naudodami Limine, paspauskite bet kurį klavišą vos tik jis pasirodo. (`omarchy boot backend` jums pasakė, kurią turite, dar tada, kai viskas veikė; jei nežinote, išbandykite abu.)
2. Naudodami systemd-boot, pasirinkite _Tiny Omarchy_. Naudodami Limine, Omarchy įraše paspauskite `e` ir branduolio komandinės eilutės pabaigoje pridėkite `omarchy.tiny`.
3. Prisijunkite, atidarykite terminalą ir pataisykite tai, kas sugedo. Kita įkrova vėl bus visas darbalaukis.

Kad liktumėte Tiny, kol patys nepasakysite kitaip:

1. Atidarykite sistemos meniu (`Super + Escape`), laikykite `Ctrl` ir _Paleisti iš naujo_ pavirs į _Paleisti iš naujo į Tiny_. Arba paleiskite `omarchy system tiny on`.
2. Kad grįžtumėte, paleiskite `omarchy system tiny off` – tai paleis iš naujo į visą darbalaukį.

`omarchy system tiny status` pasako, kuriame režime esate ir kuris bus kitos įkrovos metu.

Keletas dalykų Tiny veikia kitaip, nes dalys, kurios paprastai tai daro, neveikia:

- Užrakinus `Super + Ctrl + L`, uždarius dangtį arba pristabdžius, atsijungiate į prisijungimo ekraną. Kai kompiuteris stovi nenaudojamas, niekas neužsirakina, bet nešiojamajame kompiuteryje ekranas išsijungia po dešimties minučių nerašant ir nejudinant žymeklio (vien slinkimo, spustelėjimo ar lietimo nepakanka), o bet kuris klavišas jį vėl įjungia. Vaizdo įrašai ir žaidimai jį laiko įjungtą.
- Pranešimų nėra.
- Wi-Fi ir Bluetooth nustatomi iš terminalo: `nmtui` – Wi-Fi, o `omarchy bluetooth start` – kad įjungtumėte Bluetooth prieš naudodami `omarchy bluetooth`.
- Visa, kas paprastai iššoktų su slaptažodžio užklausa, vietoj to reikia `sudo` terminale.
- Temos keičiamos su `omarchy theme set`.

## Klaviatūra ir ekranas

### Visi mano Super spartieji klavišai nustojo veikti

Kai kuriuose ASUS ROG ir TUF nešiojamuosiuose kompiuteriuose `Fn + Super` yra lengvai nepastebimas derinys, kuris perjungia mikroprograminės įrangos Windows klavišo užraktą (skirtą žaidimams, kad netyčia neišeitumėte iš žaidimo). Nieko ekrane jums apie tai nepraneša. Kol užraktas įjungtas, Super visai nieko nesiunčia, todėl kiekvienas Omarchy spartusis klavišas, naudojantis Super, tiesiog nustoja veikti ir atrodo, kad sugedo Hyprland.

Prieš kasdamiesi į `~/.config/hypr/`, vieną kartą paspauskite `Fn + Super`, o jei tai negrąžina Super, paspauskite dar kartą, kad nepaliktumėte įjungto užrakto. Tai nėra Fn užraktas, kuris keičia tik tai, ką daro F klavišų eilė.

### Kai kurios programos mano ekrane per didelės arba per mažos

GTK ir X11 programos visuose ekranuose naudoja vieną mastelį. Prijungus kelis ekranus, programos tankesniame ekrane gali atrodyti mažos. Jei programos per didelės, patikrinkite, ar `~/.config/hypr/monitors.lua` nėra `GDK_SCALE` perrašymo. Ekrano skydelyje (`Super + Ctrl + D`) pasirinkite savo ekrano mastelį ir iš naujo paleiskite paveiktas programas. Žr. [monitorius](34-monitors.md#when-some-apps-come-out-oversized).

Spotify programoje galite naudoti `Ctrl + Minus`, kad sumažintumėte sąsają (ir `Ctrl + Plus`, kad ją padidintumėte).

## Aparatūra

### Ar visa mano aparatūra veikia?

Terminale paleiskite `omarchy rollcall`. Ji patikrina dalykus, kurių dažniausiai trūksta naujoje ar neįprastoje aparatūroje, ir kiekvienam pasako „sėkminga“, „nesėkminga“ arba „praleista“ kartu su priežastimi:

| Tikrinimas | Sėkmingas, kai |
| --- | --- |
| `wifi` | Wi-Fi adapteris turi tvarkyklę ir NetworkManager gali jį naudoti |
| `bluetooth` | Bluetooth valdiklis turi tvarkyklę ir yra įjungtas |
| `audio-output` | Garsiakalbiai arba ausinės pasiekia garso sistemą |
| `audio-input` | Integruotas mikrofonas taip pat (nešiojamieji kompiuteriai) |
| `panel` | Integruotas ekranas prijungtas (nešiojamieji kompiuteriai) |
| `backlight` | Galima nustatyti integruoto ekrano ryškumą (nešiojamieji kompiuteriai) |
| `touchpad` | Aptinkamas integruotas jutiklinis kilimėlis (nešiojamieji kompiuteriai) |
| `graphics` | Darbalaukį piešia GPU, o ne CPU |
| `battery` | Galima nuskaityti akumuliatoriaus įkrovą ir būklę |
| `services` | Nesugedo nė viena sistemos tarnyba |

Aparatūra, kurios jūsų kompiuteris neturi, praleidžiama, taip pat praleidžiamas radijo ryšio įrenginys, kurį patys išjungėte. Aparatūra, kuri yra, bet neturi veikiančios tvarkyklės, yra nesėkmė.

Įvardykite tikrinimus, kad paleistumėte tik kai kuriuos, pavyzdžiui, `omarchy rollcall wifi bluetooth`. Tai nieko nekeičia ir nereikalauja slaptažodžio.

Ataskaitoje nėra nieko asmeninio, pavyzdžiui, tinklų pavadinimų, serijos numerių ir jūsų vartotojo vardo, todėl galite ją įklijuoti tiesiai į [GitHub pranešimą apie problemą](https://github.com/omacom/omarchy/issues) arba #omarchy-help kanale Discord platformoje.

### Wi-Fi, Bluetooth, garsas arba jutiklinis kilimėlis ką tik nustojo veikti

Prieš paleisdami iš naujo, pabandykite atskirai iš naujo paleisti kaltą dalį. Omarchy meniu (`Super + Space`) esantis _Atnaujinimas > Aparatūra_ turi Wi-Fi, Bluetooth, Garsą ir Jutiklinį kilimėlį, o vieno iš jų įkėlimas iš naujo išsprendžia daugumą situacijų „prieš penkias minutes veikė“: Bluetooth ausines, kurios nenori vėl prisijungti, jutiklinį kilimėlį, kuris nustojo veikti po pristabdymo, garsą, kuris dingo atjungus monitorių.

### Mano išoriniai garsiakalbiai negroja

Veikiausiai todėl, kad jie nenustatyti kaip pagrindinis išėjimas. Spustelėkite garsiakalbio piktogramą dešinėje viršutinės juostos pusėje – atsivers garsumo skydelis, kuriame galėsite pasirinkti išėjimo įrenginį (ir taip pat reguliuoti atskirų programų garsumą).

### Mano nešiojamojo kompiuterio garsiakalbiai skamba ne taip

Kai kuriuose nešiojamuosiuose kompiuteriuose Omarchy automatiškai pritaiko garsiakalbių derinimą, kuris pataiso integruotų garsiakalbių dažnių atsaką. `omarchy audio tuning status` pasako, ar toks derinimas jūsų kompiuteryje aktyvus, o `omarchy audio tuning off` jį išjungia, jei verčiau norite girdėti neapdorotą garsiakalbių garsą.

### Pristabdymas arba sulaikytoji veiksena veikia nepatikimai

Ne visa aparatūra gerai miega. Pristabdymą galite paslėpti su `omarchy toggle suspend`, o sulaikytąją veikseną pašalinti su `omarchy hibernation remove`. Žr. [maitinimą, miegą ir sulaikytąją veikseną](37-system-sleep.md).

### Intel Mac kamera nepasirodo

Jos mikroprograminė įranga atsisiunčiama, kai Mac pabūna prisijungęs. Žr. [FaceTime HD kamerą](05-mac-support.md#the-facetime-hd-camera).

## Programos

### 1Password autorizacijos užklausos SSH agentui arba CLI nepasirodo

Yra dvi galimos priežastys:

1. Išjungtas aparatinis spartinimas. Kad pasirodytų išsamus patvirtinimo langas, 1Password parinktis _Nustatymai > Išplėstiniai > Naudoti aparatinį spartinimą_ turi būti įjungta. Kad tai pradėtų veikti, reikia paleisti iš naujo.
2. Nuo įkrovos dar nepaleidote 1Password. Paleiskite ją ir užklausos pasirodys.

![1Password išplėstiniai nustatymai su pažymėtu Naudoti aparatinį spartinimą](images/troubleshooting-1password.webp)
