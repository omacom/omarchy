# Kesta pluginad

Peaaegu kõik, mida sa Omarchy töölaual näed, on plugin: ülemine riba ja iga vidin sellel, paneelid, mis selle küljest alla avanevad, täisekraani ülekatted nagu emoji valija ja lõikelaua haldur, Omarchy menüü ise, lukustuskuva ning taustateenused, mis jälgivad sinu akut ja soojendavad öösel sinu ekraani. Need kõik töötavad ühe pikaealise programmi sees, mille nimi on `omarchy-shell` ja mis on ehitatud Quickshelli peale.

See on sinu jaoks oluline, sest see tähendab, et saad töölauda tükke välja lülitada, neid välja vahetada, lisada teiste tehtud tükke või kirjutada enda omad, ilma et peaksid puudutama ühtki rida Omarchy lähtekoodist.

Neid on kahte liiki:

- **Sisseehitatud pluginad** tulevad Omarchyga kaasa ja asuvad kaustas `$OMARCHY_PATH/shell/plugins/`. Nende id-d algavad kõik kujul `omarchy.`, näiteks `omarchy.clock`, `omarchy.network` ja `omarchy.notifications`. See eesliide on reserveeritud, nii et ükski teine plugin ei saa seda endale nõuda.
- **Kolmanda osapoole pluginad** on kõik, mida sa ise lisad, sinu enda katsetused või midagi, mille leidsid veebist. Need asuvad kaustas `~/.config/omarchy/plugins/` ja neile antakse kestast piiratum vaade kui sisseehitatutele.

## Kuidas näha, mis sul on

```
omarchy plugin list
```

See prindib iga plugina koos selle id, kas see on lubatud, kas see on sisseehitatud või kolmanda osapoole oma, selle liikide ja kuvatava nimega. Lisa `--json`, kui söödad seda millelegi muule.

## Nende sisse- ja väljalülitamine

Kasuta Omarchy menüüs (`Super + Space`) valikut _Setup > Plugins_, kus on Enable, Disable, Add, Clone ja Remove, igaühel valija, mis pakub ainult neid pluginaid, mis selle toimingu puhul mõistlikud on. Või terminalist:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Riba ise on plugin, millel puudub väljalülitatud olek. Alati on täpselt üks riba, nii et asendad selle teise lubamisega. Kus vidinad ribal asuvad, on kirjas jaotises [ülemine riba](09-the-top-bar.md).

Omarchy töölaua autoriseerimisviibad (Polkit) vajavad lukustuskuvalt kinnitust, et oled avatud. Kui keelad `omarchy.lock` ilma toimiva asenduseta, lükkab töölaud päringud tagasi ilma viipa näitamata, isegi siis, kui sa töölauda parasjagu kasutad. Käivita `omarchy plugin enable omarchy.lock` ja proovi toimingut uuesti. See ei muuda seda, kuidas `sudo` terminalis töötab.

## Plugina lisamine, mille keegi teine tegi

Alusta saidilt [plugins.omarchy.org](https://plugins.omarchy.org), mis on Omarchy kesta pluginate turuplats. Kolmanda osapoole plugin on lihtsalt git repo, mille juurkaustas on `manifest.json`, nii et lisad selle selle URL-iga menüüst _Setup > Plugins > Add_ või terminalist:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Enne kui see midagi teeb, näitab see sulle URL-i ja palub sul kinnitada. Võta seda tõsiselt: plugin on liivakastita kood, mis töötab sinu töölaua sees ja millel on juurdepääs kõigele, milleni sinu kasutajakonto ulatub. Omarchy hoiab oma autentimisteenused kolmanda osapoole plugina käeulatusest eemal, kuid see on ainus müür. Lisa ainult reposid, mida oled valmis käitama, ja loe need läbi enne, kui need lubad.

Plugina lisamine ainult kopeerib faile. See laadib repo alla, kontrollib, et tegu on kehtiva pluginaga, keeldub, kui mõni teine plugin juba sama id-d nõuab, ja liigutab selle kausta `~/.config/omarchy/plugins/<id>/`. See ei käivita kunagi midagi pluginast, ei käivita kunagi installikonksu ega küsi kunagi sudot. Ilma `--enable`-ta küsib see, kas soovid selle kohe sisse lülitada, ja sa võid öelda ei ning minna kõigepealt koodi lugema.

Et öelda, kuhu ribavidin läheb, anna sellele paigutus: `--section tray`, `--index 2` või `--before`/`--after` teise vidina suhtes. See lülitab selle kohe seal sisse, küsimata.

### Värskendamine

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ilma id-ta värskendab see iga plugina, mille oled gitist lisanud. See näitab sulle enne rakendamist erinevust ja keeldub värskendustest, mis kirjutaksid üle kohalikud muudatused või ignoreeritud failid. See valideerib värskenduse koos kõigi säilitatud kohalike muudatustega enne installitud koopia muutmist. Kui valideerimine ebaõnnestub, jäävad installitud versioon ja kohalikud muudatused selliseks, nagu need olid.

### Eemaldamine

```
omarchy plugin remove acme.weather
```

Eemaldamine keelab plugina kõigepealt, seejärel kustutab selle, kui see tuli gitist (repo on endiselt veebis), või eemaldab selle lingi, kui tegu on sümbolseosega. Käsitsi tehtud plugina kaust, millel pole git repot, liigutatakse otse kustutamise asemel ajatempliga varukoopiasse pluginate kausta sees.

## Sisseehitatud plugina kloonimine selle muutmiseks

See on minu lemmikosa. Kui soovid muuta, kuidas sisseehitatud vidin käitub, ära muuda faile kausta `$OMARCHY_PATH` all. Need kuuluvad paketi juurde ja järgmine värskendus kirjutab need üle. Klooni see selle asemel:

```
omarchy plugin clone omarchy.clock
```

See kopeerib terve plugina kausta `~/.config/omarchy/plugins/dhh.clock` (sinu kasutajanimi, mitte minu oma), nimetab selle ümber nimeks "My Clock", lubab selle ja lülitab kesta sisseehitatud pluginalt sinu koopiale üle, säilitades olemasoleva ribavidina asukoha ja sätted. Lisa `--edit`, et avada uus kaust kohe oma `$EDITOR`-is, mida menüü valik _Setup > Plugins > Clone_ sinu eest teebki.

Kasutajanime eesliide hoiab sinu klooni id sinu omana, nii et selle jagamine ei põrku kellegi teise omaga. Kõik, mis viitas nimele `omarchy.clock`, suunatakse sinu kloonile, nii et midagi muud ei pea värskendama. Ja kui sa selle sassi ajad, paneb `omarchy plugin remove dhh.clock` sisseehitatud plugina tagasi.

Faili salvestamine ükskõik kuhu kausta `~/.config/omarchy/plugins/` alla laadib plugina automaatselt uuesti, nii et saad toimetaja lahti jätta ja vaadata, kuidas sinu muudatused kohale jõuavad.

## Enda plugina kirjutamine

Plugin on kaust koos failiga `manifest.json` ja mõningase QML-iga, keelega, milles Quickshelli liidesed on kirjutatud. Manifest deklareerib `schemaVersion: 1`, ühe `id`, `name`, `version`, ühe või mitu `kinds` liiki ja ühe `entryPoints` objekti, mis osutab iga liigi QML-failile:

| Kind | Mis see on |
|------|------------|
| `bar-widget` | Komponent, mille aktiivne riba saab oma sektsiooni panna |
| `panel` | Püsiv või esilekutsutav hõljuv aken |
| `overlay` | Täisekraani ülekate |
| `menu` | Esilekutsutav menüüpind |
| `service` | Kasutajaliideseta peata üksikeksemplar |
| `bar` | Terve riba, mis asendab sisseehitatud riba |

Plugin võib korraga deklareerida mitu liiki: meediaplugin on nii `service` kui ka `bar-widget`. Ribavidinad saavad täiendava `barWidget` ploki kuvatava nime, kategooria, valikulise `defaultSection` ja `allowMultiple` väärtusega, mis ütleb, kas ribal on mõistlik omada neid rohkem kui ühte. Enamik vidinaid seab selle väärtuseks `false`; vahed ja indikaatorid seavad selle väärtuseks `true`.

Enne kui midagi avaldad, kontrolli seda:

```
omarchy plugin validate ./my-plugin
```

See käitab samu kontrolle, mida kest laadimisel teeb: skeemi versioon, nõutavad väljad, id, mis pole reserveeritud, sisestuspunktid, mis on turvalised suhtelised teed ja päriselt olemas, sisestuspunkt iga liigi jaoks, mida nõudsid, ja et kausta sees pole kuskil sümbolseoseid.

Plugina arendamiseks vaata [kesta teatmeteost](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ja [esimese osapoole pluginate kataloogi](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Mida kolmanda osapoole pluginad saavad ja ei saa teha

- Kolmanda osapoole plugin saab liidese, mis on piiratud selle enda teenuse ja elutsükliga, ilma otsese juurdepääsuta autentimisteenustele. Visuaalsed pluginad jagavad endiselt kesta QML-stseeni ja kogu plugina kood töötab kõige selle juurdepääsuga, milleni sinu kasutajakonto ulatub.
- Sisseehitatud plugina kloon säilitab ainult need konfiguratsiooni- ja kasutajaliidesekutsed, mida selle originaal vajas.
- Asendusriba saab näidata installitud vidinaid, kuid kolmanda osapoole vidin, mis sõltub omaenda taustateenusest, võib seal olla piiratud funktsionaalsusega, sest ribal pole lubatud taotleda teise plugina elavat teenust. Lülitu tagasi sisseehitatud ribale `omarchy.bar`, kui selline vidin vajab oma kaasteenust.

### Kuidas lubatud olekut salvestatakse

Lubatud olek asub failis `~/.config/omarchy/shell.json`. Kolmanda osapoole plugin on lubatud täpselt siis, kui selle id esineb kuskil selles failis: riba paigutuse kirjena, kirjena loendis `plugins[]` või väärtusena `bar.id`. Sisseehitatud pluginad, mis pole ribavidinad, on vastupidi: need on vaikimisi sees ja lülituvad välja ainult siis, kui need on loetletud loendis `disabledPlugins[]`.

## Enda oma maailmaga jagamine

Kui oled teinud midagi, mis sulle meeldib, pane see avalikku git reposse. See ongi kogu levitamise mehhanism: igaüks saab siis käivitada `omarchy plugin add` sinu URL-i vastu ja saab selle sekunditega tööle.

Et aidata inimestel see ka päriselt üles leida, pane see kirja saidil [plugins.omarchy.org](https://plugins.omarchy.org). See on ka esimene koht, kuhu vaadata, kui mõtled, kas keegi on juba ehitanud vidina, mida sa ise kirjutama hakkad. Sirvi seda enne alustamist!
