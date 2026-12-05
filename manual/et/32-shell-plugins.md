# Kesta pluginad

Omarchy töölaud töötab ühe pikaealise Quickshell protsessina nimega `omarchy-shell` ja peaaegu kõik, mida sa ekraanil näed, on selle sees olev plugin. Riba on plugin. Samuti on pluginad ribalt alla avanevad paneelid, täisekraani ülekatted nagu emotikonivalija ja lõikelauahaldur, Omarchy menüü ise, lukustuskuva, polkit dialoog ja peadeta teenused, mis jälgivad sinu akut ja soojendavad öösel sinu ekraani.

See ei ole lihtsalt teostuse detail. See tähendab, et saad töölaua osi välja lülitada, neid välja vahetada või kirjutada oma pluginaid, ilma Omarchy lähtekoodi ühtki rida puudutamata.

Esimese osapoole pluginad tulevad Omarchyga kaasa ja asuvad kaustas `$OMARCHY_PATH/shell/plugins/`. Kõik, mida sa ise lisad — sinu enda katsetused või midagi, mille leidsid GitHubist — asub kaustas `~/.config/omarchy/plugins/`. Mõlemad avastatakse käivitamisel samamoodi, kuid sisseehitatud pluginad saavad usaldusväärsed kesta liidesed, samas kui kolmanda osapoole pluginad saavad piiratud liidese, mis on piiratud nende enda teenuse ja elutsükliga. Sisseehitatud pluginate kloonid säilitavad ainult algupärase käitumise jaoks vajalikud lähtekohapõhised konfiguratsiooni- ja kasutajaliidese kutsed.

## Kuidas näha, mis sul on

```
omarchy plugin list
```

See väljastab iga avastatud plugina koos selle id-ga, kas see on lubatud, kas see on esimese või kolmanda osapoole oma, selle liikidega ja kuvatava nimega. Lisa `--json`, kui annad väljundi edasi millelegi muule.

Plugina id-d on nimeruumidega. Kõik sisseehitatud pluginad algavad prefiksiga `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — ja see nimeruum on reserveeritud, nii et kolmanda osapoole plugin ei saa seda kunagi endale nõuda.

## Nende sisse- ja väljalülitamine

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Või kasuta menüüd: _Setup > Plugins_ all on Enable, Disable, Add, Clone ja Remove, igaühel valija, mis pakub ainult neid pluginaid, mis selle toimingu puhul mõistlikud on.

Lubatud olek salvestatakse faili `~/.config/omarchy/shell.json` ja reegel erineb kahe pluginaliigi puhul veidi. Kolmanda osapoole plugin on lubatud täpselt siis, kui selle id esineb kuskil selles failis — riba paigutuse kirjena, kirjena loendis `plugins[]` või väärtusena `bar.id`. Esimese osapoole pluginad, mis ei ole riba vidinad, töötavad vastupidi: need on vaikimisi sees ja lülituvad välja ainult siis, kui need on loetletud loendis `disabledPlugins[]`.

Täielikul ribapluginal ei ole üldse väljalülitatud olekut. Riba on alati täpselt üks, nii et vahetad selle välja teise lubamisega. Riba vidinate paigutust käsitletakse peatükis [ülemine riba](05-the-top-bar.md).

## Plugina lisamine gitist

Kolmanda osapoole plugin on lihtsalt git repo, mille juurkaustas on `manifest.json`.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Enne kui see midagi teeb, ütleb see sulle otse, et pluginad töötavad suvalise, liivakastita koodina sinu pikaealise kestaprotsessi sees, näitab sulle URL-i ja palub sul kinnitada. Võta seda tõsiselt. Kolmanda osapoole plugina liides ei paljasta autentimisteenuseid otse ja asendusriba saab ainult piiratud võimalused konfigureeritud mitteautentimise kasutajaliidese jaoks. Visuaalsed pluginad jagavad endiselt kesta QML stseeni ja saavad läbida tavalisi vanemobjekte, samas kui kogu plugina kood töötab juurdepääsuga kõigele, millele sinu kasutajakonto ligi pääseb. Autentimisolekut kaitstakse eraldi, hoides need teenused väljaspool ligipääsetavat hostobjektide graafi. Lisa ainult reposid, mida oled valmis käitama, ja loe need läbi enne, kui need lubad.

Asendusriba saab renderdada installitud vidinaid, kuid teenusepõhistel kolmanda osapoole vidinatel võib seal olla vähendatud funktsionaalsus, sest ribal ei ole lubatud taotleda teise plugina elavat teenuseobjekti. Lülitu tagasi sisseehitatud pluginale `omarchy.bar`, kui selline vidin vajab oma kaaslasteenust.

Seejärel kloonib see repo lavastuskausta, valideerib manifesti, keeldub installimisest, kui teine plugin juba nõuab seda id-d, ja liigutab selle kausta `~/.config/omarchy/plugins/<id>/`. Ilma liputa `--enable` küsib see, kas soovid selle kohe sisse lülitada, ja sa võid öelda ei ning minna kõigepealt koodi lugema. Et öelda, kuhu riba vidin läheb, anna sellele paigutus — `--section tray`, `--index 2` või `--before`/`--after` teise vidina suhtes — mis lülitab selle kohe seal sisse, küsimusi esitamata. See ei käita pluginast kunagi midagi, ei täida kunagi installikonksu ega küsi kunagi sudo õigusi — see kloonib failid, kontrollib manifesti ja lülitab IPC kaudu ühe biti ümber.

Uuendamine on sama väljaklooni kiire edasikerimisega tõmbamine:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ilma id-ta uuendab see iga gitiga hallatava plugina, mis sul on. See näitab sulle enne rakendamist erinevust, keeldub uuendamast, kui sul on kohalikke muudatusi, millest see ei saa kiirelt edasi kerida, ja kerib tagasi, kui uus versioon valideerimisel läbi kukub.

```
omarchy plugin remove acme.weather
```

Eemaldamine keelab plugina kõigepealt, seejärel kustutab selle, kui tegemist on giti väljaklooniga (repo on endiselt ülesvoolu olemas), või eemaldab selle lingi, kui tegemist on sümboolse lingiga. Käsitsi tehtud plugina kaust, millel pole giti repot, liigutatakse otse kustutamise asemel pluginate kausta sisse ajatempliga varukoopiasse.

## Sisseehitatud plugina kloonimine selle muutmiseks

See on minu lemmikosa. Kui soovid muuta, kuidas sisseehitatud vidin käitub, ära muuda faile kaustas `$OMARCHY_PATH` — need kuuluvad paketile ja järgmine uuendus kirjutab need üle. Klooni see selle asemel:

```
omarchy plugin clone omarchy.clock
```

See kopeerib kogu plugina kausta `~/.config/omarchy/plugins/dhh.clock` (sinu kasutajanimi, mitte minu oma), nimetab selle ümber nimeks "My Clock", lubab selle ja lülitab kesta sisseehitatud pluginalt sinu koopiale ümber — säilitades olemasoleva riba vidina asukoha ja seaded. Lisa `--edit`, et avada uus kaust kohe oma `$EDITOR`-is, mida menüü _Setup > Plugins > Clone Plugin_ sinu eest teebki.

Kasutajanime prefiks hoiab sinu klooni id sinu omana, nii et selle jagamine ei lähe kellegi teise omaga vastuollu. Algupärasele sisseehitatud id-le tehtud kutsed suunatakse sinu kloonile, nii et midagi, mis viitas nimele `omarchy.clock`, ei pea uuendama. Ja kui sa selle sassi ajad, paneb `omarchy plugin remove dhh.clock` sisseehitatud plugina tagasi.

Faili salvestamine kuskil kaustas `~/.config/omarchy/plugins/` laadib plugina koodi automaatselt uuesti, nii et saad toimetaja lahti jätta ja vaadata, kuidas sinu muudatused jõustuvad.

## Oma plugina kirjutamine

Plugin on kaust koos failiga `manifest.json` ja mõne QML-iga. Manifest deklareerib `schemaVersion: 1`, `id`, `name`, `version`, ühe või mitu `kinds` väärtust ja `entryPoints` objekti, mis osutab iga liigi QML-failile:

| Liik | Mis see on |
|------|------------|
| `bar-widget` | Komponent, mille aktiivne riba saab sektsiooni paigutada |
| `panel` | Püsiv või esilekutsutav hõljuv aken |
| `overlay` | Täisekraani ülekatte |
| `menu` | Esilekutsutav menüüpind |
| `service` | Peadeta üksikobjekt ilma kasutajaliideseta |
| `bar` | Täielik riba, mis asendab sisseehitatud riba |

Plugin võib deklareerida korraga mitu liiki — meediaplugin on nii `service` kui ka `bar-widget`. Riba vidinad saavad täiendava `barWidget` ploki kuvatava nime, kategooria, valikulise `defaultSection` ja `allowMultiple` väärtusega, mis ütleb, kas ribal on mõistlik omada neist rohkem kui ühte. Enamik vidinaid seab selle väärtuseks `false`; vahetäitjad ja indikaatorid seavad selle väärtuseks `true`.

Enne kui midagi avaldad, kontrolli seda:

```
omarchy plugin validate ./my-plugin
```

See käitab samu kontrolle, mida kest laadimisel teeb: skeemi versioon, nõutavad väljad, id, mis ei ole reserveeritud, sisestuspunktid, mis on turvalised suhtelised teed ja tegelikult olemas, sisestuspunkt iga liigi jaoks, mille sa deklareerisid, ja et kausta sees ei oleks kuskil sümboolseid linke.

Plugina arendamiseks vaata [kesta viidet](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ja [esimese osapoole pluginate kataloogi](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Oma plugina jagamine maailmaga

Kui oled teinud midagi, mis sulle meeldib, pane see avalikku giti reposse. See on kogu levitamise mehhanism — igaüks saab seejärel käitada sinu URL-i vastu käsku `omarchy plugin add` ja omada seda sekunditega töötamas.

Et aidata inimestel see tegelikult üles leida, lisa see saidile [plugins.omarchy.org](https://plugins.omarchy.org). See on Omarchy kesta pluginate turg ja see on esimene koht, kust vaadata, kui mõtled, kas keegi on juba ehitanud vidina, mida sa kohe kirjutama hakkad. Sirvi seda enne alustamist!
