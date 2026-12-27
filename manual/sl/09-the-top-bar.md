# Zgornja vrstica

Trak vzdolž vrha vašega zaslona je zgornja vrstica. Prikazuje vaše delovne prostore, uro ter stanje zvoka, omrežja, baterije in ostalega, vsaka ikona na njej pa odpre ploščo, na kateri te stvari spreminjate. Je edini del namizja, ki je vedno na zaslonu, zato se splača vedeti, kaj počnejo vsi ti majhni glifi.

Zgornja vrstica je del lupine Omarchy, enega samega programa, ki riše tudi meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Zato se popolnoma ujema z vsem ostalim in zato se plošča odpre takoj, namesto da bi se zagnala nova aplikacija.

## Kaj je na njej privzeto

Zgornja vrstica ima tri razdelke:

- **Levo:** logotip Omarchy (ki odpre meni Omarchy) in kazalniki delovnih prostorov.
- **Sredina:** [kazalniki](#indicators) stanja, ura, Elsewhen (svetovna ura), vreme in značka za posodobitev Omarchy.
- **Desno:** sistemski pladenj (ikone zagnanih aplikacij), postavitev tipkovnice, agenti, bluetooth, zvok, omrežje, zaslon in napajanje.

![Leva stran zgornje vrstice: logotip Omarchy in številke delovnih prostorov](images/top-bar-left.webp)
![Sredina zgornje vrstice: kazalniki stanja, ura, svetovna ura in vreme](images/top-bar-center.webp)

![Desna stran zgornje vrstice: pladenj, nato agenti, bluetooth, zvok, zaslon, omrežje in napajanje](images/top-bar-right.webp)

Nekaj od teh se prikaže le, ko imajo kaj povedati:

- Postavitev tipkovnice se prikaže le, če ste nastavili več kot eno postavitev ali način vnosa.
- Značka za posodobitev se prikaže le, ko čaka posodobitev Omarchy.
- Pripomoček za kamero se prikaže na desni, medtem ko je vaša spletna kamera v uporabi, z gamo, kontrastom in nasičenostjo za njeno sliko.
- Pripomoček Shure MV7+ se prikaže na desni, medtem ko je ta mikrofon priklopljen.

## Klikanje naokoli

Skoraj vsak pripomoček nekaj naredi ob levem, desnem in srednjem kliku, več pa se jih odzove tudi na drsenje. To je del, ki ga ljudje spregledajo: za desnim in srednjim gumbom se skriva veliko dobrih stvari.

| Pripomoček | Levo | Desno | Srednje / drsenje |
| --- | --- | --- | --- |
| Meni | Meni Omarchy | Nov terminal | — |
| Delovni prostori | Osredotoči ta delovni prostor na tem zaslonu | — | Drsenje: naslednji/prejšnji delovni prostor |
| Ura | Pojavno okno koledarja | Preklopi obliko oznake | Srednje: izbirnik časovnega pasu |
| Svetovna ura | Plošča svetovne ure | Osveži | Srednje: osveži |
| Vreme | Pojavno okno z napovedjo | Celotno vreme kot obvestilo | Srednje: osveži |
| Zvok | Plošča za zvok | Utišaj | Srednje: plošča · drsenje: glasnost |
| Mikrofon | Utišaj mikrofon | — | Srednje: plošča za zvok · drsenje: vhodna glasnost |
| Omrežje | Plošča za omrežje | — | — |
| Bluetooth | Plošča za Bluetooth | Preklopi radio | — |
| Zaslon | Plošča za zaslon | — | Drsenje: svetlost |
| Napajanje | Plošča za napajanje | Preklopi odstotek baterije | — |
| Predstavnost | Predvajaj/premor | Pojavno okno z naslovnico | Srednje: naslednje · drsenje: prejšnje/naslednje |
| Agenti | Plošča agentov | Zaženi svojega agenta | Srednje: osveži porabo |
| Pladenj | Zadrži kazalec, da razkriješ predal | Z desno klikni ševron za upravljanje | — |
| Posodobitev Omarchy | Zaženi posodobitev | — | — |

Vse v tej tabeli ni na vaši zgornji vrstici takoj po namestitvi. Pripomoček za predstavnost (kaj se trenutno predvaja, z drsečo skladbo in izvajalcem) in pripomoček za mikrofon sta oba vgrajena, a privzeto izklopljena. Dodajte ju, če ju želite, kot je opisano pod [preurejanje vrstice](#rearranging-the-bar).

## Plošče

Klik na ikono v zgornji vrstici odpre ploščo, ki je pravo pojavno okno z drsniki, seznami in krmarjenjem s tipkovnico, ne le namig. Vsaka ima tudi bližnjico, tako da vam nikoli ni treba meriti v 16-pikselni glif:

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

Bluetooth, zvok, zaslon in napajanje so tudi v meniju Omarchy pod _Nastavitev > Strojna oprema_, Wi-Fi pa pod _Nastavitev > Omrežje_, vsak toliko časa, kolikor je njegova ikona v vrstici.

Plošče niso le prikazi. Na njih dejansko naredite stvar:

- **Zvok** ima glavni drsnik za glasnost, izbirnik izhodne naprave in mešalnik za posamezne aplikacije, tako da lahko znižate glasnost tistega enega zavihka brskalnika, ne da bi se dotaknili vsega ostalega.
- **Omrežje** išče Wi-Fi, prikazuje moč signala, se povezuje in vam omogoča izbiro ponudnika DNS.
- **Bluetooth** navede vaše naprave s povezovanjem/prekinjanjem in ravnmi baterije. Seznanjanje nove naprave je opisano pod [zvok in Bluetooth](#sound-and-bluetooth).
- **Napajanje** prikazuje napolnjenost, velikost in zdravje vaše baterije ter koliko baterije je porabilo zadnje spanje. Grafično prikazuje zadnjih 24 ur ravni baterije in časa na napajanju (zadržite kazalec nad uro, da vidite, koliko je porabila) skupaj s časom prižganega zaslona. Omejuje tudi polnjenje, da varuje baterijo (z enkratnim dopolnjevanjem do 100 % za čase, ko potujete), in preklaplja profile napajanja (zapomni si ločeno izbiro za baterijo in AC).
- **Zaslon** prikazuje en zaslon naenkrat z njegovo svetlostjo, velikostjo besedila, merilom, ločljivostjo in hitrostjo osveževanja. Pri več kot enem zaslonu zemljevid spodaj prikazuje vse v njihovih relativnih velikostih: povlecite enega zraven drugega, da jih razporedite, z desno tipko kliknite enega, da ga zavrtite, ali preklopite celotno postavitev med Razširi in Zrcali. Za več glejte [zasloni](34-monitors.md).
- **Ura** odpre mesečno mrežo s številkami tednov ISO in pomikanjem po mesecih.
- **Svetovna ura** hrani vrstico za vsako mesto z njegovim vremenom in potekom njegovega dneva. Iskanje najde tudi kraje, ne le časovne pasove, tako da je Fort Lauderdale Fort Lauderdale in ne New York. Če vrstica na vrhu imenuje napačno mesto, jo kliknite in povejte, kje ste. Izberite kraj v drugem časovnem pasu in sistemska ura se premakne tja tudi, kar pride prav, ko potujete. Zadržite kazalec nad mestom in kliknite gumb z osebo, da poveste, kdo tam živi: navadna imena ali ročaji GitHub z `@`, da pripeljete tudi njihove obraze.

Vsaka plošča sprejema tipkovnico enako kot miško: puščice premikajo, `Return` aktivira, `Tab` stopi na sosednjo ploščo in `Esc` zapre.

`Super + Ctrl + 1-9` šteje plošče od leve proti desni v desnem razdelku in preskoči pladenj, saj ta nima svoje plošče. Številka se torej ujema z ikono, na katero bi pokazali.

### Tailscale in Dropbox

Še dva pripomočka se prikažeta v zgornji vrstici šele, ko iz _Namesti > Storitev_ namestite ustrezno storitev, in oba naredita več kot le poročata o stanju. Za same storitve glejte [komercialne aplikacije in storitve](22-commercial-apps-services.md).

Plošča **Tailscale** povezuje in prekinja vaše omrežje tailnet (zasebno omrežje, ki ga Tailscale naredi iz vaših naprav), preklaplja med računi in izbere izhodno vozlišče, napravo, skozi katero zapusti vaš internetni promet (na tem seznamu se prikažejo tako vaše naprave kot regije Mullvad).

Prebrska tudi vaše naprave. Ko je ena izbrana, `s` pošlje datoteke nanjo prek Taildrop, prenosa datotek Tailscale, kar je najhitrejši način, da datoteko premaknete v telefon ali drug prenosnik. `c` kopira IP naprave, `n` njeno ime in `d` njeno polno ime DNS. Na vsaki vrstici naprave je tudi gumb za pošiljanje, če raje klikate. Isto iz terminala je `omarchy tailscale send <machine> [file...]`. Za več glejte [omrežno povezovanje](36-networking.md).

Plošča **Dropbox** skrbi za prijavo, prikazuje, koliko prostora za shranjevanje ste porabili, in navede nedavno sinhronizirane datoteke.

Odstranitev katere koli storitve njen pripomoček spet odstrani iz zgornje vrstice.

## Zvok in Bluetooth

Dve plošči pokrivata vse o tem, kaj slišite in kaj sliši vas: zvok na `Super + Ctrl + A` in Bluetooth na `Super + Ctrl + B`. Obe se odpreta tudi z njunih ikon v zgornji vrstici.

### Povezovanje slušalk, zvočnikov, mišk in tipkovnic Bluetooth

1. Napravo postavite v način seznanjanja. To je običajno dolg pritisk na njen gumb za vklop ali Bluetooth, dokler lučka ne začne utripati.
2. Odprite ploščo Bluetooth s `Super + Ctrl + B`. Išče takoj, ko se odpre. Če je Bluetooth izklopljen, ga najprej vklopite na plošči.
3. Napravo poiščite pod _RAZPOLOŽLJIVO_ in pritisnite _Seznani_.

To je to. Naprava se premakne gor v _POVEZANO_ in od takrat se sama znova poveže, ko je vklopljena v bližini. Med odsotnostjo ostane na plošči pod _SEZNANJENO_, kjer jo lahko ročno _Povežete_, jo _Prekinete_ ali jo _Pozabite_, da začnete znova.

Če zvok po povezavi slušalk še vedno prihaja iz prenosnika, jih izberite kot izhod na plošči za zvok.

### Izbira, od kod zvok prihaja in kam gre

Plošča za zvok ima tri dele:

- _IZHOD_ ima glasnost in vsak kraj, kamor lahko gre zvok: zvočniki prenosnika, slušalke, zaslon prek HDMI, zvočnik Bluetooth. Kliknite enega, da tja pošljete vse, tudi to, kar se že predvaja. AirPods z odpravljanjem hrupa tu prikazujejo tudi svojo baterijo in tri načine poslušanja: _Brezšumno_ izključi svet, _Prilagodljivo_ se mu prilagodi in _Prosojno_ ga spusti noter.
- _VHOD_ naredi isto za mikrofone.
- _VIRI_ navede vsako aplikacijo, ki trenutno ustvarja zvok, z lastno glasnostjo, tako da lahko znižate glasnost enega zavihka brskalnika ali igre, ne da bi se dotaknili ostalega. Prikaže se le, medtem ko se nekaj predvaja.

Na tipkovnici tipke za glasnost in utišanje naredijo, kar bi pričakovali, `Alt` z glasnostjo gor ali dol pa se premika v finejših korakih. `Shift + Mute` skoči na naslednji izhod, kar je hiter način za preklop med zvočniki in slušalkami. Tipka za utišanje mikrofona utiša mikrofon.

### Iz terminala

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy bluetooth status` | Ali je Bluetooth vklopljen in kaj je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, ki si ga zapomni prek ponovnih zagonov |
| `omarchy bluetooth scan` | Poišči naprave v bližini |
| `omarchy bluetooth pair "AirPods Pro"` | Seznani, zaupaj in poveži napravo po imenu ali naslovu |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto kot gumbi na plošči |
| `omarchy audio output switch` | Skoči na naslednji izhod |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnost ali `+1` in `-1` za fine korake |
| `omarchy audio input mute` | Utišaj ali vklopi mikrofon |

Če zvok ali Bluetooth povsem preneha delovati, glejte [odpravljanje težav](50-troubleshooting.md).

## Kazalniki

Majhna gruča v sredini je pripomoček kazalnikov. To so glifi stanja za načine, ki ste jih vklopili: ne moti, nočna svetloba, [opomnik](13-reminders.md) v čakalni vrsti, aktivno snemanje zaslona in ostani buden, poleg tega pa rdeča opozorila, medtem ko je vklopen sudo brez gesla ali [prijava brez gesla](49-security.md#passwordless-login). Prižgejo se, ko je način aktiven, sicer pa se umaknejo s poti. Zadržite kazalec tik ob njih, kjer bi sedeli neaktivni, in ti zbledijo noter zatemnjeni, tako da lahko enega kliknete, da ga vklopite, ne da bi poznali njegovo bližnjico. Klik na aktivnega ga spet izklopi. Še eden je le za stanje: oddaljena seja zasveti rdeče, medtem ko je nekdo povezan s to napravo prek gliff. Sami načini so opisani v [preklopi](16-toggles-idle-screensaver.md).

Medtem ko [Omarchy Dictation](15-text-extraction-dictation.md) posluša, se v vrstici prikaže mikrofon. Kliknite ga, da ustavite snemanje in prilepite besedilo.

Če želite, da so vedno vidni, nastavite `alwaysShow` na `true` pri vnosu `omarchy.indicators` v [konfiguracijska datoteka](#the-config-file). Če vas zanimajo le nekateri od njih, tiste, ki jih želite, navedite v `items`: `["Dnd", "Reminder", "NightLight"]`. Imate lahko več kot en pripomoček kazalnikov, tako da različni razdelki prikazujejo različne podmnožice.

## Preurejanje vrstice

Za premikanje stvari vam ni treba odpreti konfiguracijske datoteke. Naredite to z miško:

- **Premaknite vrstico.** Primite prazen del vrstice okoli sredine in ga povlecite proti drugemu robu zaslona, in vrstica se premakne tja. Levo, desno, zgoraj ali spodaj, vse deluje, vsak pripomoček pa se prilagodi (navpične vrstice se vrnejo na kompaktne oblike le z ikonami). Klik in držanje začne isti povlek.
- **Spremenite njeno ozadje.** Z levim dvoklikom na isti prazen prostor krožite med ozadji vrstice od čistega do steklenega do neprosojnega.
- **Premaknite pripomoček.** Povlecite kateri koli pripomoček, da ga preuredite ali vržete v drug razdelek. Ostali pripomočki se razmaknejo, da naredijo prostor, kjer bo pristal.

Sredina vrstice je škatla: kar je v njej, ostane osredotočeno kot ena skupina, pripomočki na obeh straneh pa visijo z njenih robov. Medtem ko vlečete pripomoček, se škatla prikaže kot obris ali kot črta čez vrstico, ko je prazna, in lahko spustite vanjo ali ob njo. Ko bi spust pristal v škatli, škatla zraste, da pripomoček sprejme.

Pripomoček, ki ga želite imeti pri roki, a ne vedno na očeh, lahko gre v predal pladnja: povlecite ga na pladenj in predal se odpre, da ga sprejme. Tam sedi za ikonami aplikacij, prikaže se, kadar koli se prikaže predal, in drži svoj predal odprt, medtem ko je njegova plošča odprta. Povlecite ga nazaj ven v vrstico, da ga vrnete nazaj.

Če raje izbirate iz menija, ima _Videz > Vrstica menija_ položaj, _Ozadje_ pa izbere, kako se vrstica riše: _Neprosojno_, _Stekleno_ (prosojno, s tem, kar je za njim, zamegljenim) ali _Čisto_.

Iste stvari imajo ukaze, kar je tisto, kar želite za namestitev [dotfiles](44-dotfiles.md):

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

### Opravilna vrstica ali vrstica menija

Še trije pripomočki so vgrajeni in privzeto izklopljeni, za vrstico, ki deluje kot tista na računalniku, s katerega ste prišli. Prikazujejo se na vrstici vzdolž vrha ali dna.

| Pripomoček | Kaj je | Vklopite ga z |
| --- | --- | --- |
| Seznam oken | Okna delovnega prostora po ikoni in naslovu. Kliknite eno, da ga osredotočite ali da minimizirate tisto, v katerem ste; srednji klik ga zapre | `omarchy plugin enable omarchy.window-list` |
| Vrstica menija | Meniji za aplikacijo, v kateri ste, in njena okna ter eden za sistem, ko meni Omarchy ni v vrstici | `omarchy plugin enable omarchy.menu-bar` |
| Naslov zaslona | Različica Omarchy in prosti pomnilnik | `omarchy plugin enable omarchy.screen-title` |

Seznam oken in vrstica menija pripeljeta nazaj tudi minimizirana okna. Brez enega od obeh dok, ki je izklopljen, pride ven, medtem ko je okno minimizirano.

Meni Omarchy lahko ob svojem logotipu nosi besedo, na primer Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skrivanje vrstice

`Super + Shift + Space` preklopi vrstico izklop in nazaj vklop. Plošče in bližnjice še naprej delujejo, le piksle dobite nazaj. Je tudi v meniju pod _Videz > Vrstica menija > Skrij_.

## Konfiguracijska datoteka

Vse je shranjeno v `~/.config/omarchy/shell.json` pod ključem `bar`. Tu je okrajšana različica:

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

Vsak pripomoček je en vnos v enem od petih polj postavitve, njegove nastavitve pa sedijo neposredno na tem vnosu. Ni ločene datoteke z nastavitvami in ni podpredmeta `config`. `format`, `formatAlt` (na kar preklopi desni klik) in `verticalFormat` ure živijo kar tam na `{ "id": "omarchy.clock" }`.

`center` je škatla v sredini vrstice: vse v njej je osredotočeno na zaslonu kot ena skupina. `centerBegin` in `centerEnd` visita z obeh strani škatle, zato ura ostane mrtvo v sredini, medtem ko vreme in značka za posodobitev prihajata in odhajata. V `center` postavite več kot en pripomoček in osredotočeni so skupaj; pustite ga praznega in `centerBegin` in `centerEnd` se srečata v sredini vrstice.

Eno pravilo, ki si ga je vredno zapomniti: **ko imate svoj `shell.json`, šteje ta**. Dokler ničesar ne prilagodite, lupina bere privzeto datoteko Omarchy. V trenutku, ko povlečete pripomoček, zaženete `omarchy bar` ali datoteko uredite sami, je vaša. Omarchy svojih privzetih vrednosti ne zlije v vašo datoteko, zato se novi privzeti pripomočki v prihodnjih izdajah Omarchy ne bodo samodejno prikazali v vaši vrstici. `omarchy bar defaults` vrne privzeto postavitev, kadar koli želite čist začetek.

Ista datoteka na najvišji ravni, zunaj ključa `bar`, hrani tudi vaše čase mirovanja. Glejte [mirovanje](16-toggles-idle-screensaver.md#idle).
