# Zgornja vrstica

Pas vzdolž vrha zaslona je zgornja vrstica. Prikazuje tvoje delovne prostore, uro ter stanje zvoka, omrežja, baterije in ostalega, vsaka ikona na njej pa odpre ploščo, na kateri te stvari spreminjaš. Je edini del namizja, ki je vedno na zaslonu, zato se splača vedeti, kaj počnejo vsi ti mali glifi.

Zgornja vrstica je del lupine Omarchy, enega samega programa, ki riše tudi meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Zato se popolnoma ujema z vsem ostalim in zato se plošča odpre takoj, namesto da bi se zagnala nova aplikacija.

## Kaj je na njej privzeto

Zgornja vrstica ima tri odseke:

- **Levo:** logotip Omarchy (ki odpre meni Omarchy) in kazalniki delovnih prostorov.
- **Sredina:** [kazalniki](#indicators) stanja, ura, Elsewhen (svetovna ura), vreme in značka za posodobitev Omarchy.
- **Desno:** sistemski pladenj (ikone zagnanih aplikacij), postavitev tipkovnice, agenti, bluetooth, zvok, omrežje, zaslon in napajanje.

![Leva stran zgornje vrstice: logotip Omarchy in številke delovnih prostorov](images/top-bar-left.webp)
![Sredina zgornje vrstice: kazalniki stanja, ura, svetovna ura in vreme](images/top-bar-center.webp)

![Desna stran zgornje vrstice: pladenj, nato agenti, bluetooth, zvok, zaslon, omrežje in napajanje](images/top-bar-right.webp)

Nekaj od teh se prikaže le, ko imajo kaj povedati:

- Postavitev tipkovnice se prikaže le, če imaš nastavljenih več kot eno postavitev ali način vnosa.
- Značka za posodobitev se prikaže le, ko čaka posodobitev Omarchy.
- Na desni se prikaže pripomoček za kamero, medtem ko je tvoja spletna kamera v uporabi, z gamo, kontrastom in nasičenostjo za njeno sliko.
- Na desni se prikaže pripomoček Shure MV7+, medtem ko je ta mikrofon priklopljen.

## Klikanje naokrog

Skoraj vsak pripomoček nekaj naredi ob levem, desnem in srednjem kliku, več pa se jih odzove tudi na drsenje. To je del, ki ga ljudje spregledajo: desni in srednji gumb sta tista, kjer se skriva veliko dobrih stvari.

| Pripomoček | Levo | Desno | Sredina / drsenje |
| --- | --- | --- | --- |
| Meni | Meni Omarchy | Nov terminal | — |
| Delovni prostori | Osredotoči ta delovni prostor na tem monitorju | — | Drsenje: naslednji/prejšnji delovni prostor |
| Ura | Pojavno okno koledarja | Kroži med oblikami oznake | Sredina: izbirnik časovnega pasu |
| Svetovna ura | Plošča svetovne ure | Osveži | Sredina: osveži |
| Vreme | Pojavno okno napovedi | Celotno vreme kot obvestilo | Sredina: osveži |
| Zvok | Plošča za zvok | Utišaj | Sredina: plošča · drsenje: glasnost |
| Mikrofon | Utišaj mikrofon | — | Sredina: plošča za zvok · drsenje: vhodna glasnost |
| Omrežje | Plošča za omrežje | — | — |
| Bluetooth | Plošča za Bluetooth | Preklopi radio | — |
| Zaslon | Plošča za zaslon | — | Drsenje: svetlost |
| Napajanje | Plošča za napajanje | Preklopi odstotek baterije | — |
| Predstavnost | Predvajaj/premor | Pojavno okno naslovnice | Sredina: naprej · drsenje: prejšnje/naslednje |
| Agenti | Plošča agentov | Zaženi svojega agenta | Sredina: osveži porabo |
| Pladenj | Zadrži miško za razkritje predala | Desno na puščici za upravljanje | — |
| Posodobitev Omarchy | Zaženi posodobitev | — | — |

Vse v tej tabeli ni privzeto na tvoji zgornji vrstici. Pripomoček za predstavnost (kaj se trenutno predvaja, z drsečim naslovom skladbe in izvajalcem) in pripomoček za mikrofon sta oba vgrajena, a privzeto izklopljena. Dodaj ju, če ju želiš, kot je opisano pod [preurejanjem vrstice](#rearranging-the-bar).

## Plošče

Klik ikone na zgornji vrstici odpre ploščo, ki je pravo pojavno okno z drsniki, seznami in navigacijo s tipkovnico, ne le namig. Vsaka ima tudi bližnjično tipko, tako da ti nikoli ni treba meriti v 16-pikselski glif:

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
| `Super + Ctrl + 1-9` | Preklopi n-to ploščo v desnem odseku |

Plošče niso le prikazi. Na njih dejansko opraviš stvar:

- **Zvok** ima glavni drsnik za glasnost, izbirnik izhodne naprave in mešalnik za posamezne aplikacije, tako da lahko utišaš tisti en zavihek brskalnika, ne da bi se dotaknil vsega ostalega.
- **Omrežje** išče Wi-Fi, prikazuje moč signala, se povezuje in ti omogoča izbiro ponudnika DNS.
- **Bluetooth** navede tvoje naprave s povezovanjem/prekinjanjem in ravnmi baterije. Seznanjanje nove naprave je obravnavano pod [zvok in Bluetooth](#sound-and-bluetooth).
- **Napajanje** prikazuje napolnjenost, velikost in zdravje tvoje baterije ter koliko baterije je porabil zadnji spanec. Grafično prikaže zadnjih 24 ur ravni baterije in časa na napajanju (zadrži miško nad uro, da vidiš, kaj je porabila) skupaj s tvojim časom, ko je bil zaslon vklopljen. Prav tako omejuje polnjenje, da varčuje z baterijo (z enkratnim dopolnjevanjem do 100 % za čase, ko potuješ), in preklaplja profile napajanja (zapomni si ločeno izbiro za baterijo in AC).
- **Zaslon** prikaže po en zaslon naenkrat z njegovo svetlostjo, velikostjo besedila, merilom, ločljivostjo in hitrostjo osveževanja. Pri več kot enem zaslonu zemljevid spodaj prikaže vse v njihovih relativnih velikostih: povleci enega poleg drugega, da jih razporediš, z desnim klikom enega zavrti ali preklopi celotno postavitev med Extend in Mirror. Za več glej [monitorji](34-monitors.md).
- **Ura** odpre mesečno mrežo s številkami tednov ISO in pomikanjem po mesecih.
- **Svetovna ura** drži vrstico za vsako mesto z njegovim vremenom in potekom njegovega dne. Iskanje najde tudi manjše kraje, ne le časovnih pasov, tako da je Fort Lauderdale Fort Lauderdale in ne New York. Če vrstica na vrhu imenuje napačno mesto, klikni nanjo in povej, kje si. Izberi kraj v drugem časovnem pasu in sistemska ura se premakne tja tudi sama, kar pride prav, ko potuješ. Zadrži miško nad mestom in klikni gumb osebe, da poveš, kdo tam živi: navadna imena ali uporabniška imena `@` GitHub, da pripelješ tudi njihove obraze.

Vsaka plošča sprejme tipkovnico poleg miške: puščice premikajo, `Return` aktivira, `Tab` stopi na sosednjo ploščo in `Esc` zapre.

`Super + Ctrl + 1-9` šteje plošče od leve proti desni v desnem odseku in preskoči pladenj, saj ta nima svoje plošče. Številka se tako ujema z ikono, na katero bi pokazal.

### Tailscale in Dropbox

Še dva pripomočka se pojavita na zgornji vrstici šele, ko iz _Install > Service_ namestiš ustrezno storitev, in oba počneta več kot le poročata o stanju. Same storitve glej v [komercialne aplikacije in storitve](22-commercial-apps-services.md).

Plošča **Tailscale** povezuje in prekinja tvoj tailnet (zasebno omrežje, ki ga Tailscale ustvari iz tvojih naprav), preklaplja med računi in izbere izhodno vozlišče, napravo, skozi katero tvoj internetni promet zapusti omrežje (na tem seznamu se prikažejo tako tvoje lastne naprave kot regije Mullvad).

Prebrska tudi tvoje naprave. Ko je ena izbrana, `s` pošlje datoteke nanjo prek Taildrop, prenosa datotek Tailscale, kar je najhitrejši način, da datoteko premakneš na svoj telefon ali drug prenosnik. `c` kopira IP naprave, `n` njeno ime in `d` njeno polno ime DNS. Na vsaki vrstici naprave je tudi gumb za pošiljanje, če raje klikneš. Enako iz terminala je `omarchy tailscale send <machine> [file...]`. Za več glej [omreževanje](36-networking.md).

Plošča **Dropbox** ureja prijavo, prikaže, koliko prostora za shranjevanje si porabil, in navede nedavno sinhronizirane datoteke.

Odstranitev katere koli storitve odstrani njen pripomoček z zgornje vrstice.

## Zvok in Bluetooth

Dve plošči pokrivata vse o tem, kaj slišiš in kaj sliši tebe: Zvok na `Super + Ctrl + A` in Bluetooth na `Super + Ctrl + B`. Obe se odpreta tudi z njunih ikon v zgornji vrstici.

### Povezovanje slušalk, zvočnikov, mišk in tipkovnic Bluetooth

1. Napravo postavi v način seznanjanja. To je običajno dolg pritisk na njen gumb za vklop ali Bluetooth, dokler lučka ne začne utripati.
2. Odpri ploščo Bluetooth s `Super + Ctrl + B`. Pregleduje takoj, ko se odpre. Če je Bluetooth izklopljen, ga najprej vklopi na plošči.
3. Napravo najdi pod _AVAILABLE_ in pritisni _Pair_.

To je to. Naprava se premakne navzgor v _CONNECTED_ in odslej se sama znova poveže, ko je vklopljena v bližini. Med odsotnostjo ostane na plošči pod _PAIRED_, kjer jo lahko ročno _Connect_, jo _Disconnect_ ali jo _Forget_, da začneš znova.

Če zvok po povezavi slušalk še naprej prihaja iz prenosnika, jih izberi kot izhod na plošči za zvok.

### Izbira, od kod prihaja zvok in kam gre

Plošča za zvok ima tri dele:

- _OUTPUT_ ima glasnost in vsak kraj, kamor lahko gre zvok: zvočnike prenosnika, slušalke, monitor prek HDMI, zvočnik Bluetooth. Klikni enega, da tja pošlješ vse, vključno s tem, kar se že predvaja.
- _INPUT_ naredi enako za mikrofone.
- _SOURCES_ navede vsako aplikacijo, ki trenutno proizvaja zvok, z lastno glasnostjo, tako da lahko utišaš en zavihek brskalnika ali igro, ne da bi se dotaknil ostalega. Prikaže se le, medtem ko se kaj predvaja.

Na tipkovnici tipke za glasnost in utišanje počnejo, kar pričakuješ, `Alt` z glasnostjo gor ali dol pa se premika v finejših korakih. `Shift + Mute` skoči na naslednji izhod, kar je hiter način za preklop med zvočniki in slušalkami. Tipka za utišanje mikrofona utiša mikrofon.

### Iz terminala

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy bluetooth status` | Ali je Bluetooth vklopljen in kaj je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, ki si zapomni stanje med ponovnimi zagoni |
| `omarchy bluetooth scan` | Poišči bližnje naprave |
| `omarchy bluetooth pair "AirPods Pro"` | Seznani, zaupaj in poveži napravo po imenu ali naslovu |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Enako kot gumbi na plošči |
| `omarchy audio output switch` | Skoči na naslednji izhod |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnost ali `+1` in `-1` za fine korake |
| `omarchy audio input mute` | Utišaj ali vklopi mikrofon |

Če zvok ali Bluetooth popolnoma preneha delovati, glej [odpravljanje težav](50-troubleshooting.md).

## Kazalniki

Mali skupek v sredini je pripomoček kazalnikov. To so statusni glifi za načine, ki si jih vklopil: ne moti, nočna svetloba, čakajoči [opomnik](13-reminders.md), aktivno snemanje zaslona in budnost, poleg tega pa rdeča opozorila, medtem ko je vklopljen sudo brez gesla ali [prijava brez gesla](49-security.md#passwordless-login). Zasvetijo, ko je način aktiven, sicer pa ostanejo v ozadju. Zadrži miško tik ob njih, kjer bi sedeli neaktivni, in ti zbledijo prižgani zatemnjeno, tako da lahko klikneš enega in ga vklopiš, ne da bi poznal njegovo bližnjično tipko. Klik aktivnega ga znova izklopi. Še eden je le za status: oddaljena seja sveti rdeče, medtem ko je nekdo povezan s to napravo prek gliff. Sami načini so obravnavani v [preklopih](16-toggles-idle-screensaver.md).

Če želiš, da so vedno vidni, nastavi `alwaysShow` na `true` pri vnosu `omarchy.indicators` v [konfiguracijski datoteki](#the-config-file). In če te zanimajo le nekateri od njih, navedi želene v `items`: `["Dnd", "Reminder", "NightLight"]`. Lahko imaš več kot en pripomoček kazalnikov, tako da lahko različni odseki prikažejo različne podnabore.

## Preurejanje vrstice

Za premikanje stvari ti ni treba odpreti konfiguracijske datoteke. To narediš z miško:

- **Premakni vrstico.** Primi prazen predel vrstice okoli sredine in ga povleci proti drugemu robu zaslona, in vrstica se premakne tja. Levo, desno, zgoraj ali spodaj – vse deluje, vsak pripomoček pa se prilagodi (navpične vrstice preidejo na kompaktne oblike le z ikonami). Klik in držanje začne enak vlek.
- **Spremeni njeno ozadje.** Dvoklik z levim gumbom na istem praznem prostoru kroži ozadje vrstice od prosojnega do steklenega do neprozornega.
- **Premakni pripomoček.** Povleci kateri koli pripomoček, da ga preurediš ali vržeš v drug odsek. Drugi pripomočki se razmaknejo, da naredijo prostor, kjer bo pristal.

Sredina vrstice je škatla: kar je v njej, ostane centrirano kot ena skupina, pripomočki na obeh straneh pa visijo z njenih robov. Medtem ko vlečeš pripomoček, se škatla prikaže kot obris ali kot črta čez vrstico, ko je prazna, in lahko spustiš vanjo ali ob njo. Ko bi spust pristal v škatli, škatla zraste, da pripomoček sprejme.

Pripomoček, ki ga želiš imeti pri roki, ne pa vedno na očeh, lahko gre v predal pladnja: povleci ga na pladenj in predal se odpre, da ga sprejme. Tam sedi za ikonami aplikacij, prikaže se, kadar koli se prikaže predal, in ohrani svoj predal odprt, medtem ko je njegova plošča odprta. Povleci ga nazaj na vrstico, da ga vrneš.

Če raje izbereš iz menija, ima _Appearance > Menu Bar_ položaj, _Bar Background_ pa izbere, kako se vrstica nariše: _Opaque Bar_, _Glassy Bar_ (prosojna, s tem, kar je za njo, zamegljenim) ali _Clear Bar_.

Iste stvari imajo ukaze, kar je tisto, kar želiš za postavitev [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Za popolno dodajanje ali odstranjevanje pripomočka uporabi ukaze vtičnikov. `omarchy plugin list` izpiše vsak pripomoček, ki ga lupina pozna, z njegovim id, nato pa:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Skrivanje vrstice

`Super + Shift + Space` vrstico izklopi in znova vklopi. Plošče in bližnjične tipke še naprej delujejo, le piksle dobiš nazaj. Je tudi v meniju pod _Appearance > Menu Bar > Hide Bar_.

## Konfiguracijska datoteka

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

Vsak pripomoček je en vnos v eni od petih tabel postavitve, njegove nastavitve pa sedijo neposredno na tem vnosu. Ni ločene datoteke z nastavitvami in ni podobjekta `config`. `format`, `formatAlt` (na kar preklopi desni klik) in `verticalFormat` ure vse živijo prav tam na `{ "id": "omarchy.clock" }`.

`center` je škatla na sredini vrstice: vse v njej je centrirano na zaslonu kot ena skupina. `centerBegin` in `centerEnd` visita z obeh strani škatle, tako ura ostane točno v sredini, tudi ko prihajata in odhajata vreme in značka za posodobitev. V `center` daj več kot en pripomoček in centrirani so skupaj; pusti ga praznega in `centerBegin` in `centerEnd` se srečata na sredini vrstice.

Eno pravilo, ki si ga je vredno zapomniti: **ko imaš svoj `shell.json`, je ta tisti, ki šteje**. Dokler ničesar ne prilagodiš, lupina bere privzeto datoteko Omarchy. V trenutku, ko povlečeš pripomoček, zaženeš `omarchy bar` ali sam urediš datoteko, je tvoja. Omarchy svojih privzetih vrednosti ne združuje v tvojo datoteko, zato se novi privzeti pripomočki v prihodnjih izdajah Omarchy ne bodo samodejno pojavili na tvoji vrstici. `omarchy bar defaults` vrne priloženo postavitev, kadar koli želiš čisto izhodišče.

Ista datoteka vsebuje tudi tvoje časovne nastavitve nedejavnosti na najvišji ravni, zunaj ključa `bar`. Glej [nedejavnost](16-toggles-idle-screensaver.md#idle).
