# Kesta pluginad

Peaaegu kõik, mida Omarchy töölaual näed, on plugin: ülemine riba ja iga sellel olev vidin, paneelid, mis selle küljest alla avanevad, täisekraani ülekatted nagu emotikonivalija ja lõikelauahaldur, Omarchy menüü ise, lukustuskuva ning taustateenused, mis jälgivad akut ja soojendavad ekraani öösel. Kõik need töötavad ühe pikaealise programmi sees nimega `omarchy-shell`, mis on ehitatud Quickshelli peale.

See on sinu jaoks oluline, sest see tähendab, et saad töölaua osi välja lülitada, neid välja vahetada, lisada teiste tehtud osi või kirjutada enda omad, ilma et peaksid puudutama ühtki rida Omarchy lähtekoodist.

Neid on kahte liiki:

- **Sisseehitatud pluginad** tarnitakse koos Omarchyga ja asuvad kaustas `$OMARCHY_PATH/shell/plugins/`. Kõik nende id-d algavad prefiksiga `omarchy.`, nagu `omarchy.clock`, `omarchy.network` ja `omarchy.notifications`. See prefiks on reserveeritud, nii et keegi teine ei saa seda oma plugina jaoks nõuda.
- **Kolmanda osapoole pluginad** on kõik, mille lisad ise, kas enda katsetused või midagi, mille leidsid internetist. Need asuvad kaustas `~/.config/omarchy/plugins/` ja neile avaneb kestast piiratum vaade kui sisseehitatud pluginatele.

## Vaata, mis sul olemas on

```
omarchy plugin list
```

See prindib iga plugina koos selle id, kas see on lubatud, kas see on sisseehitatud või kolmanda osapoole oma, selle liikide ja kuvatava nimega. Lisa `--json`, kui annad väljundi edasi millelegi muule.

## Nende sisse- ja väljalülitamine

Kasuta Omarchy menüüs valikut _Seadistus > Pluginad_ (`Super + Space`), millel on valikud Luba, Keela, Lisa, Klooni ja Eemalda, igaühel valija, mis pakub ainult neid pluginaid, millel selle toimingu jaoks mõtet on. Või tee seda terminalist:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Riba ise on plugin, millel pole väljalülitatud olekut. Alati on täpselt üks riba, nii et sa asendad selle, lubades mõne teise. See, kus vidinad ribal asuvad, on kaetud jaotises [ülemine riba](09-the-top-bar.md).

Omarchy töölaua autoriseerimisküsimised (Polkit) vajavad lukustuskuva, et kinnitada, et oled lukustuse avanud. Kui keelad `omarchy.lock` ilma toimiva asenduseta, lükkab töölaud päringud tagasi ilma küsimust näitamata, isegi siis, kui töölauda aktiivselt kasutad. Käivita `omarchy plugin enable omarchy.lock` ja proovi toimingut uuesti. See ei muuda seda, kuidas `sudo` terminalis töötab.

## Kellegi teise tehtud plugina lisamine

Alusta aadressilt [plugins.omarchy.org](https://plugins.omarchy.org), mis on Omarchy kesta pluginate turg. Kolmanda osapoole plugin on lihtsalt giti repo, mille juurkaustas on `manifest.json`, nii et sa lisad selle selle URL-i abil kas valiku _Seadistus > Pluginad > Lisa_ kaudu või terminalist:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Enne kui see midagi teeb, näitab see sulle URL-i ja palub sul kinnitada. Võta seda tõsiselt: plugin on ilma liivakastita kood, mis töötab sinu töölaua sees ja millel on juurdepääs kõigele, milleni sinu kasutajakonto ulatub. Omarchy hoiab oma autentimisteenused kolmanda osapoole plugina käeulatusest väljas, kuid see on ainus müür. Lisa ainult reposid, mida oled valmis käivitama, ja loe need läbi enne, kui need lubad.

Plugina lisamine kopeerib ainult faile. See laadib repo alla, kontrollib, et tegu on kehtiva pluginaga, keeldub, kui mõni teine plugin nõuab juba sama id-d, ja teisaldab selle kausta `~/.config/omarchy/plugins/<id>/`. See ei käivita kunagi midagi pluginast, ei käivita kunagi installikonksu ega küsi kunagi `sudo` õigusi. Ilma `--enable` valikuta küsib see, kas soovid selle kohe sisse lülitada, ja sa võid öelda ei ning minna kõigepealt koodi lugema.

Et öelda, kuhu ribavidin läheb, anna sellele paigutus: `--section tray`, `--index 2` või `--before`/`--after` teise vidina suhtes. See lülitab selle sealsamas sisse, ilma küsimata.

### Värskendamine

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ilma id-ta värskendab see iga plugina, mille oled gitist lisanud. See näitab sulle enne rakendamist erinevusi, keeldub värskendamast, kui sul on kohalikke muudatusi, millest see ei saa kiiredasi liikuda, ja taastab eelmise oleku, kui uus versioon valideerimisel läbi kukub.

### Eemaldamine

```
omarchy plugin remove acme.weather
```

Eemaldamine keelab plugina esmalt, seejärel kustutab selle, kui see tuli gitist (repo on endiselt internetis olemas), või eemaldab selle lingi, kui see on sümboolne link. Käsitsi tehtud plugina kaust, millel pole giti repot, teisaldatakse selle asemel, et see lõplikult kustutada, ajatempliga varukoopiana pluginate kausta sisse.

## Sisseehitatud plugina kloonimine selle muutmiseks

See on minu lemmikosa. Kui soovid muuta seda, kuidas sisseehitatud vidin käitub, ära redigeeri faile kaustas `$OMARCHY_PATH`. Need kuuluvad paketile ja järgmine värskendus kirjutab need üle. Klooni see selle asemel:

```
omarchy plugin clone omarchy.clock
```

See kopeerib kogu plugina kausta `~/.config/omarchy/plugins/dhh.clock` (sinu kasutajanimi, mitte minu oma), nimetab selle ümber nimeks "Minu kell", lubab selle ja lülitab kesta sisseehitatud pluginalt sinu koopiale, säilitades olemasoleva ribavidina asukoha ja seaded. Lisa `--edit`, et avada uus kaust kohe oma `$EDITOR`-is, mida menüü valik _Seadistus > Pluginad > Klooni_ sinu eest teebki.

Kasutajanime prefiks hoiab sinu klooni id sinu omana, nii et selle jagamine ei lähe kellegi teise omaga vastuollu. Kõik, mis viitas `omarchy.clock`-ile, suunatakse sinu kloonile, nii et midagi muud pole vaja värskendada. Ja kui ajad selle sassi, paneb `omarchy plugin remove dhh.clock` sisseehitatud plugina tagasi.

Faili salvestamine ükskõik kuhu kausta `~/.config/omarchy/plugins/` alla laadib plugina automaatselt uuesti, nii et saad redaktori lahti jätta ja vaadata, kuidas su muudatused jõustuvad.

## Oma plugina kirjutamine

Plugin on kaust koos `manifest.json`-i ja mõningase QML-iga, keelega, milles Quickshelli liidesed on kirjutatud. Manifest deklareerib `schemaVersion: 1`, `id`, `name`, `version`, ühe või mitu `kinds` väärtust ja `entryPoints` objekti, mis osutab iga liigi QML-failile:

| Liik | Mis see on |
|------|------------|
| `bar-widget` | Komponent, mille aktiivne riba saab paigutada sektsiooni |
| `panel` | Püsiv või esilekutsutav hõljuv aken |
| `overlay` | Täisekraani ülekatte |
| `menu` | Esilekutsutav menüüpind |
| `service` | Kasutajaliideseta üksikeksemplar |
| `bar` | Täielik riba, mis asendab sisseehitatud riba |

Plugin võib deklareerida korraga mitu liiki: meediaplugin on nii `service` kui ka `bar-widget`. Ribavidinad saavad täiendava `barWidget` ploki kuvatava nime, kategooria, valikulise `defaultSection` väärtuse ja `allowMultiple` väärtusega, mis ütleb, kas ribal on mõtet omada rohkem kui ühte sellist. Enamik vidinaid seab selle väärtuseks `false`; vahetükid ja indikaatorid seavad selle väärtuseks `true`.

Enne kui midagi avaldad, kontrolli seda:

```
omarchy plugin validate ./my-plugin
```

See käivitab samad kontrollid, mida kest laadimisel teeb: skeemi versioon, kohustuslikud väljad, id, mis pole reserveeritud, sisenemispunktid, mis on turvalised suhtelised teed ja tegelikult olemas, sisenemispunkt iga liigi jaoks, mille väitsid, ja et kausta sees pole kuskil sümboolseid linke.

Plugina arendamiseks vaata [kesta viitedokumentatsiooni](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ja [ametlike pluginate kataloogi](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Mida kolmanda osapoole pluginad saavad ja ei saa teha

- Kolmanda osapoole plugin saab liidese, mis on piiratud selle enda teenuse ja elutsükliga, ilma otsese juurdepääsuta autentimisteenustele. Visuaalsed pluginad jagavad endiselt kesta QML-stseeni ja kogu plugina kood töötab juurdepääsuga kõigele, milleni sinu kasutajakonto ulatub.
- Sisseehitatud plugina kloon säilitab ainult need konfiguratsiooni- ja kasutajaliidese kutsed, mida selle originaal vajas.
- Asendusriba saab näidata installitud vidinaid, kuid kolmanda osapoole vidin, mis sõltub oma taustateenusest, võib seal töötada piiratud funktsionaalsusega, sest ribal pole lubatud taotleda teise plugina elavat teenust. Lülitu tagasi sisseehitatud `omarchy.bar`-ile, kui selline vidin vajab oma kaasteenust.

### Kuidas lubatud olekut salvestatakse

Lubatud olek asub failis `~/.config/omarchy/shell.json`. Kolmanda osapoole plugin on lubatud täpselt siis, kui selle id ilmub kuskil selles failis: riba paigutuse kirjena, kirjena loendis `plugins[]` või väärtusena `bar.id`. Sisseehitatud pluginatega, mis pole ribavidinad, on vastupidi: need on vaikimisi sisse lülitatud ja lülituvad välja ainult siis, kui need on loetletud loendis `disabledPlugins[]`.

## Oma plugina jagamine maailmaga

Kui oled teinud midagi, mis sulle meeldib, pane see avalikku giti reposse. See ongi kogu levitamismehhanism: igaüks saab seejärel käivitada sinu URL-i vastu `omarchy plugin add` ja selle sekunditega tööle saada.

Et aidata inimestel see ka tegelikult üles leida, lisa see nimekirja aadressil [plugins.omarchy.org](https://plugins.omarchy.org). See on ka esimene koht, kuhu vaadata, kui mõtled, kas keegi on juba ehitanud vidina, mida sa just kirjutada kavatsed. Sirvi seda enne, kui alustad!
