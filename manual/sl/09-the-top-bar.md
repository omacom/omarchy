# Zgornja vrstica

Pas vzdolž vrha zaslona je zgornja vrstica. Prikazuje vaše delovne prostore, uro ter stanje zvoka, omrežja, baterije in ostalega, vsaka ikona na njej pa odpre ploščo, na kateri te stvari spreminjate. To je edini del namizja, ki je vedno na zaslonu, zato se splača vedeti, kaj počnejo vsi ti majhni znaki.

Zgornja vrstica je del lupine Omarchy, enega samega programa, ki riše tudi meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Zato se njena tematska podoba popolnoma ujema z vsem ostalim in zato se plošča odpre takoj, namesto da bi se zagnala nova aplikacija.

## Kaj je na njej privzeto

Zgornja vrstica ima tri odseke:

- **Levo:** logotip Omarchy (ki odpre meni Omarchy) in kazalniki delovnih prostorov.
- **Na sredini:** kazalniki stanja [kazalniki](#indicators), ura, Elsewhen (svetovna ura), vreme in značka za posodobitev sistema Omarchy.
- **Desno:** sistemska vrstica (ikone delujočih aplikacij), razporeditev tipkovnice, agenti, bluetooth, zvok, omrežje, zaslon in napajanje.

![Leva stran zgornje vrstice: logotip Omarchy in številke delovnih prostorov](images/top-bar-left.webp)
![Sredina zgornje vrstice: kazalniki stanja, ura, svetovna ura in vreme](images/top-bar-center.webp)

![Desna stran zgornje vrstice: vrstica, nato agenti, bluetooth, zvok, zaslon, omrežje in napajanje](images/top-bar-right.webp)

Nekaj od teh se prikaže le, ko imajo kaj povedati:

- Razporeditev tipkovnice se prikaže le, če ste nastavili več kot eno razporeditev ali način vnosa.
- Značka za posodobitev se prikaže le, ko čaka posodobitev sistema Omarchy.
- Na desni se med uporabo vaše spletne kamere prikaže gradnik kamere z gamo, kontrastom in nasičenostjo za njeno sliko.
- Na desni se prikaže gradnik Shure MV7+, dokler je ta mikrofon priklopljen.

## Klikanje naokrog

Skoraj vsak gradnik nekaj naredi ob levem, desnem in srednjem kliku, več pa se jih odzove tudi na drsenje. To je del, ki ga ljudje zgrešijo: desni in srednji gumb sta tista, kjer se skriva veliko dobrih stvari.

| Gradnik | Levo | Desno | Sredina / drsenje |
| --- | --- | --- | --- |
| Meni | Meni Omarchy | Nov terminal | — |
| Delovni prostori | Osredotoči ta delovni prostor na tem monitorju | — | Drsenje: naslednji/prejšnji delovni prostor |
| Ura | Pojavno okno koledarja | Preklapljanje oblike zapisa oznake | Sredina: izbirnik časovnega pasu |
| Svetovna ura | Plošča svetovne ure | Osveži | Sredina: osveži |
| Vreme | Pojavno okno napovedi | Celotno vreme kot obvestilo | Sredina: osveži |
| Zvok | Plošča za zvok | Utišaj | Sredina: plošča · drsenje: glasnost |
| Mikrofon | Utišaj mikrofon | — | Sredina: plošča za zvok · drsenje: vhodna glasnost |
| Omrežje | Plošča za omrežje | — | — |
| Bluetooth | Plošča za Bluetooth | Preklopi radio | — |
| Zaslon | Plošča za zaslon | — | Drsenje: svetlost |
| Napajanje | Plošča za napajanje | Preklopi odstotek baterije | — |
| Mediji | Predvajaj/premor | Pojavno okno naslovnice | Sredina: naslednje · drsenje: prejšnje/naslednje |
| Agenti | Plošča za agente | Zaženi svojega agenta | Sredina: osveži porabo |
| Vrstica | Postavi kazalec nadnjo, da razkriješ predal | Desni klik na puščico za upravljanje | — |
| Posodobitev Omarchy | Zaženi posodobitev | — | — |

Vse v tej tabeli ni na vaši zgornji vrstici takoj po namestitvi. Gradnik za medije (kaj se trenutno predvaja, z drsečim naslovom skladbe in izvajalcem) in gradnik za mikrofon sta oba vgrajena, vendar privzeto izklopljena. Dodajte ju, če ju želite, kot je opisano pod [preurejanjem vrstice](#rearranging-the-bar).

## Plošče

Klik na ikono v zgornji vrstici odpre ploščo, ki je pravo pojavno okno z drsniki, seznami in navigacijo s tipkovnico, ne le namig. Vsaka ima tudi bližnjično tipko, tako da vam nikoli ni treba meriti na 16-pikselski znak:

| Bližnjična tipka | Plošča |
| --- | --- |
| `Super + Ctrl + A` | Zvok |
| `Super + Ctrl + N` | Omrežje |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Zaslon |
| `Super + Ctrl + P` | Napajanje |
| `Super + Ctrl + Alt + D` | Koledar |
| `Super + Ctrl + Alt + E` | Svetovna ura |
| `Super + Ctrl + X` | Agenti |
| `Super + Ctrl + 1-9` | Preklopi n-to ploščo v desnem odseku |

Bluetooth, Zvok, Zaslon in Napajanje so tudi v meniju Omarchy pod _Setup > Hardware_, Wi-Fi pa pod _Setup > Network_, vsak toliko časa, kolikor je njegova ikona v vrstici.

Plošče niso le prikazi. Na njih stvari dejansko naredite:

- **Zvok** ima glavni drsnik za glasnost, izbirnik izhodne naprave in mešalnik za posamezne aplikacije, tako da lahko utišate tisti en zavihek brskalnika, ne da bi se dotaknili vsega ostalega.
- **Omrežje** išče Wi-Fi, prikazuje moč signala, se povezuje in vam omogoča izbiro ponudnika DNS.
- **Bluetooth** navede vaše naprave s povezovanjem/prekinjanjem povezave in ravnmi baterije. Seznanjanje nove naprave je opisano pod [zvokom in Bluetoothom](#sound-and-bluetooth).
- **Napajanje** prikazuje napolnjenost, velikost in zdravje vaše baterije ter koliko baterije je porabil zadnji spanec. Grafikon prikazuje zadnjih 24 ur ravni baterije in časa na napajanju (postavite kazalec nad uro, da vidite, koliko je porabila) skupaj s časom prižganega zaslona. Omejuje tudi polnjenje, da varčuje z baterijo (z enkratnim dopolnjevanjem do 100 % za potovanja), in preklaplja profile napajanja (zapomni si ločeno izbiro za baterijo in AC).
- **Zaslon** prikazuje en zaslon naenkrat z njegovo svetlostjo, velikostjo besedila, merilom, ločljivostjo in hitrostjo osveževanja. Pri več kot enem zaslonu zemljevid spodaj prikaže vse v njihovih relativnih velikostih: povlecite enega poleg drugega, da jih razporedite, z desnim klikom enega zavrtite ali preklopite celotno postavitev med Extend in Mirror. Za več glejte [monitorji](34-monitors.md).
- **Ura** odpre mesečno mrežo s številkami tednov po ISO in pomikanjem po mesecih.
- **Svetovna ura** ima vrstico za vsako mesto z njegovim vremenom in potekom njegovega dneva. Iskanje najde tako kraje kot časovne pasove, tako da je Fort Lauderdale Fort Lauderdale in ne New York. Če vrstica na vrhu navaja napačno mesto, jo kliknite in povejte, kje ste. Izberite kraj v drugem časovnem pasu in tudi sistemska ura se premakne tja, kar pride prav na potovanju. Postavite kazalec nad mesto in kliknite gumb z osebo, da poveste, kdo tam živi: navadna imena ali uporabniška imena GitHub z `@`, da zraven prinesejo njihove obraze.

Vsaka plošča sprejema tudi tipkovnico poleg miške: puščice se premikajo, `Return` aktivira, `Tab` skoči na sosednjo ploščo in `Esc` zapre.

`Super + Ctrl + 1-9` šteje plošče od leve proti desni v desnem odseku, pri čemer preskoči vrstico, saj ta nima svoje plošče. Tako se številka ujema z ikono, na katero bi pokazali.

### Tailscale in Dropbox

Še dva gradnika se prikažeta v zgornji vrstici šele, ko iz _Install > Service_ namestite ustrezno storitev, in oba naredita več kot le poročata o stanju. Za same storitve glejte [komercialne aplikacije in storitve](22-commercial-apps-services.md).

Plošča **Tailscale** povezuje in prekinja povezavo z vašim tailnetom (zasebnim omrežjem, ki ga Tailscale naredi iz vaših naprav), preklaplja med računi in izbere izhodno vozlišče, napravo, skozi katero vaš internetni promet zapusti omrežje (na tem seznamu se prikažejo tako vaše naprave kot regije Mullvad).

Brskate lahko tudi po svojih napravah. Ko je ena izbrana, `s` pošlje datoteke vanjo prek Taildropa, prenosa datotek Tailscale, kar je najhitrejši način za premik datoteke v telefon ali drug prenosnik. `c` kopira IP naprave, `n` njeno ime in `d` njeno polno ime DNS. V vsaki vrstici naprave je tudi gumb za pošiljanje, če raje klikate. Isto iz terminala naredite z `omarchy tailscale send <machine> [file...]`. Za več glejte [omrežje](36-networking.md).

Plošča **Dropbox** skrbi za prijavo, prikaže, koliko prostora za shranjevanje ste porabili, in navede nedavno sinhronizirane datoteke.

Odstranitev katere koli storitve njen gradnik znova odstrani iz zgornje vrstice.

## Zvok in Bluetooth

Dve plošči pokrivata vse o tem, kaj slišite in kaj sliši vas: Zvok na `Super + Ctrl + A` in Bluetooth na `Super + Ctrl + B`. Obe se odpreta tudi z njunih ikon v zgornji vrstici.

### Povezovanje slušalk, zvočnikov, mišk in tipkovnic Bluetooth

1. Napravo preklopite v način seznanjanja. To je običajno dolg pritisk na gumb za vklop ali Bluetooth, dokler lučka ne začne utripati.
2. Odprite ploščo Bluetooth s `Super + Ctrl + B`. Takoj ko se odpre, začne iskati. Če je Bluetooth izklopljen, ga najprej vklopite na plošči.
3. Napravo poiščite pod _AVAILABLE_ in pritisnite _Pair_.

To je to. Naprava se premakne navzgor v _CONNECTED_ in od takrat naprej se sama znova poveže, ko je vklopljena v bližini. Medtem ko je odsotna, ostane na plošči pod _PAIRED_, kjer jo lahko ročno _Connect_, jo _Disconnect_ ali jo _Forget_, da začnete znova.

Če po povezavi slušalk zvok še vedno prihaja iz prenosnika, jih izberite kot izhod na plošči za zvok.

### Izbira, od kod zvok prihaja in kam gre

Plošča za zvok ima tri dele:

- _OUTPUT_ ima glasnost in vsak kraj, kamor lahko gre zvok: zvočnike prenosnika, slušalke, monitor prek HDMI, zvočnik Bluetooth. Kliknite enega, da vse pošljete tja, vključno s tem, kar se že predvaja. AirPods z odpravljanjem hrupa tu prikažejo tudi svojo baterijo in tri načine poslušanja: _Noiseless_ izključi svet, _Adaptive_ se mu prilagodi in _Transparent_ ga spusti noter.
- _INPUT_ naredi isto za mikrofone.
- _SOURCES_ navede vsako aplikacijo, ki trenutno proizvaja zvok, z lastno glasnostjo, tako da lahko utišate en zavihek brskalnika ali igro, ne da bi se dotaknili ostalega. Prikaže se le, medtem ko se kaj predvaja.

Na tipkovnici tipki za glasnost in utišanje naredita, kar bi pričakovali, `Alt` s povečanjem ali zmanjšanjem glasnosti pa se premika v manjših korakih. `Shift + Mute` skoči na naslednji izhod, kar je hiter način za preklapljanje med zvočniki in slušalkami. Tipka za utišanje mikrofona utiša mikrofon.

### Iz terminala

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy bluetooth status` | Ali je Bluetooth vklopljen in kaj je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapomnjen čez vnovične zagone |
| `omarchy bluetooth scan` | Poišči naprave v bližini |
| `omarchy bluetooth pair "AirPods Pro"` | Seznani, zaupaj in poveži napravo po imenu ali naslovu |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto kot gumbi na plošči |
| `omarchy audio output switch` | Skoči na naslednji izhod |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnost ali `+1` in `-1` za fine korake |
| `omarchy audio input mute` | Utišaj ali vklopi mikrofon |

Če zvok ali Bluetooth popolnoma prenehata delovati, glejte [odpravljanje težav](50-troubleshooting.md).

## Kazalniki

Majhna skupina na sredini je gradnik kazalnikov. To so znaki stanja za načine, ki ste jih vklopili: ne moti, nočna lučka, [opomnik](13-reminders.md) v čakalni vrsti, aktivno snemanje zaslona in ostani buden, poleg tega pa še opozorila, v večini tem rdeča, medtem ko sta vklopljena sudo brez gesla ali [prijava brez gesla](49-security.md#passwordless-login). Prižgejo se, ko je način aktiven, sicer pa se umaknejo s poti. Postavite kazalec tik poleg njih, kjer bi sedeli neaktivni, in ti se zatemjeno pojavijo, tako da lahko enega kliknete, da ga vklopite, ne da bi poznali njegovo bližnjično tipko. Klik na aktivnega ga znova izklopi. Še eden je le za stanje: oddaljena seja sveti rdeče, medtem ko je nekdo prek gliff povezan s to napravo. Sami načini so opisani v [preklopih](16-toggles-idle-screensaver.md).

Medtem ko [Omarchy Dictation](15-text-extraction-dictation.md) posluša, se v vrstici prikaže mikrofon. Kliknite ga, da ustavite snemanje in prilepite besedilo.

Če želite, da so vedno vidni, nastavite `alwaysShow` na `true` pri vnosu `omarchy.indicators` v [konfiguracijski datoteki](#the-config-file). In če vas zanimajo le nekateri od njih, tiste, ki jih želite, navedite v `items`: `["Dnd", "Reminder", "NightLight"]`. Gradnikov kazalnikov imate lahko več kot enega, tako da lahko različni odseki prikažejo različne podmnožice.

## Preurejanje vrstice

Za premikanje stvari vam ni treba odpreti konfiguracijske datoteke. To naredite z miško:

- **Premaknite vrstico.** Primite prazen del vrstice okoli sredine in ga povlecite proti drugemu robu zaslona in vrstica se premakne tja. Levo, desno, zgoraj ali spodaj deluje vse, vsak gradnik pa se prilagodi (navpične vrstice preidejo na kompaktne oblike samo z ikonami). Klik in pridržanje začneta isti vlek.
- **Spremenite njeno ozadje.** Z dvoklikom z levim gumbom na isti prazen prostor preklapljate ozadje vrstice iz prozornega v stekleno v neprozorno.
- **Premaknite gradnik.** Kateri koli gradnik povlecite, da ga preuredite ali vržete v drug odsek. Drugi gradniki se razmaknejo, da naredijo prostor, kjer bo pristal.

Sredina vrstice je škatla: kar koli je v njej, ostane na sredini kot ena skupina, gradniki na obeh straneh pa visijo z njenih robov. Medtem ko vlečete gradnik, se škatla prikaže kot obris ali kot črta čez vrstico, ko je prazna, spustite pa lahko vanjo ali poleg nje. Ko bi spust pristal v škatli, škatla zraste, da sprejme gradnik.

Gradnik, ki ga želite imeti pri roki, a ne vedno na pogled, lahko gre v predal vrstice: povlecite ga na vrstico in predal se odpre, da ga sprejme. Tam sedi za ikonami aplikacij, prikaže se, kadar koli se prikaže predal, in ohranja svoj predal odprt, medtem ko je njegova plošča odprta. Povlecite ga nazaj na vrstico, da ga vrnete.

Če raje izbirate iz menija, ima _Appearance > Menu Bar_ položaj, _Background_ pa izbere, kako se vrstica nariše: _Opaque_, _Glassy_ (prozorno, s tem, kar je za njim, zamegljenim) ali _Clear_.

Iste stvari imajo ukaze, kar želite za postavitev [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Če želite gradnik v celoti dodati ali odstraniti, uporabite ukaze za vtičnike. `omarchy plugin list` izpiše vsak gradnik, ki ga lupina pozna, z njegovim id, nato pa:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Opravilna vrstica ali menijska vrstica

Vgrajeni so še trije gradniki, privzeto izklopljeni, za vrstico, ki deluje kot tista na računalniku, s katerega ste prišli. Prikazujejo se v vrstici zgoraj ali spodaj.

| Gradnik | Kaj je | Vklopite ga |
| --- | --- | --- |
| Seznam oken | Okna delovnega prostora po ikoni in naslovu. Kliknite eno, da ga osredotočite ali da minimizirate tisto, v katerem ste; srednji klik ga zapre | `omarchy plugin enable omarchy.window-list` |
| Menijska vrstica | Meniji za aplikacijo, v kateri ste, in njena okna ter eden za sistem, ko meni Omarchy ni v vrstici | `omarchy plugin enable omarchy.menu-bar` |
| Naslov zaslona | Različica Omarchy in prosti pomnilnik | `omarchy plugin enable omarchy.screen-title` |

Seznam oken in menijska vrstica tudi vrneta minimizirana okna. Brez enega od njiju se medtem, ko je okno minimizirano, prikaže dok, ki je izklopljen.

Meni Omarchy lahko poleg svojega logotipa nosi besedo, kot je Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skrivanje vrstice

`Super + Shift + Space` vrstico izklopi in znova vklopi. Plošče in bližnjične tipke še naprej delujejo, le piksele dobite nazaj. Je tudi v meniju pod _Appearance > Menu Bar > Hide_.

## Konfiguracijska datoteka

Vse to je shranjeno v `~/.config/omarchy/shell.json` pod ključem `bar`. Tu je okrajšana različica:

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

Vsak gradnik je en vnos v eni od petih tabel postavitve, njegove nastavitve pa sedijo neposredno na tem vnosu. Ni ločene datoteke z nastavitvami in ni podobjekta `config`. `format`, `formatAlt` (na kar preklopi desni klik) in `verticalFormat` ure vsi živijo prav tam na `{ "id": "omarchy.clock" }`.

`center` je škatla na sredini vrstice: vse v njej je na zaslonu centrirano kot ena skupina. `centerBegin` in `centerEnd` visita z obeh strani škatle, zato ura ostane točno na sredini, tudi ko vreme in značka za posodobitev prihajata in odhajata. V `center` dajte več kot en gradnik in centrirani bodo skupaj; pustite ga praznega in `centerBegin` ter `centerEnd` se srečata na sredini vrstice.

Eno pravilo, ki si ga je vredno zapomniti: **ko imate svoj `shell.json`, šteje ta**. Dokler ničesar ne prilagodite, lupina bere privzeto datoteko Omarchy. V trenutku, ko povlečete gradnik, zaženete `omarchy bar` ali datoteko uredite sami, je vaša. Omarchy svojih privzetih vrednosti ne združuje v vašo datoteko, tako da se novi privzeti gradniki v prihodnjih izdajah Omarchy ne bodo samodejno pojavili v vaši vrstici. `omarchy bar defaults` vrne dobavljeno postavitev, kadar koli želite čist začetek.

Ista datoteka na najvišji ravni, zunaj ključa `bar`, hrani tudi vaše čase nedejavnosti. Glejte [nedejavnost](16-toggles-idle-screensaver.md#idle).
