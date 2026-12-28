# Viršutinė juosta

Juosta palei ekrano viršų yra viršutinė juosta. Ji rodo jūsų darbo sritis, laikrodį ir garso, tinklo, akumuliatoriaus bei kitų dalykų būseną, o kiekviena joje esanti piktograma atveria skydelį, kuriame tuos dalykus keičiate. Tai vienintelė darbalaukio dalis, kuri visada matoma ekrane, todėl verta žinoti, ką daro visi tie maži ženklai.

Viršutinė juosta yra Omarchy shell dalis – tos pačios vienintelės programos, kuri taip pat piešia meniu, pranešimus, garsumo ir ryškumo iššokančius langus bei užrakinimo ekraną. Štai kodėl ji puikiai dera su viskuo kitu ir kodėl skydelis atsidaro akimirksniu, užuot paleidus naują programą.

## Kas joje yra pagal numatytuosius nustatymus

Viršutinė juosta turi tris sekcijas:

- **Kairė:** Omarchy logotipas (kuris atveria Omarchy meniu) ir darbo sričių indikatoriai.
- **Centras:** būsenos [indikatoriai](#indicators), laikrodis, Elsewhen (pasaulio laikrodis), oras ir Omarchy naujinimo ženklelis.
- **Dešinė:** sistemos dėklas (veikiančių programų piktogramos), klaviatūros išdėstymas, agentai, bluetooth, garsas, tinklas, ekranas ir maitinimas.

![Viršutinės juostos kairė: Omarchy logotipas ir darbo sričių numeriai](images/top-bar-left.webp)
![Viršutinės juostos centras: būsenos indikatoriai, laikrodis, pasaulio laikrodis ir oras](images/top-bar-center.webp)

![Viršutinės juostos dešinė: dėklas, tada agentai, bluetooth, garsas, ekranas, tinklas ir maitinimas](images/top-bar-right.webp)

Kai kurie iš jų pasirodo tik tada, kai turi ką pasakyti:

- Klaviatūros išdėstymas pasirodo tik tada, jei sukonfigūravote daugiau nei vieną išdėstymą ar įvesties metodą.
- Naujinimo ženklelis pasirodo tik tada, kai laukia Omarchy naujinimas.
- Dešinėje pasirodo kameros valdiklis, kol naudojama jūsų internetinė kamera, su jos vaizdo gama, kontrastu ir sodrumu.
- Dešinėje pasirodo Shure MV7+ valdiklis, kol prijungtas tas mikrofonas.

## Spustelėjimas aplink

Beveik kiekvienas valdiklis ką nors daro spustelėjus kairiuoju, dešiniuoju ir viduriniu mygtuku, o keli reaguoja į slinkimą. Tai dalis, kurią žmonės praleidžia: dešiniajame ir viduriniame mygtukuose slepiasi daug gerų dalykų.

| Valdiklis | Kairysis | Dešinysis | Vidurinis / slinktis |
| --- | --- | --- | --- |
| Meniu | Omarchy meniu | Naujas terminalas | — |
| Darbo sritys | Perkelti židinį į tą darbo sritį šiame monitoriuje | — | Slinktis: kita / ankstesnė darbo sritis |
| Laikrodis | Kalendoriaus iššokantis langas | Perjungti etiketės formatą | Vidurinis: laiko juostos parinkiklis |
| Pasaulio laikrodis | Pasaulio laikrodžio skydelis | Atnaujinti | Vidurinis: atnaujinti |
| Oras | Prognozės iššokantis langas | Visas oras kaip pranešimas | Vidurinis: atnaujinti |
| Garsas | Garso skydelis | Nutildyti | Vidurinis: skydelis · slinktis: garsumas |
| Mikrofonas | Nutildyti mikrofoną | — | Vidurinis: garso skydelis · slinktis: įvesties garsumas |
| Tinklas | Tinklo skydelis | — | — |
| Bluetooth | Bluetooth skydelis | Įjungti / išjungti radiją | — |
| Ekranas | Ekrano skydelis | — | Slinktis: ryškumas |
| Maitinimas | Maitinimo skydelis | Įjungti / išjungti akumuliatoriaus procentus | — |
| Medija | Leisti / pristabdyti | Viršelio iššokantis langas | Vidurinis: kita · slinktis: ankstesnė / kita |
| Agentai | Agentų skydelis | Paleisti savo agentą | Vidurinis: atnaujinti naudojimą |
| Dėklas | Užveskite, kad atskleistumėte stalčių | Dešiniuoju spustelėkite ševroną, kad tvarkytumėte | — |
| Omarchy naujinimas | Vykdyti naujinimą | — | — |

Ne viskas toje lentelėje jūsų viršutinėje juostoje yra iš karto. Medijos valdiklis (kas groja dabar, su slenkančiu kūriniu ir atlikėju) ir mikrofono valdiklis abu yra įtaisyti, bet pagal numatytuosius nustatymus išjungti. Pridėkite juos, jei jų norite, kaip aprašyta skyriuje [juostos pertvarkymas](#rearranging-the-bar).

## Skydeliai

Spustelėjus piktogramą viršutinėje juostoje atsidaro skydelis, kuris yra tikras iššokantis langas su slankikliais, sąrašais ir naršymu klaviatūra, o ne patarimas. Kiekvienas taip pat turi spartųjį klavišą, todėl niekada neturite taikytis į 16 pikselių ženklą:

| Spartusis klavišas | Skydelis |
| --- | --- |
| `Super + Ctrl + A` | Garsas |
| `Super + Ctrl + N` | Tinklas |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Ekranas |
| `Super + Ctrl + P` | Maitinimas |
| `Super + Ctrl + Alt + D` | Kalendorius |
| `Super + Ctrl + Alt + E` | Pasaulio laikrodis |
| `Super + Ctrl + X` | Agentai |
| `Super + Ctrl + 1-9` | Įjungti / išjungti n-ąjį skydelį dešinėje sekcijoje |

Bluetooth, Audio, Display ir Power taip pat yra Omarchy meniu dalyje _Setup > Hardware_, o Wi-Fi – dalyje _Setup > Network_, kiekvienas tol, kol jo piktograma yra juostoje.

Skydeliai nėra vien rodmenys. Juose iš tikrųjų atliekate veiksmą:

- **Audio** turi pagrindinio garsumo slankiklį, išvesties įrenginio parinkiklį ir atskirų programų maišytuvą, todėl galite pritildyti tą vieną naršyklės skirtuką neliesdami viso kito.
- **Network** ieško Wi-Fi, rodo signalo stiprumą, prisijungia ir leidžia pasirinkti DNS teikėją.
- **Bluetooth** išvardija jūsų įrenginius su prijungimu / atjungimu ir akumuliatoriaus lygiais. Naujo įrenginio susiejimas aprašytas skyriuje [garsas ir Bluetooth](#sound-and-bluetooth).
- **Power** rodo jūsų akumuliatoriaus įkrovą, dydį ir būklę bei kiek akumuliatoriaus sunaudojo paskutinis miegas. Jis braižo paskutinių 24 valandų akumuliatoriaus lygio ir laiko maitinant diagramą (užveskite ant valandos, kad pamatytumėte, kiek ji sunaudojo) kartu su jūsų ekrano įjungimo laiku. Jis taip pat riboja įkrovimą, kad taupytų akumuliatorių (su vienkartiniu papildymu iki 100 %, kai keliaujate), ir perjungia maitinimo profilius (jis prisimena atskirą pasirinkimą akumuliatoriui ir AC).
- **Display** vienu metu rodo vieną ekraną su jo ryškumu, teksto dydžiu, masteliu, raiška ir atnaujinimo dažniu. Kai ekranų daugiau nei vienas, apačioje esantis žemėlapis rodo juos visus santykiniais dydžiais: nutempkite vieną šalia kito, kad juos išdėstytumėte, dešiniuoju mygtuku spustelėkite vieną, kad jį pasuktumėte, arba perjunkite visą sąranką tarp Extend ir Mirror. Daugiau žr. [monitoriai](34-monitors.md).
- **Clock** atveria mėnesio tinklelį su ISO savaičių numeriais ir mėnesių perjungimu.
- **World clock** laiko eilutę kiekvienam miestui su jo oru ir kaip klostosi jo diena. Paieška randa miestelius ir laiko juostas, todėl Fort Lauderdale yra Fort Lauderdale, o ne New York. Jei eilutėje viršuje nurodytas neteisingas miestas, spustelėkite ją ir pasakykite, kur esate. Pasirinkite vietą kitoje laiko juostoje ir sistemos laikrodis taip pat persikelia ten, o tai patogu keliaujant. Užveskite ant miesto ir spustelėkite asmens mygtuką, kad pasakytumėte, kas ten gyvena: paprasti vardai arba `@` GitHub slapyvardžiai, kad atsineštumėte ir jų veidus.

Kiekvienas skydelis priima ir klaviatūrą, ir pelę: rodyklės juda, `Return` aktyvina, `Tab` pereina į gretimą skydelį, o `Esc` uždaro.

`Super + Ctrl + 1-9` skaičiuoja skydelius iš kairės į dešinę dešinėje sekcijoje, praleisdamas dėklą, nes jis neturi savo skydelio. Todėl numeris atitinka piktogramą, į kurią rodyte.

### Tailscale ir Dropbox

Dar du valdikliai viršutinėje juostoje pasirodo tik įdiegus atitinkamą paslaugą iš _Install > Service_, ir abu daro daugiau nei praneša būseną. Pačias paslaugas žr. [komercinės programos ir paslaugos](22-commercial-apps-services.md).

**Tailscale** skydelis prijungia ir atjungia jūsų tailnet (privatų tinklą, kurį Tailscale sukuria iš jūsų įrenginių), perjungia paskyras ir parenka išėjimo mazgą – įrenginį, per kurį išeina jūsų interneto srautas (tame sąraše rodomi ir jūsų įrenginiai, ir Mullvad regionai).

Jis taip pat naršo jūsų įrenginius. Pasirinkus vieną, `s` siunčia jam failus per Taildrop, Tailscale failų perdavimą, kuris yra greičiausias būdas perkelti failą į telefoną ar kitą nešiojamąjį kompiuterį. `c` kopijuoja įrenginio IP, `n` – jo pavadinimą, o `d` – jo visą DNS pavadinimą. Kiekvienoje įrenginio eilutėje taip pat yra siuntimo mygtukas, jei mieliau spustelėsite. Tas pats iš terminalo yra `omarchy tailscale send <machine> [file...]`. Daugiau žr. [tinklai](36-networking.md).

**Dropbox** skydelis tvarko prisijungimą, rodo, kiek saugyklos sunaudojote, ir išvardija neseniai sinchronizuotus failus.

Pašalinus bet kurią paslaugą, jos valdiklis vėl dingsta iš viršutinės juostos.

## Garsas ir Bluetooth

Du skydeliai apima viską apie tai, ką girdite ir kas girdi jus: Audio su `Super + Ctrl + A` ir Bluetooth su `Super + Ctrl + B`. Abu taip pat atsidaro iš jų piktogramų viršutinėje juostoje.

### Bluetooth ausinių, garsiakalbių, pelių ir klaviatūrų prijungimas

1. Įjunkite įrenginio susiejimo režimą. Paprastai tai yra ilgas jo maitinimo arba Bluetooth mygtuko paspaudimas, kol pradės mirksėti lemputė.
2. Atidarykite Bluetooth skydelį su `Super + Ctrl + B`. Jis pradeda ieškoti, kai tik atsidaro. Jei Bluetooth išjungtas, pirmiausia įjunkite jį skydelyje.
3. Raskite įrenginį dalyje _AVAILABLE_ ir paspauskite _Pair_.

Štai ir viskas. Įrenginys persikelia į _CONNECTED_, o nuo tada jis vėl prisijungia pats, kai įjungiamas netoliese. Kol jo nėra, jis lieka skydelyje dalyje _PAIRED_, kur galite jį _Connect_ rankiniu būdu, _Disconnect_ arba _Forget_, kad pradėtumėte iš naujo.

Jei prijungus ausines garsas ir toliau sklinda iš nešiojamojo kompiuterio, pasirinkite jas kaip išvestį Audio skydelyje.

### Garso išvesties ir įvesties pasirinkimas

Audio skydelis turi tris dalis:

- _OUTPUT_ turi garsumą ir kiekvieną vietą, į kurią gali eiti garsas: nešiojamojo kompiuterio garsiakalbius, ausines, monitorių per HDMI, Bluetooth garsiakalbį. Spustelėkite vieną, kad viską siųstumėte ten, įskaitant tai, kas jau groja. AirPods su triukšmo slopinimu čia taip pat rodo savo akumuliatorių ir tris klausymo režimus: _Noiseless_ užblokuoja pasaulį, _Adaptive_ prisitaiko prie jo, o _Transparent_ jį įleidžia.
- _INPUT_ daro tą patį mikrofonams.
- _SOURCES_ išvardija kiekvieną programą, kuri šiuo metu skleidžia garsą, su jos pačios garsumu, todėl galite pritildyti vieną naršyklės skirtuką ar žaidimą neliesdami likusiųjų. Ji rodoma tik tol, kol kas nors groja.

Klaviatūroje garsumo ir nutildymo mygtukai daro tai, ko tikitės, o `Alt` su garsumo didinimu ar mažinimu juda smulkesniais žingsniais. `Shift + Mute` pereina prie kitos išvesties, o tai yra greitas būdas persijungti tarp garsiakalbių ir ausinių. Mikrofono nutildymo klavišas nutildo mikrofoną.

### Iš terminalo

| Komanda | Ką ji daro |
| --- | --- |
| `omarchy bluetooth status` | Ar Bluetooth įjungtas ir kas prijungta |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radijas, prisimenamas po perkrovimų |
| `omarchy bluetooth scan` | Ieškoti netoliese esančių įrenginių |
| `omarchy bluetooth pair "AirPods Pro"` | Susieti, pasitikėti ir prijungti įrenginį pagal pavadinimą ar adresą |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tas pats, ką daro skydelio mygtukai |
| `omarchy audio output switch` | Pereiti prie kitos išvesties |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Garsumas, arba `+1` ir `-1` smulkiems žingsniams |
| `omarchy audio input mute` | Nutildyti arba vėl įjungti mikrofoną |

Jei garsas ar Bluetooth visiškai nustoja veikti, žr. [trikčių šalinimas](50-troubleshooting.md).

## Indikatoriai

Mažas telkinys centre yra indikatorių valdiklis. Tai įjungtų režimų būsenos ženklai: netrukdyti, nakties šviesa, eilėje laukiantis [priminimas](13-reminders.md), aktyvus ekrano įrašymas ir nemiegojimas, taip pat raudoni įspėjimai, kol įjungtas sudo be slaptažodžio arba [prisijungimas be slaptažodžio](49-security.md#passwordless-login). Jie nušvinta, kai režimas aktyvus, o kitu atveju nekliudo. Užveskite visai šalia jų, kur sėdėtų neaktyvūs, ir tie pritemdytai išnyra, kad galėtumėte spustelėti vieną ir jį įjungti nežinodami jo sparčiojo klavišo. Spustelėjus aktyvų, jis vėl išjungiamas. Dar vienas yra tik būsena: nuotolinė sesija nušvinta raudonai, kol kas nors per gliff yra prisijungęs prie šio įrenginio. Patys režimai aprašyti skyriuje [perjungimai](16-toggles-idle-screensaver.md).

Kol [Omarchy Dictation](15-text-extraction-dictation.md) klausosi, juostoje pasirodo mikrofonas. Spustelėkite jį, kad sustabdytumėte įrašymą ir įklijuotumėte tekstą.

Jei mieliau norėtumėte, kad jie visada būtų matomi, nustatykite `alwaysShow` į `true` įrašui `omarchy.indicators` [konfigūracijos faile](#the-config-file). O jei rūpi tik kai kurie iš jų, išvardykite norimus įraše `items`: `["Dnd", "Reminder", "NightLight"]`. Galite turėti daugiau nei vieną indikatorių valdiklį, todėl skirtingos sekcijos gali rodyti skirtingus poaibius.

## Juostos pertvarkymas

Norint perkelti daiktus, nereikia atidaryti konfigūracijos failo. Tai darote pele:

- **Perkelkite juostą.** Suimkite tuščią juostos lopą aplink centrą ir tempkite jį link kito ekrano krašto, ir juosta persikelia ten. Veikia kairė, dešinė, viršus arba apačia, o kiekvienas valdiklis prisitaiko (vertikalios juostos grįžta į kompaktiškas tik piktogramų formas). Spustelėjimas ir laikymas pradeda tą patį tempimą.
- **Pakeiskite jos foną.** Dukart kairiuoju mygtuku spustelėkite tą pačią tuščią vietą, kad perjungtumėte juostos foną iš skaidraus į stiklinį į nepermatomą.
- **Perkelkite valdiklį.** Tempkite bet kurį valdiklį, kad jį pertvarkytumėte arba mestumėte į kitą sekciją. Kiti valdikliai pasislenka, kad padarytų vietos ten, kur jis nusileis.

Juostos vidurys yra dėžė: kas joje yra, lieka centre kaip viena grupė, o valdikliai abiejose jos pusėse kabo nuo jos kraštų. Kol tempiate valdiklį, dėžė rodoma kaip kontūras arba kaip linija per juostą, kai ji tuščia, ir galite mesti į ją arba šalia jos. Kai metimas nusileistų dėžėje, dėžė paauga, kad priimtų valdiklį.

Valdiklis, kurį norite turėti šalia, bet ne visada matomą, gali eiti į dėklo stalčių: nutempkite jį ant dėklo, ir stalčius atsidaro, kad jį priimtų. Jis sėdi ten po programų piktogramų, pasirodo, kai pasirodo stalčius, ir laiko savo stalčių atvirą, kol jo skydelis atidarytas. Nutempkite jį atgal ant juostos, kad jį grąžintumėte.

Jei mieliau renkatės iš meniu, _Appearance > Menu Bar_ turi padėtį, o _Background_ parenka, kaip juosta piešiama: _Opaque_, _Glassy_ (permatoma, su sulietu tuo, kas už jos), arba _Clear_.

Tie patys dalykai turi komandas, o tai ir yra tai, ko norite [dotfiles](44-dotfiles.md) sąrankai:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Norėdami valdiklį pridėti arba pašalinti visiškai, naudokite įskiepių komandas. `omarchy plugin list` atspausdina kiekvieną valdiklį, kurį žino shell, su jo id, o tada:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Užduočių juosta arba meniu juosta

Dar trys valdikliai yra įtaisyti ir pagal numatytuosius nustatymus išjungti, skirti juostai, kuri veikia kaip ta kompiuteryje, iš kurio atėjote. Jie rodosi juostoje palei viršų arba apačią.

| Valdiklis | Kas tai | Įjungti |
| --- | --- | --- |
| Langų sąrašas | Darbo srities langai pagal piktogramą ir pavadinimą. Spustelėkite vieną, kad perkeltumėte į jį židinį arba sumažintumėte tą, kuriame esate; vidurinis spustelėjimas jį uždaro | `omarchy plugin enable omarchy.window-list` |
| Meniu juosta | Programos, kurioje esate, ir jos langų meniu bei vienas sistemos meniu, kai Omarchy meniu nėra juostoje | `omarchy plugin enable omarchy.menu-bar` |
| Ekrano pavadinimas | Omarchy versija ir laisva atmintis | `omarchy plugin enable omarchy.screen-title` |

Langų sąrašas ir meniu juosta taip pat sugrąžina sumažintus langus. Be nė vieno iš jų išjungtas dokas atsiranda, kol langas sumažintas.

Omarchy meniu šalia logotipo gali turėti žodį, pavyzdžiui, Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Juostos slėpimas

`Super + Shift + Space` išjungia juostą ir vėl ją įjungia. Skydeliai ir spartieji klavišai veikia toliau, tiesiog atgaunate pikselius. Tai taip pat yra meniu dalyje _Appearance > Menu Bar > Hide_.

## Konfigūracijos failas

Visa tai saugoma `~/.config/omarchy/shell.json`, rakte `bar`. Štai sutrumpinta versija:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Kiekvienas valdiklis yra vienas įrašas viename iš penkių išdėstymo masyvų, o jo nustatymai yra tame pačiame įraše. Nėra atskiro nustatymų failo ir nėra `config` poobjekto. Laikrodžio `format`, `formatAlt` (į ką perjungia dešinysis spustelėjimas) ir `verticalFormat` visi gyvena tiesiai ten, įraše `{ "id": "omarchy.clock" }`.

`center` yra dėžė juostos viduryje: viskas joje yra ekrano centre kaip viena grupė. `centerBegin` ir `centerEnd` kabo abiejose dėžės pusėse, todėl laikrodis lieka pačiame centre, net kai oras ir naujinimo ženklelis ateina ir išeina. Įdėkite daugiau nei vieną valdiklį į `center` ir jie bus centre kartu; palikite ją tuščią ir `centerBegin` bei `centerEnd` susitiks juostos viduryje.

Viena taisyklė, kurią verta įsisavinti: **kai turite savo `shell.json`, būtent jis ir galioja**. Kol nieko nepritinkate, shell skaito Omarchy numatytąjį failą. Tą akimirką, kai nutempiate valdiklį, paleidžiate `omarchy bar` arba patys redaguojate failą, jis priklauso jums. Omarchy nesulies savo numatytųjų nustatymų į jūsų failą, todėl nauji numatytieji valdikliai būsimose Omarchy versijose jūsų juostoje automatiškai nepasirodys. `omarchy bar defaults` grąžina pristatytą išdėstymą, kai tik norite švaraus lapo.

Tame pačiame faile taip pat yra jūsų tuščiosios eigos laikai aukščiausiame lygyje, už `bar` rakto ribų. Žr. [tuščioji eiga](16-toggles-idle-screensaver.md#idle).
