# Perjungimai, neveiklumas ir ekrano užsklanda

Daug kas, ką keičiate kasdien, iš tiesų nėra nustatymas. Tai režimas, kurį įjungiate valandai ir vėl išjungiate: naktinė šviesa, kai dirbate vėlai, netrukdymo režimas, kai pristatote, budėjimas, kai ką nors žiūrite. Omarchy juos vadina perjungimais, ir visi jie veikia vienodai: spartusis klavišų derinys, meniu įrašas ir komanda, kurie visi veikia tą patį jungiklį.

Šiame skyriuje taip pat aptariama, kas nutinka, kai atsitraukiate: ekrano užsklanda, užrakinimas dėl neveiklumo ir užrakinimo ekranas.

### Perjungimų meniu

`Super + Ctrl + O` tiesiogiai atidaro _Trigger > Toggle_, arba ten galite nueiti iš Omarchy meniu (`Super + Space`). Jungikliai, kuriais keičiama, kaip atrodo darbalaukis, yra šalia, skiltyje _Appearance_.

Iš terminalo tie patys jungikliai pasiekiami kaip `omarchy toggle <thing>`. Paleiskite vien `omarchy toggle`, kad pamatytumėte visą grupę.

| Perjungiklis | Spartusis klavišų derinys | Komanda |
| ------ | ------ | ------- |
| Naktinė šviesa | — | `omarchy toggle nightlight` |
| Pranešimų nutildymas | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Budėjimas (be užrakinimo dėl neveiklumo) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Strigčių fiksavimas | — | `omarchy toggle crash-capture` |
| Ekrano užsklanda | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) temos sinchronizavimas | — | `omarchy toggle theme sync` |
| Viršutinė juosta | `Super + Shift + Space` | `omarchy toggle bar` |
| Viso ekrano darbalaukis (be juostos, be tarpų) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacijos, suliejimas ir šešėliai | — | `omarchy toggle animations` |
| Jutiklinė plokštė | `Touchpad Toggle` klavišas | `omarchy device touchpad` |
| Jutiklinis ekranas | — | `omarchy device touchscreen` |
| Pristabdymas | — | `omarchy toggle suspend` |
| Hibridinis GPU | — | `omarchy device gpu hybrid` |

Jutiklinės plokštės, jutiklinio ekrano ir hibridinio GPU jungikliai yra skiltyje _Trigger > Hardware_ (`Super + Ctrl + H`), o ne skiltyje Toggle, nes jie rodomi tik tada, kai iš tikrųjų turite tą aparatinę įrangą. Išjungta jutiklinė plokštė ar jutiklinis ekranas lieka išjungti ir po paleidimo iš naujo.

_Appearance_ skiltyje yra viršutinė juosta (skiltyje _Menu Bar_) ir animacijos, taip pat dar keli dalykai, kurie nėra `omarchy toggle` komandos, bet elgiasi taip pat: akumuliatoriaus procentai viršutinėje juostoje, numatytasis darbo sričių išdėstymas ir, skiltyje _Windows_, langų tarpai (`Super + Shift + Backspace`) bei 1 lango kvadratinis proporcijų santykis (`Super + Ctrl + Backspace`).

Kai darbalaukis neturi GPU, kuriuo galėtų piešti, ir vietoj to turi piešti naudodamas CPU, kaip „Mac“ kompiuteriuose, kurių GPU dar nepalaikomas, daugumoje virtualiųjų mašinų arba kai nepavyksta įkelti grafikos tvarkyklės, Omarchy tai sesijai išjungia animacijas, suliejimą ir šešėlius ir vieną kartą apie tai praneša pranešimu. _Appearance > Animations On_ juos sugrąžina, ir Omarchy tai prisimena ir vėlesnėms sesijoms.

Norėdami patikrinti perjungimą iš scenarijaus, naudokite `omarchy toggle enabled`, kuris atsako savo išėjimo kodu:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Dauguma perjungimų yra žymos failas kataloge `~/.local/state/omarchy/toggles/`. Žymos pavadintos pagal išjungtą būseną (`screensaver-off`, `suspend-off`, `bar-off`), todėl jų buvimas reiškia, kad funkcija išjungta.

### Rodikliai viršutinėje juostoje

Kai režimas įjungtas, viršutinės juostos viduryje, šalia laikrodžio, matote mažą simbolį. Spustelėkite jį, kad režimą vėl išjungtumėte. Žr. [rodiklius](09-the-top-bar.md#indicators) – ten paaiškinta, ką kiekvienas jų reiškia ir kaip juos visada išlaikyti matomus.

### Naktinė šviesa

Naktinė šviesa pašildo ekraną iki 4000K, o perjungus dar kartą grąžina jį į 6500K. Ją įjunkite perjungimų meniu (`Super + Ctrl + O`) arba komanda `omarchy toggle nightlight`. Ją valdo programa hyprsunset, kurią perjungimas paleidžia už jus, jei ji dar neveikia.

Pagal numatytuosius nustatymus ekranas lieka nepaliestas, kol patys nepaprašote šilumos. Jei norite, kad jis persijungtų pagal laikrodį, atidarykite _Setup > Config > Hyprsunset_ ir pakeiskite profilį laiko profiliu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Tada paleiskite hyprsunset prisijungdami, pridėdami `o.launch_on_start("hyprsunset")` prie `~/.config/hypr/autostart.lua`. 4000K/6500K pora, kurią naudoja perjungimas, yra fiksuota, todėl _Setup > Config > Hyprsunset_ taip pat yra ta vieta, į kurią eisite, jei norėsite kitokios temperatūros.

### Netrukdymo režimas

`Super + Ctrl + Alt + ,` nutildo pranešimus, o kol režimas įjungtas, viršutinėje juostoje matomas perbrauktas varpelio rodiklis. Niekas neprarandama: nutildyti pranešimai sulaikomi, o `Super + Shift + Alt + ,` paskutinius kelis vėl parodo ekrane. Žr. [pranešimų nutildymą](12-notices.md#silencing-notifications) – ten aprašyta, kas vis tiek prasiskverbia.

### Neveiklumas

Kai nustojate naudotis įrenginiu, ekrano užsklanda įsijungia po dviejų su puse minutės, o ekranas užsirakina po penkių. Laikai nurodyti aukščiausio lygio `idle` bloke faile `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Abu skaičiai yra sekundės, skaičiuojamos nuo to momento, kai tapote neaktyvūs, o ne vienas nuo kito. Taigi su numatytaisiais nustatymais užrakinimo ekranas perima kontrolę po penkių minučių, nesvarbu, ar ekrano užsklanda veikė. Išsaugokite failą ir apvalkalas iš karto perims naujus laikus.

Jei atsisakysite ekrano užsklandos iki užrakinimo termino, tai laikoma aktyvumu ir laukiantis užrakinimas atšaukiamas. Nebūsite užrakinti vien todėl, kad žvilgtelėjote į savo įrenginį.

Norėdami visiškai sustabdyti užrakinimą dėl neveiklumo, `Super + Ctrl + I` (arba `omarchy toggle idle`) įjungia budėjimo režimą, o viršutinėje juostoje atsiranda kavos puodelio rodiklis. Jį verta paspausti prieš ilgą pristatymą arba kompiliavimą, kurį norite stebėti. Paspauskite dar kartą, kad grįžtumėte į įprastą režimą. `omarchy toggle idle status` išspausdina dabartinę būseną kaip JSON, jei jos reikia iš scenarijaus.

Čia kalbama apie užrakinimą ir ekrano užsklandą, o ne apie maitinimą. Pristabdymas ir užmigdymas turi savo sąranką skyriuje [sistemos miegas](37-system-sleep.md).

### Ekrano užsklanda

Omarchy ekrano užsklanda yra ASCII menas, kuriame veikia atsitiktiniai teksto efektai, po vieną egzempliorių kiekvienam monitoriui. Bet koks klavišo paspaudimas, spustelėjimas, slinkimas ar pelės judesys ją uždaro.

Galite ją paleisti pagal poreikį iš _System > Screensaver_ (`Super + Esc` atidaro System meniu) – tai priverstinai ją paleidžia, net jei išjungėte neveiklumo ekrano užsklandą. Pagal numatytuosius nustatymus ji savo sparčiojo klavišų derinio neturi.

`omarchy toggle screensaver` išjungia neveiklumo ekrano užsklandą, jei norite iš karto iš darbo pereiti prie užrakinto ekrano.

Jos piešiamą logotipą galite keisti skiltyje _Appearance > Branding > Screensaver_. Įkelkite png arba svg ir Omarchy jį pavers ASCII. Žr. [prekės ženklą](42-branding.md).

### Užrakinimo ekranas

`Super + Ctrl + L` užrakina įrenginį. Tai paleidžia užrakinimo ekraną iš Omarchy apvalkalo, užtemdo ekraną, atstato klaviatūros išdėstymą į pirmąjį, kad nerašytumėte slaptažodžio netinkama abėcėle, ir, jei jį turite paleidę, išeidamas užrakina 1Password.

Užrakinimo ekranas priima slaptažodį, o kai jį nustatysite, priims ir piršto atspaudą. Tai ir kiti tapatybės patvirtinimo būdai aprašyti skyriuje [aparatinės įrangos tapatybės patvirtinimas](38-hardware-authentication.md).
