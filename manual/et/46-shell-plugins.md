# Kesta pluginad

Peaaegu kõik, mida sa Omarchy töölaual näed, on plugin: ülariba ja iga vidin sellel, paneelid, mis selle alt välja langevad, täisekraani ülekatted nagu emoji valija ja lõikepuhvri haldur, Omarchy menüü ise, lukustuskuva ning taustateenused, mis jälgivad su akut ja muudavad ekraani öösel soojemaks. Need kõik töötavad ühe pikaealise programmi sees nimega `omarchy-shell`, mis on ehitatud Quickshelli peale.

See on sinu jaoks oluline, sest see tähendab, et sa saad töölaua osi välja lülitada, neid välja vahetada, lisada teiste tehtud pluginaid või kirjutada oma pluginaid, ilma et peaksid puudutama ühtegi rida Omarchy lähtekoodist.

Neid on kahte liiki:

- **Sisseehitatud pluginad** tarnitakse koos Omarchyga ja asuvad kaustas `$OMARCHY_PATH/shell/plugins/`. Nende id-d algavad kõik prefiksiga `omarchy.`, nagu `omarchy.clock`, `omarchy.network` ja `omarchy.notifications`. See prefiks on reserveeritud, nii et keegi teine ei saa seda oma pluginale nõuda.
- **Kolmanda osapoole pluginad** on kõik, mida sa ise lisad, sinu enda eksperimendid või midagi, mille sa internetist leidsid. Need asuvad kaustas `~/.config/omarchy/plugins/` ja neil on kestale piiratum juurdepääs kui sisseehitatud pluginatel.

## Kuidas näha, mis sul olemas on

```
omarchy plugin list
```

See prindib iga plugina koos selle id, sellega, kas see on lubatud, kas see on sisseehitatud või kolmanda osapoole oma, selle liikide ja kuvatava nimega. Lisa `--json`, kui sa söödad seda millelegi muule.

## Nende sisse- ja väljalülitamine

Kasuta Omarchy menüüs (`Super + Space`) valikut _Setup > Plugins_, kus on Enable, Disable, Add, Clone ja Remove, igaühel valija, mis pakub ainult neid pluginaid, millel on selle tegevuse jaoks mõtet. Või terminalist:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Riba ise on plugin, millel ei ole väljalülitatud olekut. Alati on täpselt üks riba, nii et sa asendad selle teise lubamisega. See, kus vidinad ribal asuvad, on käsitletud teemas [ülariba](09-the-top-bar.md).

## Teise tehtud plugina lisamine

Alusta saidilt [plugins.omarchy.org](https://plugins.omarchy.org), mis on Omarchy kesta pluginate turuplats. Kolmanda osapoole plugin on lihtsalt git repo, mille juurkaustas on fail `manifest.json`, nii et sa lisad selle selle URL-iga, valikust _Setup > Plugins > Add_ või terminalist:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Enne kui see midagi teeb, näitab see sulle URL-i ja palub sul kinnitada. Võta seda tõsiselt: plugin on liivakastita kood, mis töötab sinu töölaua sees ja millel on juurdepääs kõigele, milleni sinu kasutajakonto ulatub. Omarchy hoiab oma autentimisteenused kolmanda osapoole plugina käeulatusest eemal, aga see on ainus müür. Lisa ainult reposid, mida sa oled nõus käitama, ja loe need läbi, enne kui sa need lubad.

Plugina lisamine ainult kopeerib faile. See laadib repo alla, kontrollib, et tegu on kehtiva pluginaga, keeldub, kui mõni teine plugin juba sama id-d nõuab, ja liigutab selle kausta `~/.config/omarchy/plugins/<id>/`. See ei käita kunagi midagi pluginast, ei käivita kunagi ühtegi installihaaki ega küsi kunagi sudot. Ilma liputa `--enable` küsib see, kas sa tahad selle kohe sisse lülitada, ja sa võid öelda ei ja minna kõigepealt koodi lugema.

Et öelda, kuhu ribavidin läheb, anna sellele paigutus: `--section tray`, `--index 2` või `--before`/`--after` teise vidina suhtes. See lülitab selle otse seal sisse, ilma küsimata.

### Värskendamine

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ilma id-ta värskendab see iga plugina, mille sa gitist lisasid. See näitab sulle enne rakendamist diffi, keeldub värskendamast, kui sul on kohalikke muudatusi, millest see ei saa kiiresti edasi liikuda, ja veereb tagasi, kui uus versioon valideerimisel läbi kukub.

### Eemaldamine

```
omarchy plugin remove acme.weather
```

Eemaldamine keelab plugina kõigepealt, seejärel kustutab selle, kui see tuli gitist (repo on endiselt võrgus), või eemaldab selle lingi, kui see on sümboolne link. Käsitsi tehtud pluginakaust, millel ei ole git repot, liigutatakse otse kustutamise asemel pluginate kausta sees olevasse ajatempliga varukoopiasse.

## Sisseehitatud plugina kloonimine selle muutmiseks

See on minu lemmikosa. Kui sa tahad muuta, kuidas sisseehitatud vidin käitub, ära muuda faile kaustas `$OMARCHY_PATH`. Need kuuluvad paketile ja järgmine värskendus kirjutab need üle. Klooni see selle asemel:

```
omarchy plugin clone omarchy.clock
```

See kopeerib kogu plugina kausta `~/.config/omarchy/plugins/dhh.clock` (sinu kasutajanimi, mitte minu oma), nimetab selle ümber nimeks "Minu kell", lubab selle ja lülitab kesta sisseehitatud pluginalt sinu koopiale, säilitades olemasoleva ribavidina asukoha ja seaded. Lisa `--edit`, et avada uus kaust kohe oma `$EDITOR`-is, mida menüü valik _Setup > Plugins > Clone_ sinu eest teeb.

Kasutajanime prefiks hoiab sinu klooni id sinu omana, nii et selle jagamine ei lähe kellegi teise omaga vastuollu. Kõik, mis viitas pluginile `omarchy.clock`, suunatakse sinu kloonile, nii et midagi muud ei pea värskendama. Ja kui sa selle sassi ajad, paneb `omarchy plugin remove dhh.clock` sisseehitatud plugina tagasi.

Faili salvestamine ükskõik kuhu kausta `~/.config/omarchy/plugins/` alla laadib plugina automaatselt uuesti, nii et sa saad redaktori lahti jätta ja vaadata, kuidas su muudatused jõustuvad.

## Oma plugina kirjutamine

Plugin on kaust koos failiga `manifest.json` ja mõningase QML-iga, keelega, milles Quickshelli liidesed on kirjutatud. Manifest deklareerib `schemaVersion: 1`, `id`, `name`, `version`, ühe või mitu `kinds` väärtust ja `entryPoints` objekti, mis osutab iga liigi QML-failile:

| Kind | What it is |
|------|------------|
| `bar-widget` | Komponent, mille aktiivne riba saab sektsiooni paigutada |
| `panel` | Püsiv või esile kutsutav ujuv aken |
| `overlay` | Täisekraani ülekatte |
| `menu` | Esile kutsutav menüüpind |
| `service` | Ilma kasutajaliideseta taustal töötav üksikeksemplar |
| `bar` | Terve riba, mis asendab sisseehitatud riba |

Plugin võib korraga deklareerida mitu liiki: meediaplugin on nii `service` kui ka `bar-widget`. Ribavidinad saavad täiendava `barWidget` ploki kuvatava nime, kategooria, valikulise `defaultSection` väärtuse ja `allowMultiple` väärtusega, mis ütleb, kas ribal on mõtet hoida rohkem kui ühte. Enamik vidinaid seab selle väärtuseks `false`; vahed ja indikaatorid seavad selle väärtuseks `true`.

Enne kui sa midagi avaldad, kontrolli seda:

```
omarchy plugin validate ./my-plugin
```

See käitab samu kontrolle, mida kest laadimisajal teeb: skeemi versiooni, nõutavaid välju, id-d, mis ei ole reserveeritud, sisestuspunkte, mis on turvalised suhtelised teed ja tegelikult olemas, sisestuspunkti iga liigi jaoks, mille sa väitsid, ja seda, et kausta sees ei ole kuskil sümboolseid linke.

Plugina arendamiseks vaata [kesta teatmikku](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ja [esimese osapoole pluginate kataloogi](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Mida kolmanda osapoole pluginad saavad ja ei saa teha

- Kolmanda osapoole plugin saab liidese, mille ulatus on piiratud tema enda teenuse ja elutsükliga, ilma otsese juurdepääsuta autentimisteenustele. Visuaalsed pluginad jagavad endiselt kesta QML-stseeni ja kogu plugina kood töötab kõige selle juurdepääsuga, milleni sinu kasutajakonto ulatub.
- Sisseehitatud plugina kloon säilitab ainult need konfiguratsiooni- ja kasutajaliidese kutsed, mida selle originaal vajas.
- Asendusriba saab näidata installitud vidinaid, aga kolmanda osapoole vidinal, mis sõltub omaenda taustateenusest, võib seal olla vähendatud funktsionaalsus, sest ribal ei ole lubatud taotleda teise plugina elavat teenust. Lülitu tagasi sisseehitatud pluginale `omarchy.bar`, kui selline vidin vajab oma kaaslasteenust.

### Kuidas lubatud olekut salvestatakse

Lubatud olek asub failis `~/.config/omarchy/shell.json`. Kolmanda osapoole plugin on lubatud täpselt siis, kui selle id esineb kuskil selles failis: riba paigutuse kirjena, kirjena loendis `plugins[]` või väärtusena `bar.id`. Sisseehitatud pluginad, mis ei ole ribavidinad, on vastupidi: need on vaikimisi sees ja lülituvad välja ainult siis, kui need on loetletud loendis `disabledPlugins[]`.

## Oma plugina jagamine maailmaga

Kui sa oled teinud midagi, mis sulle meeldib, pane see avalikku git reposse. See on kogu levitamise mehhanism: igaüks saab seejärel käitada sinu URL-i vastu käsku `omarchy plugin add` ja saada selle sekunditega tööle.

Et aidata inimestel see tegelikult üles leida, lisa see saidile [plugins.omarchy.org](https://plugins.omarchy.org). See on ka esimene koht, kuhu vaadata, kui sa mõtled, kas keegi on juba ehitanud vidina, mida sa hakkad kirjutama. Sirvi seda enne, kui sa alustad!
