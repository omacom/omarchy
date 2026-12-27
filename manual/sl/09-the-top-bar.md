# Zgornja vrstica

Trak ob vrhu vašega zaslona je zgornja vrstica. Prikazuje vaše delovne prostore, uro ter stanje zvoka, omrežja, baterije in vsega ostalega, vsaka ikona na njej pa odpre podokno, kjer te stvari spreminjate. Je edini del namizja, ki je vedno na zaslonu, zato se splača vedeti, kaj počnejo vsi ti majhni glifi.

Zgornja vrstica je del lupine Omarchy, enega samega programa, ki riše tudi meni, obvestila, pojavna okna za glasnost in svetlost ter zaklenjeni zaslon. Zato se popolnoma ujema s temo vsega drugega in zato se podokno odpre v trenutku, namesto da bi se zagnala nova aplikacija.

## Kaj je na njej privzeto

Zgornja vrstica ima tri razdelke:

- **Levo:** logotip Omarchy (ki odpre meni Omarchy) in kazalniki delovnih prostorov.
- **Sredina:** statusni [kazalniki](#indicators), ura, Elsewhen (svetovna ura), vreme in značka za posodobitev Omarchy.
- **Desno:** sistemska vrstica (ikone delujočih aplikacij), razporeditev tipkovnice, agenti, bluetooth, zvok, omrežje, zaslon in napajanje.

![Leva stran zgornje vrstice: logotip Omarchy in številke delovnih prostorov](images/top-bar-left.webp)
![Sredina zgornje vrstice: statusni kazalniki, ura, svetovna ura in vreme](images/top-bar-center.webp)

![Desna stran zgornje vrstice: sistemska vrstica, nato agenti, bluetooth, zvok, zaslon, omrežje in napajanje](images/top-bar-right.webp)

Le nekaj od teh se prikaže le, ko imajo kaj povedati:

- Razporeditev tipkovnice se prikaže le, če ste nastavili več kot eno razporeditev ali način vnosa.
- Značka za posodobitev se prikaže le, ko čaka posodobitev za Omarchy.
- Na desni se pojavi pripomoček za kamero, medtem ko je vaša spletna kamera v uporabi, z gamo, kontrastom in nasičenostjo za njeno sliko.
- Na desni se pojavi pripomoček Shure MV7+, medtem ko je ta mikrofon priklopljen.

## Klikanje naokrog

Skoraj vsak pripomoček naredi nekaj ob levem, desnem in srednjem kliku, več pa se jih odzove tudi na drsenje. To je del, ki ga ljudje spregledajo: desna in srednja tipka sta tisti, kjer se skriva veliko dobrih stvari.

| Pripomoček | Levi klik | Desni klik | Srednji klik / drsenje |
| --- | --- | --- | --- |
| Meni | Meni Omarchy | Nov terminal | — |
| Delovni prostori | Premakni fokus na ta delovni prostor na tem monitorju | — | Drsenje: naslednji/prejšnji delovni prostor |
| Ura | Pojavno okno koledarja | Kroži med oblikami oznake | Srednji klik: izbirnik časovnega pasu |
| Svetovna ura | Podokno svetovne ure | Osveži | Srednji klik: osveži |
| Vreme | Pojavno okno napovedi | Celotno vreme kot obvestilo | Srednji klik: osveži |
| Zvok | Podokno za zvok | Utišaj | Srednji klik: podokno · drsenje: glasnost |
| Mikrofon | Utišaj mikrofon | — | Srednji klik: podokno za zvok · drsenje: vhodna glasnost |
| Omrežje | Podokno za omrežje | — | — |
| Bluetooth | Podokno za Bluetooth | Preklopi radio | — |
| Zaslon | Podokno za zaslon | — | Drsenje: svetlost |
| Napajanje | Podokno za napajanje | Preklopi odstotek baterije | — |
| Predstavnost | Predvajaj/premor | Pojavno okno z naslovnico | Srednji klik: naslednja · drsenje: prejšnja/naslednja |
| Agenti | Podokno za agente | Zaženi svojega agenta | Srednji klik: osveži porabo |
| Sistemska vrstica | Premaknite kazalec nad njo, da razkrijete predal | Desni klik na puščico za upravljanje | — |
| Posodobitev Omarchy | Zaženi posodobitev | — | — |

Vse v tej tabeli ni privzeto na vaši zgornji vrstici. Pripomoček za predstavnost (kaj se trenutno predvaja, z drsečim imenom skladbe in izvajalca) in pripomoček za mikrofon sta oba vgrajena, vendar privzeto izklopljena. Dodajte ju, če ju želite, kot je opisano pod [preurejanjem vrstice](#rearranging-the-bar).

## Podokna

Klik na ikono v zgornji vrstici odpre podokno, ki je pravo pojavno okno z drsniki, seznami in navigacijo s tipkovnico, namesto namiga. Vsako ima tudi bližnjico, tako da vam nikoli ni treba meriti na 16-pikselni glif:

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
| `Super + Ctrl + 1-9` | Preklopi n-to podokno v desnem razdelku |

Bluetooth, Zvok, Zaslon in Napajanje so tudi v meniju Omarchy pod _Nastavitev > Strojna oprema_, Wi-Fi pa pod _Nastavitev > Omrežje_, vsak toliko časa, kolikor je njegova ikona na vrstici.

Podokna niso zgolj prikazi. V njih dejansko naredite stvar:

- **Zvok** ima glavni drsnik za glasnost, izbirnik izhodne naprave in mešalnik za posamezne aplikacije, tako da lahko utišate tisti en zavihek brskalnika, ne da bi se dotaknili vsega drugega.
- **Omrežje** išče Wi-Fi, prikazuje moč signala, se povezuje in vam omogoča izbiro ponudnika DNS.
- **Bluetooth** navaja vaše naprave s povezovanjem/prekinjanjem povezave in ravnmi baterije. Seznanjanje nove je opisano pod [zvokom in Bluetooth](#sound-and-bluetooth).
- **Napajanje** prikazuje napolnjenost, velikost in zdravje vaše baterije ter koliko baterije je porabil zadnji spanec. Grafično prikazuje zadnjih 24 ur ravni baterije in časa na napajanju (premaknite kazalec nad uro, da vidite, kaj je porabila) skupaj z vašim časom prižganega zaslona. Omejuje tudi polnjenje, da prihrani baterijo (z enkratnim dopolnjevanjem do 100 % za potovanja), in preklaplja profile napajanja (zapomni si ločeno izbiro za baterijo in AC).
- **Zaslon** prikazuje en zaslon naenkrat z njegovo svetlostjo, velikostjo besedila, merilom, ločljivostjo in hitrostjo osveževanja. Pri več kot enem zaslonu zemljevid spodaj prikazuje vse v njihovih relativnih velikostih: povlecite enega poleg drugega, da jih razporedite, z desno tipko kliknite enega, da ga zavrtite, ali preklopite celotno postavitev med Razširi in Zrcali. Za več glejte [monitorji](34-monitors.md).
- **Ura** odpre mesečno mrežo s številkami tednov ISO in pomikanjem po mesecih.
- **Svetovna ura** ima vrstico za vsako mesto z njegovim vremenom in potekom njegovega dneva. Iskanje najde tudi kraje, ne le časovnih pasov, tako da je Fort Lauderdale Fort Lauderdale in ne New York. Če vrstica na vrhu navaja napačno mesto, jo kliknite in povejte, kje ste. Izberite nekje v drugem časovnem pasu in tja se premakne tudi sistemska ura, kar pride prav na potovanju. Premaknite kazalec nad mesto in kliknite gumb z osebo, da poveste, kdo tam živi: preprosta imena ali uporabniška imena GitHub z `@`, da zraven prinesejo še njihove obraze.

Vsako podokno sprejema tipkovnico enako kot miško: puščice premikajo, `Return` aktivira, `Tab` preskoči na sosednje podokno in `Esc` zapre.

`Super + Ctrl + 1-9` šteje podokna od leve proti desni v desnem razdelku in preskoči sistemsko vrstico, saj ta nima svojega podokna. Tako se številka ujema z ikono, na katero bi pokazali.

### Tailscale in Dropbox

Še dva pripomočka se pojavita v zgornji vrstici šele, ko namestite ustrezno storitev iz _Namesti > Storitev_, oba pa naredita več kot le poročata o stanju. Za same storitve glejte [komercialne aplikacije in storitve](22-commercial-apps-services.md).

Podokno **Tailscale** povezuje in prekinja povezavo z vašim tailnetom (zasebnim omrežjem, ki ga Tailscale naredi iz vaših strojev), preklaplja med računi in izbira izhodno vozlišče, stroj, skozi katerega vaš internetni promet zapusti omrežje (na tem seznamu se pojavijo tako vaši stroji kot regije Mullvad).

Prebrska tudi vaše stroje. Ko je eden izbran, `s` pošlje datoteke nanj prek Taildrop, prenosa datotek Tailscale, kar je najhitrejši način, da datoteko premaknete na telefon ali drug prenosnik. `c` kopira IP stroja, `n` njegovo ime in `d` njegovo polno ime DNS. Na vsaki vrstici stroja je tudi gumb za pošiljanje, če raje klikate. Isto iz terminala je `omarchy tailscale send <machine> [file...]`. Za več glejte [omreževanje](36-networking.md).

Podokno **Dropbox** skrbi za prijavo, prikazuje, koliko prostora za shranjevanje ste porabili, in navaja nedavno sinhronizirane datoteke.

Odstranitev katere koli storitve njen pripomoček spet odstrani z zgornje vrstice.

## Zvok in Bluetooth

Dve podokni pokrivata vse o tem, kaj slišite in kaj sliši vas: Zvok na `Super + Ctrl + A` in Bluetooth na `Super + Ctrl + B`. Obe se odpreta tudi z njunih ikon v zgornji vrstici.

### Povezovanje slušalk, zvočnikov, mišk in tipkovnic Bluetooth

1. Napravo postavite v način seznanjanja. To je običajno dolg pritisk na njen gumb za vklop ali Bluetooth, dokler lučka ne začne utripati.
2. Odprite podokno Bluetooth s `Super + Ctrl + B`. Išče takoj, ko se odpre. Če je Bluetooth izklopljen, ga najprej vklopite v podoknu.
3. Poiščite napravo pod _NA VOLJO_ in pritisnite _Seznani_.

To je to. Naprava se premakne navzgor v _POVEZANO_ in od takrat se sama znova poveže, ko je vklopljena v bližini. Medtem ko je odsotna, ostane v podoknu pod _SEZNANJENO_, kjer jo lahko ročno _Povežete_, _Prekinete povezavo_ z njo ali jo _Pozabite_, da začnete znova.

Če po povezavi slušalk zvok še vedno prihaja iz prenosnika, jih izberite kot izhod v podoknu Zvok.

### Izbira, od kod prihaja zvok in kam gre

Podokno Zvok ima tri dele:

- _IZHOD_ ima glasnost in vsak kraj, kamor lahko gre zvok: zvočnike prenosnika, slušalke, monitor prek HDMI, zvočnik Bluetooth. Kliknite enega, da vse pošljete tja, vključno s tem, kar se že predvaja. AirPods z odpravljanjem hrupa tu prikazujejo tudi svojo baterijo in tri načine poslušanja: _Brezšumno_ zaduši svet, _Prilagodljivo_ se mu prilagodi in _Prozorno_ ga spusti noter.
- _VHOD_ naredi isto za mikrofone.
- _VIRI_ navaja vsako aplikacijo, ki trenutno proizvaja zvok, z lastno glasnostjo, tako da lahko utišate en zavihek brskalnika ali igro, ne da bi se dotaknili ostalega. Prikaže se le, medtem ko se nekaj predvaja.

Na tipkovnici tipke za glasnost in utišanje naredijo, kar bi pričakovali, `Alt` z glasnostjo navzgor ali navzdol pa se premika v finejših korakih. `Shift + Mute` skoči na naslednji izhod, kar je hiter način za preklop med zvočniki in slušalkami. Tipka za utišanje mikrofona utiša mikrofon.

### Iz terminala

| Ukaz | Kaj naredi |
| --- | --- |
| `omarchy bluetooth status` | Ali je Bluetooth vklopljen in kaj je povezano |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, ki si ga zapomni prek ponovnih zagonov |
| `omarchy bluetooth scan` | Poišči naprave v bližini |
| `omarchy bluetooth pair "AirPods Pro"` | Seznani, zaupaj in poveži napravo po imenu ali naslovu |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Isto kot gumbi v podoknu |
| `omarchy audio output switch` | Skoči na naslednji izhod |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Glasnost ali `+1` in `-1` za fine korake |
| `omarchy audio input mute` | Utišaj ali vklopi zvok mikrofona |

Če zvok ali Bluetooth popolnoma preneha delovati, glejte [odpravljanje težav](50-troubleshooting.md).

## Kazalniki

Majhna gruča v sredini je pripomoček kazalnikov. To so statusni glifi za načine, ki ste jih vklopili: ne moti, nočna svetloba, [opomnik](13-reminders.md) v čakalni vrsti, aktivno snemanje zaslona in ostani buden, poleg tega pa rdeča opozorila, medtem ko je vklopljen sudo brez gesla ali [prijava brez gesla](49-security.md#passwordless-login). Svetijo, ko je način aktiven, sicer pa ostanejo vstran. Premaknite kazalec tik obnje, kjer bi sedeli neaktivni, in ti zbledijo zatemnjeno, tako da lahko enega kliknete in ga vklopite, ne da bi poznali njegovo bližnjico. Klik na aktivnega ga spet izklopi. Še eden je zgolj za status: oddaljena seja sveti rdeče, medtem ko je nekdo povezan s tem strojem prek gliff. Sami načini so opisani v [preklopih](16-toggles-idle-screensaver.md).

Če bi raje, da so vedno vidni, nastavite `alwaysShow` na `true` pri vnosu `omarchy.indicators` v [datoteki z nastavitvami](#the-config-file). In če vam je mar le za nekatere od njih, navedite želene v `items`: `["Dnd", "Reminder", "NightLight"]`. Imate lahko več kot en pripomoček kazalnikov, tako da lahko različni razdelki prikazujejo različne podnabore.

## Preurejanje vrstice

Za premikanje stvari vam ni treba odpreti datoteke z nastavitvami. To naredite z miško:

- **Premaknite vrstico.** Primite prazen del vrstice okoli sredine in ga povlecite proti drugemu robu zaslona in vrstica se premakne tja. Levo, desno, zgoraj ali spodaj vse deluje in vsak pripomoček se prilagodi (navpične vrstice se vrnejo na kompaktne oblike zgolj z ikonami). Klik in držanje začne isti vlek.
- **Spremenite njeno ozadje.** Z levim dvoklikom na isti prazen prostor krožite skozi ozadja vrstice od prozornega do steklenega do neprozornega.
- **Premaknite pripomoček.** Povlecite kateri koli pripomoček, da ga preuredite ali vržete v drug razdelek. Drugi pripomočki se razmaknejo, da naredijo prostor tam, kjer bo pristal.

Sredina vrstice je škatla: kar koli je v njej, ostane centrirano kot ena skupina, pripomočki na obeh straneh pa visijo z njenih robov. Medtem ko vlečete pripomoček, se škatla prikaže kot obris ali kot črta čez vrstico, ko je prazna, in lahko spustite vanjo ali obnjo. Ko bi spust pristal v škatli, škatla zraste, da pripomoček sprejme.

Pripomoček, ki ga želite imeti pri roki, a ne vedno na očeh, lahko gre v predal sistemske vrstice: povlecite ga na sistemsko vrstico in predal se odpre, da ga sprejme. Tam sedi za ikonami aplikacij, prikaže se, kadar koli se prikaže predal, in drži svoj predal odprt, medtem ko je njegovo podokno odprto. Povlecite ga nazaj na vrstico, da ga vrnete.

Če bi raje izbirali iz menija, ima _Videz > Vrstica menija_ položaj, _Ozadje_ pa izbere, kako je vrstica narisana: _Neprozorno_, _Stekleno_ (prozorno, s tem, kar je za njim, zamegljeno) ali _Prozorno_.

Iste stvari imajo ukaze, kar je tisto, kar želite za postavitev z [dotfiles](44-dotfiles.md):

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

Še trije pripomočki so vgrajeni in privzeto izklopljeni za vrstico, ki deluje kot tista na računalniku, s katerega ste prišli. Prikazujejo se na vrstici ob vrhu ali dnu.

| Pripomoček | Kaj je | Kako ga vklopite |
| --- | --- | --- |
| Seznam oken | Okna delovnega prostora po ikoni in naslovu. Kliknite eno, da ga ostrite, ali da minimizirate tisto, v katerem ste; srednji klik ga zapre | `omarchy plugin enable omarchy.window-list` |
| Vrstica menija | Meniji za aplikacijo, v kateri ste, in njena okna ter en za sistem, ko meni Omarchy ni na vrstici | `omarchy plugin enable omarchy.menu-bar` |
| Naslov zaslona | Različica Omarchy in prosti pomnilnik | `omarchy plugin enable omarchy.screen-title` |

Seznam oken in vrstica menija prineseta tudi minimizirana okna nazaj. Brez enega od njiju dok, ki je izklopljen, pride ven, medtem ko je okno minimizirano.

Meni Omarchy lahko ob svojem logotipu nosi besedo, kot je Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skrivanje vrstice

`Super + Shift + Space` vrstico izklopi in spet vklopi. Podokna in bližnjice še naprej delujejo, le piksle dobite nazaj. Je tudi v meniju pod _Videz > Vrstica menija > Skrij_.

## Datoteka z nastavitvami

Vse je shranjeno v `~/.config/omarchy/shell.json` pod ključem `bar`. Tu je okleščena različica:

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

Vsak pripomoček je en vnos v eni od petih tabel postavitve in njegove nastavitve sedijo neposredno na tem vnosu. Ni ločene datoteke z nastavitvami in ni podobjekta `config`. `format`, `formatAlt` (na kar kroži desni klik) in `verticalFormat` ure vsi živijo prav tam na `{ "id": "omarchy.clock" }`.

`center` je škatla na sredini vrstice: vse v njej je centrirano na zaslonu kot ena skupina. `centerBegin` in `centerEnd` visita z obeh strani škatle, kar je način, kako ura ostane točno v sredini, tudi ko vreme in značka za posodobitev prihajata in odhajata. Dajte v `center` več kot en pripomoček in centrirani so skupaj; pustite ga praznega in `centerBegin` ter `centerEnd` se srečata na sredini vrstice.

Eno pravilo, ki si ga je vredno zapomniti: **ko imate svoj `shell.json`, šteje ta**. Dokler ničesar ne prilagodite, lupina bere privzeto datoteko Omarchy. V trenutku, ko povlečete pripomoček, zaženete `omarchy bar` ali datoteko uredite sami, je vaša. Omarchy svojih privzetih vrednosti ne združuje v vašo datoteko, tako da se novi privzeti pripomočki v prihodnjih izdajah Omarchy ne bodo samodejno pojavili na vaši vrstici. `omarchy bar defaults` vrne priloženo postavitev, kadar koli želite čist začetek.

Ista datoteka hrani tudi vaše časovne nastavitve mirovanja na najvišji ravni, zunaj ključa `bar`. Glejte [mirovanje](16-toggles-idle-screensaver.md#idle).
