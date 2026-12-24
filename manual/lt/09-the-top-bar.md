# Viršutinė juosta

Juosta jūsų ekrano viršuje yra viršutinė juosta. Joje rodomos jūsų darbo sritys, laikrodis ir garso, tinklo, akumuliatoriaus bei kitų dalykų būsena, o kiekviena joje esanti piktograma atveria skydelį, kuriame tuos dalykus keičiate. Tai vienintelė darbalaukio dalis, kuri visada matoma ekrane, todėl verta žinoti, ką daro visi tie maži ženklai.

Viršutinė juosta yra Omarchy apvalkalo dalis — vienos programos, kuri taip pat piešia meniu, pranešimus, garsumo ir ryškumo iššokančius langus bei užrakinimo ekraną. Todėl ji puikiai dera su visa kita ir todėl skydelis atsidaro akimirksniu, užuot paleidus naują programą.

## Kas joje yra pagal numatytuosius nustatymus

Viršutinė juosta turi tris dalis:

- **Kairė:** Omarchy logotipas (kuris atveria Omarchy meniu) ir darbo sričių indikatoriai.
- **Centras:** būsenos [indikatoriai](#indicators), laikrodis, Elsewhen (pasaulio laikrodis), orai ir Omarchy atnaujinimo ženklelis.
- **Dešinė:** sistemos dėklas (veikiančių programų piktogramos), klaviatūros išdėstymas, agentai, Bluetooth, garsas, tinklas, ekranas ir maitinimas.

![Viršutinės juostos kairė: Omarchy logotipas ir darbo sričių numeriai](images/top-bar-left.webp)
![Viršutinės juostos centras: būsenos indikatoriai, laikrodis, pasaulio laikrodis ir orai](images/top-bar-center.webp)

![Viršutinės juostos dešinė: dėklas, tada agentai, Bluetooth, garsas, ekranas, tinklas ir maitinimas](images/top-bar-right.webp)

Kai kurie iš jų rodomi tik tada, kai turi ką pasakyti:

- Klaviatūros išdėstymas rodomas tik jei sukonfigūravote daugiau nei vieną išdėstymą ar įvesties metodą.
- Atnaujinimo ženklelis rodomas tik kai laukia Omarchy atnaujinimas.
- Dešinėje, kol naudojama jūsų internetinė kamera, rodomas kameros valdiklis su jos vaizdo gama, kontrastu ir sodrumu.
- Dešinėje, kol prijungtas tas mikrofonas, rodomas Shure MV7+ valdiklis.

## Spaudinėjimas

Beveik kiekvienas valdiklis ką nors daro paspaudus kairįjį, dešinįjį ir vidurinį mygtuką, o keli reaguoja į slinkimą. Būtent šią dalį žmonės praleidžia: dešiniajame ir viduriniame mygtukuose slepiasi daug gerų dalykų.

| Valdiklis | Kairysis | Dešinysis | Vidurinis / slinkimas |
| --- | --- | --- | --- |
| Menu | Omarchy meniu | Naujas terminalas | — |
| Workspaces | Sutelkti tą darbo sritį šiame monitoriuje | — | Slinkimas: kita / ankstesnė darbo sritis |
| Clock | Kalendoriaus iššokantis langas | Perjungti etiketės formatą | Vidurinis: laiko juostos parinkiklis |
| World clock | Pasaulio laikrodžio skydelis | Atnaujinti | Vidurinis: atnaujinti |
| Weather | Prognozės iššokantis langas | Išsamūs orai kaip pranešimas | Vidurinis: atnaujinti |
| Audio | Garso skydelis | Nutildyti | Vidurinis: skydelis · slinkimas: garsumas |
| Microphone | Nutildyti mikrofoną | — | Vidurinis: garso skydelis · slinkimas: įvesties garsumas |
| Network | Tinklo skydelis | — | — |
| Bluetooth | Bluetooth skydelis | Perjungti radiją | — |
| Display | Ekrano skydelis | — | Slinkimas: ryškumas |
| Power | Maitinimo skydelis | Perjungti akumuliatoriaus procentus | — |
| Media | Leisti / pristabdyti | Viršelio iššokantis langas | Vidurinis: kitas · slinkimas: ankstesnis / kitas |
| Agents | Agentų skydelis | Paleisti jūsų agentą | Vidurinis: atnaujinti naudojimą |
| Tray | Užveskite, kad atskleistumėte stalčių | Dešinysis ant ševrono, kad tvarkytumėte | — |
| Omarchy update | Vykdyti atnaujinimą | — | — |

Ne viskas šioje lentelėje jūsų viršutinėje juostoje yra iš karto. Medijos valdiklis (kas groja dabar, su slenkančiu takeliu ir atlikėju) ir mikrofono valdiklis abu yra įtaisyti, bet pagal numatytuosius nustatymus išjungti. Pridėkite juos, jei norite, kaip aprašyta skiltyje [juostos pertvarkymas](#rearranging-the-bar).

## Skydeliai

Spustelėjus piktogramą viršutinėje juostoje atveriamas skydelis — tai tikras iššokantis langas su slankikliais, sąrašais ir klaviatūros navigacija, o ne patarimas. Kiekvienas jų taip pat turi spartųjį klavišą, todėl niekada nereikia taikytis į 16 pikselių ženklą:

| Spartusis klavišas | Skydelis |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Perjungti n-tąjį skydelį dešinėje dalyje |

Bluetooth, Audio, Display ir Power taip pat yra Omarchy meniu skiltyje _Setup > Hardware_, o Wi-Fi — skiltyje _Setup > Network_, kiekvienas tol, kol jo piktograma yra juostoje.

Skydeliai nėra vien rodmenys. Juose jūs iš tikrųjų atliekate veiksmą:

- **Audio** turi pagrindinį garsumo slankiklį, išvesties įrenginio parinkiklį ir maišytuvą atskiroms programoms, todėl galite pritildyti tą vieną naršyklės skirtuką neliesdami viso kito.
- **Network** ieško Wi-Fi, rodo signalo stiprumą, prisijungia ir leidžia pasirinkti DNS teikėją.
- **Bluetooth** išvardija jūsų įrenginius su prijungimu / atjungimu ir akumuliatoriaus lygiais. Naujo įrenginio susiejimas aptartas skiltyje [garsas ir Bluetooth](#sound-and-bluetooth).
- **Power** rodo jūsų akumuliatoriaus įkrovą, dydį ir būklę bei kiek akumuliatoriaus sunaudojo paskutinis miegas. Jis braižo paskutinių 24 valandų akumuliatoriaus lygio ir laiko maitinant iš tinklo grafiką (užveskite ant valandos, kad pamatytumėte, kiek ji sunaudojo) kartu su jūsų ekrano įjungimo laiku. Jis taip pat riboja įkrovimą, kad tausotų akumuliatorių (su vienkartiniu papildymu iki 100 % kelionėms), ir perjungia maitinimo profilius (jis prisimena atskirą pasirinkimą akumuliatoriui ir AC).
- **Display** vienu metu rodo vieną ekraną su jo ryškumu, teksto dydžiu, masteliu, raiška ir atnaujinimo dažniu. Kai ekranų yra daugiau nei vienas, apačioje esantis žemėlapis rodo juos visus santykiniais dydžiais: vilkite vieną šalia kito, kad juos išdėstytumėte, dešiniuoju mygtuku spustelėkite vieną, kad jį pasuktumėte, arba perjunkite visą sąranką tarp Extend ir Mirror. Daugiau žr. [monitoriai](34-monitors.md).
- **Clock** atveria mėnesio tinklelį su ISO savaičių numeriais ir mėnesių perjungimu.
- **World clock** kiekvienam miestui skiria eilutę su jo orais ir tuo, kaip klostosi jo diena. Paieška randa ir miestelius, ir laiko juostas, todėl Fort Lauderdale yra Fort Lauderdale, o ne New York. Jei viršuje esanti eilutė nurodo netinkamą miestą, spustelėkite ją ir pasakykite, kur esate. Pasirinkite vietą kitoje laiko juostoje ir sistemos laikrodis taip pat ten persikels, o tai patogu keliaujant. Užveskite ant miesto ir spustelėkite asmens mygtuką, kad pasakytumėte, kas ten gyvena: paprasti vardai arba `@` GitHub slapyvardžiai, kad kartu atkeliautų ir jų veidai.

Kiekvienas skydelis priima ir klaviatūrą, ir pelę: rodyklės juda, `Return` aktyvina, `Tab` pereina į gretimą skydelį, o `Esc` uždaro.

`Super + Ctrl + 1-9` skydelius dešinėje dalyje skaičiuoja iš kairės į dešinę, praleisdamas dėklą, nes jis neturi savo skydelio. Todėl numeris atitinka piktogramą, į kurią rodytumėte.

### Tailscale and Dropbox

Dar du valdikliai viršutinėje juostoje atsiranda tik įdiegus atitinkamą paslaugą iš _Install > Service_, ir abu daro daugiau nei tik praneša apie būseną. Pačias paslaugas žr. [komercinės programos ir paslaugos](22-commercial-apps-services.md).

**Tailscale** skydelis prijungia ir atjungia jūsų tailnet (privatų tinklą, kurį Tailscale sukuria iš jūsų įrenginių), perjungia paskyras ir parenka išėjimo mazgą — įrenginį, per kurį išeina jūsų interneto srautas (tame sąraše rodomi ir jūsų įrenginiai, ir Mullvad regionai).

Jis taip pat leidžia naršyti jūsų įrenginius. Pasirinkus vieną, `s` siunčia jam failus per Taildrop — Tailscale failų perkėlimą, kuris yra greičiausias būdas perkelti failą į telefoną ar kitą nešiojamąjį kompiuterį. `c` kopijuoja įrenginio IP, `n` — jo pavadinimą, o `d` — visą jo DNS pavadinimą. Kiekvienoje įrenginio eilutėje taip pat yra siuntimo mygtukas, jei verčiau spustelėtumėte. Tas pats iš terminalo yra `omarchy tailscale send <machine> [file...]`. Daugiau žr. [tinklas](36-networking.md).

**Dropbox** skydelis tvarko prisijungimą, rodo, kiek saugyklos sunaudojote, ir išvardija neseniai sinchronizuotus failus.

Pašalinus bet kurią paslaugą, jos valdiklis vėl dingsta iš viršutinės juostos.

## Garsas ir Bluetooth

Du skydeliai apima viską apie tai, ką girdite ir kas girdi jus: Audio su `Super + Ctrl + A` ir Bluetooth su `Super + Ctrl + B`. Abu taip pat atsidaro iš jų piktogramų viršutinėje juostoje.

### Bluetooth ausinių, garsiakalbių, pelių ir klaviatūrų prijungimas

1. Įjunkite įrenginyje susiejimo režimą. Paprastai tai yra ilgas jo maitinimo ar Bluetooth mygtuko paspaudimas, kol pradeda mirksėti lemputė.
2. Atverkite Bluetooth skydelį su `Super + Ctrl + B`. Jis pradeda ieškoti vos atsidaręs. Jei Bluetooth išjungtas, pirmiausia įjunkite jį skydelyje.
3. Raskite įrenginį skiltyje _AVAILABLE_ ir paspauskite _Pair_.

Štai ir viskas. Įrenginys pakyla į _CONNECTED_, o nuo tada jis pats prisijungia iš naujo, kai yra įjungtas netoliese. Kol jo nėra, jis lieka skydelyje skiltyje _PAIRED_, kur galite jį ranka _Connect_, _Disconnect_ arba _Forget_, kad pradėtumėte iš naujo.

Jei prisijungus ausinėms garsas toliau sklinda iš nešiojamojo kompiuterio, pasirinkite jas kaip išvestį Audio skydelyje.

### Garso išvesties ir įvesties vietos pasirinkimas

Audio skydelis turi tris dalis:

- _OUTPUT_ turi garsumą ir kiekvieną vietą, į kurią gali eiti garsas: nešiojamojo kompiuterio garsiakalbius, ausines, monitorių per HDMI, Bluetooth garsiakalbį. Spustelėkite vieną, kad viską siųstumėte ten, įskaitant tai, kas jau groja.
- _INPUT_ tą patį daro mikrofonams.
- _SOURCES_ išvardija kiekvieną programą, kuri šiuo metu skleidžia garsą, su jos pačios garsumu, todėl galite pritildyti vieną naršyklės skirtuką ar žaidimą neliesdami likusiųjų. Ji rodoma tik kol kas nors groja.

Klaviatūroje garsumo ir nutildymo klavišai daro tai, ko tikitės, o `Alt` kartu su garsumo didinimu ar mažinimu juda smulkesniais žingsniais. `Shift + Mute` peršoka į kitą išvestį — tai greitas būdas persijungti tarp garsiakalbių ir ausinių. Mikrofono nutildymo klavišas nutildo mikrofoną.

### Iš terminalo

| Komanda | Ką ji daro |
| --- | --- |
| `omarchy bluetooth status` | Ar Bluetooth įjungtas ir kas prijungta |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radijas, prisimenamas po perkrovimų |
| `omarchy bluetooth scan` | Ieškoti netoliese esančių įrenginių |
| `omarchy bluetooth pair "AirPods Pro"` | Susieti, patikėti ir prijungti įrenginį pagal pavadinimą ar adresą |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tas pats kaip skydelio mygtukai |
| `omarchy audio output switch` | Peršokti į kitą išvestį |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Garsumas arba `+1` ir `-1` smulkiems žingsniams |
| `omarchy audio input mute` | Nutildyti arba vėl įjungti mikrofoną |

Jei garsas ar Bluetooth visai nustoja veikti, žr. [trikčių šalinimas](50-troubleshooting.md).

## Indikatoriai

Maža grupė centre yra indikatorių valdiklis. Tai įjungtų režimų būsenos ženklai: netrukdyti, naktinė šviesa, eilėje laukiantis [primenimas](13-reminders.md), aktyvus ekrano įrašymas ir budėjimas, taip pat raudoni įspėjimai, kol įjungtas sudo be slaptažodžio arba [prisijungimas be slaptažodžio](49-security.md#passwordless-login). Jie nušvinta, kai režimas aktyvus, o kitu atveju nesimaišo. Užveskite visai šalia jų, kur būtų neaktyvūs, ir tie pritemdytai išryškės, todėl galėsite spustelėti vieną ir jį įjungti nežinodami jo sparčiojo klavišo. Spustelėjus aktyvų, jis vėl išsijungia. Dar vienas yra vien būsenos: nuotolinė sesija šviečia raudonai, kol kas nors per gliff yra prisijungęs prie šio įrenginio. Patys režimai aptarti skiltyje [perjungikliai](16-toggles-idle-screensaver.md).

Jei verčiau norėtumėte, kad jie būtų visada matomi, nustatykite `alwaysShow` į `true` įraše `omarchy.indicators` [konfigūracijos faile](#the-config-file). O jei rūpi tik kai kurie, išvardykite norimus `items`: `["Dnd", "Reminder", "NightLight"]`. Galite turėti daugiau nei vieną indikatorių valdiklį, todėl skirtingos dalys gali rodyti skirtingus poaibius.

## Juostos pertvarkymas

Norint perkelti dalykus, nereikia atverti konfigūracijos failo. Tai darote pele:

- **Perkelkite juostą.** Suimkite tuščią juostos lopą apie centrą ir vilkite jį link kito ekrano krašto, ir juosta ten persikels. Veikia kairė, dešinė, viršus ir apačia, o kiekvienas valdiklis prisitaiko (vertikalios juostos grįžta prie kompaktiškų, vien piktogramų formų). Tas pats vilkimas prasideda ir spustelėjus bei palaikius.
- **Pakeiskite jos foną.** Dukart kairiuoju mygtuku spustelėkite tą pačią tuščią vietą, kad juostos foną perjungtumėte iš skaidraus į stiklinį į nepermatomą.
- **Perkelkite valdiklį.** Vilkite bet kurį valdiklį, kad pakeistumėte jo tvarką arba įmestumėte jį į kitą dalį. Kiti valdikliai prasiskiria, kad padarytų vietos ten, kur jis nusileis.

Juostos vidurys yra dėžė: kas joje yra, lieka centre kaip viena grupė, o valdikliai abiejose jos pusėse kabo nuo jos kraštų. Vilkdami valdiklį, dėžė rodoma kaip kontūras arba, kai ji tuščia, kaip linija skersai juostos, ir galite numesti į ją arba šalia jos. Kai numetimas atsidurtų dėžėje, dėžė padidėja, kad priimtų valdiklį.

Valdiklis, kurį norite turėti po ranka, bet ne visada matomą, gali keliauti į dėklo stalčių: vilkite jį ant dėklo ir stalčius atsidarys, kad jį priimtų. Jis ten yra po programų piktogramų, rodomas visada, kai rodomas stalčius, ir laiko savo stalčių atvirą, kol jo skydelis yra atvertas. Vilkite jį atgal ant juostos, kad grąžintumėte.

Jei verčiau rinktumėtės iš meniu, _Appearance > Menu Bar_ turi padėtį, o _Background_ parenka, kaip juosta piešiama: _Opaque_, _Glassy_ (permatoma, su sulietu tuo, kas už jos) arba _Clear_.

Tie patys dalykai turi komandas, o būtent to norite [dotfiles](44-dotfiles.md) sąrankai:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Norėdami valdiklį visai pridėti ar pašalinti, naudokite papildinių komandas. `omarchy plugin list` išspausdina kiekvieną valdiklį, kurį žino apvalkalas, su jo id, o tada:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Juostos slėpimas

`Super + Shift + Space` įjungia ir išjungia juostą. Skydeliai ir spartieji klavišai toliau veikia, jūs tiesiog atgaunate pikselius. Tai taip pat yra meniu skiltyje _Appearance > Menu Bar > Hide_.

## Konfigūracijos failas

Visa tai saugoma `~/.config/omarchy/shell.json`, po raktu `bar`. Štai sutrumpinta versija:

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

Kiekvienas valdiklis yra vienas įrašas viename iš penkių išdėstymo masyvų, o jo nustatymai yra tame pačiame įraše. Nėra atskiro nustatymų failo ir nėra `config` poobjekčio. Laikrodžio `format`, `formatAlt` (į ką perjungia dešinysis spustelėjimas) ir `verticalFormat` visi yra ten pat, įraše `{ "id": "omarchy.clock" }`.

`center` yra dėžė juostos viduryje: viskas joje yra centre ekrane kaip viena grupė. `centerBegin` ir `centerEnd` kabo abiejose dėžės pusėse, todėl laikrodis lieka pačiame centre net tada, kai orai ir atnaujinimo ženklelis ateina ir išeina. Įdėkite daugiau nei vieną valdiklį į `center` ir jie bus centruojami kartu; palikite jį tuščią ir `centerBegin` bei `centerEnd` susitiks juostos viduryje.

Viena taisyklė, kurią verta įsisavinti: **kai turite savo `shell.json`, būtent jis yra svarbus**. Kol nieko nepakeitėte, apvalkalas skaito numatytąjį Omarchy failą. Vos tik nuvilksite valdiklį, paleisite `omarchy bar` arba patys redaguosite failą, jis tampa jūsų. Omarchy nesulieją savo numatytųjų nustatymų į jūsų failą, todėl nauji numatytieji valdikliai būsimuose Omarchy leidimuose jūsų juostoje automatiškai neatsiras. `omarchy bar defaults` grąžina pristatytą išdėstymą visada, kai norite pradėti iš naujo.

Tas pats failas aukščiausiame lygyje, už `bar` rakto ribų, taip pat saugo jūsų neveiklumo laikus. Žr. [neveiklumas](16-toggles-idle-screensaver.md#idle).
