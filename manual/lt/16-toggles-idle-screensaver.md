# Perjungikliai, neveiklumas ir ekrano užsklanda

Daugelis dalykų, kuriuos keičiate kasdien, iš tikrųjų nėra nustatymai. Tai režimas, kurį įjungiate valandai ir vėl išjungiate: naktinė šviesa, kai dirbate vėlai, netrukdymo režimas, kai pristatote, budėjimas, kai ką nors žiūrite. Omarchy juos vadina perjungikliais, ir visi jie veikia vienodai: spartusis klavišas, meniu įrašas ir komanda pasiekia tą patį jungiklį.

Šiame skyriuje taip pat aptariama, kas nutinka, kai atsitraukiate: ekrano užsklanda, užrakinimas dėl neveiklumo ir užrakinimo ekranas.

### Perjungiklių meniu

`Super + Ctrl + O` tiesiogiai atidaro _Paleidiklis > Perjungikliai_, arba ten galite nueiti iš Omarchy meniu (`Super + Space`). Jungikliai, skirti darbalaukio išvaizdai, yra šalia, skiltyje _Išvaizda_.

Iš terminalo tie patys jungikliai yra `omarchy toggle <thing>`. Paleiskite vien `omarchy toggle`, kad pamatytumėte visą grupę.

| Perjungiklis | Spartusis klavišas | Komanda |
| ------ | ------ | ------- |
| Naktinė šviesa | — | `omarchy toggle nightlight` |
| Nutildyti pranešimus | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Budėjimas (be užrakinimo dėl neveiklumo) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Strigčių fiksavimas | — | `omarchy toggle crash-capture` |
| Ekrano užsklanda | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) temos sinchronizavimas | — | `omarchy toggle theme sync` |
| Viršutinė juosta | `Super + Shift + Space` | `omarchy toggle bar` |
| Viso ekrano darbalaukis (be juostos, be tarpų) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacijos, suliejimas ir šešėliai | — | `omarchy toggle animations` |
| Jutiklinis kilimėlis | `Touchpad Toggle` klavišas | `omarchy device touchpad` |
| Jutiklinis ekranas | — | `omarchy device touchscreen` |
| Pristabdymas | — | `omarchy toggle suspend` |
| Hibridinis GPU | — | `omarchy device gpu hybrid` |

Jutiklinio kilimėlio, jutiklinio ekrano ir hibridinio GPU jungikliai yra skiltyje _Paleidiklis > Aparatinė įranga_ (`Super + Ctrl + H`), o ne skiltyje _Perjungikliai_, nes jie rodomi tik tada, kai iš tikrųjų turite tą aparatinę įrangą. Išjungtas jutiklinis kilimėlis ar jutiklinis ekranas liks išjungtas ir po paleidimo iš naujo.

Skiltyje _Išvaizda_ yra viršutinė juosta (skiltyje _Meniu juosta_) ir animacijos, taip pat keli dalykai, kurie nėra `omarchy toggle` komandos, bet elgiasi taip pat: akumuliatoriaus įkrova procentais viršutinėje juostoje, numatytasis darbo sričių išdėstymas ir skiltyje _Langai_ langų tarpai (`Super + Shift + Backspace`) bei 1 lango kvadrato kraštinių santykis (`Super + Ctrl + Backspace`).

Kai darbalaukis neturi GPU, kuriuo galėtų piešti, ir vietoj to turi piešti naudodamas CPU, kaip Mac kompiuteriuose, kurių GPU dar nepalaikomas, daugumoje virtualiųjų mašinų arba kai nepavyksta įkelti grafikos tvarkyklės, Omarchy tai sesijai išjungia animacijas, suliejimą ir šešėlius ir vieną kartą praneša jums apie tai pranešimu. _Išvaizda > Įjungti animacijas_ juos sugrąžina, ir Omarchy tai prisimena ir vėlesnėms sesijoms.

Norėdami patikrinti perjungiklį iš scenarijaus, naudokite `omarchy toggle enabled`, kuris atsako savo išėjimo kodu:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Dauguma perjungiklių yra žymos failas kataloge `~/.local/state/omarchy/toggles/`. Žymos pavadintos pagal išjungtą būseną (`screensaver-off`, `suspend-off`, `bar-off`), todėl jų buvimas reiškia, kad funkcija išjungta.

### Indikatoriai viršutinėje juostoje

Kai režimas įjungtas, viršutinės juostos viduryje, šalia laikrodžio, atsiranda mažas glifas. Spustelėkite jį, kad režimą vėl išjungtumėte. Žr. [indikatoriai](09-the-top-bar.md#indicators), kur paaiškinta, ką kiekvienas jų reiškia ir kaip padaryti, kad jie visada būtų matomi.

### Naktinė šviesa

Naktinė šviesa sušildo ekraną iki 4000K, o perjungus dar kartą, grąžina jį į 6500K. Perjunkite ją iš perjungiklių meniu (`Super + Ctrl + O`) arba komanda `omarchy toggle nightlight`. Ją valdo programa, vadinama hyprsunset, kurią perjungiklis paleidžia už jus, jei ji dar neveikia.

Pagal numatytuosius nustatymus ekranas lieka nepaliestas, kol paprašote šilumos. Jei norėtumėte, kad jis persijungtų pagal laikrodį, atidarykite _Sąranka > Konfigūracija > Hyprsunset_ ir pakeiskite profilį laiko profiliu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Tada paleiskite hyprsunset prisijungimo metu, pridėdami `o.launch_on_start("hyprsunset")` į `~/.config/hypr/autostart.lua`. Perjungiklio naudojama 4000K/6500K pora yra fiksuota, todėl _Sąranka > Konfigūracija > Hyprsunset_ taip pat yra vieta, kur eisite, jei norite kitokios temperatūros.

### Netrukdyti

`Super + Ctrl + Alt + ,` nutildo pranešimus, ir kol tai įjungta, viršutinėje juostoje yra perbraukto varpelio indikatorius. Nieko neprarandama: nutildyti pranešimai sulaikomi, o `Super + Shift + Alt + ,` paskutinius kelis vėl parodo ekrane. Žr. [pranešimų nutildymas](12-notices.md#silencing-notifications), kur paaiškinta, kas vis tiek prasiskverbia.

### Neveiklumas

Kai nustojate naudotis kompiuteriu, ekrano užsklanda paleidžiama po dviejų su puse minutės, o ekranas užrakinamas po penkių. Laikai nurodyti aukščiausio lygio `idle` bloke faile `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Abu skaičiai yra sekundės, skaičiuojamos nuo momento, kai tapote neaktyvūs, o ne viena nuo kitos. Taigi naudojant numatytąsias reikšmes, užrakinimo ekranas perima valdymą po penkių minučių, nesvarbu, ar ekrano užsklanda veikė. Išsaugokite failą ir apvalkalas iš karto perims naujus laikus.

Jei atmesite ekrano užsklandą prieš užrakinimo terminą, tai laikoma aktyvumu ir laukiantis užrakinimas atšaukiamas. Nebūsite užrakinti vien todėl, kad žvilgtelėjote į savo kompiuterį.

Norėdami visiškai sustabdyti užrakinimą dėl neveiklumo, `Super + Ctrl + I` (arba `omarchy toggle idle`) įjungia budėjimą, ir viršutinėje juostoje atsiranda kavos puodelio indikatorius. Jį reikia paspausti prieš ilgą pristatymą arba kompiliavimą, kurį norite stebėti. Paspauskite jį dar kartą, kad grįžtumėte į įprastą režimą. `omarchy toggle idle status` išspausdina dabartinę būseną JSON formatu, jei jos reikia iš scenarijaus.

Čia kalbama apie užrakinimą ir ekrano užsklandą, o ne apie maitinimą. Pristabdymas ir užmigdymas turi savo sąranką skiltyje [sistemos miegas](37-system-sleep.md).

### Ekrano užsklanda

Omarchy ekrano užsklanda yra ASCII menas, kuriame veikia atsitiktiniai teksto efektai, po vieną egzempliorių kiekvienam monitoriui. Bet kuris klavišas, spustelėjimas, slinkimas ar pelės judesys ją uždaro.

Ją galite paleisti pagal poreikį iš _Sistema > Ekrano užsklanda_ (`Super + Esc` atidaro Sistemos meniu), taip priversdami ją atsirasti, net jei neveiklumo ekrano užsklandą esate išjungę. Pagal numatytuosius nustatymus ji neturi savo sparčiojo klavišo.

`omarchy toggle screensaver` išjungia neveiklumo ekrano užsklandą, jei norėtumėte pereiti tiesiai nuo darbo prie užrakinto ekrano.

Jos piešiamą logotipą galite keisti skiltyje _Išvaizda > Ženklinimas > Ekrano užsklanda_. Įkelkite png arba svg ir Omarchy jį pavers į ASCII. Žr. [ženklinimas](42-branding.md).

Ta vadinama Terminal Effects, ir ji yra numatytoji, bet ne vienintelė. Pasirinkite _Medusa_ skiltyje _Išvaizda > Ekrano užsklanda_, jei norite permatomų medūzų, plaukiančių link šviesos jūsų temos spalvomis. Pasirinkus kurią nors, ji iš karto parodoma.

Po sąrašu esantis _Įdiegti_ prideda vieną iš git saugyklos (`omarchy screensaver install <url>`), o _Atnaujinti_ ir _Pašalinti_ atsiranda, kai jau turite savų. Arba paprašykite savo agento sukurti vieną nuo nulio: paprašykite skraidančių skrudintuvų, žvaigždžių lauko ar bet ko, ką su malonumu prisimenate, ir omarchy-make-screensaver įgūdis tuo pasirūpins. Kito sukurta ekrano užsklanda yra kodas, veikiantis jūsų kompiuteryje, kaip [papildinys](46-shell-plugins.md), todėl diekite tik iš žmonių, kuriais pasitikite. Kompiuteryje, neturinčiame GPU, kuriuo galėtų piešti, kaip daugumoje virtualiųjų mašinų, Omarchy rodo Terminal Effects, kad ir ką būtumėte pasirinkę.

### Užrakinimo ekranas

`Super + Ctrl + L` užrakina kompiuterį. Tai paleidžia užrakinimo ekraną iš Omarchy apvalkalo, užtemdo ekraną, atstato jūsų klaviatūros išdėstymą į pirmąjį, kad nerašytumėte slaptažodžio netinkama abėcėle, ir, jei ją turite veikiančią, pakeliui užrakina 1Password.

Užrakinimo ekranas priima slaptažodį, ir jis priims ir piršto atspaudą, kai tokį nustatysite. Tai ir kiti tapatybės patvirtinimo būdai aptariami skiltyje [aparatinės įrangos tapatybės patvirtinimas](38-hardware-authentication.md).

`omarchy lock screen layout` pasirenka, kaip jis atrodo: `field` – tik slaptažodžio laukas, `clock` – didelis laikrodis virš jo, `corner` – mažas laikrodis kampe arba `splash` – tas pats ekranas, kuris atrakina jūsų diską. `omarchy lock screen blur off` palieka ekrano foną aštrų, o `omarchy-shell lock preview` parodo rezultatą neužrakindama. Kai kurios temos atsineša savo užrakinimo ekraną, ir jūsiškis sugrįžta, kai pereinate prie kitos temos. Jei virš jo pasirinksite kitą išvaizdą, `omarchy lock screen layout theme` grįžta prie temos išvaizdos.
