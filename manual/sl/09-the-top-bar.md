# Zgornja vrstica

Vrstica ob vrhu zaslona je zgornja vrstica. Prikazuje vaše delovne prostore, uro in stanje zvoka, omrežja, baterije in ostalega, vsaka ikona na njej pa odpre ploščo, na kateri te stvari spreminjate. To je edini del namizja, ki je vedno na zaslonu, zato se splača vedeti, kaj počnejo vsi ti majhni glifi.

Zgornja vrstica je del lupine Omarchy, enega samega programa, ki riše tudi meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Zato se popolnoma ujema z vsem ostalim in zato se plošča odpre takoj, namesto da bi zagnala novo aplikacijo.

## Kaj je na njej privzeto

Zgornja vrstica ima tri razdelke:

- **Levo:** logotip Omarchy (ki odpre meni Omarchy) in kazalniki delovnih prostorov.
- **Sredina:** [kazalniki](#indicators) stanja, ura, Elsewhen (svetovna ura), vreme in značka za posodobitev Omarchy.
- **Desno:** sistemska vrstica (ikone zagnanih aplikacij), razporeditev tipkovnice, agenti, bluetooth, zvok, omrežje, zaslon in napajanje.

![Leva stran zgornje vrstice: logotip Omarchy in številke delovnih prostorov](images/top-bar-left.webp)
![Sredina zgornje vrstice: kazalniki stanja, ura, svetovna ura in vreme](images/top-bar-center.webp)

![Desna stran zgornje vrstice: sistemska vrstica, nato agenti, bluetooth, zvok, zaslon, omrežje in napajanje](images/top-bar-right.webp)

Nekaj od teh se prikaže le, ko imajo kaj povedati:

- Razporeditev tipkovnice se prikaže le, če ste nastavili več kot eno razporeditev ali način vnosa.
- Značka za posodobitev se prikaže le, ko čaka posodobitev za Omarchy.
- Na desni se med uporabo spletne kamere prikaže gradnik kamere z gamo, kontrastom in nasičenostjo za njeno sliko.
- Na desni se prikaže gradnik Shure MV7+, medtem ko je ta mikrofon priklopljen.

## Klikanje naokrog

Skoraj vsak gradnik nekaj naredi ob levem, desnem in srednjem kliku, več pa se jih odzove na drsenje. To je del, ki ga ljudje zgrešijo: desni in srednji gumb sta tista, kjer se skriva veliko dobrih stvari.

| Gradnik | Levo | Desno | Srednji / drsenje |
| --- | --- | --- | --- |
| Meni | Meni Omarchy | Nov terminal | — |
| Delovni prostori | Osredotoči ta delovni prostor na tem monitorju | — | Drsenje: naslednji/prejšnji delovni prostor |
| Ura | Pojavno okno koledarja | Preklopi obliko oznake | Srednji: izbirnik časovnega pasu |
| Svetovna ura | Plošča svetovne ure | Osveži | Srednji: osveži |
| Vreme | Pojavno okno napovedi | Celotno vreme kot obvestilo | Srednji: osveži |
| Zvok | Plošča za zvok | Utišaj | Srednji: plošča · drsenje: glasnost |
| Mikrofon | Utišaj mikrofon | — | Srednji: plošča za zvok · drsenje: vhodna glasnost |
| Omrežje | Plošča za omrežje | — | — |
| Bluetooth | Plošča za Bluetooth | Preklopi radio | — |
| Zaslon | Plošča za zaslon | — | Drsenje: svetlost |
| Napajanje | Plošča za napajanje | Preklopi odstotek baterije | — |
| Predstavnost | Predvajaj/premor | Pojavno okno naslovnice | Srednji: naslednje · drsenje: prejšnje/naslednje |
| Agenti | Plošča agentov | Zaženi svojega agenta | Srednji: osveži porabo |
| Sistemska vrstica | Zadržite kazalec, da razkrijete predal | Desni klik na ševron za upravljanje | — |
| Posodobitev Omarchy | Zaženi posodobitev | — | — |

Vse v tej tabeli ni na vaši zgornji vrstici takoj po namestitvi. Gradnik za predstavnost (kaj se trenutno predvaja, z drsečim naslovom skladbe in izvajalcem) in gradnik za mikrofon sta vgrajena, a privzeto izklopljena. Dodajte ju, če ju želite, kot je opisano pod [preurejanjem vrstice](#rearranging-the-bar).

## Plošče

Klik na ikono v zgornji vrstici odpre ploščo, ki je pravo pojavno okno z drsniki, seznami in navigacijo s tipkovnico, ne le namig. Vsaka ima tudi bližnjico, zato vam nikoli ni treba meriti na 16-pikselni glif:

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

Bluetooth, Zvok, Zaslon in Napajanje so tudi v meniju Omarchy pod _Nastavitev > Strojna oprema_, Wi-Fi pa pod _Nastavitev > Omrežje_, vsak toliko časa, kolikor je njegova ikona v vrstici.

Plošče niso izpisi. Na njih dejansko opravite stvar:

- **Zvok** ima glavni drsnik za glasnost, izbirnik izhodne naprave in mešalnik za posamezne aplikacije, tako da lahko utišate tisti en zavihek brskalnika, ne da bi se dotaknili vsega ostalega.
- **Omrežje** išče Wi-Fi, prikazuje moč signala, se povezuje in vam omogoča izbiro ponudnika DNS.
- **Bluetooth** navede vaše naprave s povezovanjem/prekinjanjem povezave in ravnmi baterije. Seznanjanje nove naprave je opisano pod [zvok in Bluetooth](#sound-and-bluetooth).
- **Napajanje** prikazuje napolnjenost, velikost in zdravje vaše baterije ter koliko baterije je porabil zadnji spanec. Grafično prikazuje zadnjih 24 ur ravni baterije in časa na napajanju (zadržite kazalec nad uro, da vidite, kaj je porabila) skupaj s časom prižganega zaslona. Omejuje tudi polnjenje, da varčuje z baterijo (z enkratnim dopolnjevanjem do 100 % za potovanja), in preklaplja profile napajanja (zapomni si ločeno izbiro za baterijo in AC).
- **Zaslon** prikazuje en zaslon naenkrat z njegovo svetlostjo, velikostjo besedila, merilom, ločljivostjo in hitrostjo osveževanja. Pri več kot enem zaslonu zemljevid spodaj prikazuje vse v njihovih relativnih velikostih: povlecite enega poleg drugega, da jih razporedite, z desno tipko kliknite enega, da ga zavrtite, ali preklopite celotno postavitev med Razširi in Zrcali. Za več glejte [monitorji](34-monitors.md).
- **Ura** odpre mesečno mrežo s številkami tednov po ISO in pomikanjem po mesecih.
- **Svetovna ura** ima vrstico za vsako mesto z njegovim vremenom in potekom njegovega dne. Iskanje najde tudi kraje in ne le časovnih pasov, zato je Fort Lauderdale Fort Lauderdale in ne New York. Če vrstica na vrhu navaja napačno mesto, jo kliknite in povejte, kje ste. Izberite kraj v drugem časovnem pasu in tudi sistemska ura se premakne tja, kar je priročno na potovanjih. Zadržite kazalec nad mestom in kliknite gumb z osebo, da poveste, kdo tam živi: navadna imena ali uporabniška imena GitHub z `@`, da zraven pripeljete tudi njihove obraze.

Vsaka plošča sprejema tudi tipkovnico namesto miške: puščice se premikajo, `Return` aktivira, `Tab` premakne na sosednjo ploščo in `Esc` zapre.

`Super + Ctrl + 1-9` šteje plošče od leve proti desni v desnem razdelku, pri čemer preskoči sistemsko vrstico, saj ta nima svoje plošče. Tako se številka ujema z ikono, na katero bi pokazali.

### Tailscale in Dropbox

Dva dodatna gradnika se v zgornji vrstici prikažeta šele, ko iz _Namesti > Storitev_ namestite ustrezno storitev, in oba naredita več kot le poročata o stanju. Za same storitve glejte [komercialne aplikacije in storitve](22-commercial-apps-services.md).

Plošča **Tailscale** povezuje in prekinja povezavo z vašim omrežjem tailnet (zasebnim omrežjem, ki ga Tailscale naredi iz vaših naprav), preklaplja med računi in izbere izhodno vozlišče, napravo, skozi katero vaš internetni promet zapusti omrežje (na tem seznamu se prikažejo tako vaše naprave kot regije Mullvad).

Prebrskuje tudi vaše naprave. Ko je ena izbrana, `s` pošlje datoteke vanjo prek Taildrop, prenosa datotek Tailscale, kar je najhitrejši način za premik datoteke v vaš telefon ali drug prenosnik. `c` kopira IP naprave, `n` njeno ime in `d` njeno polno ime DNS. Na vsaki vrstici naprave je tudi gumb za pošiljanje, če raje klikate. Enako iz terminala naredi `omarchy tailscale send <machine> [file...]`. Za več glejte [omreževanje](36-networking.md).

Plošča **Dropbox** skrbi za prijavo, prikazuje, koliko prostora za shranjevanje ste porabili, in navaja nedavno sinhronizirane datoteke.

Odstranitev katere koli storitve odstrani tudi njen gradnik z zgornje vrstice.

## Zvok in Bluetooth

Dve plošči pokrivata vse o tem, kaj slišite in kaj sliši vas: Zvok na `Super + Ctrl + A` in Bluetooth na `Super + Ctrl + B`. Obe se odpreta tudi z njunih ikon v zgornji vrstici.

### Povezovanje slušalk, zvočnikov, mišk in tipkovnic Bluetooth

1. Napravo preklopite v način seznanjanja. To je običajno dolg pritisk na njen gumb za vklop ali Bluetooth, dokler lučka ne začne utripati.
2. Odprite ploščo Bluetooth s `Super + Ctrl + B`. Pregledovati začne takoj, ko se odpre. Če je Bluetooth izklopljen, ga najprej vklopite na plošči.
3. Poiščite napravo pod _NA VOLJO_ in pritisnite _Seznani_.

To je to. Naprava se premakne navzgor pod _POVEZANO_ in od takrat se sama znova poveže, ko je vklopljena v bližini. Med odsotnostjo ostane na plošči pod _SEZNANJENE_, kjer jo lahko ročno _Povežete_, _Prekinete povezavo_ z njo ali jo _Pozabite_, da začnete znova.

Če po povezavi slušalk zvok še vedno prihaja iz prenosnika, jih izberite kot izhod na plošči za zvok.

### Izbira, kam gre zvok in od kod prihaja

Plošča za zvok ima tri dele:

- _IZHOD_ ima glasnost in vsak kraj, kamor lahko gre zvok: zvočnike prenosnika, slušalke, monitor prek HDMI, zvočnik Bluetooth. Kliknite enega, da tja pošljete vse, vključno s tem, kar se že predvaja. Slušalke AirPods z odpravljanjem hrupa tukaj prikazujejo tudi svojo baterijo in tri načine poslušanja: _Brezšumno_ zakrije svet, _Prilagodljivo_ se mu prilagodi in _Prosojno_ ga spusti noter.
- _VHOD_ naredi enako za mikrofone.
- _VIRI_ navede vsako aplikacijo, ki trenutno proizvaja zvok, z lastno glasnostjo, tako da lahko utišate en zavihek brskalnika ali igro, ne da bi se dotaknili ostalega. Prikaže se le, ko se kaj predvaja.

Na tipkovnici tipke za glasnost in utišanje naredijo, kar bi pričakovali, `Alt` pa skupaj s povečanjem ali zmanjšanjem glasnosti premika v manjših korakih. `Shift + Mute` preskoči na naslednji izhod, kar je hiter način za preklop med zvočniki in slušalkami. Tipka za utišanje mikrofona utiša mikrofon.

### Iz terminala

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy bluetooth status` | Ali je Bluetooth vklopljen in kaj je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Radijski vmesnik Bluetooth, zapomnjen čez ponovne zagone |
| `omarchy bluetooth scan` | Poišči naprave v bližini |
| `omarchy bluetooth pair "AirPods Pro"` | Seznani, zaupaj in poveži napravo po imenu ali naslovu |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Enako kot gumbi na plošči |
| `omarchy audio output switch` | Preskoči na naslednji izhod |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnost ali `+1` in `-1` za fine korake |
| `omarchy audio input mute` | Utišaj ali vklopi zvok mikrofona |

Če zvok ali Bluetooth povsem preneha delovati, glejte [odpravljanje težav](50-troubleshooting.md).

## Kazalniki

Majhna skupina na sredini je gradnik kazalnikov. To so glifi stanja za načine, ki ste jih vklopili: ne moti, nočna svetloba, [opomnik](13-reminders.md) v čakalni vrsti, aktivno snemanje zaslona in budnost, poleg tega pa rdeča opozorila, ko je vklopljen sudo brez gesla ali [prijava brez gesla](49-security.md#passwordless-login). Zasvetijo, ko je način aktiven, sicer pa ostanejo v ozadju. Zadržite kazalec tik ob njih, kjer bi bili neaktivni, in ti se zatemjeno prikažejo, tako da lahko enega kliknete in ga vklopite, ne da bi poznali njegovo bližnjico. Klik aktivnega ga znova izklopi. Še eden je le za stanje: oddaljena seja sveti rdeče, medtem ko je nekdo prek gliff povezan s to napravo. Sami načini so opisani v [preklopih](16-toggles-idle-screensaver.md).

Če želite, da so vedno vidni, nastavite `alwaysShow` na `true` pri vnosu `omarchy.indicators` v [konfiguracijski datoteki](#the-config-file). In če vas zanimajo le nekateri od njih, v `items` navedite tiste, ki jih želite: `["Dnd", "Reminder", "NightLight"]`. Imate lahko več kot en gradnik kazalnikov, tako da lahko različni razdelki prikazujejo različne podnabore.

## Preurejanje vrstice

Za premikanje stvari vam ni treba odpreti konfiguracijske datoteke. To naredite z miško:

- **Premaknite vrstico.** Primite prazen del vrstice okoli sredine in ga povlecite proti drugemu robu zaslona in vrstica se premakne tja. Levo, desno, zgoraj ali spodaj deluje, vsak gradnik pa se prilagodi (navpične vrstice se vrnejo na kompaktne oblike samo z ikonami). Klik in zadržanje začne enako vlečenje.
- **Spremenite njeno ozadje.** Dvokliknite z levo tipko na isti prazen prostor, da preklopite ozadje vrstice od prozornega do steklenega do neprozornega.
- **Premaknite gradnik.** Povlecite kateri koli gradnik, da ga preuredite ali vržete v drug razdelek. Ostali gradniki se razmaknejo, da naredijo prostor, kjer bo pristal.

Sredina vrstice je škatla: kar koli je v njej, ostane na sredini kot ena skupina, gradniki na obeh straneh pa visijo z njenih robov. Med vlečenjem gradnika se škatla prikaže kot obris ali kot črta čez vrstico, ko je prazna, in lahko ga spustite vanjo ali ob njo. Ko bi spust pristal v škatli, škatla zraste, da sprejme gradnik.

Gradnik, ki ga želite imeti pri roki, a ne vedno na očeh, lahko gre v predal sistemske vrstice: povlecite ga na sistemsko vrstico in predal se odpre, da ga sprejme. Tam sedi za ikonami aplikacij, prikaže se, kadar koli se prikaže predal, in ohranja svoj predal odprt, medtem ko je njegova plošča odprta. Povlecite ga nazaj na vrstico, da ga vrnete.

Če raje izbirate iz menija, ima _Videz > Vrstica menija_ položaj, _Ozadje_ pa izbere, kako se vrstica nariše: _Neprozorno_, _Stekleno_ (prosojno, s tem, kar je za njim, zamegljenim) ali _Prozorno_.

Enake stvari imajo ukaze, kar je tisto, kar želite za namestitev [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Če želite gradnik v celoti dodati ali odstraniti, uporabite ukaze za vtičnike. `omarchy plugin list` izpiše vsak gradnik, ki ga pozna lupina, z njegovim id, nato pa:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Skrivanje vrstice

`Super + Shift + Space` vrstico izklopi in znova vklopi. Plošče in bližnjice še naprej delujejo, le piksle dobite nazaj. Je tudi v meniju pod _Videz > Vrstica menija > Skrij_.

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

Vsak gradnik je en vnos v eni od petih matrik postavitve, njegove nastavitve pa so v vrstici tega vnosa. Ni ločene datoteke z nastavitvami in ni podobjekta `config`. `format`, `formatAlt` (na kar preklopi desni klik) in `verticalFormat` ure živijo kar tam na `{ "id": "omarchy.clock" }`.

`center` je škatla na sredini vrstice: vse v njej je kot ena skupina usrediščeno na zaslonu. `centerBegin` in `centerEnd` visita z obeh strani škatle, tako pa ura ostane točno na sredini, tudi ko vreme in značka za posodobitev prihajata in odhajata. V `center` postavite več kot en gradnik in usrediščeni so skupaj; pustite jo prazno in `centerBegin` ter `centerEnd` se srečata na sredini vrstice.

Eno pravilo, ki si ga je vredno zapomniti: **ko imate svojo `shell.json`, šteje ta**. Dokler ne prilagodite ničesar, lupina bere privzeto datoteko Omarchy. V trenutku, ko povlečete gradnik, zaženete `omarchy bar` ali sami uredite datoteko, je vaša. Omarchy svojih privzetih vrednosti ne združuje v vašo datoteko, zato se novi privzeti gradniki v prihodnjih izdajah Omarchy ne bodo samodejno prikazali v vaši vrstici. `omarchy bar defaults` vrne dobavljeno postavitev, kadar koli želite čist začetek.

Ista datoteka na najvišji ravni, zunaj ključa `bar`, hrani tudi vaše čase nedejavnosti. Glejte [nedejavnost](16-toggles-idle-screensaver.md#idle).
