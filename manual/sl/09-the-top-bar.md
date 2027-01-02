# Zgornja vrstica

Trak na vrhu zaslona je zgornja vrstica. Prikazuje vaše delovne prostore, uro ter stanje zvoka, omrežja, baterije in ostalega, vsaka ikona na njej pa odpre ploščo, na kateri te stvari spreminjate. To je edini del namizja, ki je vedno na zaslonu, zato se splača vedeti, kaj počnejo vsi ti majhni glifi.

Zgornja vrstica je del lupine Omarchy, enega samega programa, ki riše tudi meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Zato se popolnoma ujema z vsem ostalim in zato se plošča odpre takoj, namesto da bi se zagnala nova aplikacija.

## Kaj je na njej privzeto

Zgornja vrstica ima tri dele:

- **Levo:** logotip Omarchy (ki odpre meni Omarchy) in kazalniki delovnih prostorov.
- **Sredina:** kazalniki stanja [indicators](#indicators), ura, Elsewhen (svetovna ura), vreme in značka za posodobitev Omarchy.
- **Desno:** sistemski pladenj (ikone zagnanih aplikacij), razporeditev tipkovnice, agenti, bluetooth, zvok, omrežje, zaslon in napajanje. Kadar si več ljudi [deli računalnik](49-security.md#sharing-a-computer), je na koncu ikona za preklapljanje med njimi.

![Leva stran zgornje vrstice: logotip Omarchy in številke delovnih prostorov](images/top-bar-left.webp)
![Sredina zgornje vrstice: kazalniki stanja, ura, svetovna ura in vreme](images/top-bar-center.webp)

![Desna stran zgornje vrstice: pladenj, nato agenti, bluetooth, zvok, zaslon, omrežje in napajanje](images/top-bar-right.webp)

Nekaj od teh se prikaže samo, kadar imajo kaj povedati:

- Razporeditev tipkovnice se prikaže samo, če ste nastavili več kot eno razporeditev ali način vnosa.
- Značka za posodobitev se prikaže samo, kadar čaka posodobitev Omarchy.
- Pripomoček za kamero se med uporabo spletne kamere prikaže na desni, z gamo, kontrastom in nasičenostjo za njeno sliko.
- Pripomoček Shure MV7+ se prikaže na desni, medtem ko je ta mikrofon priklopljen.

## Klikanje naokrog

Skoraj vsak pripomoček nekaj naredi ob levem, desnem in srednjem kliku, več pa se jih odzove tudi na drsenje. To je del, ki ga ljudje spregledajo: za desnim in srednjim gumbom se skriva veliko dobrih stvari.

| Pripomoček | Levi klik | Desni klik | Srednji klik / drsenje |
| --- | --- | --- | --- |
| Meni | Meni Omarchy | Nov terminal | — |
| Delovni prostori | Osredotoči ta delovni prostor na tem monitorju | — | Drsenje: naslednji/prejšnji delovni prostor |
| Ura | Pojavno okno koledarja | Preklopi obliko oznake | Srednji klik: izbirnik časovnega pasu |
| Svetovna ura | Plošča svetovne ure | Osveži | Srednji klik: osveži |
| Vreme | Pojavno okno napovedi | Celotno vreme kot obvestilo | Srednji klik: osveži |
| Zvok | Plošča za zvok | Utišaj | Srednji klik: plošča · drsenje: glasnost |
| Mikrofon | Utišaj mikrofon | — | Srednji klik: plošča za zvok · drsenje: vhodna glasnost |
| Omrežje | Plošča za omrežje | — | — |
| Bluetooth | Plošča Bluetooth | Vklopi/izklopi radio | — |
| Zaslon | Plošča za zaslon | — | Drsenje: svetlost |
| Napajanje | Plošča za napajanje | Vklopi/izklopi odstotek baterije | — |
| Predstavnost | Predvajaj/premor | Pojavno okno naslovnice | Srednji klik: naslednja · drsenje: prejšnja/naslednja |
| Agenti | Plošča agentov | Zaženi svojega agenta | Srednji klik: osveži porabo |
| Pladenj | Zadrži kazalec, da razkriješ predal | Desni klik na ševron za upravljanje | — |
| Posodobitev Omarchy | Zaženi posodobitev | — | — |

Vse v tej tabeli ni privzeto na vaši zgornji vrstici. Pripomoček za predstavnost (kaj se trenutno predvaja, s pomikajočo se skladbo in izvajalcem) in pripomoček za mikrofon sta vgrajena, a privzeto izklopljena. Dodajte ju, če ju želite, kot je opisano pod [preurejanjem vrstice](#rearranging-the-bar).

## Plošče

Klik na ikono v zgornji vrstici odpre ploščo, ki je pravo pojavno okno z drsniki, seznami in krmarjenjem s tipkovnico, ne le namig. Vsaka ima tudi bližnjico, da vam nikoli ni treba meriti na 16-pikselni glif:

| Bližnjica | Plošča |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Toggle the nth panel in the right section |

Bluetooth, Audio, Display in Power so tudi v meniju Omarchy pod _Setup > Hardware_, Wi-Fi pa pod _Setup > Network_, vsak toliko časa, kolikor je njegova ikona v vrstici.

Plošče niso le prikazi. Na njih dejansko naredite stvar:

- **Audio** ima glavni drsnik za glasnost, izbirnik izhodne naprave in mešalnik za posamezne aplikacije, da lahko utišate tisti en zavihek brskalnika, ne da bi se dotaknili vsega ostalega.
- **Network** išče Wi-Fi, prikazuje moč signala, se povezuje in vam omogoča izbiro ponudnika DNS.
- **Bluetooth** navaja vaše naprave s povezovanjem/prekinjanjem povezave in ravnmi baterije. Seznanjanje nove naprave je opisano pod [zvokom in Bluetooth](#sound-and-bluetooth).
- **Power** prikazuje napolnjenost, velikost in zdravje baterije ter koliko baterije je porabilo zadnje spanje. Grafično prikazuje zadnjih 24 ur ravni baterije in časa na napajanju (zadržite kazalec na uri, da vidite, kaj je porabila) skupaj s časom prižganega zaslona. Omejuje tudi polnjenje, da varuje baterijo (z enkratnim polnjenjem do 100 % za potovanja), in preklaplja profile napajanja (zapomni si ločeno izbiro za baterijo in AC).
- **Display** prikazuje en zaslon naenkrat z njegovo svetlostjo, velikostjo besedila, merilom, ločljivostjo in hitrostjo osveževanja. Pri več kot enem zaslonu zemljevid spodaj prikazuje vse v relativnih velikostih: povlecite enega poleg drugega, da jih razporedite, z desnim klikom enega zavrtite ali preklopite celotno postavitev med Extend in Mirror. Za več glejte [monitorje](34-monitors.md).
- **Clock** odpre mesečno mrežo s številkami tednov ISO in pomikanjem po mesecih.
- **World clock** hrani vrstico za vsako mesto z njegovim vremenom in potekom njegovega dneva. Iskanje najde tudi kraje in ne le časovne pasove, tako da je Fort Lauderdale Fort Lauderdale in ne New York. Če vrstica na vrhu imenuje napačno mesto, kliknite nanjo in povejte, kje ste. Izberite kraj v drugem časovnem pasu in tudi sistemska ura se premakne tja, kar je priročno na potovanjih. Zadržite kazalec na mestu in kliknite gumb z osebo, da poveste, kdo tam živi: navadna imena ali `@` uporabniška imena za GitHub, da pripeljete zraven tudi njihove obraze.

Vsaka plošča sprejme tudi tipkovnico in ne le miške: puščice premikajo, `Return` aktivira, `Tab` prestopi na sosednjo ploščo in `Esc` zapre.

`Super + Ctrl + 1-9` šteje plošče od leve proti desni v desnem delu, pri čemer preskoči pladenj, saj nima lastne plošče. Številka se tako ujema z ikono, na katero bi pokazali.

### Tailscale in Dropbox

Še dva pripomočka se v zgornji vrstici prikažeta šele, ko iz _Install > Service_ namestite ustrezno storitev, in oba naredita več kot le poročata o stanju. Za same storitve glejte [komercialne aplikacije in storitve](22-commercial-apps-services.md).

Plošča **Tailscale** povezuje in prekinja povezavo z vašim omrežjem tailnet (zasebnim omrežjem, ki ga Tailscale naredi iz vaših naprav), preklaplja med računi in izbira izhodno vozlišče, napravo, skozi katero zapusti vaš internetni promet (na tem seznamu se prikažejo tako vaše naprave kot regije Mullvad).

Prebrska tudi vaše naprave. Ko je ena izbrana, `s` pošlje datoteke nanjo prek Taildrop, Tailscaleovega prenosa datotek, kar je najhitrejši način za premik datoteke v telefon ali drug prenosnik. `c` kopira IP naprave, `n` njeno ime in `d` njeno polno ime DNS. Na vsaki vrstici naprave je tudi gumb za pošiljanje, če raje kliknete. Isto iz terminala je `omarchy tailscale send <machine> [file...]`. Za več glejte [omrežje](36-networking.md).

Plošča **Dropbox** skrbi za prijavo, prikazuje, koliko prostora za shranjevanje ste porabili, in navaja nedavno sinhronizirane datoteke.

Odstranitev katere koli storitve odstrani tudi njen pripomoček iz zgornje vrstice.

## Zvok in Bluetooth

Dve plošči pokrivata vse o tem, kaj slišite in kaj sliši vas: Audio na `Super + Ctrl + A` in Bluetooth na `Super + Ctrl + B`. Obe se odpreta tudi z ikon v zgornji vrstici.

### Povezovanje slušalk, zvočnikov, mišk in tipkovnic Bluetooth

1. Napravo postavite v način seznanjanja. To je običajno dolg pritisk na gumb za vklop ali Bluetooth, dokler lučka ne utripne.
2. Odprite ploščo Bluetooth s `Super + Ctrl + B`. Takoj ob odprtju začne iskati. Če je Bluetooth izklopljen, ga najprej vklopite na plošči.
3. Napravo poiščite pod _AVAILABLE_ in pritisnite _Pair_.

To je to. Naprava se premakne v _CONNECTED_ in od takrat se sama znova poveže, kadar je vklopljena v bližini. Med odsotnostjo ostane na plošči pod _PAIRED_, kjer jo lahko ročno _Connect_ povežete, _Disconnect_ prekinete ali _Forget_ pozabite in začnete znova.

Če po povezavi slušalk zvok še naprej prihaja iz prenosnika, jih na plošči Audio izberite kot izhod.

### Izbira, od kod prihaja zvok in kam gre

Plošča Audio ima tri dele:

- _OUTPUT_ ima glasnost in vsak kraj, kamor lahko gre zvok: zvočnike prenosnika, slušalke, monitor prek HDMI, zvočnik Bluetooth. Kliknite enega, da tja pošljete vse, vključno s tem, kar se že predvaja. AirPods z odpravljanjem hrupa tukaj prikazujejo tudi baterijo in tri načine poslušanja: _Noiseless_ blokira svet, _Adaptive_ se mu prilagaja in _Transparent_ ga spusti noter.
- _INPUT_ naredi isto za mikrofone.
- _SOURCES_ navaja vsako aplikacijo, ki trenutno proizvaja zvok, z lastno glasnostjo, da lahko utišate en zavihek brskalnika ali igro, ne da bi se dotaknili ostalega. Prikaže se samo, medtem ko se kaj predvaja.

Na tipkovnici tipke za glasnost in izklop zvoka naredijo, kar bi pričakovali, `Alt` skupaj z zvišanjem ali znižanjem glasnosti pa se premika v finejših korakih. `Shift + Mute` skoči na naslednji izhod, kar je hiter način za preklop med zvočniki in slušalkami. Tipka za izklop mikrofona utiša mikrofon.

### Iz terminala

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy bluetooth status` | Ali je Bluetooth vklopljen in kaj je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapomnjen prek ponovnih zagonov |
| `omarchy bluetooth scan` | Poišči bližnje naprave |
| `omarchy bluetooth pair "AirPods Pro"` | Seznani, zaupaj in poveži napravo po imenu ali naslovu |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto kot gumbi na plošči |
| `omarchy audio output switch` | Skoči na naslednji izhod |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnost ali `+1` in `-1` za fine korake |
| `omarchy audio input mute` | Utišaj ali vklopi mikrofon |

Če zvok ali Bluetooth popolnoma preneha delovati, glejte [odpravljanje težav](50-troubleshooting.md).

## Kazalniki

Majhna skupina na sredini je pripomoček kazalnikov. To so glifi stanja za načine, ki ste jih vklopili: ne moti, nočna luč, [opomnik](13-reminders.md) v čakalni vrsti, aktivno snemanje zaslona in ostani buden, poleg tega pa opozorila, v večini tem rdeča, medtem ko je vklopljen sudo brez gesla ali [prijava brez gesla](49-security.md#passwordless-login). Zasvetijo, kadar je način aktiven, sicer pa se umaknejo s poti. Zadržite kazalec tik ob njih, kjer bi sedeli neaktivni, in ti zbledijo zatemnjeno, tako da lahko enega kliknete in ga vklopite, ne da bi poznali njegovo bližnjico. Klik na aktivnega ga znova izklopi. Še eden je samo za stanje: oddaljena seja sveti rdeče, medtem ko je nekdo povezan s to napravo prek gliff. Sami načini so opisani v [preklopih](16-toggles-idle-screensaver.md).

Medtem ko [Omarchy Dictation](15-text-extraction-dictation.md) posluša, se v vrstici prikaže mikrofon. Kliknite ga, da ustavite snemanje in prilepite besedilo.

Če želite, da so vedno vidni, nastavite `alwaysShow` na `true` pri vnosu `omarchy.indicators` v [konfiguracijski datoteki](#the-config-file). In če vas zanimajo le nekateri, tiste, ki jih želite, navedite v `items`: `["Dnd", "Reminder", "NightLight"]`. Pripomočkov kazalnikov lahko imate več kot enega, tako da lahko različni deli prikazujejo različne podmnožice.

## Preurejanje vrstice

Za premikanje stvari vam ni treba odpreti konfiguracijske datoteke. To naredite z miško:

- **Premaknite vrstico.** Primite prazen del vrstice okoli sredine in ga povlecite proti drugemu robu zaslona in vrstica se premakne tja. Levo, desno, zgoraj ali spodaj deluje, vsak pripomoček pa se prilagodi (navpične vrstice se vrnejo na kompaktne oblike samo z ikonami). Klik in držanje začne isti povlek.
- **Spremenite njeno ozadje.** Z dvoklikom z levim gumbom na istem praznem prostoru krožite ozadje vrstice od prozornega prek steklenega do neprozornega.
- **Premaknite pripomoček.** Povlecite kateri koli pripomoček, da ga preuredite ali vržete v drug del. Drugi pripomočki se razmaknejo, da naredijo prostor, kamor bo pristal.

Sredina vrstice je škatla: kar je v njej, ostane centrirano kot ena skupina, pripomočki na obeh straneh pa visijo z njenih robov. Med vlečenjem pripomočka se škatla prikaže kot obris ali črta čez vrstico, kadar je prazna, in lahko spustite vanjo ali poleg nje. Kadar bi spust pristal v škatli, škatla zraste in vzame pripomoček.

Pripomoček, ki ga želite imeti pri roki, a ne vedno na očeh, lahko gre v predal pladnja: povlecite ga na pladenj in predal se odpre, da ga sprejme. Tam sedi za ikonami aplikacij, prikaže se, kadar koli se prikaže predal, in drži svoj predal odprt, medtem ko je njegova plošča odprta. Povlecite ga nazaj na vrstico, da ga vrnete.

Če raje izbirate iz menija, ima _Appearance > Menu Bar_ položaj, _Background_ pa izbere, kako je vrstica narisana: _Opaque_, _Glassy_ (prozoren, s tem, kar je za njim, zamegljenim) ali _Clear_.

Iste stvari imajo ukaze, kar želite za postavitev [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Če želite pripomoček v celoti dodati ali odstraniti, uporabite ukaze za vtičnike. `omarchy plugin list` izpiše vsak pripomoček, ki ga lupina pozna, z njegovim id, nato pa:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Opravilna vrstica ali menijska vrstica

Trije dodatni pripomočki so vgrajeni in privzeto izklopljeni za vrstico, ki deluje kot tista na računalniku, s katerega ste prišli. Prikazujejo se na vrstici zgoraj ali spodaj.

| Pripomoček | Kaj je | Vklopite ga z |
| --- | --- | --- |
| Seznam oken | Okna delovnega prostora po ikoni in naslovu. Kliknite eno, da ga osredotočite ali da pomanjšate tisto, v katerem ste; srednji klik ga zapre | `omarchy plugin enable omarchy.window-list` |
| Menijska vrstica | Meniji za aplikacijo, v kateri ste, in njena okna ter eden za sistem, kadar meni Omarchy ni v vrstici | `omarchy plugin enable omarchy.menu-bar` |
| Naslov zaslona | Različica Omarchy in prosti pomnilnik | `omarchy plugin enable omarchy.screen-title` |

Seznam oken in menijska vrstica tudi vrneta pomanjšana okna. Brez enega od njiju dok, ki je izklopljen, pride ven, medtem ko je okno pomanjšano.

Meni Omarchy lahko ob logotipu nosi besedo, na primer Start:

```bash
omarchy bar set omarchy.menu label Start
```

Meni se odpre na sredini zaslona. Da se namesto tega odpre ob svojem gumbu, kot to naredi začetni meni:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Skrivanje vrstice

`Super + Shift + Space` vrstico izklopi in znova vklopi. Plošče in bližnjice delujejo še naprej, le piksle dobite nazaj. Je tudi v meniju pod _Appearance > Menu Bar > Hide_.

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

Vsak pripomoček je en vnos v eni od petih tabel postavitve, njegove nastavitve pa sedijo neposredno na tem vnosu. Ni ločene datoteke z nastavitvami in ni podobjekta `config`. `format`, `formatAlt` (kar preklopi desni klik) in `verticalFormat` ure živijo kar tam na `{ "id": "omarchy.clock" }`.

`center` je škatla na sredini vrstice: vse v njej je na zaslonu centrirano kot ena skupina. `centerBegin` in `centerEnd` visita z obeh strani škatle, zato ura ostane točno na sredini, tudi ko vreme in značka za posodobitev prihajata in odhajata. V `center` postavite več kot en pripomoček in centrirani so skupaj; pustite jo prazno in `centerBegin` ter `centerEnd` se srečata na sredini vrstice.

Eno pravilo, ki si ga je vredno zapomniti: **ko imate svojo `shell.json`, šteje ta**. Dokler ne prilagodite ničesar, lupina bere privzeto datoteko Omarchy. V trenutku, ko povlečete pripomoček, zaženete `omarchy bar` ali datoteko uredite sami, je vaša. Omarchy svojih privzetih vrednosti ne združuje v vašo datoteko, zato se novi privzeti pripomočki v prihodnjih izdajah Omarchy ne bodo samodejno pojavili v vaši vrstici. `omarchy bar defaults` vrne privzeto postavitev, kadar koli želite čist začetek.

Ista datoteka na najvišji ravni, zunaj ključa `bar`, hrani tudi vaše čase nedejavnosti. Glejte [nedejavnost](16-toggles-idle-screensaver.md#idle).
