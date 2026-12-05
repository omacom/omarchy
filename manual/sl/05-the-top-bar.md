# Zgornja vrstica

Trak na vrhu zaslona je vrstica Omarchy. Ni pripeta vrstica stanja, temveč del lupine Omarchy, enega dolgo živečega procesa Quickshell, ki riše tudi meni, obvestila, pojavna okna OSD in zaklenjeni zaslon. Zato se popolnoma ujema s temo vsega drugega in zato se panel odpre takoj, namesto da bi zagnal novo aplikacijo.

Je tudi edini del namizja, ki je vedno na zaslonu, zato se splača vedeti, kaj počnejo vsi ti majhni glifi.

## Kaj je na njej privzeto

Vrstica ima tri razdelke. Na levi sta logotip Omarchy (zaganjalnik menija) in kazalniki delovnih prostorov. V sredini so kazalniki stanja, ura, Elsewhen (svetovna ura), vreme in značka za posodobitev Omarchy. Na desni: sistemska vrstica, razporeditev tipkovnice (kadar je nastavljenih več kot ena razporeditev ali način vnosa), agenti, bluetooth, zvok, omrežje, zaslon in napajanje.

Nekaj od teh se prikaže le, kadar imajo kaj povedati. Razporeditev tipkovnice se prikaže le, če ste nastavili več kot eno razporeditev ali način vnosa. Značka za posodobitev se prikaže le, kadar čaka posodobitev Omarchy. Na desni sedita še dva pripomočka, ki se prikažeta le, kadar sta uporabna: pripomoček za kamero, medtem ko je vaša spletna kamera v uporabi, z gamo, kontrastom in nasičenostjo za njeno sliko, ter pripomoček Shure MV7+, medtem ko je ta mikrofon priklopljen.

## Klikanje naokoli

Skoraj vsak pripomoček nekaj naredi ob levem, desnem in srednjem kliku, več pa se jih odzove tudi na drsenje. To je del, ki ga ljudje spregledajo — desni in srednji gumb sta tista, kjer se skriva veliko dobrih stvari.

| Pripomoček | Levi klik | Desni klik | Srednji klik / drsenje |
| --- | --- | --- | --- |
| Menu | Meni Omarchy | Nov terminal | — |
| Workspaces | Osredotoči ta delovni prostor na tem monitorju | — | Drsenje: naslednji/prejšnji delovni prostor |
| Clock | Pojavno okno koledarja | Preklapljanje med oblikami oznake | Srednji klik: izbirnik časovnega pasu |
| World clock | Panel svetovne ure | Osveži | Srednji klik: osveži |
| Weather | Pojavno okno napovedi | Celotno vreme kot obvestilo | Srednji klik: osveži |
| Audio | Panel za zvok | Utišaj | Srednji klik: panel · drsenje: glasnost |
| Microphone | Utišaj mikrofon | — | Srednji klik: panel za zvok · drsenje: vhodna glasnost |
| Network | Panel za omrežje | — | — |
| Bluetooth | Panel za Bluetooth | Vklopi/izklopi radio | — |
| Display | Panel za zaslon | — | Drsenje: svetlost |
| Power | Panel za napajanje | Vklopi/izklopi odstotek baterije | — |
| Media | Predvajaj/premor | Pojavno okno s sliko ovitka | Srednji klik: naslednja · drsenje: prejšnja/naslednja |
| Agents | Panel za agente | Zaženi svojega agenta | Srednji klik: osveži porabo |
| Tray | Zadrži kazalec, da razkriješ predal | Desni klik na ševron za upravljanje | — |
| Omarchy update | Zaženi posodobitev | — | — |

Ni vse v tej tabeli privzeto na vaši vrstici. Pripomoček za medije (trenutno predvajano prek MPRIS, z drsečim naslovom skladbe in izvajalcem) in pripomoček za mikrofon sta vgrajena, a privzeto izklopljena — dodajte ju, če ju želite, kot je opisano spodaj.

## Paneli

Klik na ikono v vrstici odpre panel, ki je pravo pojavno okno z drsniki, seznami in krmarjenjem s tipkovnico, ne le namig. Vsak ima tudi bližnjico, tako da vam nikoli ni treba meriti v 16-pikselni glif:

| Bližnjica | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Vklopi/izklopi n-ti panel v desnem razdelku |

Paneli niso le prikazi. Na njih dejansko kaj naredite:

- **Audio** ima glavni drsnik za glasnost, izbirnik izhodne naprave in mešalnik za posamezne aplikacije, tako da lahko utišate tisti en zavihek brskalnika, ne da bi se dotaknili vsega drugega.
- **Network** išče Wi-Fi, prikazuje moč signala, se povezuje in vam omogoča izbiro ponudnika DNS.
- **Bluetooth** navede vaše naprave z možnostjo povezave/prekinitve povezave in ravnmi baterije.
- **Power** prikazuje napolnjenost, velikost in zdravje vaše baterije, grafikon ravni baterije in časa na napajanju v zadnjih 24 urah (zadržite kazalec nad uro, da vidite, kaj je porabila) skupaj s časom vklopljenega zaslona, prikazuje, koliko baterije je porabilo zadnje spanje, omejuje polnjenje, da varčuje z baterijo (z enkratnim dopolnjevanjem do 100 %, kadar potujete), in preklaplja profile napajanja (zapomni si ločeno izbiro za baterijo in AC).
- **Display** prikazuje en zaslon naenkrat, z njegovo svetlostjo, velikostjo besedila, merilom, ločljivostjo in hitrostjo osveževanja. Pri več kot enem zaslonu zemljevid spodaj prikazuje vse v njihovih relativnih velikostih: povlecite enega poleg drugega, da jih razporedite, z desno tipko kliknite enega, da ga zavrtite, ali preklopite celotno postavitev med Extend in Mirror. Glejte [zasloni](33-monitors.md) za podrobnejšo zgodbo.
- **Clock** odpre mesečno mrežo s številkami tednov ISO in pomikanjem po mesecih.
- **World clock** ima vrstico za vsako mesto, z njegovim vremenom in potekom njegovega dneva. Iskanje najde tudi kraje in ne le časovne pasove, tako da je Fort Lauderdale Fort Lauderdale in ne New York. Če vrstica na vrhu imenuje napačno mesto, jo kliknite in povejte, kje ste; izberite kraj v drugem časovnem pasu in tja se premakne tudi sistemska ura, kar pride prav, kadar potujete. Zadržite kazalec nad mestom in kliknite gumb z osebo, da poveste, kdo tam živi — navadna imena ali uporabniška imena GitHub z `@`, da zraven pripeljete še njihove obraze.

Vsak panel sprejema tako tipkovnico kot miško: puščice premikajo, Return aktivira, Tab skoči na sosednji panel in Escape zapre.

`Super + Ctrl + 1-9` šteje panele z leve proti desni v desnem razdelku in preskoči sistemsko vrstico, saj ta nima svojega panela. Številka tako ustreza ikoni, ki bi jo pokazali.

### Tailscale in Dropbox

Še dva pripomočka se prikažeta na vrstici šele, ko iz **Install → Service** namestite ustrezno storitev, in oba se splača poznati, saj počneta več kot le poročata o stanju.

Panel **Tailscale** povezuje in prekinja povezavo s tailnetom, preklaplja med računi in izbere izhodno vozlišče (na tem seznamu se prikažejo tako vaši računalniki kot regije Mullvad). Prebrska tudi vaše računalnike — in ko je eden izbran, `s` pošlje datoteke nanj prek Taildrop, kar je najhitrejši način, da datoteko premaknete na telefon ali drug prenosnik. `c` kopira IP računalnika, `n` njegovo ime in `d` njegovo polno ime DNS. Na vsaki vrstici računalnika je tudi gumb za pošiljanje, če raje klikate. Isto iz terminala naredi `omarchy tailscale send <machine> [file...]`.

Panel **Dropbox** skrbi za prijavo, prikazuje, koliko prostora za shranjevanje ste porabili, in navede nedavno sinhronizirane datoteke.

Odstranitev katere koli storitve njen pripomoček vzame z vrstice.

## Kazalniki

Majhna gruča v sredini je pripomoček s kazalniki. To so glifi stanja za načine, ki ste jih vklopili: ne moti, nočna svetloba, [opomnik](09-reminders.md) v čakalni vrsti, aktivno snemanje zaslona in budnost, poleg tega pa še rdeča opozorila, medtem ko sta vklopljena sudo brez gesla ali [prijava brez gesla](48-security.md#passwordless-login). Zasvetijo, kadar je način aktiven, sicer pa se umaknejo s poti — zadržite kazalec tik ob njih, kjer bi sedeli neaktivni, da pokukate vanje. Klik na kazalnik ta način vklopi ali izklopi. Še eden je le za stanje: oddaljena seja sveti rdeče, medtem ko je nekdo povezan s tem računalnikom prek gliff.

Če želite, da so vedno vidni, na pripomočku nastavite `alwaysShow` na `true`. In če vas zanimajo le nekateri, v `items` navedite tiste, ki jih želite: `["Dnd", "Reminder", "NightLight"]`. Pripomočkov s kazalniki lahko imate več kot enega, tako da lahko različni razdelki prikazujejo različne podnabore.

## Preurejanje vrstice

Vrstica se nastavi sama. Za premikanje stvari vam ni treba odpreti konfiguracijske datoteke.

Primite prazen del vrstice okoli sredine in ga povlecite proti drugemu robu zaslona in vrstica se premakne tja — levo, desno, zgoraj ali spodaj, vse deluje, vsak pripomoček pa se prilagodi (navpične vrstice se vrnejo na kompaktne oblike samo z ikonami). Isti vlek začne klik z zadržanjem. Na isti prazen prostor dvokliknite z levo tipko, da preklopite ozadje vrstice z jasnega na stekleno in na neprozorno. Vsak pripomoček povlecite, da ga preuredite ali vržete v drug razdelek; drugi pripomočki se razmaknejo, da naredijo prostor tam, kjer bo pristal.

Sredina vrstice je škatla: karkoli je v njej, ostane na sredini kot ena skupina, pripomočki na obeh straneh pa visijo z njenih robov. Medtem ko vlečete pripomoček, se škatla prikaže kot obris ali kot črta čez vrstico, kadar je prazna, in ga lahko spustite vanjo ali poleg nje. Kadar bi spust pristal v škatli, se škatla poveča, da pripomoček sprejme.

Pripomoček, ki ga želite imeti pri roki, a ne vedno na očeh, lahko gre v predal sistemske vrstice: povlecite ga na sistemsko vrstico in predal se odpre, da ga sprejme. Tam sedi za ikonami aplikacij, se prikaže, kadar koli se predal, in drži svoj predal odprt, medtem ko je njegov panel odprt. Povlecite ga nazaj na vrstico, da ga vrnete.

Če bi raje izbirali iz menija, ima **Appearance → Menu Bar** položaj, **Bar Background** pa izbere, kako se vrstica nariše: **Opaque Bar**, **Glassy Bar** (prosojna, s tem, kar je za njo, zamegljenim) ali **Clear Bar**.

Iste stvari imajo ukaze, kar želite za namestitev [dotfiles](31-dotfiles.md):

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

## Skrivanje vrstice

`Super + Shift + Space` vrstico izklopi in znova vklopi, ne da bi ubil lupino — paneli in bližnjice delujejo še naprej, le piksle dobite nazaj. Na voljo je tudi v meniju pod **Appearance → Menu Bar → Hide Bar**.

## Konfiguracijska datoteka

Vse je shranjeno v `~/.config/omarchy/shell.json`, pod ključem `bar`. Tukaj je okleščena različica:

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

Vsak pripomoček je en vnos v eni od petih tabel postavitve in njegove nastavitve sedijo neposredno na tem vnosu — ni ločene datoteke z nastavitvami in ni podobjekta `config`. Usklajevalnikova `format`, `formatAlt` (tista, na katero preklopi desni klik) in `verticalFormat` živijo prav tam na `{ "id": "omarchy.clock" }`.

`center` je škatla na sredini vrstice: vse v njej je na zaslonu centrirano kot ena skupina. `centerBegin` in `centerEnd` visita z obeh strani škatle, tako ura ostane točno na sredini, tudi ko značka za vreme in posodobitev prihajata in odhajata. V `center` dajte več kot en pripomoček in centrirani so skupaj; pustite jo prazno in `centerBegin` ter `centerEnd` se srečata na sredini vrstice.

Eno pravilo, ki si ga je vredno zapomniti: **ko imate svojo `shell.json`, je ta kanonična**. Dokler ne prilagodite ničesar, lupina bere privzeto datoteko Omarchy. V trenutku, ko povlečete pripomoček, zaženete `omarchy bar` ali datoteko uredite sami, je vaša — globokega združevanja ni, zato se novi privzeti pripomočki v prihodnjih izdajah Omarchy na vaši vrstici ne bodo prikazali samodejno. `omarchy bar defaults` vrne dobavljeno postavitev, kadar koli želite čist začetek.

Ista datoteka na najvišji ravni, zunaj ključa `bar`, hrani tudi vaše časovne nastavitve nedejavnosti: `idle.screensaver` in `idle.lock`, obe v sekundah od vaše nedejavnosti. Privzeti ohranjevalnik zaslona se tako vklopi pri 150 sekundah, zaklepanje pa pri 300.
