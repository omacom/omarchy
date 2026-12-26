# Perjungikliai, tuščioji eiga & ekrano užsklanda

Daug ko iš to, ką keičiate kasdien, iš tiesų nėra nustatymas. Tai režimas, kurį įjungiate valandai ir vėl išjungiate: naktinė šviesa, kai dirbate vėlai, netrukdymo režimas, kai pristatote, budrumas, kai ką nors žiūrite. Omarchy juos vadina perjungikliais, ir jie visi veikia vienodai: spartusis klavišas, meniu įrašas ir komanda — visi pasiekia tą patį jungiklį.

Šiame skyriuje taip pat aprašoma, kas nutinka, kai pasitraukiate: ekrano užsklanda, tuščiosios eigos užraktas ir užrakinimo ekranas.

### Perjungiklių meniu

`Super + Ctrl + O` tiesiogiai atidaro _Trigeris > Perjungikliai_, arba ten galite nueiti iš Omarchy meniu (`Super + Space`). Jungikliai, skirti darbalaukio išvaizdai, yra šalia, skiltyje _Išvaizda_.

Iš terminalo tie patys jungikliai yra `omarchy toggle <thing>`. Paleiskite vien `omarchy toggle`, kad pamatytumėte visą grupę.

| Perjungiklis | Spartusis klavišas | Komanda |
| ------ | ------ | ------- |
| Naktinė šviesa | — | `omarchy toggle nightlight` |
| Nutildyti pranešimus | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Budrumas (be tuščiosios eigos užrakto) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Strigčių fiksavimas | — | `omarchy toggle crash-capture` |
| Ekrano užsklanda | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) temos sinchronizavimas | — | `omarchy toggle theme sync` |
| Viršutinė juosta | `Super + Shift + Space` | `omarchy toggle bar` |
| Viso ekrano darbalaukis (be juostos, be tarpų) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacijos, suliejimas ir šešėliai | — | `omarchy toggle animations` |
| Jutiklinis kilimėlis | `Touchpad Toggle` klavišas | `omarchy device touchpad` |
| Jutiklinis ekranas | — | `omarchy device touchscreen` |
| Sustabdymas | — | `omarchy toggle suspend` |
| Hibridinis GPU | — | `omarchy device gpu hybrid` |

Jutiklinio kilimėlio, jutiklinio ekrano ir hibridinio GPU jungikliai yra skiltyje _Trigeris > Aparatinė įranga_ (`Super + Ctrl + H`), o ne skiltyje Perjungikliai, nes jie rodomi tik tada, kai iš tiesų turite tokią aparatinę įrangą. Išjungtas jutiklinis kilimėlis ar jutiklinis ekranas lieka išjungtas ir po paleidimo iš naujo.

_Išvaizda_ apima viršutinę juostą (skiltyje _Meniu juosta_) ir animacijas, taip pat kelis dalykus, kurie nėra `omarchy toggle` komandos, bet veikia taip pat: baterijos procentą viršutinėje juostoje, numatytąjį darbo sričių išdėstymą ir skiltyje _Langai_ — langų tarpus (`Super + Shift + Backspace`) bei 1 lango kvadrato proporciją (`Super + Ctrl + Backspace`).

Kai darbalaukis neturi GPU, kuriuo galėtų piešti, ir turi piešti naudodamas CPU, kaip Mac kompiuteriuose, kurių GPU dar nepalaikomas, daugumoje virtualių mašinų arba kai nepavyksta įkelti grafikos tvarkyklės, Omarchy tai sesijai išjungia animacijas, suliejimą ir šešėlius ir vieną kartą praneša jums apie tai pranešimu. _Išvaizda > Animacijos įjungtos_ juos grąžina, ir Omarchy tai prisimena ir vėlesnėms sesijoms.

Norėdami patikrinti perjungiklį iš scenarijaus, naudokite `omarchy toggle enabled`, kuris atsako savo išėjimo kodu:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Dauguma perjungiklių yra žymos failas kataloge `~/.local/state/omarchy/toggles/`. Žymos pavadintos pagal išjungtą būseną (`screensaver-off`, `suspend-off`, `bar-off`), todėl jų buvimas reiškia, kad funkcija išjungta.

### Indikatoriai viršutinėje juostoje

Kai režimas įjungtas, viršutinės juostos viduryje šalia laikrodžio matote mažą simbolį. Spustelėkite jį, kad režimą vėl išjungtumėte. Žr. [indikatoriai](09-the-top-bar.md#indicators), ką kiekvienas jų reiškia ir kaip juos visada laikyti matomus.

### Naktinė šviesa

Naktinė šviesa sušildo ekraną iki 4000K, o perjungus ją dar kartą, grąžina į 6500K. Perjunkite ją perjungiklių meniu (`Super + Ctrl + O`) arba su `omarchy toggle nightlight`. Ją valdo programa, vadinama hyprsunset, kurią perjungiklis paleidžia už jus, jei ji dar neveikia.

Pagal numatytuosius nustatymus ekranas lieka nepaliestas, kol paprašote šilumos. Jei norėtumėte, kad ji persijungtų pagal laikrodį, atidarykite _Sąranka > Konfigūracija > Hyprsunset_ ir pakeiskite profilį laiko profiliu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Tada paleiskite hyprsunset prisijungimo metu, pridėdami `o.launch_on_start("hyprsunset")` į `~/.config/hypr/autostart.lua`. Perjungiklio naudojama 4000K/6500K pora yra fiksuota, todėl _Sąranka > Konfigūracija > Hyprsunset_ taip pat yra vieta, kur eiti, jei norite kitos temperatūros.

### Netrukdyti

`Super + Ctrl + Alt + ,` nutildo pranešimus, ir perbraukto varpelio indikatorius yra viršutinėje juostoje, kol režimas įjungtas. Niekas neprarandama: nutildyti pranešimai sulaikomi, o `Super + Shift + Alt + ,` paskutinius kelis vėl parodo ekrane. Žr. [pranešimų nutildymas](12-notices.md#silencing-notifications), kas vis tiek prasiskverbia.

### Tuščioji eiga

Kai nustojate naudoti kompiuterį, ekrano užsklanda paleidžiama po dviejų su puse minutės, o ekranas užrakinamas po penkių. Laikai yra aukščiausio lygio `idle` blokas faile `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Abu skaičiai yra sekundės, skaičiuojamos nuo momento, kai tapote neaktyvūs, o ne vienas nuo kito. Taigi su numatytaisiais nustatymais užrakinimo ekranas perima valdymą po penkių minučių, nepriklausomai nuo to, ar ekrano užsklanda veikė. Išsaugokite failą, ir apvalkalas iš karto perima naujus laikus.

Jei atmetate ekrano užsklandą prieš užrakto terminą, tai laikoma aktyvumu ir laukiantis užraktas atšaukiamas. Nebūsite užrakinti už tai, kad žvilgtelėjote į savo kompiuterį.

Norėdami visiškai sustabdyti užrakinimą tuščiosios eigos metu, `Super + Ctrl + I` (arba `omarchy toggle idle`) įjungia budrumą, ir viršutinėje juostoje pasirodo kavos puodelio indikatorius. Tai tas, kurį reikia paspausti prieš ilgą pristatymą ar kompiliavimą, kurį norite stebėti. Paspauskite jį dar kartą, kad grįžtumėte į įprastą režimą. `omarchy toggle idle status` išspausdina dabartinę būseną kaip JSON, jei jums jos reikia iš scenarijaus.

Tai apie užrakinimą ir ekrano užsklandą, o ne apie maitinimą. Sustabdymas ir užmigdymas turi savo sąranką skyriuje [sistemos miegas](37-system-sleep.md).

### Ekrano užsklanda

Omarchy ekrano užsklanda yra ASCII menas, veikiantis per atsitiktinius teksto efektus, po vieną egzempliorių kiekvienam monitoriui. Bet koks klavišas, spustelėjimas, slinkimas ar pelės judesys ją uždaro.

Galite ją paleisti pagal poreikį iš _Sistema > Ekrano užsklanda_ (`Super + Esc` atidaro Sistemos meniu), kuris ją priverstinai parodo, net jei išjungėte tuščiosios eigos ekrano užsklandą. Pagal numatytuosius nustatymus ji neturi savo sparčiojo klavišo.

`omarchy toggle screensaver` yra tai, kas išjungia tuščiosios eigos užsklandą, jei norėtumėte eiti tiesiai nuo darbo prie užrakinto ekrano.

Jos piešiamą logotipą galite keisti skiltyje _Išvaizda > Prekės ženklas > Ekrano užsklanda_. Įkelkite png arba svg, ir Omarchy jį konvertuos į ASCII. Žr. [prekės ženklas](42-branding.md).

Ta vadinama Terminal Effects ir yra numatytoji, bet ji nėra vienintelė. Pasirinkite _Medusa_ skiltyje _Išvaizda > Ekrano užsklanda_, kad matytumėte permatomas medūzas, plaukiančias link šviesos jūsų temos spalvomis. Pasirinkus kurią nors, ji iš karto parodoma.

_Įdiegti_ po sąrašu prideda vieną iš git saugyklos (`omarchy screensaver install <url>`), o _Atnaujinti_ ir _Pašalinti_ pasirodo, kai turite savų. Arba paprašykite savo agento sukurti vieną nuo nulio: paprašykite skraidančių skrudintuvų, žvaigždėto lauko ar bet ko, ką maloniai prisimenate, ir omarchy-make-screensaver įgūdis toliau tuo pasirūpins. Kieno nors kito sukurta ekrano užsklanda yra kodas, veikiantis jūsų kompiuteryje, kaip [papildinys](46-shell-plugins.md), todėl diekite tik iš žmonių, kuriais pasitikite. Kompiuteryje be GPU, kuriuo galėtų piešti, kaip daugumoje virtualių mašinų, Omarchy rodo Terminal Effects, kad ir ką pasirinktumėte.

### Užrakinimo ekranas

`Super + Ctrl + L` užrakina kompiuterį. Tai paleidžia užrakinimo ekraną iš Omarchy apvalkalo, užtemdo ekraną, atstato jūsų klaviatūros išdėstymą į pirmąjį, kad nerašytumėte slaptažodžio netinkama abėcėle, ir, jei ji veikia, išeidamas užrakina 1Password.

Užrakinimo ekranas priima slaptažodį, ir jis priims ir piršto atspaudą, kai jį nustatysite. Tai ir kiti tapatybės patvirtinimo būdai aprašyti skyriuje [aparatinės įrangos tapatybės patvirtinimas](38-hardware-authentication.md).
