# Zgornja vrstica

Trak ob vrhu zaslona je zgornja vrstica. Prikazuje tvoje delovne prostore, uro ter stanje zvoka, omrežja, baterije in ostalega, vsaka ikona na njej pa odpre podokno, kjer te stvari spreminjaš. To je edini del namizja, ki je vedno na zaslonu, zato se splača vedeti, kaj počnejo vsi ti majhni glifi.

Zgornja vrstica je del lupine Omarchy, enega samega programa, ki riše tudi meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Zato se popolnoma ujema z vsem ostalim in zato se podokno odpre v trenutku, namesto da bi se zagnala nova aplikacija.

## Kaj je privzeto na njej

Zgornja vrstica ima tri razdelke:

- **Levo:** logotip Omarchy (ki odpre meni Omarchy) in kazalniki delovnih prostorov.
- **Sredina:** [kazalniki](#indicators) stanja, ura, Elsewhen (svetovna ura), vreme in značka za posodobitev Omarchy.
- **Desno:** sistemska vrstica (ikone zagnanih aplikacij), postavitev tipkovnice, agenti, bluetooth, zvok, omrežje, zaslon in napajanje.

![Leva stran zgornje vrstice: logotip Omarchy in številke delovnih prostorov](images/top-bar-left.webp)
![Sredina zgornje vrstice: kazalniki stanja, ura, svetovna ura in vreme](images/top-bar-center.webp)

![Desna stran zgornje vrstice: sistemska vrstica, nato agenti, bluetooth, zvok, zaslon, omrežje in napajanje](images/top-bar-right.webp)

Nekateri od teh se prikažejo le, ko imajo kaj povedati:

- Postavitev tipkovnice se prikaže le, če si nastavil več kot eno postavitev ali način vnosa.
- Značka za posodobitev se prikaže le, ko čaka posodobitev Omarchy.
- Na desni se med uporabo spletne kamere prikaže pripomoček za kamero z gamo, kontrastom in nasičenostjo za njeno sliko.
- Na desni se prikaže pripomoček Shure MV7+, ko je ta mikrofon priklopljen.

## Klikanje po vrstici

Skoraj vsak pripomoček naredi nekaj ob levem, desnem in srednjem kliku, več pa se jih odzove tudi na drsenje. To je del, ki ga ljudje spregledajo: desni in srednji gumb skrivata veliko dobrih stvari.

| Pripomoček | Levi klik | Desni klik | Srednji klik / drsenje |
| --- | --- | --- | --- |
| Meni | Meni Omarchy | Nov terminal | — |
| Delovni prostori | Osredotoči ta delovni prostor na tem monitorju | — | Drsenje: naslednji/prejšnji delovni prostor |
| Ura | Pojavno okno koledarja | Preklopi obliko oznake | Srednji klik: izbira časovnega pasu |
| Svetovna ura | Podokno svetovne ure | Osveži | Srednji klik: osveži |
| Vreme | Pojavno okno napovedi | Celotno vreme kot obvestilo | Srednji klik: osveži |
| Zvok | Podokno zvoka | Utišaj | Srednji klik: podokno · drsenje: glasnost |
| Mikrofon | Utišaj mikrofon | — | Srednji klik: podokno zvoka · drsenje: vhodna glasnost |
| Omrežje | Podokno omrežja | — | — |
| Bluetooth | Podokno Bluetooth | Preklopi radio | — |
| Zaslon | Podokno zaslona | — | Drsenje: svetlost |
| Napajanje | Podokno napajanja | Preklopi odstotek baterije | — |
| Predstavnost | Predvajaj/premor | Pojavno okno naslovnice | Srednji klik: naslednja · drsenje: prejšnja/naslednja |
| Agenti | Podokno agentov | Zaženi svojega agenta | Srednji klik: osveži porabo |
| Sistemska vrstica | Lebdenje razkrije predal | Desni klik na puščico za upravljanje | — |
| Posodobitev Omarchy | Zaženi posodobitev | — | — |

Vse v tej tabeli privzeto ni na tvoji zgornji vrstici. Pripomoček za predstavnost (kaj se trenutno predvaja, z drsečim naslovom skladbe in izvajalcem) in pripomoček za mikrofon sta oba vgrajena, a privzeto izklopljena. Dodaj ju, če ju želiš, kot je opisano pod [preurejanjem vrstice](#rearranging-the-bar).

## Podokna

Klik na ikono v zgornji vrstici odpre podokno, ki je pravo pojavno okno z drsniki, seznami in navigacijo s tipkovnico, ne le namig. Vsako ima tudi bližnjično tipko, tako da ti nikoli ni treba meriti v 16-pikselski glif:

| Bližnjična tipka | Podokno |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Preklopi n-to podokno v desnem razdelku |

Bluetooth, Audio, Display in Power so tudi v meniju Omarchy pod _Setup > Hardware_, Wi-Fi pa pod _Setup > Network_, vsak toliko časa, kolikor je njegova ikona na vrstici.

Podokna niso le prikazi. V njih stvar dejansko narediš:

- **Audio** ima glavni drsnik za glasnost, izbirnik izhodne naprave in mešalnik za posamezne aplikacije, tako da lahko utišaš tisti en zavihek brskalnika, ne da bi se dotaknil vsega ostalega.
- **Network** išče Wi-Fi, prikazuje moč signala, se povezuje in ti omogoča izbiro ponudnika DNS.
- **Bluetooth** navaja tvoje naprave s povezovanjem/prekinjanjem povezave in ravnmi baterije. Združevanje nove naprave je opisano pod [zvok in Bluetooth](#sound-and-bluetooth).
- **Power** prikazuje napolnjenost, velikost in zdravje tvoje baterije ter koliko baterije je porabil zadnji spanec. Grafikon prikazuje zadnjih 24 ur ravni baterije in časa na napajanju (lebdi nad uro, da vidiš, kaj je porabila) skupaj s tvojim časom prižganega zaslona. Omejuje tudi polnjenje, da varuje baterijo (z enkratnim polnjenjem do 100 % za takrat, ko potuješ), in preklaplja profile napajanja (zapomni si ločeno izbiro za baterijo in AC).
- **Display** prikazuje en zaslon naenkrat, z njegovo svetlostjo, velikostjo besedila, merilom, ločljivostjo in hitrostjo osveževanja. Pri več kot enem zaslonu zemljevid spodaj prikazuje vse v njihovih relativnih velikostih: povleci enega poleg drugega, da jih razporediš, z desnim klikom enega zavrti ali preklopi celotno postavitev med Extend in Mirror. Več v [monitorji](34-monitors.md).
- **Clock** odpre mesečno mrežo s številkami tednov ISO in pomikanjem po mesecih.
- **World clock** ima vrstico za vsako mesto, z njegovim vremenom in s tem, kako mu gre dan. Iskanje najde tudi kraje, ne le časovne pasove, tako da je Fort Lauderdale Fort Lauderdale in ne New York. Če vrstica na vrhu imenuje napačno mesto, jo klikni in povej, kje si. Izberi kraj v drugem časovnem pasu in sistemska ura se premakne tudi tja, kar pride prav, ko potuješ. Lebdi nad mestom in klikni gumb osebe, da poveš, kdo tam živi: navadna imena ali uporabniška imena `@` GitHub, da s seboj pripeljejo tudi svoje obraze.

Vsako podokno sprejme tipkovnico enako kot miško: puščice premikajo, `Return` aktivira, `Tab` prestopi na sosednje podokno in `Esc` zapre.

`Super + Ctrl + 1-9` šteje podokna od leve proti desni v desnem razdelku in preskoči sistemsko vrstico, saj ta nima lastnega podokna. Številka se torej ujema z ikono, na katero bi pokazal.

### Tailscale in Dropbox

Še dva pripomočka se pojavita na zgornji vrstici šele, ko iz _Install > Service_ namestiš ustrezno storitev, in oba naredita več kot le poročata o stanju. Same storitve so opisane v [komercialne aplikacije in storitve](22-commercial-apps-services.md).

Podokno **Tailscale** povezuje in prekinja povezavo s tvojim omrežjem tailnet (zasebnim omrežjem, ki ga Tailscale ustvari iz tvojih naprav), preklaplja med računi in izbira izhodno vozlišče, napravo, skozi katero tvoj internetni promet zapusti omrežje (na tem seznamu se pojavijo tako tvoje naprave kot regije Mullvad).

Pregleduje tudi tvoje naprave. Ko je ena izbrana, `s` pošlje datoteke vanjo prek Taildrop, prenosa datotek Tailscale, ki je najhitrejši način za premik datoteke na telefon ali drug prenosnik. `c` kopira IP naprave, `n` njeno ime in `d` njeno polno ime DNS. Na vsaki vrstici naprave je tudi gumb za pošiljanje, če raje klikaš. Enako iz terminala naredi `omarchy tailscale send <machine> [file...]`. Več v [omrežje](36-networking.md).

Podokno **Dropbox** upravlja prijavo, prikazuje, koliko prostora za shranjevanje si porabil, in navaja nedavno sinhronizirane datoteke.

Odstranitev katere koli storitve odstrani tudi njen pripomoček z zgornje vrstice.

## Zvok in Bluetooth

Dve podokni pokrivata vse o tem, kaj slišiš in kaj sliši tebe: Audio na `Super + Ctrl + A` in Bluetooth na `Super + Ctrl + B`. Obe se odpreta tudi z njunih ikon v zgornji vrstici.

### Povezovanje slušalk, zvočnikov, mišk in tipkovnic Bluetooth

1. Napravo preklopi v način združevanja. To je običajno dolg pritisk njenega gumba za vklop ali Bluetooth, dokler lučka ne začne utripati.
2. Odpri podokno Bluetooth s `Super + Ctrl + B`. Skeniranje se začne takoj, ko se odpre. Če je Bluetooth izklopljen, ga najprej vklopi v podoknu.
3. Poišči napravo pod _AVAILABLE_ in pritisni _Pair_.

To je vse. Naprava se premakne navzgor v _CONNECTED_ in od takrat se sama ponovno poveže, ko je vklopljena v bližini. Ko je odsotna, ostane v podoknu pod _PAIRED_, kjer jo lahko ročno _Connect_, _Disconnect_ ali _Forget_, da začneš znova.

Če zvok po povezavi slušalk še naprej prihaja iz prenosnika, jih izberi kot izhod v podoknu Audio.

### Izbira, od kod zvok prihaja in kam gre

Podokno Audio ima tri dele:

- _OUTPUT_ ima glasnost in vsak kraj, kamor lahko gre zvok: zvočnike prenosnika, slušalke, monitor prek HDMI, zvočnik Bluetooth. Klikni enega, da tja pošlješ vse, vključno s tem, kar se že predvaja.
- _INPUT_ naredi enako za mikrofone.
- _SOURCES_ navaja vsako aplikacijo, ki trenutno predvaja zvok, z lastno glasnostjo, tako da lahko utišaš en zavihek brskalnika ali igro, ne da bi se dotaknil ostalega. Prikaže se le, ko se kaj predvaja.

Na tipkovnici tipke za glasnost in utišanje naredijo, kar pričakuješ, `Alt` s tipko za povečanje ali zmanjšanje glasnosti pa se premika v finejših korakih. `Shift + Mute` skoči na naslednji izhod, kar je hitra pot za preklop med zvočniki in slušalkami. Tipka za utišanje mikrofona utiša mikrofon.

### Iz terminala

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy bluetooth status` | Ali je Bluetooth vklopljen in kaj je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, ki se zapomni med ponovnimi zagoni |
| `omarchy bluetooth scan` | Poišči bližnje naprave |
| `omarchy bluetooth pair "AirPods Pro"` | Združi, zaupaj in poveži napravo po imenu ali naslovu |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Enako kot gumbi v podoknu |
| `omarchy audio output switch` | Skoči na naslednji izhod |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnost ali `+1` in `-1` za fine korake |
| `omarchy audio input mute` | Utišaj ali vklopi mikrofon |

Če zvok ali Bluetooth povsem preneha delovati, glej [odpravljanje težav](50-troubleshooting.md).

## Kazalniki

Majhna skupina na sredini je pripomoček kazalnikov. To so glifi stanja za načine, ki si jih vklopil: ne moti, nočna svetloba, čakajoči [opomnik](13-reminders.md), aktivno snemanje zaslona in budnost, poleg tega pa rdeča opozorila, ko je vklopljen sudo brez gesla ali [prijava brez gesla](49-security.md#passwordless-login). Svetijo, ko je način aktiven, sicer pa ostanejo v ozadju. Lebdi tik ob njih, kjer bi sedeli neaktivni, in ti zbledijo v zatemnjeni obliki, tako da lahko enega klikneš in ga vklopiš, ne da bi poznal njegovo bližnjično tipko. Klik na aktivnega ga spet izklopi. Še en je le za stanje: oddaljena seja sveti rdeče, ko je nekdo povezan s to napravo prek gliff. Sami načini so opisani v [preklopi](16-toggles-idle-screensaver.md).

Če želiš, da so vedno vidni, nastavi `alwaysShow` na `true` na vnosu `omarchy.indicators` v [konfiguracijski datoteki](#the-config-file). In če ti je mar le za nekatere od njih, naštej želene v `items`: `["Dnd", "Reminder", "NightLight"]`. Lahko imaš več kot en pripomoček kazalnikov, tako da lahko različni razdelki prikazujejo različne podnabore.

## Preurejanje vrstice

Za premikanje stvari ti ni treba odpreti konfiguracijske datoteke. To narediš z miško:

- **Premakni vrstico.** Primi prazen kos vrstice okoli sredine in ga povleci proti drugemu robu zaslona in vrstica se premakne tja. Levo, desno, zgoraj ali spodaj deluje, vsak pripomoček pa se prilagodi (navpične vrstice se vrnejo na kompaktne oblike samo z ikonami). Klik-in-zadrži začne enak vlek.
- **Spremeni njeno ozadje.** Z dvoklikom z levim gumbom na isti prazen prostor preklapljaš ozadje vrstice od prosojnega prek steklenega do neprozornega.
- **Premakni pripomoček.** Povleci kateri koli pripomoček, da ga preurediš ali vržeš v drug razdelek. Ostali pripomočki se razmaknejo, da naredijo prostor tam, kjer bo pristal.

Sredina vrstice je škatla: kar koli je v njej, ostane centrirano kot ena skupina, pripomočki na obeh straneh pa visijo z njenih robov. Med vlečenjem pripomočka se škatla prikaže kot oris ali kot črta čez vrstico, ko je prazna, in lahko spustiš vanjo ali poleg nje. Ko bi spust pristal v škatli, škatla zraste, da pripomoček sprejme vanjo.

Pripomoček, ki ga želiš imeti pri roki, a ne vedno na očeh, lahko gre v predal sistemske vrstice: povleci ga na sistemsko vrstico in predal se odpre, da ga sprejme. Tam sedi za ikonami aplikacij, prikaže se vsakič, ko se prikaže predal, in drži svoj predal odprt, ko je njegovo podokno odprto. Povleci ga nazaj na vrstico, da ga vrneš.

Če raje izbiraš iz menija, ima _Appearance > Menu Bar_ položaj, _Background_ pa izbere, kako se vrstica riše: _Opaque_, _Glassy_ (prosojno, z zamegljenim tem, kar je za njim) ali _Clear_.

Iste stvari imajo ukaze, kar je tisto, kar želiš za postavitev [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Za popolno dodajanje ali odstranjevanje pripomočka uporabi ukaze za vtičnike. `omarchy plugin list` izpiše vsak pripomoček, ki ga lupina pozna, z njegovim id, nato pa:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Skrivanje vrstice

`Super + Shift + Space` preklopi vrstico izklopljeno in nazaj vklopljeno. Podokna in bližnjične tipke še naprej delujejo, le piksle dobiš nazaj. Na voljo je tudi v meniju pod _Appearance > Menu Bar > Hide_.

## Konfiguracijska datoteka

Vse je shranjeno v `~/.config/omarchy/shell.json`, pod ključem `bar`. Tukaj je okrnjena različica:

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

Vsak pripomoček je en vnos v eni od petih matrik postavitve, njegove nastavitve pa sedijo neposredno na tem vnosu. Ni ločene datoteke z nastavitvami in ni podobjekta `config`. Ura ima `format`, `formatAlt` (na kar preklopi desni klik) in `verticalFormat` kar tam na `{ "id": "omarchy.clock" }`.

`center` je škatla na sredini vrstice: vse v njej je centrirano na zaslonu kot ena skupina. `centerBegin` in `centerEnd` visita z obeh strani škatle, zato ura ostane točno na sredini, tudi ko vreme in značka za posodobitev prihajata in odhajata. Daj v `center` več kot en pripomoček in centrirani so skupaj; pusti ga praznega in `centerBegin` ter `centerEnd` se srečata na sredini vrstice.

Eno pravilo, ki si ga je vredno zapomniti: **ko imaš svoj `shell.json`, šteje ta**. Dokler ničesar ne prilagodiš, lupina bere privzeto datoteko Omarchy. V trenutku, ko povlečeš pripomoček, zaženeš `omarchy bar` ali sam urediš datoteko, je tvoja. Omarchy ne združuje svojih privzetih vrednosti v tvojo datoteko, zato se novi privzeti pripomočki v prihodnjih izdajah Omarchy ne bodo samodejno pojavili na tvoji vrstici. `omarchy bar defaults` vrne tovarniško postavitev, kadar koli želiš čisto izhodišče.

Ista datoteka na najvišji ravni, zunaj ključa `bar`, hrani tudi tvoje čase nedejavnosti. Glej [nedejavnost](16-toggles-idle-screensaver.md#idle).
