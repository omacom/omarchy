# Viršutinė juosta

Juosta palei viršutinį jūsų ekrano kraštą yra Omarchy juosta. Tai nėra prikabinta būsenos juosta, o Omarchy apvalkalo dalis, vieno ilgai veikiančio Quickshell proceso, kuris taip pat piešia meniu, pranešimus, OSD iššokančius langus ir užrakto ekraną. Štai kodėl ji puikiai dera prie visko kito ir kodėl skydelis atsidaro akimirksniu, užuot paleidęs naują programą.

Tai taip pat vienintelė darbalaukio dalis, kuri visada yra ekrane, todėl verta žinoti, ką daro visi tie maži glifai.

## Kas joje yra pagal numatytuosius nustatymus

Juosta turi tris sekcijas. Kairėje yra Omarchy logotipas (meniu paleidimo priemonė) ir darbo sričių indikatoriai. Centre gaunate būsenos indikatorius, laikrodį, Elsewhen (pasaulio laikrodį), orus ir Omarchy naujinimo ženklelį. Dešinėje: sistemos dėklas, klaviatūros išdėstymas (kai sukonfigūruotas daugiau nei vienas išdėstymas arba įvesties metodas), agentai, bluetooth, tinklas, garsas, ekranas ir maitinimas.

Kai kurie iš jų pasirodo tik tada, kai turi ką pasakyti. Klaviatūros išdėstymas pasirodo tik tada, jei sukonfigūravote daugiau nei vieną išdėstymą arba įvesties metodą. Naujinimo ženklelis pasirodo tik tada, kai laukia Omarchy naujinimas.

## Spustelėjimas

Beveik kiekvienas valdiklis kažką daro paspaudus kairiuoju, dešiniuoju ir viduriniuoju mygtuku, o keli reaguoja į slinkimą. Tai dalis, kurią žmonės praleidžia — dešinysis ir vidurinysis mygtukai yra ten, kur slepiasi daug gerų dalykų.

| Valdiklis | Kairysis | Dešinysis | Vidurinysis / slinkimas |
| --- | --- | --- | --- |
| Meniu | Omarchy meniu | Naujas terminalas | — |
| Darbo sritys | Sutelkti tą darbo sritį šiame monitoriuje | — | Slinkimas: kita / ankstesnė darbo sritis |
| Laikrodis | Kalendoriaus iššokantis langas | Perjungti etiketės formatą | Vidurinysis: laiko juostos parinkiklis |
| Pasaulio laikrodis | Pasaulio laikrodžio skydelis | Atnaujinti | Vidurinysis: atnaujinti |
| Orai | Prognozės iššokantis langas | Visa orų prognozė kaip pranešimas | Vidurinysis: atnaujinti |
| Garsas | Garso skydelis | Nutildyti | Vidurinysis: skydelis · slinkimas: garsumas |
| Mikrofonas | Nutildyti mikrofoną | — | Vidurinysis: garso skydelis · slinkimas: įvesties garsumas |
| Tinklas | Tinklo skydelis | — | — |
| Bluetooth | Bluetooth skydelis | Perjungti radijo modulį | — |
| Ekranas | Ekrano skydelis | — | Slinkimas: ryškumas |
| Maitinimas | Maitinimo skydelis | Perjungti baterijos procentinę dalį | — |
| Medija | Leisti / pristabdyti | Viršelio paveikslėlio iššokantis langas | Vidurinysis: kita · slinkimas: ankstesnė / kita |
| Agentai | Agentų skydelis | Paleisti savo agentą | Vidurinysis: atnaujinti naudojimą |
| Dėklas | Užvesti, kad atskleistumėte stalčių | Dešiniuoju ant ševrono, kad tvarkytumėte | — |
| Omarchy naujinimas | Paleisti naujinimą | — | — |

Ne viskas toje lentelėje yra jūsų juostoje iš karto. Medijos valdiklis (MPRIS dabar grojantis, su slenkančiu kūriniu ir atlikėju) ir mikrofono valdiklis abu yra įmontuoti, bet pagal numatytuosius nustatymus išjungti — pridėkite juos, jei norite, kaip aprašyta toliau.

## Skydeliai

Spustelėjus juostos piktogramą atsidaro skydelis, kuris yra tikras iššokantis langas su slankikliais, sąrašais ir klaviatūros navigacija, o ne patarimas. Kiekvienas taip pat turi spartųjį klavišą, todėl niekada nereikia taikytis į 16 pikselių glifą:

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
| `Super + Ctrl + 1-9` | Perjungti n-tąjį skydelį dešinėje sekcijoje |

Skydeliai nėra rodmenys. Jie yra ten, kur iš tikrųjų atliekate veiksmą:

- **Garsas** turi pagrindinio garsumo slankiklį, išvesties įrenginio parinkiklį ir atskirų programų maišytuvą, todėl galite prisukti tą vieną naršyklės skirtuką neliesdami visko kito.
- **Tinklas** ieško Wi-Fi, rodo signalo stiprumą, prisijungia ir leidžia pasirinkti DNS teikėją.
- **Bluetooth** išvardija jūsų įrenginius su prijungimu / atjungimu ir baterijos lygiais.
- **Maitinimas** rodo baterijos statistiką, braižo paskutinių 24 valandų baterijos lygio ir laiko maitinant iš tinklo diagramas (užveskite ant valandos, kad pamatytumėte, kiek ji sunaudojo) kartu su jūsų ekrano įjungimo laiku, riboja įkrovimą, kad tausotų bateriją, perjungia maitinimo profilius (prisimena atskirą pasirinkimą baterijai ir AC) ir spausdina šiek tiek sistemos informacijos.
- **Ekranas** turi ryškumo slankiklį, teksto dydį, monitoriaus mastelio išankstinius nustatymus ir — kai turite daugiau nei vieną ekraną — atskirų monitorių valdiklius. Žr. [monitoriai](33-monitors.md) gilesnei istorijai.
- **Laikrodis** atveria mėnesio tinklelį su ISO savaitės numeriais ir mėnesio keitimu.
- **Pasaulio laikrodis** laiko eilutę kiekvienam miestui, su jo orais ir kaip klostosi jo diena. Paieška randa miestelius taip pat kaip laiko juostas, todėl Fort Lauderdale yra Fort Lauderdale, o ne New York. Jei viršuje esanti eilutė įvardija neteisingą miestą, spustelėkite ją ir pasakykite, kur esate; pasirinkite vietą kitoje laiko juostoje ir sistemos laikrodis taip pat persikels ten, o tai patogu keliaujant. Užveskite ant miesto ir spustelėkite žmogaus mygtuką, kad pasakytumėte, kas ten gyvena — paprastais vardais arba `@` GitHub naudotojų vardais, kad atsineštumėte ir jų veidus.

Kiekvienas skydelis priima klaviatūrą taip pat kaip pelę: rodyklės juda, Return aktyvina, Tab pereina į gretimą skydelį, o Escape uždaro.

`Super + Ctrl + 1-9` skaičiuoja skydelius iš kairės į dešinę dešinėje sekcijoje, praleisdamas dėklą, nes jis neturi savo skydelio. Taigi numeris atitinka piktogramą, į kurią rodytumėte.

### Tailscale ir Dropbox

Dar du valdikliai juostoje pasirodo tik įdiegus atitinkamą paslaugą iš **Install → Service**, ir abu verta žinoti, nes jie daro daugiau, nei tik praneša būseną.

**Tailscale** skydelis prijungia ir atjungia tailnet, perjungia paskyras ir parenka išėjimo mazgą (tame sąraše yra ir jūsų pačių įrenginiai, ir Mullvad regionai). Jis taip pat naršo jūsų įrenginius — ir kai vienas pasirinktas, `s` siunčia failus į jį per Taildrop, o tai greičiausias būdas perkelti failą į jūsų telefoną ar kitą nešiojamąjį kompiuterį. `c` kopijuoja įrenginio IP, `n` jo pavadinimą, o `d` jo pilną DNS pavadinimą. Kiekvienoje įrenginio eilutėje taip pat yra siuntimo mygtukas, jei verčiau spustelėsite. Tas pats iš terminalo yra `omarchy tailscale send <machine> [file...]`.

**Dropbox** skydelis tvarko prisijungimą, rodo, kiek saugyklos sunaudojote, ir išvardija neseniai sinchronizuotus failus.

Pašalinus bet kurią paslaugą, jos valdiklis vėl dings nuo juostos.

## Indikatoriai

Mažas spiečius centre yra indikatorių valdiklis. Tai būsenos glifai režimams, kuriuos įjungėte: netrukdyti, nakties šviesa, eilėje laukiantis [priminimas](09-reminders.md), aktyvus ekrano įrašymas ir budėjimas, taip pat įspėjimai, kol įjungtas sudo be slaptažodžio arba kas nors yra prisijungęs prie nuotolinės sesijos. Jie užsidega, kai režimas aktyvus, o kitais atvejais netrukdo — užveskite visai šalia jų, ten, kur būtų neaktyvieji, kad žvilgtelėtumėte į juos. Spustelėjus indikatorių, tas režimas perjungiamas. Dar vienas yra tik būsenos: nuotolinė sesija šviečia raudonai, kol kas nors yra prisijungęs prie šio įrenginio per gliff.

Jei verčiau norėtumėte, kad jie visada būtų matomi, nustatykite valdikliui `alwaysShow` į `true`. O jei jums rūpi tik kai kurie iš jų, išvardykite norimus `items`: `["Dnd", "Reminder", "NightLight"]`. Galite turėti daugiau nei vieną indikatorių valdiklį, todėl skirtingos sekcijos gali rodyti skirtingus poaibius.

## Juostos pertvarkymas

Juosta susikonfigūruoja pati. Norint perkelti dalykus nereikia atidaryti konfigūracijos failo.

Suimkite tuščią juostos lopą aplink centrą ir vilkite jį link kito ekrano krašto, ir juosta persikels ten — kairė, dešinė, viršus ar apačia visi veikia, o kiekvienas valdiklis prisitaiko (vertikalios juostos grįžta prie kompaktinių, tik piktogramų formų). Spustelėjimas ir laikymas pradeda tą patį vilkimą. Dukart spustelėkite kairiuoju tą pačią tuščią vietą, kad perjungtumėte juostos foną iš skaidraus į stiklinį į nepermatomą. Ir vilkite bet kurį valdiklį, kad pakeistumėte jo tvarką arba mestumėte jį į kitą sekciją; kiti valdikliai prasiskirs, kad padarytų vietos ten, kur jis nusileis.

Juostos vidurys yra dėžė: kas joje yra, lieka centre kaip viena grupė, o valdikliai abiejose jos pusėse kabo nuo jos kraštų. Vilkdami valdiklį dėžė rodoma kaip kontūras, arba linija per juostą, kai ji tuščia, ir galite numesti į ją arba šalia jos. Kai numetimas atsidurtų dėžėje, dėžė išauga, kad priimtų valdiklį.

Valdiklis, kurį norite turėti šalia, bet ne visada matyti, gali keliauti į dėklo stalčių: vilkite jį ant dėklo, ir stalčius atsidarys, kad jį priimtų. Jis sėdi ten po programų piktogramų, pasirodo visada, kai pasirodo stalčius, ir laiko savo stalčių atvirą, kol jo skydelis yra atidarytas. Vilkite jį atgal ant juostos, kad grąžintumėte.

Jei verčiau rinktumėtės iš meniu, **Appearance → Menu Bar** turi poziciją, o **Bar Background** parenka, kaip juosta piešiama: **Opaque Bar**, **Glassy Bar** (permatoma, su sulietu tuo, kas už jos), arba **Clear Bar**.

Tie patys dalykai turi komandas, o tai ir yra tai, ko norite [dotfiles](31-dotfiles.md) sąrankai:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Norėdami pridėti arba pašalinti valdiklį visiškai, naudokite papildinių komandas. `omarchy plugin list` spausdina kiekvieną valdiklį, kurį apvalkalas žino, su jo id, ir tada:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Juostos slėpimas

`Super + Shift + Space` perjungia juostą išjungtą ir vėl įjungtą nenužudydamas apvalkalo — skydeliai ir spartieji klavišai toliau veikia, jūs tiesiog atgaunate pikselius. Tai taip pat yra meniu po **Appearance → Menu Bar → Hide Bar**.

## Konfigūracijos failas

Visa tai saugoma `~/.config/omarchy/shell.json`, po `bar` raktu. Štai sutrumpinta versija:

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

Kiekvienas valdiklis yra vienas įrašas viename iš penkių išdėstymo masyvų, o jo nustatymai yra tame įraše — nėra atskiro nustatymų failo ir nėra `config` poobjekčio. Laikrodžio `format`, `formatAlt` (į ką perjungia dešinysis spustelėjimas) ir `verticalFormat` visi gyvena būtent ten, ant `{ "id": "omarchy.clock" }`.

`center` yra dėžė juostos viduryje: viskas joje centruojama ekrane kaip viena grupė. `centerBegin` ir `centerEnd` kabo abiejose dėžės pusėse, todėl laikrodis lieka tiksliai centre, net kai orai ir naujinimo ženklelis ateina ir išeina. Įdėkite daugiau nei vieną valdiklį į `center` ir jie bus centruojami kartu; palikite jį tuščią ir `centerBegin` bei `centerEnd` susitiks juostos viduryje.

Viena taisyklė, kurią verta įsisavinti: **kai turite savo `shell.json`, jis yra kanoninis**. Kol nieko nepakeitėte, apvalkalas skaito Omarchy numatytąjį failą. Tą akimirką, kai vilksite valdiklį, paleisite `omarchy bar` arba redaguosite failą patys, jūs jį valdote — nėra gilaus suliejimo, todėl nauji numatytieji valdikliai būsimuose Omarchy leidimuose jūsų juostoje automatiškai nepasirodys. `omarchy bar defaults` grąžina pristatytą išdėstymą, kai tik norite švaraus lapo.

Tas pats failas taip pat laiko jūsų tuščiosios eigos laikus aukščiausiame lygyje, už `bar` rakto ribų: `idle.screensaver` ir `idle.lock`, abu sekundėmis nuo tada, kai tapote neaktyvūs. Taigi numatytoji ekrano užsklanda įsijungia po 150 sekundžių, o užraktas — po 300.
