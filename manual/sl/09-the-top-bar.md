# Zgornja vrstica

Trak vzdolž vrha zaslona je zgornja vrstica. Prikazuje vaše delovne prostore, uro ter stanje zvoka, omrežja, baterije in ostalega, vsaka ikona na njej pa odpre podokno, v katerem te stvari spreminjate. To je edini del namizja, ki je vedno na zaslonu, zato se splača vedeti, kaj počnejo vsi ti mali glifi.

Zgornja vrstica je del lupine Omarchy, enega samega programa, ki riše tudi meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Zato se popolnoma ujema s temo vsega ostalega in zato se podokno odpre v trenutku, namesto da bi se zagnala nova aplikacija.

## Kaj je na njej privzeto

Zgornja vrstica ima tri dele:

- **Levo:** logotip Omarchy (ki odpre meni Omarchy) in kazalniki delovnih prostorov.
- **Sredina:** kazalniki stanja [kazalniki](#indicators), ura, Elsewhen (svetovna ura), vreme in značka za posodobitev Omarchy.
- **Desno:** sistemska vrstica (ikone zagnanih aplikacij), razporeditev tipkovnice, agenti, bluetooth, zvok, omrežje, zaslon in napajanje.

![Leva stran zgornje vrstice: logotip Omarchy in številke delovnih prostorov](images/top-bar-left.webp)
![Sredina zgornje vrstice: kazalniki stanja, ura, svetovna ura in vreme](images/top-bar-center.webp)

![Desna stran zgornje vrstice: pladenj, nato agenti, bluetooth, zvok, zaslon, omrežje in napajanje](images/top-bar-right.webp)

Nekateri od teh se prikažejo le, ko imajo kaj povedati:

- Razporeditev tipkovnice se prikaže le, če ste nastavili več kot eno razporeditev ali način vnosa.
- Značka za posodobitev se prikaže le, ko čaka posodobitev Omarchy.
- Na desni se med uporabo spletne kamere prikaže pripomoček za kamero z gamo, kontrastom in nasičenostjo za njeno sliko.
- Na desni se medtem, ko je ta mikrofon priklopljen, prikaže pripomoček za Shure MV7+.

## Klikanje naokrog

Skoraj vsak pripomoček naredi nekaj ob levem, desnem in srednjem kliku, več pa se jih odzove tudi na drsenje. To je del, ki ga ljudje zgrešijo: desni in srednji gumb sta tista, kjer se skriva veliko dobrih stvari.

| Pripomoček | Levi | Desni | Srednji / drsenje |
| --- | --- | --- | --- |
| Meni | Meni Omarchy | Nov terminal | — |
| Delovni prostori | Osredotoči ta delovni prostor na tem monitorju | — | Drsenje: naslednji/prejšnji delovni prostor |
| Ura | Pojavno okno koledarja | Preklapljanje med oblikami zapisa oznake | Srednji: izbira časovnega pasu |
| Svetovna ura | Podokno svetovne ure | Osveži | Srednji: osveži |
| Vreme | Pojavno okno napovedi | Celotno vreme kot obvestilo | Srednji: osveži |
| Zvok | Podokno za zvok | Utišaj | Srednji: podokno · drsenje: glasnost |
| Mikrofon | Utišaj mikrofon | — | Srednji: podokno za zvok · drsenje: vhodna glasnost |
| Omrežje | Podokno za omrežje | — | — |
| Bluetooth | Podokno za Bluetooth | Preklopi radio | — |
| Zaslon | Podokno za zaslon | — | Drsenje: svetlost |
| Napajanje | Podokno za napajanje | Preklopi odstotek baterije | — |
| Predstavnost | Predvajaj/premor | Pojavno okno z naslovnico | Srednji: naslednje · drsenje: prejšnje/naslednje |
| Agenti | Podokno za agente | Zaženi svojega agenta | Srednji: osveži porabo |
| Pladenj | Z miško nad njim razkrij predal | Desni klik na puščico za upravljanje | — |
| Posodobitev Omarchy | Zaženi posodobitev | — | — |

Vse v tej tabeli ni na vaši zgornji vrstici takoj po namestitvi. Pripomoček za predstavnost (kar se trenutno predvaja, z drsečo skladbo in izvajalcem) in pripomoček za mikrofon sta oba vgrajena, a privzeto izklopljena. Dodajte ju, če ju želite, kot je opisano pod [preurejanjem vrstice](#rearranging-the-bar).

## Podokna

Klikanje ikone na zgornji vrstici odpre podokno, ki je pravo pojavno okno z drsniki, seznami in navigacijo s tipkovnico, ne pa namig. Vsako ima tudi bližnjično tipko, tako da vam nikoli ni treba meriti na 16-pikselski glif:

| Bližnjica | Podokno |
| --- | --- |
| `Super + Ctrl + A` | Zvok |
| `Super + Ctrl + N` | Omrežje |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Zaslon |
| `Super + Ctrl + P` | Napajanje |
| `Super + Ctrl + Alt + D` | Koledar |
| `Super + Ctrl + Alt + E` | Svetovna ura |
| `Super + Ctrl + X` | Agenti |
| `Super + Ctrl + 1-9` | Preklopi n-to podokno v desnem delu |

Podokna niso samo prikazi. V njih stvari dejansko naredite:

- **Zvok** ima drsnik za glavno glasnost, izbirnik izhodne naprave in mešalnik za posamezne aplikacije, tako da lahko utišate tisti en zavihek brskalnika, ne da bi se dotaknili vsega ostalega.
- **Omrežje** išče Wi-Fi, prikazuje moč signala, se povezuje in vam omogoča izbiro ponudnika DNS.
- **Bluetooth** navede vaše naprave s povezovanjem/prekinjanjem povezave in ravnmi baterije. Seznanjanje nove naprave je opisano pod [zvok in Bluetooth](#sound-and-bluetooth).
- **Napajanje** prikazuje napolnjenost, velikost in zdravje vaše baterije ter koliko baterije je porabil zadnji spanec. Grafično prikaže zadnjih 24 ur ravni baterije in časa na napajanju (z miško nad uro vidite, koliko je porabila) skupaj s časom prižganega zaslona. Omejuje tudi polnjenje, da varuje baterijo (z enkratnim polnjenjem do 100 % za potovanja), in preklaplja profile napajanja (zapomni si ločeno izbiro za baterijo in AC).
- **Zaslon** prikazuje en zaslon naenkrat, z njegovo svetlostjo, velikostjo besedila, merilom, ločljivostjo in hitrostjo osveževanja. Pri več kot enem zaslonu zemljevid spodaj prikazuje vse v relativnih velikostih: povlecite enega zraven drugega, da jih razporedite, z desno tipko kliknite enega, da ga zavrtite, ali preklopite celotno postavitev med Extend in Mirror. Za več glejte [monitorji](34-monitors.md).
- **Ura** odpre mesečno mrežo s številkami tednov po ISO in pomikanjem po mesecih.
- **Svetovna ura** ohranja vrstico za vsako mesto, z njegovim vremenom in potekom njegovega dne. Iskanje najde tudi manjše kraje in ne le časovnih pasov, tako da je Fort Lauderdale Fort Lauderdale in ne New York. Če vrstica na vrhu navaja napačno mesto, jo kliknite in povejte, kje ste. Izberite kraj v drugem časovnem pasu in tudi sistemska ura se premakne tja, kar pride prav na potovanjih. Zadržite miško nad mestom in kliknite gumb z osebo, da poveste, kdo tam živi: navadna imena ali ročaji GitHub z `@`, da s seboj pripeljete tudi njihove obraze.

Vsako podokno sprejema tudi tipkovnico in ne le miške: puščice se premikajo, `Return` aktivira, `Tab` skoči na sosednje podokno in `Esc` zapre.

`Super + Ctrl + 1-9` šteje podokna od leve proti desni v desnem delu, pri čemer preskoči pladenj, saj ta nima svojega podokna. Tako se številka ujema z ikono, na katero bi pokazali.

### Tailscale in Dropbox

Še dva pripomočka se prikažeta na zgornji vrstici šele, ko iz _Install > Service_ namestite ustrezno storitev, in oba naredita več kot le poročata o stanju. Same storitve si oglejte pod [komercialne aplikacije in storitve](22-commercial-apps-services.md).

Podokno **Tailscale** povezuje in prekinja povezavo z vašim tailnetom (zasebnim omrežjem, ki ga Tailscale naredi iz vaših naprav), preklaplja med računi in izbira izhodno vozlišče, napravo, skozi katero zapusti vaš internetni promet (na tem seznamu se prikažejo tako vaše naprave kot regije Mullvad).

Prebrskuje tudi vaše naprave. Ko je ena izbrana, `s` pošlje datoteke nanjo prek Taildropa, prenosa datotek v Tailscale, kar je najhitrejši način za premik datoteke na telefon ali drug prenosnik. `c` kopira IP naprave, `n` njeno ime in `d` njeno polno ime DNS. Na vsaki vrstici naprave je tudi gumb za pošiljanje, če raje klikate. Isto iz terminala je `omarchy tailscale send <machine> [file...]`. Za več glejte [omrežje](36-networking.md).

Podokno **Dropbox** skrbi za prijavo, prikazuje, koliko prostora ste porabili, in navaja nedavno sinhronizirane datoteke.

Odstranitev katere koli storitve odstrani tudi njen pripomoček z zgornje vrstice.

## Zvok in Bluetooth

Dve podokni pokrivata vse o tem, kaj slišite in kaj sliši vas: Zvok na `Super + Ctrl + A` in Bluetooth na `Super + Ctrl + B`. Obe se odpreta tudi z njunih ikon v zgornji vrstici.

### Povezovanje slušalk, zvočnikov, mišk in tipkovnic Bluetooth

1. Napravo postavite v način seznanjanja. To je običajno dolg pritisk na njen gumb za vklop ali Bluetooth, dokler lučka ne utripa.
2. Odprite podokno Bluetooth s `Super + Ctrl + B`. Takoj ko se odpre, začne iskati. Če je Bluetooth izklopljen, ga najprej vklopite v podoknu.
3. Napravo poiščite pod _AVAILABLE_ in pritisnite _Pair_.

To je to. Naprava se premakne navzgor v _CONNECTED_ in od takrat naprej se sama znova poveže, ko je vklopljena v bližini. Med odsotnostjo ostane v podoknu pod _PAIRED_, kjer jo lahko ročno _Connect_, _Disconnect_ ali _Forget_, da začnete znova.

Če zvok po povezavi slušalk še vedno prihaja iz prenosnika, jih izberite kot izhod v podoknu za zvok.

### Izbira, od kod zvok prihaja in kam gre

Podokno za zvok ima tri dele:

- _OUTPUT_ ima glasnost in vsak kraj, kamor lahko gre zvok: zvočniki prenosnika, slušalke, monitor prek HDMI, zvočnik Bluetooth. Kliknite enega, da tja pošljete vse, vključno s tem, kar se že predvaja.
- _INPUT_ naredi isto za mikrofone.
- _SOURCES_ navede vsako aplikacijo, ki trenutno proizvaja zvok, z lastno glasnostjo, tako da lahko utišate en zavihek brskalnika ali igro, ne da bi se dotaknili ostalega. Prikaže se le, medtem ko se kaj predvaja.

Na tipkovnici tipke za glasnost in utišanje naredijo, kar bi pričakovali, `Alt` skupaj z zvišanjem ali znižanjem glasnosti pa se premika v finejših korakih. `Shift + Mute` skoči na naslednji izhod, kar je hiter način za preklop med zvočniki in slušalkami. Tipka za utišanje mikrofona utiša mikrofon.

### Iz terminala

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy bluetooth status` | Ali je Bluetooth vklopljen in kaj je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapomnjen prek ponovnih zagonov |
| `omarchy bluetooth scan` | Poišči bližnje naprave |
| `omarchy bluetooth pair "AirPods Pro"` | Seznani, zaupaj in poveži napravo, po imenu ali naslovu |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto kot gumbi v podoknu |
| `omarchy audio output switch` | Skoči na naslednji izhod |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnost, ali `+1` in `-1` za fine korake |
| `omarchy audio input mute` | Utišaj ali vklopi zvok mikrofona |

Če zvok ali Bluetooth popolnoma preneha delovati, glejte [odpravljanje težav](50-troubleshooting.md).

## Kazalniki

Mali skupek na sredini je pripomoček s kazalniki. To so glifi stanja za načine, ki ste jih vklopili: ne moti, nočna svetloba, [opomnik](13-reminders.md) v čakalni vrsti, aktivno snemanje zaslona in budnost, poleg tega pa rdeča opozorila, medtem ko je vklopljen sudo brez gesla ali [prijava brez gesla](49-security.md#passwordless-login). Zasvetijo, ko je način aktiven, sicer pa se umaknejo s poti. Zadržite miško tik ob njih, kjer bi sedeli neaktivni, in ti zbledijo zatemnjeni, tako da lahko enega kliknete, da ga vklopite, ne da bi poznali njegovo bližnjico. Klik na aktivnega ga znova izklopi. Še eden je samo za stanje: oddaljena seja sveti rdeče, medtem ko je nekdo povezan s to napravo prek gliff. Sami načini so opisani v [preklopih](16-toggles-idle-screensaver.md).

Če želite, da so vedno vidni, nastavite `alwaysShow` na `true` pri vnosu `omarchy.indicators` v [konfiguracijski datoteki](#the-config-file). In če vam je mar le za nekatere od njih, v `items` navedite tiste, ki jih želite: `["Dnd", "Reminder", "NightLight"]`. Imate lahko več kot en pripomoček s kazalniki, tako da lahko različni deli prikazujejo različne podnabore.

## Preurejanje vrstice

Za premikanje stvari vam ni treba odpreti konfiguracijske datoteke. To naredite z miško:

- **Premaknite vrstico.** Primite prazen del vrstice okoli sredine in ga povlecite proti drugemu robu zaslona in vrstica se premakne tja. Levo, desno, zgoraj ali spodaj — vse deluje, vsak pripomoček pa se prilagodi (navpične vrstice se vrnejo na kompaktne oblike samo z ikonami). Klik in držanje začne isti vlek.
- **Spremenite njeno ozadje.** Dvokliknite z levo tipko na isti prazen prostor, da preklapljate ozadje vrstice od prozornega prek steklenega do neprozornega.
- **Premaknite pripomoček.** Povlecite kateri koli pripomoček, da ga preuredite ali vržete v drug del. Ostali pripomočki se razmaknejo, da naredijo prostor, kjer bo pristal.

Sredina vrstice je škatla: kar je v njej, ostane na sredini kot ena skupina, pripomočki na obeh straneh pa visijo z njenih robov. Medtem ko vlečete pripomoček, se škatla prikaže kot obris, ali kot črta čez vrstico, ko je prazna, in lahko spustite vanjo ali ob njo. Ko bi spust pristal v škatli, škatla zraste, da pripomoček sprejme.

Pripomoček, ki ga želite imeti pri roki, a ne vedno na očeh, lahko gre v predal pladnja: povlecite ga na pladenj in predal se odpre, da ga sprejme. Tam sedi za ikonami aplikacij, prikaže se, kadar koli se prikaže predal, in ohranja svoj predal odprt, medtem ko je njegovo podokno odprto. Povlecite ga nazaj na vrstico, da ga vrnete.

Če raje izbirate iz menija, ima _Appearance > Menu Bar_ položaj, _Background_ pa izbere, kako se vrstica riše: _Opaque_, _Glassy_ (prozorno, s tem, kar je za njim, zamegljenim) ali _Clear_.

Iste stvari imajo ukaze, kar je tisto, kar želite za namestitev [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Za popolno dodajanje ali odstranjevanje pripomočka uporabite ukaze za vtičnike. `omarchy plugin list` izpiše vsak pripomoček, ki ga lupina pozna, z njegovim id, nato pa:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Skrivanje vrstice

`Super + Shift + Space` vrstico izklopi in znova vklopi. Podokna in bližnjice še naprej delujejo, le piksele dobite nazaj. Je tudi v meniju pod _Appearance > Menu Bar > Hide_.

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

Vsak pripomoček je en vnos v eni od petih tabel postavitve, njegove nastavitve pa sedijo v vrstici na tem vnosu. Ni ločene datoteke z nastavitvami in ni podobjekta `config`. `format`, `formatAlt` (na kar preklopi desni klik) in `verticalFormat` ure vsi živijo prav tam na `{ "id": "omarchy.clock" }`.

`center` je škatla na sredini vrstice: vse v njej je na zaslonu na sredini kot ena skupina. `centerBegin` in `centerEnd` visita z obeh strani škatle, tako pa ura ostane točno na sredini, tudi ko vreme in značka za posodobitev prihajata in odhajata. V `center` dajte več kot en pripomoček in na sredini bodo skupaj; pustite ga praznega in `centerBegin` ter `centerEnd` se srečata na sredini vrstice.

Eno pravilo, ki si ga je vredno zapomniti: **ko imate svoj `shell.json`, šteje ta**. Dokler ničesar ne prilagodite, lupina bere privzeto datoteko Omarchy. V trenutku, ko povlečete pripomoček, zaženete `omarchy bar` ali datoteko uredite sami, je vaša. Omarchy svojih privzetih vrednosti ne združuje v vašo datoteko, tako da se novi privzeti pripomočki v prihodnjih izdajah Omarchy ne bodo samodejno prikazali na vaši vrstici. `omarchy bar defaults` vrne priloženo postavitev, kadar koli želite čist začetek.

Ista datoteka na najvišji ravni, zunaj ključa `bar`, hrani tudi vaše čase nedejavnosti. Glejte [nedejavnost](16-toggles-idle-screensaver.md#idle).
