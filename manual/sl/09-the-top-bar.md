# Zgornja vrstica

Trak vzdolž vrha vašega zaslona je zgornja vrstica. Prikazuje vaše delovne prostore, uro ter stanje zvoka, omrežja, baterije in ostalega, vsaka ikona na njej pa odpre ploščo, na kateri te stvari spreminjate. To je edini kos namizja, ki je vedno na zaslonu, zato se splača vedeti, kaj počnejo vsi ti majhni glifi.

Zgornja vrstica je del lupine Omarchy, enega samega programa, ki riše tudi meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Zato se popolnoma ujema z vsem ostalim in zato se plošča odpre takoj, namesto da bi zagnala novo aplikacijo.

## Kaj je na njej privzeto

Zgornja vrstica ima tri dele:

- **Levo:** logotip Omarchy (ki odpre meni Omarchy) in kazalniki delovnih prostorov.
- **Sredina:** [kazalniki](#indicators) stanja, ura, Elsewhen (svetovna ura), vreme in značka za posodobitev Omarchy.
- **Desno:** sistemski pladenj (ikone zagnanih aplikacij), postavitev tipkovnice, agenti, bluetooth, zvok, omrežje, zaslon in napajanje.

![Leva stran zgornje vrstice: logotip Omarchy in številke delovnih prostorov](images/top-bar-left.webp)
![Sredina zgornje vrstice: kazalniki stanja, ura, svetovna ura in vreme](images/top-bar-center.webp)

![Desna stran zgornje vrstice: pladenj, nato agenti, bluetooth, zvok, zaslon, omrežje in napajanje](images/top-bar-right.webp)

Nekaj od teh se prikaže samo, ko imajo kaj povedati:

- Postavitev tipkovnice se prikaže samo, če ste nastavili več kot eno postavitev ali način vnosa.
- Značka za posodobitev se prikaže samo, ko čaka posodobitev za Omarchy.
- Na desni se med uporabo vaše spletne kamere prikaže pripomoček za kamero z gamo, kontrastom in nasičenostjo njene slike.
- Na desni se prikaže pripomoček Shure MV7+, dokler je ta mikrofon priključen.

## Klikanje naokrog

Skoraj vsak pripomoček nekaj naredi ob levem, desnem in srednjem kliku, več njih pa se odziva na drsenje. To je del, ki ga ljudje zgrešijo: desni in srednji gumb sta tista, kjer se skriva veliko dobrih stvari.

| Pripomoček | Levi | Desni | Srednji / drsenje |
| --- | --- | --- | --- |
| Menu | Meni Omarchy | Nov terminal | — |
| Workspaces | Osredotoči ta delovni prostor na tem monitorju | — | Drsenje: naslednji/prejšnji delovni prostor |
| Clock | Pojavno okno koledarja | Kroži med oblikami oznake | Srednji: izbirnik časovnega pasu |
| World clock | Plošča svetovne ure | Osveži | Srednji: osveži |
| Weather | Pojavno okno napovedi | Celotno vreme kot obvestilo | Srednji: osveži |
| Audio | Plošča za zvok | Utišaj | Srednji: plošča · drsenje: glasnost |
| Microphone | Utišaj mikrofon | — | Srednji: plošča za zvok · drsenje: vhodna glasnost |
| Network | Plošča za omrežje | — | — |
| Bluetooth | Plošča za Bluetooth | Preklopi radio | — |
| Display | Plošča za zaslon | — | Drsenje: svetlost |
| Power | Plošča za napajanje | Preklopi odstotek baterije | — |
| Media | Predvajaj/premor | Pojavno okno naslovnice | Srednji: naslednje · drsenje: prejšnje/naslednje |
| Agents | Plošča za agente | Zaženi svojega agenta | Srednji: osveži porabo |
| Tray | Zadrži miško, da razkriješ predal | Desni klik na puščico za upravljanje | — |
| Omarchy update | Zaženi posodobitev | — | — |

Niso vse stvari v tej tabeli privzeto na vaši zgornji vrstici. Pripomoček za predstavnost (kar se trenutno predvaja, z drsečo skladbo in izvajalcem) in pripomoček za mikrofon sta oba vgrajena, a privzeto izklopljena. Dodajte ju, če ju želite, kot je opisano pod [preurejanjem vrstice](#rearranging-the-bar).

## Plošče

Klikanje ikone na zgornji vrstici odpre ploščo, ki je pravo pojavno okno z drsniki, seznami in navigacijo s tipkovnico, ne pa namig. Vsaka ima tudi bližnjično tipko, tako da vam nikoli ni treba meriti v 16-pikselski glif:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Preklopi n-to ploščo v desnem delu |

Bluetooth, Audio, Display in Power so tudi v meniju Omarchy pod _Setup > Hardware_, Wi-Fi pa pod _Setup > Network_, vsaka toliko časa, kolikor je njena ikona na vrstici.

Plošče niso izpisi. Na njih dejansko opravite stvar:

- **Audio** ima glavni drsnik za glasnost, izbirnik izhodne naprave in mešalnik za posamezne aplikacije, tako da lahko znižate tisti en zavihek brskalnika, ne da bi se dotaknili vsega ostalega.
- **Network** išče Wi-Fi, prikazuje moč signala, se povezuje in vam omogoča izbiro ponudnika DNS.
- **Bluetooth** navede vaše naprave s povezovanjem/prekinjanjem povezave in ravnmi baterije. Seznanjanje nove naprave je opisano pod [zvok in Bluetooth](#sound-and-bluetooth).
- **Power** prikazuje napolnjenost, velikost in zdravje vaše baterije ter koliko baterije je porabilo zadnje spanje. Grafično prikazuje zadnjih 24 ur ravni baterije in časa na napajanju (zadržite miško nad uro, da vidite, kaj je porabila) skupaj z vašim časom prižganega zaslona. Omejuje tudi polnjenje, da varuje baterijo (z enkratnim dopolnjevanjem do 100% za potovanja), in preklaplja profile napajanja (zapomni si ločeno izbiro za baterijo in AC).
- **Display** prikazuje en zaslon naenkrat z njegovo svetlostjo, velikostjo besedila, merilom, ločljivostjo in hitrostjo osveževanja. Pri več kot enem zaslonu zemljevid spodaj prikazuje vse v njihovih relativnih velikostih: povlecite enega poleg drugega, da jih razporedite, z desno tipko kliknite enega, da ga zavrtite, ali celotno postavitev preklopite med Extend in Mirror. Za več glejte [monitorji](34-monitors.md).
- **Clock** odpre mesečno mrežo s številkami tednov po ISO in pomikanjem po mesecih.
- **World clock** hrani vrstico za vsako mesto z njegovim vremenom in potekom njegovega dne. Iskanje najde tudi kraje, ne le časovnih pasov, tako da je Fort Lauderdale Fort Lauderdale in ne New York. Če vrstica na vrhu navaja napačno mesto, jo kliknite in povejte, kje ste. Izberite kraj v drugem časovnem pasu in tudi sistemska ura se premakne tja, kar pride prav na potovanju. Zadržite miško nad mestom in kliknite gumb z osebo, da poveste, kdo tam živi: navadna imena ali uporabniška imena GitHub z `@`, da povlečete zraven tudi njihove obraze.

Vsaka plošča sprejema tudi tipkovnico namesto miške: puščice premikajo, `Return` aktivira, `Tab` stopi na sosednjo ploščo in `Esc` zapre.

`Super + Ctrl + 1-9` šteje plošče od leve proti desni v desnem delu, pri čemer preskoči pladenj, saj ta nima svoje plošče. Tako se številka ujema z ikono, na katero bi pokazali.

### Tailscale in Dropbox

Na zgornji vrstici se prikažeta še dva pripomočka, šele ko iz _Install > Service_ namestite ustrezno storitev, in oba naredita več kot samo poročata o stanju. Za same storitve glejte [komercialne aplikacije in storitve](22-commercial-apps-services.md).

Plošča **Tailscale** povezuje in prekinja povezavo z vašim omrežjem tailnet (zasebnim omrežjem, ki ga Tailscale naredi iz vaših naprav), preklaplja med računi in izbere izhodno vozlišče, napravo, skozi katero vaš internetni promet zapusti omrežje (na tem seznamu se prikažejo tako vaše naprave kot regije Mullvad).

Prebrska tudi po vaših napravah. Ko je ena izbrana, tipka `s` pošlje datoteke vanjo prek Taildrop, prenosa datotek v Tailscale, ki je najhitrejši način za premik datoteke na vaš telefon ali drug prenosnik. `c` kopira IP naprave, `n` njeno ime in `d` njeno polno ime DNS. Na vsaki vrstici naprave je tudi gumb za pošiljanje, če raje klikate. Isto iz terminala naredi `omarchy tailscale send <machine> [file...]`. Za več glejte [omrežno povezovanje](36-networking.md).

Plošča **Dropbox** skrbi za prijavo, prikazuje, koliko prostora za shranjevanje ste porabili, in navaja nedavno sinhronizirane datoteke.

Odstranitev katere koli storitve odstrani tudi njen pripomoček z zgornje vrstice.

## Zvok in Bluetooth

Dve plošči pokrivata vse o tem, kaj slišite in kaj sliši vas: Audio na `Super + Ctrl + A` in Bluetooth na `Super + Ctrl + B`. Obe se odpreta tudi z njunih ikon v zgornji vrstici.

### Povezovanje slušalk, zvočnikov, mišk in tipkovnic Bluetooth

1. Napravo preklopite v način seznanjanja. To je običajno dolg pritisk na njen gumb za vklop ali Bluetooth, dokler lučka ne utripne.
2. Odprite ploščo Bluetooth s `Super + Ctrl + B`. Takoj ko se odpre, začne iskati. Če je Bluetooth izklopljen, ga najprej vklopite na plošči.
3. Napravo poiščite pod _AVAILABLE_ in pritisnite _Pair_.

To je to. Naprava se premakne gor v _CONNECTED_ in od takrat naprej se sama znova poveže, ko je vklopljena v bližini. Medtem ko je odsotna, ostane na plošči pod _PAIRED_, kjer jo lahko ročno _Connect_, jo _Disconnect_ ali _Forget_, da začnete znova.

Če zvok po povezavi slušalk še vedno prihaja iz prenosnika, jih izberite kot izhod na plošči Audio.

### Izbiranje, od kod zvok prihaja in kam gre

Plošča Audio ima tri dele:

- _OUTPUT_ ima glasnost in vsak kraj, kamor lahko gre zvok: zvočnike prenosnika, slušalke, monitor prek HDMI, zvočnik Bluetooth. Kliknite enega, da tja pošljete vse, vključno s tem, kar se že predvaja. Slušalke AirPods z odpravljanjem hrupa tukaj prikažejo tudi svojo baterijo in tri načine poslušanja: _Noiseless_ izključi svet, _Adaptive_ se mu prilagodi in _Transparent_ ga spusti noter.
- _INPUT_ naredi isto za mikrofone.
- _SOURCES_ navede vsako aplikacijo, ki trenutno proizvaja zvok, z lastno glasnostjo, tako da lahko znižate en zavihek brskalnika ali igro, ne da bi se dotaknili ostalega. Prikaže se samo, medtem ko se nekaj predvaja.

Na tipkovnici tipke za glasnost in utišanje naredijo, kar bi pričakovali, `Alt` skupaj s povečanjem ali zmanjšanjem glasnosti pa se premika v finejših korakih. `Shift + Mute` skoči na naslednji izhod, kar je hiter način za preklop med zvočniki in slušalkami. Tipka za utišanje mikrofona utiša mikrofon.

### Iz terminala

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Ali je Bluetooth vklopljen in kaj je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, ki si zapomni stanje čez ponovne zagone |
| `omarchy bluetooth scan` | Poišči naprave v bližini |
| `omarchy bluetooth pair "AirPods Pro"` | Seznani, zaupaj in poveži napravo po imenu ali naslovu |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto kot gumbi na plošči |
| `omarchy audio output switch` | Skoči na naslednji izhod |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnost ali `+1` in `-1` za fine korake |
| `omarchy audio input mute` | Utiša ali prekliče utišanje mikrofona |

Če zvok ali Bluetooth povsem preneha delovati, glejte [odpravljanje težav](50-troubleshooting.md).

## Kazalniki

Majhna gruča na sredini je pripomoček kazalnikov. To so glifi stanja za načine, ki ste jih vklopili: ne moti, nočna svetloba, [opomnik](13-reminders.md) v čakalni vrsti, aktivno snemanje zaslona in ostanek buden, poleg tega pa še rdeča opozorila, medtem ko je vklopljen sudo brez gesla ali [prijava brez gesla](49-security.md#passwordless-login). Zasvetijo, ko je način aktiven, sicer pa ostanejo stran. Zadržite miško tik ob njih, kjer bi sedeli neaktivni, in ti se zatemljeno prikažejo, tako da lahko enega kliknete in ga vklopite, ne da bi poznali njegovo bližnjično tipko. Klik na aktivnega ga znova izklopi. Še eden je samo za stanje: oddaljena seja zasveti rdeče, medtem ko je nekdo prek gliff povezan s to napravo. Sami načini so opisani v [preklopih](16-toggles-idle-screensaver.md).

Če želite, da so vedno vidni, nastavite `alwaysShow` na `true` na vnosu `omarchy.indicators` v [konfiguracijski datoteki](#the-config-file). In če vam je mar samo za nekatere, naštejte želene v `items`: `["Dnd", "Reminder", "NightLight"]`. Imate lahko več kot en pripomoček kazalnikov, tako da lahko različni deli prikazujejo različne podmnožice.

## Preurejanje vrstice

Za premikanje stvari vam ni treba odpreti konfiguracijske datoteke. To naredite z miško:

- **Premaknite vrstico.** Primite prazen del vrstice okoli sredine in ga povlecite proti drugemu robu zaslona in vrstica se premakne tja. Levi, desni, zgornji ali spodnji rob vsi delujejo in vsak pripomoček se prilagodi (navpične vrstice se vrnejo na kompaktne oblike samo z ikonami). Klik in zadržanje začne isti povlek.
- **Spremenite njeno ozadje.** Dvokliknite z levo tipko na isti prazen prostor, da krožite med ozadji vrstice od prozornega do steklenega do neprozornega.
- **Premaknite pripomoček.** Povlecite kateri koli pripomoček, da ga preuredite ali vržete v drug del. Drugi pripomočki se razmaknejo, da naredijo prostor, kamor bo pristal.

Sredina vrstice je škatla: kar je v njej, ostane na sredini kot ena skupina, pripomočki na obeh straneh pa visijo z njenih robov. Medtem ko vlečete pripomoček, se škatla prikaže kot obris ali kot črta čez vrstico, ko je prazna, in lahko ga spustite vanjo ali poleg nje. Ko bi spust pristal v škatli, škatla zraste, da pripomoček sprejme.

Pripomoček, ki ga želite imeti pri roki, a ne vedno na očeh, lahko gre v predal pladnja: povlecite ga na pladenj in predal se odpre, da ga sprejme. Tam sedi za ikonami aplikacij, prikaže se, kadar koli se prikaže predal, in drži svoj predal odprt, medtem ko je njegova plošča odprta. Povlecite ga nazaj ven na vrstico, da ga vrnete.

Če raje izbirate iz menija, ima _Appearance > Menu Bar_ položaj, _Background_ pa izbere, kako se vrstica nariše: _Opaque_, _Glassy_ (prozorno, s tem, kar je za njim, zamegljenim) ali _Clear_.

Iste stvari imajo ukaze, kar je tisto, kar želite za postavitev [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Za dodajanje ali popolno odstranitev pripomočka uporabite ukaze za vtičnike. `omarchy plugin list` izpiše vsak pripomoček, ki ga lupina pozna, z njegovim id, nato pa:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Opravilna vrstica ali menijska vrstica

Trije dodatni pripomočki so vgrajeni in privzeto izklopljeni za vrstico, ki deluje kot tista na računalniku, s katerega ste prišli. Prikazujejo se na vrstici vzdolž vrha ali dna.

| Widget | What it is | Turn it on |
| --- | --- | --- |
| Window list | Okna delovnega prostora po ikoni in naslovu. Kliknite enega, da ga osredotočite ali da minimizirate tistega, v katerem ste; srednji klik ga zapre | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Meniji za aplikacijo, v kateri ste, in njena okna ter eden za sistem, ko meni Omarchy ni na vrstici | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Različica Omarchy in prosti pomnilnik | `omarchy plugin enable omarchy.screen-title` |

Seznam oken in menijska vrstica prineseta nazaj tudi minimizirana okna, tako da lahko z enim od njiju izklopite dok in še vedno minimizirate.

Meni Omarchy lahko ob logotipu nosi besedo, na primer Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skrivanje vrstice

`Super + Shift + Space` vrstico izklopi in znova vklopi. Plošče in bližnjične tipke še naprej delujejo, le piksle dobite nazaj. Na voljo je tudi v meniju pod _Appearance > Menu Bar > Hide_.

## Konfiguracijska datoteka

Vse je shranjeno v `~/.config/omarchy/shell.json` pod ključem `bar`. Tukaj je okleščena različica:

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

Vsak pripomoček je en vnos v eni od petih tabel postavitve in njegove nastavitve sedijo vgrajene na tem vnosu. Ni ločene datoteke z nastavitvami in ni podobjekta `config`. Urina `format`, `formatAlt` (na kar kroži desni klik) in `verticalFormat` vsi živijo prav tam na `{ "id": "omarchy.clock" }`.

`center` je škatla na sredini vrstice: vse v njej je na zaslonu centrirano kot ena skupina. `centerBegin` in `centerEnd` visita z obeh strani škatle, kar je način, kako ura ostane mrtvo na sredini, tudi ko vreme in značka za posodobitev prihajata in odhajata. V `center` postavite več kot en pripomoček in skupaj bodo centrirani; pustite jo prazno in `centerBegin` ter `centerEnd` se srečata na sredini vrstice.

Eno pravilo, ki si ga je vredno zapomniti: **ko imate svoj `shell.json`, šteje ta**. Dokler ne prilagodite ničesar, lupina bere privzeto datoteko Omarchy. V trenutku, ko povlečete pripomoček, zaženete `omarchy bar` ali datoteko uredite sami, je vaša. Omarchy svojih privzetih vrednosti ne združuje v vašo datoteko, zato se novi privzeti pripomočki v prihodnjih izdajah Omarchy ne bodo samodejno pojavili na vaši vrstici. `omarchy bar defaults` vrne dobavljeno postavitev, kadar koli želite čist začetek.

Ista datoteka hrani tudi vaše časovne nastavitve nedejavnosti na najvišji ravni, zunaj ključa `bar`. Glejte [nedejavnost](16-toggles-idle-screensaver.md#idle).
