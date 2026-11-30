# Zgornja vrstica

Pas ob zgornjem robu zaslona je vrstica Omarchy. Ni pripeta statusna vrstica, temveč del lupine Omarchy, enega dolgo živečega procesa Quickshell, ki riše tudi meni, obvestila, pojavna okna OSD in zaklenjeni zaslon. Zato se popolnoma ujema z vsem ostalim in zato se plošča odpre takoj, namesto da bi zagnala novo aplikacijo.

Je tudi edini del namizja, ki je vedno na zaslonu, zato se splača vedeti, kaj počnejo vsi ti majhni glifi.

## Kaj je na njej privzeto

Vrstica ima tri razdelke. Na levi sta logotip Omarchy (zaganjalnik menija) in kazalniki delovnih prostorov. V sredini so kazalniki stanja, ura, Elsewhen (svetovna ura), vreme in značka za posodobitev Omarchy. Na desni: sistemski pladenj, razporeditev tipkovnice (kadar je nastavljena več kot ena razporeditev ali vnosna metoda), agenti, bluetooth, omrežje, zvok, zaslon in napajanje.

Nekaj od teh se prikaže le, kadar imajo kaj povedati. Razporeditev tipkovnice se prikaže le, če ste nastavili več kot eno razporeditev ali vnosno metodo. Značka za posodobitev se prikaže le, kadar čaka posodobitev Omarchy.

## Klikanje naokoli

Skoraj vsak gradnik nekaj naredi ob levem, desnem in srednjem kliku, več pa se jih odzove tudi na drsenje. To je del, ki ga ljudje spregledajo — desni in srednji gumb skrivata veliko dobrih stvari.

| Gradnik | Levi klik | Desni klik | Srednji klik / drsenje |
| --- | --- | --- | --- |
| Meni | Meni Omarchy | Nov terminal | — |
| Delovni prostori | Osredotoči ta delovni prostor na tem monitorju | — | Drsenje: naslednji/prejšnji delovni prostor |
| Ura | Pojavno okno koledarja | Preklapljanje med oblikami oznake | Srednji klik: izbirnik časovnega pasu |
| Svetovna ura | Plošča svetovne ure | Osveži | Srednji klik: osveži |
| Vreme | Pojavno okno z napovedjo | Celotno vreme kot obvestilo | Srednji klik: osveži |
| Zvok | Plošča za zvok | Utišaj | Srednji klik: plošča · drsenje: glasnost |
| Mikrofon | Utišaj mikrofon | — | Srednji klik: plošča za zvok · drsenje: vhodna glasnost |
| Omrežje | Plošča za omrežje | — | — |
| Bluetooth | Plošča za Bluetooth | Vklop/izklop radia | — |
| Zaslon | Plošča za zaslon | — | Drsenje: svetlost |
| Napajanje | Plošča za napajanje | Vklop/izklop odstotka baterije | — |
| Predstavnost | Predvajaj/premor | Pojavno okno s sliko naslovnice | Srednji klik: naslednja · drsenje: prejšnja/naslednja |
| Agenti | Plošča za agente | Zaženi svojega agenta | Srednji klik: osveži porabo |
| Pladenj | Lebdenje za razkritje predala | Desni klik na puščico za upravljanje | — |
| Posodobitev Omarchy | Zaženi posodobitev | — | — |

Vse v tej tabeli ni na vaši vrstici že takoj po namestitvi. Gradnik za predstavnost (trenutno predvajano prek MPRIS, z drsečim naslovom skladbe in izvajalcem) in gradnik za mikrofon sta vgrajena, a privzeto izklopljena — dodajte ju, če ju želite, kot je opisano v nadaljevanju.

## Plošče

Klik na ikono v vrstici odpre ploščo, ki je pravo pojavno okno z drsniki, seznami in navigacijo s tipkovnico, ne le namig. Vsaka ima tudi bližnjico, da vam nikoli ni treba meriti v 16-pikselski glif:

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
| `Super + Ctrl + 1-9` | Vklop/izklop n-te plošče v desnem razdelku |

Plošče niso izpisi stanja. Na njih dejansko opravite stvari:

- **Zvok** ima glavni drsnik za glasnost, izbirnik izhodne naprave in mešalnik za posamezne aplikacije, da lahko utišate tisti en zavihek brskalnika, ne da bi se dotaknili vsega drugega.
- **Omrežje** išče Wi-Fi, prikazuje moč signala, se povezuje in vam omogoča izbiro ponudnika DNS.
- **Bluetooth** navede vaše naprave s povezovanjem/prekinjanjem povezave in ravnmi baterije.
- **Napajanje** prikazuje statistiko baterije, grafikon ravni baterije in časa na napajanju v zadnjih 24 urah (lebdite nad uro, da vidite, kaj je porabila) skupaj s časom prižganega zaslona, omejuje polnjenje za varovanje baterije, preklaplja profile napajanja (zapomni si ločeno izbiro za baterijo in AC) in izpiše nekaj sistemskih informacij.
- **Zaslon** ima drsnik za svetlost, velikost besedila, prednastavitve skaliranja monitorja in — kadar imate več kot en zaslon — kontrolnike za posamezni monitor. Za podrobnejšo zgodbo glejte [zasloni](33-monitors.md).
- **Ura** odpre mesečno mrežo s številkami tednov po ISO in pomikanjem po mesecih.
- **Svetovna ura** ima vrstico za vsako mesto, z njegovim vremenom in potekom njegovega dne. Iskanje najde tudi manjše kraje, ne le časovne pasove, zato je Fort Lauderdale Fort Lauderdale in ne New York. Če vrstica na vrhu imenuje napačno mesto, jo kliknite in povejte, kje ste; izberite kraj v drugem časovnem pasu in sistemska ura se premakne tja, kar pride prav na potovanju. Lebdite nad mestom in kliknite gumb z osebo, da poveste, kdo tam živi — navadna imena ali `@` GitHub ročaji, da s seboj pripeljete tudi njihove obraze.

Vsaka plošča sprejema tako tipkovnico kot miško: puščice premikajo, Return aktivira, Tab pomakne na sosednjo ploščo in Escape zapre.

`Super + Ctrl + 1-9` šteje plošče od leve proti desni v desnem razdelku in preskoči pladenj, saj ta nima svoje plošče. Številka se torej ujema z ikono, na katero bi pokazali.

### Tailscale in Dropbox

Še dva gradnika se na vrstici prikažeta šele, ko iz **Namestitev → Storitev** namestite pripadajočo storitev, in oba se splača poznati, ker počneta več kot le poročata o stanju.

Plošča **Tailscale** povezuje in prekinja povezavo s tailnet, preklaplja med računi in izbira izhodno vozlišče (na tem seznamu so tako vaše naprave kot regije Mullvad). Brska tudi po vaših napravah — in kadar je ena izbrana, `s` pošlje datoteke nanjo prek Taildrop, kar je najhitrejši način za premik datoteke na telefon ali drug prenosnik. `c` kopira IP naprave, `n` njeno ime in `d` njeno polno ime DNS. Na vsaki vrstici naprave je tudi gumb za pošiljanje, če raje klikate. Enako iz terminala naredi `omarchy tailscale send <machine> [file...]`.

Plošča **Dropbox** ureja prijavo, prikazuje, koliko prostora za shranjevanje ste porabili, in navede nedavno sinhronizirane datoteke.

Odstranitev katere koli storitve njen gradnik odstrani z vrstice.

## Kazalniki

Majhna skupina v sredini je gradnik kazalnikov. To so glifi stanja za načine, ki ste jih vklopili: ne moti, nočna lučka, v čakalni vrsti [opomnik](09-reminders.md), aktivno snemanje zaslona in ostani buden, poleg tega pa opozorila, kadar je vklopljen sudo brez gesla ali je nekdo povezan z oddaljeno sejo. Svetijo, kadar je način aktiven, sicer pa se umaknejo — lebdite tik ob njih, kjer bi sedeli neaktivni, da pokukate k njim. Klik na kazalnik ta način vklopi ali izklopi. Še eden je le za prikaz stanja: oddaljena seja sveti rdeče, kadar je nekdo prek gliff povezan s to napravo.

Če želite, da so vedno vidni, na gradniku nastavite `alwaysShow` na `true`. In če vas zanimajo le nekateri, v `items` navedite tiste, ki jih želite: `["Dnd", "Reminder", "NightLight"]`. Gradnikov kazalnikov lahko imate več kot enega, tako da lahko različni razdelki prikazujejo različne podnabore.

## Preurejanje vrstice

Vrstica se nastavi sama. Za premikanje stvari vam ni treba odpirati nastavitvene datoteke.

Primite prazen del vrstice okoli sredine in ga povlecite proti drugemu robu zaslona, in vrstica se premakne tja — levo, desno, zgoraj ali spodaj, vse deluje, vsak gradnik pa se prilagodi (navpične vrstice se umaknejo v kompaktne oblike samo z ikonami). Klik in držanje začne isti povlek. Dvokliknite z levim gumbom na isti prazen prostor, da krožite med ozadji vrstice od prozornega do steklenega do neprozornega. Kateri koli gradnik povlecite, da ga preuredite ali vržete v drug razdelek; drugi gradniki se razmaknejo, da naredijo prostor, kjer bo pristal.

Sredina vrstice je škatla: karkoli je v njej, ostane na sredini kot ena skupina, gradniki na obeh straneh pa visijo ob njenih robovih. Med vlečenjem gradnika se škatla pokaže kot oris ali, kadar je prazna, kot črta čez vrstico, spustite pa lahko vanjo ali obnjo. Kadar bi spust pristal v škatli, škatla zraste, da gradnik sprejme.

Gradnik, ki ga želite imeti pri roki, a ne vedno na očeh, lahko gre v predal pladnja: povlecite ga na pladenj in predal se odpre, da ga sprejme. Tam sedi za ikonami aplikacij, pokaže se, kadar koli se pokaže predal, in predal drži odprt, medtem ko je njegova plošča odprta. Povlecite ga nazaj na vrstico, da ga vrnete.

Če raje izbirate iz menija, ima **Videz → Menijska vrstica** položaj, **Ozadje vrstice** pa izbere, kako se vrstica riše: **Neprozorna vrstica**, **Steklena vrstica** (prosojna, s tem, kar je za njo, zamegljenim) ali **Prozorna vrstica**.

Enake stvari imajo ukaze, kar je tisto, kar želite za namestitev [dotfiles](31-dotfiles.md):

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

## Skrivanje vrstice

`Super + Shift + Space` vrstico izklopi in znova vklopi, ne da bi pokončal lupino — plošče in bližnjice delujejo še naprej, vi pa dobite piksle nazaj. Na voljo je tudi v meniju pod **Videz → Menijska vrstica → Skrij vrstico**.

## Nastavitvena datoteka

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

Vsak gradnik je en vnos v eni od petih tabel postavitve, njegove nastavitve pa sedijo v vrstici na tem vnosu — ni ločene datoteke z nastavitvami in ni podobjekta `config`. `format`, `formatAlt` (na kar preklopi desni klik) in `verticalFormat` ure vse živijo prav tam na `{ "id": "omarchy.clock" }`.

`center` je škatla na sredini vrstice: vse v njej je kot ena skupina na sredini zaslona. `centerBegin` in `centerEnd` visita ob straneh škatle, zato ura ostane točno na sredini, tudi ko značka za vreme in posodobitev prihajata in odhajata. V `center` dajte več kot en gradnik in na sredini bodo skupaj; pustite ga praznega in `centerBegin` in `centerEnd` se srečata na sredini vrstice.

Eno pravilo, ki si ga je vredno zapomniti: **ko imate svoj `shell.json`, je ta kanoničen**. Dokler ničesar ne prilagodite, lupina bere privzeto datoteko Omarchy. V trenutku, ko povlečete gradnik, zaženete `omarchy bar` ali datoteko uredite sami, je vaša — globokega spajanja ni, zato se novi privzeti gradniki v prihodnjih izdajah Omarchy na vaši vrstici ne bodo prikazali samodejno. `omarchy bar defaults` privzeto postavitev vrne, kadar koli želite čist začetek.

Ista datoteka na najvišji ravni, zunaj ključa `bar`, hrani tudi vaše časovnike nedejavnosti: `idle.screensaver` in `idle.lock`, oba v sekundah, odkar ste postali nedejavni. Privzeti ohranjevalnik zaslona se tako vklopi pri 150 sekundah, zaklepanje pa pri 300.
