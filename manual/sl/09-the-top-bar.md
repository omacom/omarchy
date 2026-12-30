# Zgornja vrstica

Vrstica ob vrhu vašega zaslona je zgornja vrstica. Prikazuje vaše delovne prostore, uro ter stanje zvoka, omrežja, baterije in ostalega, vsaka ikona na njej pa odpre ploščo, kjer te stvari spreminjate. To je edini del namizja, ki je vedno na zaslonu, zato se splača vedeti, kaj počnejo vsi ti majhni glifi.

Zgornja vrstica je del lupine Omarchy, enega samega programa, ki riše tudi meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Zato se po videzu popolnoma ujema z vsem ostalim in zato se plošča odpre takoj, namesto da bi se zagnala nova aplikacija.

## Kaj je na njej privzeto

Zgornja vrstica ima tri razdelke:

- **Levo:** logotip Omarchy (ki odpre meni Omarchy) in kazalniki delovnih prostorov.
- **Sredina:** [kazalniki](#indicators) stanja, ura, Elsewhen (svetovna ura), vreme in značka za posodobitev Omarchy.
- **Desno:** sistemska vrstica (ikone zagnanih aplikacij), razporeditev tipkovnice, agenti, bluetooth, zvok, omrežje, zaslon in napajanje.

![Levi del zgornje vrstice: logotip Omarchy in številke delovnih prostorov](images/top-bar-left.webp)
![Srednji del zgornje vrstice: kazalniki stanja, ura, svetovna ura in vreme](images/top-bar-center.webp)

![Desni del zgornje vrstice: sistemska vrstica, nato agenti, bluetooth, zvok, zaslon, omrežje in napajanje](images/top-bar-right.webp)

Nekaj od teh se prikaže le, ko imajo kaj povedati:

- Razporeditev tipkovnice se prikaže le, če ste nastavili več kot eno razporeditev ali način vnosa.
- Značka za posodobitev se prikaže le, ko čaka posodobitev Omarchy.
- Na desni se prikaže pripomoček za kamero, medtem ko je vaša spletna kamera v uporabi, z gamo, kontrastom in nasičenostjo za njeno sliko.
- Na desni se prikaže pripomoček Shure MV7+, medtem ko je ta mikrofon priklopljen.

## Klikanje naokoli

Skoraj vsak pripomoček nekaj naredi ob levem, desnem in srednjem kliku, več pa se jih odzove tudi na drsenje. To je del, ki ga ljudje zgrešijo: desni in srednji gumb sta tista, kjer se skriva veliko dobrih stvari.

| Pripomoček | Levo | Desno | Sredina / drsenje |
| --- | --- | --- | --- |
| Meni | Meni Omarchy | Nov terminal | — |
| Delovni prostori | Osredotoči ta delovni prostor na tem monitorju | — | Drsenje: naslednji/prejšnji delovni prostor |
| Ura | Pojavno okno koledarja | Preklaplja obliko oznake | Sredina: izbirnik časovnega pasu |
| Svetovna ura | Plošča svetovne ure | Osveži | Sredina: osveži |
| Vreme | Pojavno okno z napovedjo | Celotno vreme kot obvestilo | Sredina: osveži |
| Zvok | Plošča za zvok | Utišaj | Sredina: plošča · drsenje: glasnost |
| Mikrofon | Utišaj mikrofon | — | Sredina: plošča za zvok · drsenje: vhodna glasnost |
| Omrežje | Plošča za omrežje | — | — |
| Bluetooth | Plošča za Bluetooth | Preklopi radijski vmesnik | — |
| Zaslon | Plošča za zaslon | — | Drsenje: svetlost |
| Napajanje | Plošča za napajanje | Preklopi odstotek baterije | — |
| Predstavnost | Predvajaj/premor | Pojavno okno z naslovnico | Sredina: naslednja · drsenje: prejšnja/naslednja |
| Agenti | Plošča agentov | Zaženi svojega agenta | Sredina: osveži porabo |
| Sistemska vrstica | Zadržite kazalec, da razkrijete predal | Desni klik na ševron za upravljanje | — |
| Posodobitev Omarchy | Zaženi posodobitev | — | — |

Vsega iz te tabele ni na vaši zgornji vrstici takoj po namestitvi. Pripomoček za predstavnost (kaj se trenutno predvaja, z drsečim naslovom skladbe in izvajalcem) in pripomoček za mikrofon sta oba vgrajena, a privzeto izklopljena. Dodajte ju, če ju želite, kot je opisano pod [preurejanje vrstice](#rearranging-the-bar).

## Plošče

Klik na ikono v zgornji vrstici odpre ploščo, ki je pravo pojavno okno z drsniki, seznami in navigacijo s tipkovnico, ne le namig. Vsaka ima tudi bližnjico, tako da vam nikoli ni treba meriti na 16-pikselni glif:

| Bližnjica | Plošča |
| --- | --- |
| `Super + Ctrl + A` | Zvok |
| `Super + Ctrl + N` | Omrežje |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Zaslon |
| `Super + Ctrl + P` | Napajanje |
| `Super + Ctrl + Alt + D` | Koledar |
| `Super + Ctrl + Alt + E` | Svetovna ura |
| `Super + Ctrl + X` | Agenti |
| `Super + Ctrl + 1-9` | Preklopi n-to ploščo v desnem razdelku |

Bluetooth, Zvok, Zaslon in Napajanje so tudi v meniju Omarchy pod _Setup > Hardware_, Wi-Fi pa pod _Setup > Network_, vsak toliko časa, kolikor je njegova ikona na vrstici.

Plošče niso le prikazi. Na njih stvari dejansko naredite:

- **Zvok** ima glavni drsnik za glasnost, izbirnik izhodne naprave in mešalno mizo za posamezne aplikacije, tako da lahko utišate tisti en zavihek brskalnika, ne da bi se dotaknili vsega ostalega.
- **Omrežje** išče Wi-Fi, prikazuje moč signala, povezuje in vam omogoča izbiro ponudnika DNS.
- **Bluetooth** navaja vaše naprave s povezovanjem/prekinjanjem povezave in ravnmi baterije. Seznanjanje nove naprave je opisano pod [zvok in Bluetooth](#sound-and-bluetooth).
- **Napajanje** prikazuje napolnjenost, velikost in stanje vaše baterije ter koliko baterije je porabilo zadnje spanje. Grafično prikazuje zadnjih 24 ur ravni baterije in časa na napajanju (zadržite kazalec nad uro, da vidite, kaj je porabila) skupaj s časom, ko je bil zaslon vklopljen. Prav tako omejuje polnjenje, da varčuje z baterijo (z enkratnim dopolnjevanjem do 100 % za potovanja), in preklaplja profile napajanja (zapomni si ločeno izbiro za baterijo in AC).
- **Zaslon** prikazuje po en zaslon naenkrat z njegovo svetlostjo, velikostjo besedila, merilom, ločljivostjo in hitrostjo osveževanja. Pri več kot enem zaslonu zemljevid spodaj prikazuje vse v relativnih velikostih: povlecite enega poleg drugega, da jih razporedite, z desno tipko kliknite enega, da ga zavrtite, ali preklopite celotno postavitev med Extend in Mirror. Za več glejte [monitorji](34-monitors.md).
- **Ura** odpre mesečno mrežo s številkami tednov ISO in pomikanjem po mesecih.
- **Svetovna ura** ima vrstico za vsako mesto z njegovim vremenom in potekom njegovega dneva. Iskanje najde tudi kraje in ne le časovne pasove, tako da je Fort Lauderdale Fort Lauderdale in ne New York. Če vrstica na vrhu navaja napačno mesto, jo kliknite in povejte, kje ste. Izberite kraj v drugem časovnem pasu in sistemska ura se premakne tja, kar je priročno na potovanjih. Zadržite kazalec nad mestom in kliknite gumb z osebo, da poveste, kdo tam živi: navadna imena ali `@` uporabniška imena GitHub, da pripeljete tudi njihove obraze.

Vsaka plošča sprejema tako tipkovnico kot miško: puščice se premikajo, `Return` aktivira, `Tab` prestavi na sosednjo ploščo in `Esc` zapre.

`Super + Ctrl + 1-9` šteje plošče od leve proti desni v desnem razdelku in preskoči sistemsko vrstico, saj ta nima svoje plošče. Številka se torej ujema z ikono, na katero bi pokazali.

### Tailscale in Dropbox

Še dva pripomočka se prikažeta v zgornji vrstici šele, ko iz _Install > Service_ namestite ustrezno storitev, in oba naredita več kot le poročata o stanju. Za same storitve glejte [komercialne aplikacije in storitve](22-commercial-apps-services.md).

Plošča **Tailscale** povezuje in prekinja povezavo z vašim omrežjem tailnet (zasebnim omrežjem, ki ga Tailscale naredi iz vaših naprav), preklaplja med računi in izbere izhodno vozlišče, napravo, skozi katero vaš internetni promet zapusti omrežje (na tem seznamu se prikažejo tako vaše naprave kot regije Mullvad).

Prebira tudi vaše naprave. Ko je ena izbrana, `s` pošlje datoteke nanjo prek Taildrop, prenosa datotek Tailscale, kar je najhitrejši način, da datoteko premaknete na telefon ali drug prenosnik. `c` kopira IP naprave, `n` njeno ime in `d` njeno polno ime DNS. Na vsaki vrstici naprave je tudi gumb za pošiljanje, če raje klikate. Enako iz terminala je `omarchy tailscale send <machine> [file...]`. Za več glejte [omreževanje](36-networking.md).

Plošča **Dropbox** skrbi za prijavo, prikazuje, koliko prostora za shranjevanje ste porabili, in navaja nedavno sinhronizirane datoteke.

Odstranitev katere koli storitve njen pripomoček spet odstrani iz zgornje vrstice.

## Zvok in Bluetooth

Dve plošči pokrivata vse o tem, kaj slišite in kaj sliši vas: Zvok na `Super + Ctrl + A` in Bluetooth na `Super + Ctrl + B`. Obe se odpreta tudi z njunih ikon v zgornji vrstici.

### Povezovanje slušalk, zvočnikov, mišk in tipkovnic Bluetooth

1. Napravo postavite v način seznanjanja. To je običajno dolg pritisk na gumb za vklop ali Bluetooth, dokler lučka ne začne utripati.
2. Odprite ploščo Bluetooth s `Super + Ctrl + B`. Išči začne takoj, ko se odpre. Če je Bluetooth izklopljen, ga najprej vklopite na plošči.
3. Napravo poiščite pod _AVAILABLE_ in pritisnite _Pair_.

To je to. Naprava se premakne navzgor v _CONNECTED_ in od takrat se sama znova poveže, ko je vklopljena v bližini. Med odsotnostjo ostane na plošči pod _PAIRED_, kjer jo lahko ročno _Connect_ povežete, _Disconnect_ prekinete ali _Forget_ pozabite in začnete znova.

Če zvok po povezavi slušalk še vedno prihaja iz prenosnika, jih izberite kot izhod na plošči za zvok.

### Izbira, od kod zvok prihaja in kam gre

Plošča za zvok ima tri dele:

- _OUTPUT_ ima glasnost in vsak kraj, kamor lahko gre zvok: zvočnike prenosnika, slušalke, monitor prek HDMI, zvočnik Bluetooth. Kliknite enega, da tja pošljete vse, vključno s tem, kar se že predvaja. AirPods z odpravljanjem hrupa tukaj prikazujejo tudi baterijo in tri načine poslušanja: _Noiseless_ zapre svet zunaj, _Adaptive_ se mu prilagodi in _Transparent_ ga spusti noter.
- _INPUT_ naredi enako za mikrofone.
- _SOURCES_ navaja vsako aplikacijo, ki prav zdaj proizvaja zvok, z lastno glasnostjo, tako da lahko utišate en zavihek brskalnika ali igro, ne da bi se dotaknili ostalega. Prikaže se le, medtem ko se kaj predvaja.

Na tipkovnici tipke za glasnost in utišanje naredijo, kar bi pričakovali, `Alt` z dvigom ali znižanjem glasnosti pa se premika v finejših korakih. `Shift + Mute` skoči na naslednji izhod, kar je hiter način za preklop med zvočniki in slušalkami. Tipka za utišanje mikrofona utiša mikrofon.

### Iz terminala

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy bluetooth status` | Ali je Bluetooth vklopljen in kaj je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Radijski vmesnik Bluetooth, ki si ga zapomni čez ponovne zagone |
| `omarchy bluetooth scan` | Poišči naprave v bližini |
| `omarchy bluetooth pair "AirPods Pro"` | Seznani, zaupaj in poveži napravo po imenu ali naslovu |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Enako kot gumbi na plošči |
| `omarchy audio output switch` | Skoči na naslednji izhod |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnost ali `+1` in `-1` za fine korake |
| `omarchy audio input mute` | Utišaj ali vklopi zvok mikrofona |

Če zvok ali Bluetooth povsem preneha delovati, glejte [odpravljanje težav](50-troubleshooting.md).

## Kazalniki

Majhna skupina na sredini je pripomoček kazalnikov. To so glifi stanja za načine, ki ste jih vklopili: ne moti, nočna luč, [opomnik](13-reminders.md) v čakalni vrsti, aktivno snemanje zaslona in budnost, poleg tega pa opozorila, v večini tem rdeča, medtem ko je vklopljen sudo brez gesla ali [prijava brez gesla](49-security.md#passwordless-login). Svetijo, ko je način aktiven, sicer pa se umaknejo s poti. Zadržite kazalec tik ob njih, kjer bi sedeli neaktivni, in ti zbledijo v zatemnjeni obliki, tako da lahko enega kliknete in ga vklopite, ne da bi poznali njegovo bližnjico. Klik na aktivnega ga spet izklopi. Še eden je le za stanje: oddaljena seja sveti rdeče, medtem ko je nekdo povezan s to napravo prek gliff. Sami načini so opisani v [preklopi](16-toggles-idle-screensaver.md).

Medtem ko [Omarchy Dictation](15-text-extraction-dictation.md) posluša, se v vrstici prikaže mikrofon. Kliknite ga, da ustavite snemanje in prilepite besedilo.

Če želite, da so vedno vidni, nastavite `alwaysShow` na `true` pri vnosu `omarchy.indicators` v [datoteki s konfiguracijo](#the-config-file). In če vas zanimajo le nekateri, v `items` navedite tiste, ki jih želite: `["Dnd", "Reminder", "NightLight"]`. Imate lahko več kot en pripomoček kazalnikov, tako da lahko različni razdelki prikazujejo različne podnabore.

## Preurejanje vrstice

Za premikanje stvari vam ni treba odpreti datoteke s konfiguracijo. To naredite z miško:

- **Premaknite vrstico.** Primite prazen del vrstice okoli sredine in ga povlecite proti drugemu robu zaslona in vrstica se premakne tja. Levo, desno, zgoraj ali spodaj deluje vse in vsak pripomoček se prilagodi (navpične vrstice preidejo na kompaktne oblike le z ikonami). Klik in držanje začne enak vlek.
- **Spremenite njeno ozadje.** Dvokliknite z levo tipko na isti prazen prostor, da ozadje vrstice preklapljate od prozornega prek steklenega do neprozornega.
- **Premaknite pripomoček.** Povlecite kateri koli pripomoček, da ga preuredite ali vržete v drug razdelek. Drugi pripomočki se razmaknejo, da naredijo prostor, kjer bo pristal.

Sredina vrstice je škatla: kar koli je v njej, ostane osredinjeno kot ena skupina, pripomočki na obeh straneh pa visijo z njenih robov. Medtem ko vlečete pripomoček, se škatla prikaže kot obris ali kot črta čez vrstico, ko je prazna, in lahko spustite vanjo ali ob njo. Ko bi spust pristal v škatli, škatla zraste, da pripomoček sprejme.

Pripomoček, ki ga želite imeti pri roki, a ne vedno na očeh, lahko gre v predal sistemske vrstice: povlecite ga na sistemsko vrstico in predal se odpre, da ga sprejme. Tam sedi za ikonami aplikacij, se prikaže, kadar koli se predal, in drži svoj predal odprt, medtem ko je njegova plošča odprta. Povlecite ga nazaj na vrstico, da ga vrnete.

Če raje izbirate iz menija, ima _Appearance > Menu Bar_ položaj, _Background_ pa izbere, kako se vrstica nariše: _Opaque_, _Glassy_ (prozorno, s tem, kar je za njim, zamegljenim) ali _Clear_.

Iste stvari imajo ukaze, kar želite za namestitev [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Če želite pripomoček povsem dodati ali odstraniti, uporabite ukaze vtičnikov. `omarchy plugin list` izpiše vsak pripomoček, ki ga lupina pozna, z njegovim id, nato pa:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Opravilna vrstica ali menijska vrstica

Še trije pripomočki so vgrajeni in privzeto izklopljeni za vrstico, ki deluje kot tista na računalniku, s katerega ste prišli. Prikazujejo se na vrstici ob vrhu ali dnu.

| Pripomoček | Kaj je | Vklopite ga |
| --- | --- | --- |
| Seznam oken | Okna delovnega prostora po ikoni in naslovu. Kliknite eno, da ga osredotočite, ali da pomanjšate tisto, v katerem ste; srednji klik ga zapre | `omarchy plugin enable omarchy.window-list` |
| Menijska vrstica | Meniji za aplikacijo, v kateri ste, in njena okna ter eden za sistem, ko meni Omarchy ni na vrstici | `omarchy plugin enable omarchy.menu-bar` |
| Naslov zaslona | Različica Omarchy in prosti pomnilnik | `omarchy plugin enable omarchy.screen-title` |

Seznam oken in menijska vrstica prav tako pripeljeta pomanjšana okna nazaj. Brez enega od njiju se izklopljen dock prikaže, medtem ko je okno pomanjšano.

Meni Omarchy lahko ob logotipu nosi besedo, na primer Start:

```bash
omarchy bar set omarchy.menu label Start
```

Meni se odpre na sredini zaslona. Če želite, da se namesto tega odpre ob svojem gumbu, kot to počne meni Start:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Skrivanje vrstice

`Super + Shift + Space` vrstico izklopi in spet vklopi. Plošče in bližnjice delujejo naprej, le piksle dobite nazaj. Je tudi v meniju pod _Appearance > Menu Bar > Hide_.

## Datoteka s konfiguracijo

Vse je shranjeno v `~/.config/omarchy/shell.json` pod ključem `bar`. Tukaj je okrnjena različica:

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

Vsak pripomoček je en vnos v eni od petih matrik postavitve in njegove nastavitve sedijo neposredno na tem vnosu. Ni ločene datoteke z nastavitvami in ni podobjekta `config`. `format`, `formatAlt` (na kar preklopi desni klik) in `verticalFormat` ure vsi živijo prav tam na `{ "id": "omarchy.clock" }`.

`center` je škatla na sredini vrstice: vse v njej je osredinjeno na zaslonu kot ena skupina. `centerBegin` in `centerEnd` visita na obeh straneh škatle, zato ura ostane točno na sredini, tudi ko vreme in značka za posodobitev prihajata in odhajata. V `center` postavite več kot en pripomoček in osredinjeni so skupaj; pustite ga praznega in `centerBegin` ter `centerEnd` se srečata na sredini vrstice.

Eno pravilo, ki si ga je vredno zapomniti: **ko imate svoj `shell.json`, šteje ta**. Dokler ničesar ne prilagodite, lupina bere privzeto datoteko Omarchy. V trenutku, ko povlečete pripomoček, zaženete `omarchy bar` ali datoteko uredite sami, je vaša. Omarchy svojih privzetih vrednosti ne združuje v vašo datoteko, zato se novi privzeti pripomočki v prihodnjih izdajah Omarchy ne bodo samodejno prikazali na vaši vrstici. `omarchy bar defaults` vrne tovarniško postavitev, kadar koli želite čist začetek.

Ista datoteka na najvišji ravni, zunaj ključa `bar`, hrani tudi vaše čase nedejavnosti. Glejte [nedejavnost](16-toggles-idle-screensaver.md#idle).
