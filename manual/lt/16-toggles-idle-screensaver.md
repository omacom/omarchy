# Perjungikliai, neveiklumas ir ekrano užsklanda

Daug kas iš to, ką keičiate kasdien, iš tikrųjų nėra nustatymas. Tai režimas, kurį įjungiate valandai, o paskui vėl išjungiate: naktinė šviesa, kai dirbate iki vėlumos, netrukdymo režimas, kai pristatote, budėjimas, kai ką nors žiūrite. Omarchy juos vadina perjungikliais, ir visi jie veikia taip pat: spartusis klavišas, meniu įrašas ir komanda – visi veikia tą patį jungiklį.

Šiame skyriuje taip pat aprašoma, kas nutinka, kai atsitraukiate: ekrano užsklanda, užrakinimas dėl neveiklumo ir užrakinimo ekranas.

### Perjungiklių meniu

`Super + Ctrl + O` tiesiogiai atidaro _Aktyviklis > Perjungikliai_, arba ten galite nueiti iš Omarchy meniu (`Super + Space`). Jungikliai, skirti darbalaukio išvaizdai, yra šalia, skiltyje _Išvaizda_.

Iš terminalo tie patys jungikliai pasiekiami kaip `omarchy toggle <thing>`. Paleiskite vien `omarchy toggle`, kad pamatytumėte visą grupę.

| Perjungiklis | Spartusis klavišas | Komanda |
| ------ | ------ | ------- |
| Naktinė šviesa | — | `omarchy toggle nightlight` |
| Nutildyti pranešimus | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Budėti (be užrakinimo dėl neveiklumo) | `Super + Ctrl + I` | `omarchy toggle idle` |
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

Jutiklinės plokštės, jutiklinio ekrano ir hibridinio GPU jungikliai yra skiltyje _Aktyviklis > Aparatinė įranga_ (`Super + Ctrl + H`), o ne skiltyje „Perjungikliai“, nes jie rodomi tik tada, kai iš tikrųjų turite tą aparatinę įrangą. Išjungta jutiklinė plokštė arba jutiklinis ekranas lieka išjungti ir po paleidimo iš naujo.

_Išvaizda_ apima viršutinę juostą (skiltyje _Meniu juosta_) ir animacijas, taip pat kelis dalykus, kurie nėra `omarchy toggle` komandos, bet veikia taip pat: akumuliatoriaus procentus viršutinėje juostoje, numatytąjį darbo sričių išdėstymą, o skiltyje _Langai_ – tarpai tarp langų (`Super + Shift + Backspace`) ir kvadrato formos kraštinių santykis vienam langui (`Super + Ctrl + Backspace`).

Kai darbalaukis neturi GPU, kuriuo galėtų piešti, ir vietoj to turi piešti naudodamas CPU, kaip Mac kompiuteriuose, kurių GPU dar nepalaikomas, daugumoje virtualiųjų mašinų arba kai nepavyksta įkelti grafikos tvarkyklės, Omarchy tai sesijai išjungia animacijas, suliejimą ir šešėlius ir vieną kartą apie tai praneša. _Išvaizda > Animacijos įjungtos_ juos grąžina, ir Omarchy tai prisimena ir vėlesnėms sesijoms.

Norėdami patikrinti perjungiklį iš scenarijaus, naudokite `omarchy toggle enabled`, kuris atsako savo išėjimo kodu:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Dauguma perjungiklių yra žymos failas, esantis `~/.local/state/omarchy/toggles/`. Žymos pavadintos pagal išjungtą būseną (`screensaver-off`, `suspend-off`, `bar-off`), todėl jų buvimas reiškia, kad funkcija išjungta.

### Indikatoriai viršutinėje juostoje

Kai režimas įjungtas, viršutinės juostos viduryje šalia laikrodžio matote mažą glifą. Spustelėkite jį, kad režimą vėl išjungtumėte. Žiūrėkite [indikatorius](09-the-top-bar.md#indicators), ką kiekvienas jų reiškia ir kaip juos visada laikyti matomus.

### Naktinė šviesa

Naktinė šviesa pašildo ekraną iki 4000K, o perjungus ją dar kartą grąžinama 6500K. Perjunkite ją iš perjungiklių meniu (`Super + Ctrl + O`) arba su `omarchy toggle nightlight`. Ją valdo programa, vadinama hyprsunset, kurią perjungiklis paleidžia už jus, jei ji dar neveikia.

Pagal numatytuosius nustatymus ekranas lieka nepaliestas, kol nepaprašote šilumos. Jei norite, kad jis persijungtų pagal laikrodį, atidarykite _Sąranka > Konfigūracija > Hyprsunset_ ir pakeiskite profilį laiko profiliu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Tada paleiskite hyprsunset prisijungdami, pridėdami `o.launch_on_start("hyprsunset")` į `~/.config/hypr/autostart.lua`. Perjungiklio naudojama 4000K/6500K pora yra fiksuota, todėl _Sąranka > Konfigūracija > Hyprsunset_ taip pat yra vieta, kur eisite, jei norite kitokios temperatūros.

### Netrukdyti

`Super + Ctrl + Alt + ,` nutildo pranešimus, o perbraukto varpelio indikatorius, kol režimas įjungtas, yra viršutinėje juostoje. Nieko neprarandama: nutildyti pranešimai sulaikomi, o `Super + Shift + Alt + ,` paskutinius kelis vėl parodo ekrane. Žiūrėkite [pranešimų nutildymas](12-notices.md#silencing-notifications), kas vis tiek jus pasiekia.

### Neveiklumas

Kai nustojate naudoti kompiuterį, ekrano užsklanda paleidžiama po dviejų su puse minutės, o ekranas užrakinamas po penkių. Laikai nurodomi aukščiausio lygio `idle` bloke faile `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Abu skaičiai yra sekundės, skaičiuojamos nuo momento, kai tapote neaktyvūs, o ne vienas nuo kito. Taigi naudojant numatytuosius nustatymus užrakinimo ekranas perima valdymą po penkių minučių, nesvarbu, ar ekrano užsklanda veikė, ar ne. Išsaugokite failą, ir apvalkalas iš karto perims naujus laikus.

Jei atmetate ekrano užsklandą prieš užrakinimo terminą, tai laikoma aktyvumu ir laukiantis užrakinimas atšaukiamas. Nebūsite užrakinti vien todėl, kad žvilgtelėjote į savo kompiuterį.

Norėdami visiškai sustabdyti užrakinimą dėl neveiklumo, `Super + Ctrl + I` (arba `omarchy toggle idle`) įjungia budėjimą, o viršutinėje juostoje atsiranda kavos puodelio indikatorius. Jį reikia paspausti prieš ilgą pristatymą arba kompiliavimą, kurį norite stebėti. Paspauskite jį dar kartą, kad grįžtumėte į įprastą režimą. `omarchy toggle idle status` išspausdina dabartinę būseną kaip JSON, jei jos reikia iš scenarijaus.

Čia kalbama apie užrakinimą ir ekrano užsklandą, o ne apie maitinimą. Pristabdymas ir užmigdymas turi savo sąranką skyriuje [sistemos miegas](37-system-sleep.md).

### Ekrano užsklanda

Omarchy ekrano užsklanda yra ASCII menas, kuriame veikia atsitiktiniai teksto efektai, po vieną egzempliorių kiekvienam monitoriui. Bet koks klavišas, spustelėjimas, slinkimas ar pelės judesys ją uždaro.

Galite ją paleisti pagal poreikį iš _Sistema > Ekrano užsklanda_ (`Super + Esc` atidaro Sistemos meniu), o tai priverstinai ją parodo, net jei išjungėte neveiklumo ekrano užsklandą. Pagal numatytuosius nustatymus ji neturi savo sparčiojo klavišo.

`omarchy toggle screensaver` išjungia neveiklumo ekrano užsklandą, jei norite iš karto nuo darbo pereiti prie užrakinto ekrano.

Jos piešiamą logotipą galite keisti skiltyje _Išvaizda > Prekės ženklas > Ekrano užsklanda_. Įkelkite png arba svg, ir Omarchy jį konvertuos į ASCII. Žiūrėkite [prekės ženklas](42-branding.md).

Ta vadinama Terminal Effects, ir ji yra numatytoji, bet ji nėra vienintelė. Pasirinkite _Medusa_ skiltyje _Išvaizda > Ekrano užsklanda_, kad matytumėte permatomas medūzas, plaukiančias šviesos link, jūsų temos spalvomis. Pasirinkus kurią nors, ji iš karto parodoma.

_Įdiegti_ po sąrašu prideda vieną iš git saugyklos (`omarchy screensaver install <url>`), o _Atnaujinti_ ir _Pašalinti_ atsiranda, kai jau turite savų. Arba leiskite savo agentui sukurti vieną nuo nulio: paprašykite skraidančių skrudintuvų, žvaigždėto dangaus ar bet ko, ką mielai prisimenate, ir įgūdis omarchy-make-screensaver tuo pasirūpins. Kito sukurta ekrano užsklanda yra kodas, veikiantis jūsų kompiuteryje, kaip [papildinys](46-shell-plugins.md), todėl diekite tik iš žmonių, kuriais pasitikite. Kompiuteryje, kuriame nėra GPU, kuriuo būtų galima piešti, kaip ir daugumoje virtualiųjų mašinų, Omarchy rodo Terminal Effects, kad ir ką būtumėte pasirinkę.

### Užrakinimo ekranas

`Super + Ctrl + L` užrakina kompiuterį. Tai paleidžia užrakinimo ekraną iš Omarchy apvalkalo, užtamsina ekraną, atstato klaviatūros išdėstymą į pirmąjį, kad nerašytumėte slaptažodžio netinkama abėcėle, ir, jei ji veikia, išeidamas užrakina 1Password.

Užrakinimo ekranas priima slaptažodį, o kai jį nustatysite, priims ir piršto atspaudą. Tai ir kiti tapatybės nustatymo būdai aprašyti skyriuje [aparatinės įrangos tapatybės nustatymas](38-hardware-authentication.md).

`omarchy lock screen layout` pasirenka, kaip jis atrodo: `field` – tik slaptažodžio laukas, `clock` – didelis laikrodis virš jo, `corner` – mažas laikrodis kampe, arba `splash` – tas pats ekranas, kuris atrakina jūsų diską. `omarchy lock screen blur off` palieka darbalaukio foną ryškų, o `omarchy-shell lock preview` parodo rezultatą neužrakindamas. Kai kurios temos atsineša savo užrakinimo ekraną, o jūsiškis grįžta, kai perjungiate kitą temą.
