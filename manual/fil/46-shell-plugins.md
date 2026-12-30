# Mga Plugin ng Shell

Halos lahat ng nakikita mo sa desktop ng Omarchy ay plugin: ang top bar at bawat widget dito, ang mga panel na bumababa mula rito, ang mga full-screen overlay tulad ng emoji picker at clipboard manager, ang mismong menu ng Omarchy, ang lock screen, at ang mga background service na nagbabantay sa baterya mo at nagpapainit ng screen mo sa gabi. Lahat sila ay tumatakbo sa loob ng isang programang matagal nang tumatakbo na tinatawag na `omarchy-shell`, na binuo gamit ang Quickshell.

Mahalaga iyon sa iyo dahil ibig sabihin nito ay maaari mong patayin ang mga bahagi ng desktop, palitan ang mga ito, magdagdag ng mga ginawa ng ibang tao, o magsulat ng sarili mo, nang hindi hinahawakan ang kahit isang linya ng source ng Omarchy.

May dalawang uri:

- **Mga built-in plugin** ang kasama ng Omarchy at nakatira sa `$OMARCHY_PATH/shell/plugins/`. Nagsisimula ang lahat ng id nila sa `omarchy.`, tulad ng `omarchy.clock`, `omarchy.network`, at `omarchy.notifications`. Nakareserba ang prefix na iyan, kaya walang plugin ng iba ang makakakuha nito.
- **Mga third-party plugin** ang anumang idinagdag mo mismo, sarili mong mga eksperimento o isang bagay na nakita mo online. Nakatira sila sa `~/.config/omarchy/plugins/`, at mas limitado ang nakikita nila sa shell kumpara sa mga built-in.

## Pagtingin sa kung ano ang mayroon ka

```
omarchy plugin list
```

Ipinapakita nito ang bawat plugin kasama ang id nito, kung naka-enable ba ito, kung built-in ba ito o third-party, ang mga uri nito, at ang display name nito. Idagdag ang `--json` kung ipapasa mo ito sa ibang bagay.

## Pag-on at pag-off sa mga ito

Gamitin ang _Setup > Plugins_ sa menu ng Omarchy (`Super + Space`), na may Enable, Disable, Add, Clone, at Remove, bawat isa ay may picker na nag-aalok lamang ng mga plugin na angkop para sa aksyong iyon. O mula sa terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Ang bar mismo ay isang plugin na walang off state. Palaging may eksaktong isang bar, kaya papalitan mo ito sa pamamagitan ng pag-enable ng iba. Saklaw sa [top bar](09-the-top-bar.md) kung saan nakalagay ang mga widget sa bar.

Kailangan ng mga desktop authorization prompt (Polkit) ng Omarchy ang lock screen upang kumpirmahing naka-unlock ka. Kung idi-disable mo ang `omarchy.lock` nang walang gumaganang kapalit, tatanggihan ng desktop ang mga request nang hindi nagpapakita ng prompt, kahit ginagamit mo ang desktop. Patakbuhin ang `omarchy plugin enable omarchy.lock` at subukang muli ang aksyon. Hindi nito binabago kung paano gumagana ang `sudo` sa terminal.

## Pagdaragdag ng plugin na ginawa ng iba

Magsimula sa [plugins.omarchy.org](https://plugins.omarchy.org), ang marketplace para sa mga shell plugin ng Omarchy. Ang third-party plugin ay isang git repo lamang na may `manifest.json` sa root nito, kaya magdadagdag ka ng isa gamit ang URL nito, mula sa _Setup > Plugins > Add_ o sa terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Bago ito gumawa ng anuman, ipapakita nito sa iyo ang URL at hihingi ng kumpirmasyon. Seryosohin mo iyan: ang plugin ay unsandboxed code na tumatakbo sa loob ng desktop mo, kasama ang lahat ng maaabot ng user account mo. Inilalayo ng Omarchy ang mga authentication service nito mula sa maaabot ng third-party plugin, pero iyon lang ang tanging harang. Magdagdag lamang ng mga repo na handa kang patakbuhin, at basahin mo muna ang mga ito bago mo sila i-enable.

Kopya lang ng mga file ang ginagawa ng pagdaragdag ng plugin. Ida-download nito ang repo, titingnan kung valid plugin ito, tatanggi kung may ibang plugin na gumagamit na ng parehong id, at ililipat ito sa `~/.config/omarchy/plugins/<id>/`. Hindi ito nagpapatakbo ng anuman mula sa plugin, hindi kailanman nagpapatupad ng install hook, at hindi kailanman humihingi ng sudo. Kung walang `--enable`, tatanungin ka nito kung gusto mo itong i-on ngayon, at maaari kang tumanggi at basahin muna ang code.

Upang sabihin kung saan pupunta ang isang bar widget, bigyan ito ng placement: `--section tray`, `--index 2`, o `--before`/`--after` ng ibang widget. Io-on nito iyon mismo roon, nang hindi nagtatanong.

### Pag-update

```
omarchy plugin update acme.weather
omarchy plugin update
```

Kung walang id, ia-update nito ang bawat plugin na idinagdag mo mula sa git. Ipapakita nito sa iyo ang diff bago ito ilapat at tatanggi sa mga update na mag-o-overwrite ng mga lokal na edit o ignored file. Iva-validate nito ang update kasama ang anumang napanatiling lokal na edit bago baguhin ang naka-install na kopya. Kung mabigo ang validation, mananatili ang naka-install na bersyon at mga lokal na edit kung ano sila.

### Pag-aalis

```
omarchy plugin remove acme.weather
```

Idi-disable muna ng pag-aalis ang plugin, pagkatapos ay buburahin ito kung galing ito sa git (nasa online pa rin ang repo), o ia-unlink ito kung symlink ito. Ang folder ng plugin na ginawa nang mano-mano at walang git repo ay ililipat sa isang backup na may timestamp sa loob ng plugins directory sa halip na burahin nang tuluyan.

## Pag-clone ng built-in upang baguhin ito

Ito ang paborito kong bahagi. Kung gusto mong baguhin kung paano kumikilos ang isang built-in widget, huwag mong i-edit ang mga file sa ilalim ng `$OMARCHY_PATH`. Pag-aari iyon ng package at io-overwrite sila ng susunod na update. I-clone mo na lang ito:

```
omarchy plugin clone omarchy.clock
```

Kokopyahin nito ang buong plugin papunta sa `~/.config/omarchy/plugins/dhh.clock` (username mo, hindi akin), papalitan ang pangalan nito ng "My Clock", ie-enable ito, at ililipat ang shell mula sa built-in papunta sa kopya mo, habang pinapanatili ang posisyon at mga setting ng kasalukuyang bar widget. Idagdag ang `--edit` upang buksan agad ang bagong directory sa iyong `$EDITOR`, na siyang ginagawa para sa iyo ng _Setup > Plugins > Clone_ ng menu.

Pinapanatili ng prefix ng username na sa iyo ang id ng clone mo, kaya hindi ito babangga sa kahit kanino kapag ibinahagi mo ito. Anumang tumutukoy sa `omarchy.clock` ay iruruta sa clone mo, kaya walang ibang kailangang i-update. At kung magkagulo ka rito, ibabalik ng `omarchy plugin remove dhh.clock` ang built-in.

Ang pag-save ng file kahit saan sa ilalim ng `~/.config/omarchy/plugins/` ay awtomatikong nagre-reload ng plugin, kaya maaari mong iwanang bukas ang editor at panoorin habang dumarating ang mga pagbabago mo.

## Pagsusulat ng sarili mo

Ang plugin ay isang directory na may `manifest.json` at ilang QML, ang wikang ginagamit sa pagsulat ng mga Quickshell interface. Idinedeklara ng manifest ang `schemaVersion: 1`, isang `id`, `name`, `version`, isa o higit pang `kinds`, at isang `entryPoints` object na tumutukoy sa QML file para sa bawat uri:

| Kind | Ano ito |
|------|------------|
| `bar-widget` | Isang component na mailalagay ng aktibong bar sa isang section |
| `panel` | Isang persistent o tinatawag na floating window |
| `overlay` | Isang fullscreen overlay |
| `menu` | Isang tinatawag na menu surface |
| `service` | Isang headless singleton na walang UI |
| `bar` | Isang buong bar na pumapalit sa built-in |

Maaaring magdeklara ang isang plugin ng ilang uri nang sabay-sabay: ang media plugin ay parehong `service` at `bar-widget`. Nakakakuha ang mga bar widget ng karagdagang `barWidget` block na may display name, category, opsyonal na `defaultSection`, at `allowMultiple`, na nagsasabi kung makatuwiran bang magkaroon ng higit sa isa nito sa bar. Itinatakda ito ng karamihan ng widget sa `false`; itinatakda ito ng mga spacer at indicator sa `true`.

Bago ka mag-publish ng anuman, suriin mo ito:

```
omarchy plugin validate ./my-plugin
```

Pinapatakbo nito ang parehong mga pagsusuring ginagawa ng shell sa load time: ang schema version, ang mga kinakailangang field, isang id na hindi nakareserba, mga entry point na ligtas na relative path at talagang umiiral, isang entry point para sa bawat uri na inaangkin mo, at walang symlink kahit saan sa loob ng folder.

Para sa pag-develop ng plugin, tingnan ang [sanggunian ng shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) at [katalogo ng mga first-party plugin](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ano ang maaari at hindi maaaring gawin ng mga third-party plugin

- Nakakakuha ang third-party plugin ng interface na nakasaklaw sa sarili nitong service at lifecycle, nang walang direktang access sa mga authentication service. Ibinabahagi pa rin ng mga visual plugin ang QML scene ng shell, at tumatakbo ang lahat ng plugin code kasama ang lahat ng maaabot ng user account mo.
- Pinapanatili lamang ng clone ng built-in ang mga configuration at UI call na kinailangan ng orihinal nito.
- Maaaring magpakita ang kapalit na bar ng mga naka-install na widget, pero maaaring mabawasan ang functionality roon ng third-party widget na umaasa sa sarili nitong background service, dahil hindi pinapayagan ang bar na humiling ng live service ng ibang plugin. Bumalik sa built-in na `omarchy.bar` kung kailangan ng ganoong widget ang kasama nitong service.

### Paano iniimbak ang enabled state

Nakatira ang enabled state sa `~/.config/omarchy/shell.json`. Naka-enable ang third-party plugin eksakto kapag lumalabas ang id nito kahit saan sa file na iyon: bilang entry sa bar layout, bilang entry sa `plugins[]`, o bilang `bar.id`. Baliktad naman ang mga built-in plugin na hindi bar widget: naka-on sila bilang default at namamatay lamang kapag nakalista sila sa `disabledPlugins[]`.

## Pagbabahagi ng iyo sa mundo

Kapag may nagawa ka nang nagustuhan mo, ilagay mo ito sa isang public git repo. Iyon ang buong mekanismo ng pamamahagi: maaari nang patakbuhin ng sinuman ang `omarchy plugin add` gamit ang URL mo at mapapatakbo ito sa loob ng ilang segundo.

Upang matulungan ang mga taong talagang mahanap ito, ilista mo ito sa [plugins.omarchy.org](https://plugins.omarchy.org). Iyon din ang unang lugar na titingnan kapag nagtataka ka kung may nakagawa na ba ng widget na isusulat mo pa lang. I-browse mo muna ito bago ka magsimula!
