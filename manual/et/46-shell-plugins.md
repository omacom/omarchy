# Kesta pistikprogrammid

Peaaegu kõik, mida sa Omarchy töölaual näed, on pistikprogramm: ülemine riba ja iga vidin sellel, paneelid, mis selle alt välja kukuvad, täisekraani ülekatted nagu emotikonivalija ja lõikelauahaldur, Omarchy menüü ise, lukustuskuva ning taustateenused, mis jälgivad su akut ja soojendavad su ekraani öösel. Need kõik töötavad ühe pikaealise programmi sees, mille nimi on `omarchy-shell` ja mis on ehitatud Quickshellile.

See on sinu jaoks oluline, sest see tähendab, et saad töölaua osi välja lülitada, neid välja vahetada, lisada teiste tehtud osi või kirjutada oma, ilma Omarchy lähtekoodi ühtki rida puudutamata.

Neid on kahte liiki:

- **Sisseehitatud pistikprogrammid** tulevad Omarchyga kaasa ja asuvad kaustas `$OMARCHY_PATH/shell/plugins/`. Nende id-d algavad kõik tekstiga `omarchy.`, näiteks `omarchy.clock`, `omarchy.network` ja `omarchy.notifications`. See eesliide on reserveeritud, nii et keegi teine pistikprogramm seda endale võtta ei saa.
- **Kolmandate osapoolte pistikprogrammid** on kõik, mille sa ise lisad, sinu enda katsetused või midagi, mille leidsid internetist. Need asuvad kaustas `~/.config/omarchy/plugins/` ja neil on kestale piiratum juurdepääs kui sisseehitatud pistikprogrammidel.

## Olemasolevate pistikprogrammide vaatamine

```
omarchy plugin list
```

See prindib iga pistikprogrammi koos selle id, sellega, kas see on lubatud, kas see on sisseehitatud või kolmanda osapoole oma, selle liikide ja kuvatava nimega. Lisa `--json`, kui annad selle väljundi mõnele teisele programmile.

## Nende sisse- ja väljalülitamine

Kasuta Omarchy menüüs (`Super + Space`) valikut _Seadistus > Pistikprogrammid_, kus on Luba, Keela, Lisa, Klooni ja Eemalda, igaühel valija, mis pakub ainult neid pistikprogramme, millel selle toimingu puhul mõtet on. Või terminalist:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Riba ise on pistikprogramm, millel puudub väljalülitatud olek. Alati on täpselt üks riba, seega vahetad sa selle välja, lubades mõne teise. See, kus vidinad ribal asuvad, on kaetud jaotises [ülemine riba](09-the-top-bar.md).

## Kellegi teise tehtud pistikprogrammi lisamine

Alusta saidilt [plugins.omarchy.org](https://plugins.omarchy.org), mis on Omarchy kesta pistikprogrammide turg. Kolmanda osapoole pistikprogramm on lihtsalt git repo, mille juurkaustas on `manifest.json`, seega lisad sa ühe selle URL-iga, valikust _Seadistus > Pistikprogrammid > Lisa pistikprogramm_ või terminalist:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Enne kui see midagi teeb, näitab see sulle URL-i ja palub sul kinnitada. Võta seda tõsiselt: pistikprogramm on ilma liivakastita kood, mis töötab sinu töölaua sees ja millel on juurdepääs kõigele, milleni sinu kasutajakonto ulatub. Omarchy hoiab oma autentimisteenused kolmanda osapoole pistikprogrammi käeulatusest eemal, kuid see on ainus müür. Lisa ainult reposid, mida oled valmis käitama, ja loe need enne läbi, kui need lubad.

Pistikprogrammi lisamine ainult kopeerib faile. See laadib repo alla, kontrollib, et tegu on kehtiva pistikprogrammiga, keeldub, kui mõni teine pistikprogramm sama id juba endale võtab, ja teisaldab selle kausta `~/.config/omarchy/plugins/<id>/`. See ei käita pistikprogrammist kunagi midagi, ei täida kunagi installimiskonksu ega küsi kunagi sudo õigusi. Ilma liputa `--enable` küsib see, kas soovid selle kohe sisse lülitada, ja sa võid öelda ei ning minna kõigepealt koodi lugema.

Et öelda, kuhu ribavidin läheb, anna sellele paigutus: `--section tray`, `--index 2` või `--before`/`--after` koos mõne teise vidinaga. See lülitab selle kohe seal sisse, küsimata.

### Värskendamine

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ilma id-ta värskendab see iga pistikprogrammi, mille sa gitist lisasid. See näitab sulle enne rakendamist erinevust, keeldub värskendamast, kui sul on kohalikke muudatusi, millest see kiiresti edasi liikuda ei saa, ja läheb tagasi eelmisele versioonile, kui uus versioon valideerimisel läbi kukub.

### Eemaldamine

```
omarchy plugin remove acme.weather
```

Eemaldamine keelab pistikprogrammi kõigepealt, seejärel kustutab selle, kui see tuli gitist (repo on endiselt internetis), või eemaldab selle lingi, kui tegu on sümboolse lingiga. Käsitsi tehtud pistikprogrammikaust, millel git repo puudub, teisaldatakse otse kustutamise asemel pistikprogrammide kataloogi sees olevasse ajatempliga varukoopiasse.

## Sisseehitatud pistikprogrammi kloonimine selle muutmiseks

See on minu lemmikosa. Kui soovid muuta, kuidas sisseehitatud vidin käitub, ära muuda faile kaustas `$OMARCHY_PATH`. Need kuuluvad paketi juurde ja järgmine värskendus kirjutab need üle. Klooni see selle asemel:

```
omarchy plugin clone omarchy.clock
```

See kopeerib kogu pistikprogrammi kausta `~/.config/omarchy/plugins/dhh.clock` (sinu kasutajanimi, mitte minu oma), nimetab selle ümber nimeks "Minu kell", lubab selle ja lülitab kesta sisseehitatud versioonilt sinu koopiale, säilitades olemasoleva ribavidina asukoha ja seaded. Lisa `--edit`, et avada uus kataloog kohe oma `$EDITOR`-is, mida menüü valik _Seadistus > Pistikprogrammid > Klooni pistikprogramm_ sinu eest teeb.

Kasutajanime eesliide hoiab sinu klooni id sinu omana, nii et selle jagamine ei lähe kellegi teise omaga vastuollu. Kõik, mis viitas nimele `omarchy.clock`, suunatakse sinu kloonile, seega ei vaja miski muu värskendamist. Ja kui sa sellega segaduse tekitad, paneb `omarchy plugin remove dhh.clock` sisseehitatud versiooni tagasi.

Faili salvestamine ükskõik kuhu kausta `~/.config/omarchy/plugins/` alla laadib pistikprogrammi automaatselt uuesti, nii et võid toimetaja lahti jätta ja vaadata, kuidas su muudatused kohale jõuavad.

## Oma pistikprogrammi kirjutamine

Pistikprogramm on kataloog, milles on `manifest.json` ja mõningane QML, keel, milles Quickshelli liidesed on kirjutatud. Manifest deklareerib `schemaVersion: 1`, `id`, `name`, `version`, ühe või mitu `kinds` väärtust ning `entryPoints` objekti, mis viitab iga liigi QML-failile:

| Liik | Mis see on |
|------|------------|
| `bar-widget` | Komponent, mille aktiivne riba saab sektsiooni paigutada |
| `panel` | Püsiv või esilekutsutud ujuv aken |
| `overlay` | Täisekraani ülekattekiht |
| `menu` | Esilekutsutud menüüpind |
| `service` | Kasutajaliideseta peata üksikeksemplar |
| `bar` | Täielik riba, mis asendab sisseehitatud riba |

Pistikprogramm võib korraga deklareerida mitu liiki: meediapistikprogramm on nii `service` kui ka `bar-widget`. Ribavidinad saavad täiendava `barWidget` ploki kuvatava nime, kategooria, valikulise `defaultSection` väärtuse ja `allowMultiple` väärtusega, mis ütleb, kas ribal on mõtet hoida neist rohkem kui ühte. Enamik vidinaid seab selle väärtuseks `false`; vaheelemendid ja näidikud seavad selle väärtuseks `true`.

Enne kui midagi avaldad, kontrolli seda:

```
omarchy plugin validate ./my-plugin
```

See käitab samu kontrolle, mida kest laadimise ajal teeb: skeemi versioon, nõutavad väljad, id, mis ei ole reserveeritud, sisestuspunktid, mis on turvalised suhtelised teed ja tegelikult olemas, sisestuspunkt iga liigi kohta, mille sa deklareerisid, ning et kausta sees ei oleks kusagil sümboolseid linke.

Pistikprogrammide arendamiseks vaata [kesta viitedokumentatsiooni](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ja [Omarchy enda pistikprogrammide kataloogi](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Mida kolmandate osapoolte pistikprogrammid saavad ja mida ei saa teha

- Kolmanda osapoole pistikprogramm saab liidese, mille ulatus piirdub selle enda teenuse ja elutsükliga, ilma otsese juurdepääsuta autentimisteenustele. Visuaalsed pistikprogrammid jagavad siiski kesta QML-stseeni ja kogu pistikprogrammi kood töötab juurdepääsuga kõigele, milleni sinu kasutajakonto ulatub.
- Sisseehitatud pistikprogrammi kloon säilitab ainult need konfiguratsiooni- ja UI-kutsed, mida selle originaal vajas.
- Asendusriba saab näidata installitud vidinaid, kuid kolmanda osapoole vidinal, mis sõltub oma taustateenusest, võib seal olla piiratud funktsionaalsus, sest ribal ei ole lubatud taotleda teise pistikprogrammi reaalajas töötavat teenust. Lülitu tagasi sisseehitatud `omarchy.bar` peale, kui selline vidin vajab oma kaasteenust.

### Kuidas lubatud olekut salvestatakse

Lubatud olek asub failis `~/.config/omarchy/shell.json`. Kolmanda osapoole pistikprogramm on lubatud täpselt siis, kui selle id esineb kuskil selles failis: riba paigutuse kirjena, kirjena loendis `plugins[]` või väärtusena `bar.id`. Sisseehitatud pistikprogrammid, mis ei ole ribavidinad, toimivad vastupidiselt: need on vaikimisi sisse lülitatud ja lülituvad välja ainult siis, kui need on loetletud loendis `disabledPlugins[]`.

## Oma pistikprogrammi jagamine maailmaga

Kui oled teinud midagi, mis sulle meeldib, pane see avalikku git reposse. See on kogu levitamismehhanism: igaüks saab seejärel käitada käsku `omarchy plugin add` sinu URL-iga ja saada selle sekunditega tööle.

Et aidata inimestel see tegelikult üles leida, lisa see saidile [plugins.omarchy.org](https://plugins.omarchy.org). See on ka esimene koht, kuhu vaadata, kui mõtled, kas keegi on juba ehitanud vidina, mida sa kohe kirjutama hakkad. Sirvi seda enne alustamist!
