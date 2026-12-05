# Perjungikliai, tuščioji eiga ir ekrano užsklanda

Daugelis dalykų, kuriuos keičiate kasdien, iš tikrųjų nėra nustatymai. Tai režimas, kurį įjungiate valandai ir vėl išjungiate: nakties šviesa, kai dirbate vėlai, netrukdymo režimas, kai pristatote, nemiegojimas, kai ką nors žiūrite. Omarchy juos vadina perjungikliais, ir jie visi veikia vienodai — spartusis klavišas, meniu įrašas ir komanda, visi pasiekiantys tą patį jungiklį.

### Perjungiklių meniu

`Super + Ctrl + O` tiesiogiai atidaro _Trigger > Toggle_, arba galite ten nueiti iš Omarchy meniu (`Super + Space`). Viskas tame sąraše yra jungiklis, kurį galite perjungti negalvodami, kur saugoma būsena. Jungikliai, skirti darbalaukio išvaizdai, yra šalia, skiltyje _Appearance_.

Iš terminalo tie patys jungikliai yra `omarchy toggle <thing>`. Paleiskite `omarchy toggle` atskirai, kad pamatytumėte visą grupę.

| Perjungiklis | Spartusis klavišas | Komanda |
| ------ | ------ | ------- |
| Nakties šviesa | — | `omarchy toggle nightlight` |
| Pranešimų nutildymas | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Nemiegojimas (be užrakinimo dėl neveiklumo) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Strigčių fiksavimas | — | `omarchy toggle crash-capture` |
| Ekrano užsklanda | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) temų sinchronizavimas | — | `omarchy toggle theme sync` |
| Meniu juosta | `Super + Shift + Space` | `omarchy toggle bar` |
| Viso ekrano darbalaukis (be juostos, be tarpų) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacijos, suliejimas ir šešėliai | — | `omarchy toggle animations` |
| Jutiklinė aikštelė | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Jutiklinis ekranas | — | `omarchy device touchscreen` |
| Pristabdymas | — | `omarchy toggle suspend` |
| Hibridinė GPU | — | `omarchy device gpu hybrid` |

Jutiklinės aikštelės, jutiklinio ekrano ir hibridinės GPU jungikliai yra skiltyje _Trigger > Hardware_ (`Super + Ctrl + H`), o ne skiltyje Toggle, nes jie rodomi tik tada, kai iš tikrųjų turite tą aparatinę įrangą. Jutiklinės aikštelės ir jutiklinio ekrano jungikliai išlieka po Hyprland įkėlimo iš naujo — išjungto įrenginio pavadinimas įrašomas į mažą būsenos failą, kurį Hyprland perskaito paleidžiant, kad vėl jį išjungtų.

_Appearance_ yra meniu juosta ir animacijos, taip pat keli dalykai, kurie nėra `omarchy toggle` komandos, bet elgiasi taip pat: akumuliatoriaus procentai juostoje, numatytasis darbo erdvės išdėstymas, o skiltyje _Windows_ — langų tarpai (`Super + Shift + Backspace`) ir 1 lango kvadrato proporcijos (`Super + Ctrl + Backspace`).

Kai Hyprland neturi GPU, su kuriuo galėtų piešti, ir vietoj to atvaizduoja naudodama CPU (llvmpipe), kaip Mac kompiuteriuose, kurių GPU dar nepalaikoma, daugumoje virtualių mašinų arba kai nepavyksta įkelti grafikos tvarkyklės, Omarchy tai sesijai išjungia animacijas, suliejimą ir šešėlius ir vieną kartą praneša jums apie tai pranešimu. _Appearance > Animations On_ juos sugrąžina, ir Omarchy tai prisimena ir vėlesnėms sesijoms.

Dauguma jų tėra žymos failas kataloge `~/.local/state/omarchy/toggles/`. Jei scenarijuje norite pagal vieną iš jų šakotis, `omarchy-toggle-enabled` pateikia išėjimo kodą, užuot vertusi jus patiems jo ieškoti:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Žymos pavadintos pagal išjungtą būseną — `screensaver-off`, `suspend-off`, `bar-off` — todėl jų buvimas reiškia, kad funkcija išjungta.

### Indikatoriai juostoje

Kai režimas įjungtas, viršutinės juostos viduryje šalia laikrodžio gaunate mažą glifą. Tai indikatorių valdiklis, ir jame rodomas ekrano įrašymas, laukiantys priminimai, nakties šviesa, netrukdymo režimas ir nemiegojimas, taip pat įspėjimai, kol įjungtas sudo be slaptažodžio arba prisijungimas be slaptažodžio, arba kas nors prisijungęs prie nuotolinės sesijos.

Neaktyvūs indikatoriai paslėpti. Užveskite žymeklį visai šalia aktyviųjų, ten, kur būtų paslėptieji, ir jie pritemdytai pasirodys, kad galėtumėte spustelėti vieną ir jį įjungti nežinodami jo sparčiojo klavišo. Spustelėjus aktyvųjį, jis vėl išjungiamas. Jei verčiau norėtumėte juos visus matyti visą laiką, nustatykite `alwaysShow` į `true` įraše `omarchy.indicators` faile `~/.config/omarchy/shell.json` — kaip konfigūruojami juostos valdikliai, žr. [viršutinę juostą](05-the-top-bar.md).

### Nakties šviesa

Nakties šviesa pašildo ekraną iki 4000K, o perjungus dar kartą grąžina į 6500K. Perjunkite ją iš perjungiklių meniu (`Super + Ctrl + O`) arba su `omarchy toggle nightlight`. Ją valdo hyprsunset, kurį perjungiklis paleidžia už jus, jei jis dar neveikia.

Pagal numatytuosius nustatymus hyprsunset jūsų ekranui iš viso nieko nedaro. `~/.config/hypr/hyprsunset.conf` pateikiamas su tapatybės profiliu būtent tam, kad ekranas liktų nepaliestas, kol nepaprašysite šilumos. Jei verčiau norėtumėte, kad jis persijungtų pagal laikrodį, pakeiskite jį laiko profiliu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Tada paleiskite hyprsunset prisijungdami, pridėdami `o.launch_on_start("hyprsunset")` į `~/.config/hypr/autostart.lua`. Perjungiklio naudojama 4000K/6500K pora yra fiksuota, todėl, jei norite kitokios temperatūros, eikite į konfigūracijos failą.

### Netrukdyti

`Super + Ctrl + Alt + ,` nutildo pranešimus. Kol jis įjungtas, neiškyla jokie iššokantys pranešimai, o perbraukto varpelio indikatorius juostoje primena, kodėl darbalaukis nutylo.

Vis dėlto niekas neprarandama. Nutildyti pranešimai sulaikomi: paskutinius kelis grąžinkite į ekraną su `Super + Shift + Alt + ,`. Visa kita žr. [pranešimuose](10-notices.md).

Trijų rūšių pranešimai vis tiek prasiskverbia: paties Omarchy patvirtinimo iššokantys pranešimai apie tai, ką ką tik padarėte („Theme changed“, „Screenshot saved“), kritiniai įspėjimai, siunčiami iš komandinės eilutės, ir patvirtinimo kodai. Pokalbių programos, kurios viską žymi kaip kritinius, kad priverstinai prasibrautų prieš jus, netinka.

### Tuščioji eiga

Omarchy apvalkalas valdo elgseną neveiklumo metu, o laikai yra aukščiausio lygio `idle` blokas faile `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Abu skaičiai yra sekundės, skaičiuojamos nuo momento, kai tapote neaktyvūs — ne vienas nuo kito. Taigi su numatytosiomis reikšmėmis ekrano užsklanda pasirodo po dviejų su puse minutės, o užrakinimo ekranas perima po penkių minučių, nepriklausomai nuo to, ar ekrano užsklanda veikė. Įrašykite failą ir apvalkalas iš karto perims naujus laikus.

Jei atmesite ekrano užsklandą prieš užrakinimo terminą, tai skaičiuojama kaip aktyvumas ir laukiantis užrakinimas atšaukiamas. Nebūsite užrakinti už tai, kad žvilgtelėjote į savo kompiuterį.

Kad visiškai nustotumėte rakinti dėl neveiklumo, `Super + Ctrl + I` — arba `omarchy toggle idle` — įjungia nemiegojimą, ir juostoje pasirodo kavos puodelio indikatorius. Jį paspauskite prieš ilgą pristatymą arba sudarymą, kurį norite stebėti. Paspauskite dar kartą, kad grįžtumėte į normalią būseną. `omarchy toggle idle status` išspausdina dabartinę būseną kaip JSON, jei jos reikia iš scenarijaus.

Tai susiję su užrakinimu ir ekrano užsklanda, o ne su energija. Pristabdymas ir užmigdymas turi savo sąranką skyriuje [sistemos miegas](36-system-sleep.md).

### Ekrano užsklanda

Omarchy ekrano užsklanda yra ASCII menas, pereinantis per atsitiktinius teksto efektus, po vieną egzempliorių kiekvienam monitoriui. Bet kuris klavišas ar pelės judesys ją uždaro.

Galite ją paleisti pagal poreikį iš _System > Screensaver_ (`Super + Esc`), o tai priverstinai ją parodo, net jei išjungėte neveiklumo ekrano užsklandą. Pagal numatytuosius nustatymus jai nepriskirtas joks spartusis klavišas.

`omarchy toggle screensaver` išjungia neveiklumo užsklandą, jei verčiau norėtumėte eiti tiesiai nuo darbo prie užrakinimo. Bet kuris klavišas, spustelėjimas, slinkimas ar pelės judesys ją uždaro.

Jos piešiamą logotipą galite keisti skiltyje _Appearance > Branding > Screensaver_. Įkelkite png arba svg ir Omarchy pavers jį į ASCII. Žr. [ženklinimą](41-branding.md).

### Užrakinimo ekranas

`Super + Ctrl + L` užrakina kompiuterį. Tai paleidžia užrakinimo ekraną iš Omarchy apvalkalo, užtamsina ekraną, atstato klaviatūros išdėstymą į pirmąjį, kad neįvedinėtumėte slaptažodžio netinkama abėcėle, ir — jei jis veikia — išeidama užrakina 1Password.

Užrakinimo ekranas priima slaptažodį, o kai jį nustatysite, priims ir piršto atspaudą. Tai ir kiti tapatybės patvirtinimo būdai aprašyti skyriuje [aparatinės įrangos tapatybės patvirtinimas](37-hardware-authentication.md).
