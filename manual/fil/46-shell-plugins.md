# Mga Plugin ng Shell

Halos lahat ng nakikita mo sa desktop ng Omarchy ay isang plugin: ang bar sa itaas at bawat widget dito, ang mga panel na bumababa mula rito, ang mga fullscreen overlay gaya ng emoji picker at clipboard manager, ang mismong menu ng Omarchy, ang lock screen, at ang mga background service na nagbabantay sa iyong baterya at nagpapainit sa iyong screen sa gabi. Lahat sila ay tumatakbo sa loob ng isang pangmatagalang programa na tinatawag na `omarchy-shell`, na binuo sa Quickshell.

Mahalaga ito para sa iyo dahil nangangahulugan itong maaari mong patayin ang mga bahagi ng desktop, palitan ang mga ito, magdagdag ng mga ginawa ng ibang tao, o sumulat ng sa iyo, nang hindi humahawak ng isang linya ng source ng Omarchy.

May dalawang uri:

- **Mga built-in na plugin** ay kasama ng Omarchy at nakatira sa `$OMARCHY_PATH/shell/plugins/`. Nagsisimula lahat ang kanilang id sa `omarchy.`, gaya ng `omarchy.clock`, `omarchy.network`, at `omarchy.notifications`. Nakareserba ang prefix na iyon, kaya walang plugin ng iba ang makakaangkin nito.
- **Mga third-party na plugin** ay anumang idinaragdag mo mismo, ang sarili mong mga eksperimento o isang bagay na nakita mo online. Nakatira sila sa `~/.config/omarchy/plugins/`, at nakakakuha ng mas limitadong tanaw sa shell kaysa sa mga built-in.

## Pagtingin sa kung ano ang mayroon ka

```
omarchy plugin list
```

Inililimbag niyon ang bawat plugin kasama ang id nito, kung naka-enable ba ito, kung built-in ba ito o third-party, ang mga uri nito, at ang display name nito. Idagdag ang `--json` kung ipapakain mo ito sa ibang bagay.

## Pag-on at pag-off sa kanila

Gamitin ang _Setup > Plugins_ sa menu ng Omarchy (`Super + Space`), na may Enable, Disable, Add, Clone, at Remove, bawat isa ay may picker na nag-aalok lamang ng mga plugin na may katuturan para sa aksyong iyon. O mula sa terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Ang mismong bar ay isang plugin na walang off state. Laging may eksaktong isang bar, kaya pinapalitan mo ito sa pamamagitan ng pag-enable ng iba. Saklaw ng [ang bar sa itaas](09-the-top-bar.md) kung saan nakaupo ang mga widget sa bar.

## Pagdaragdag ng plugin na ginawa ng ibang tao

Magsimula sa [plugins.omarchy.org](https://plugins.omarchy.org), ang marketplace para sa mga shell plugin ng Omarchy. Ang isang third-party na plugin ay isang git repo lamang na may `manifest.json` sa root nito, kaya nagdaragdag ka ng isa gamit ang URL nito, mula sa _Setup > Plugins > Add Plugin_ o sa terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Bago ito gumawa ng anuman, ipinapakita nito sa iyo ang URL at hinihingi ang iyong kumpirmasyon. Seryosohin mo iyon: ang isang plugin ay unsandboxed na code na tumatakbo sa loob ng iyong desktop, kasama ang lahat ng maaabot ng iyong user account. Inilalayo ng Omarchy ang mga authentication service nito sa abot ng isang third-party na plugin, ngunit iyon lamang ang tanging harang. Magdagdag lamang ng mga repo na handa mong patakbuhin, at basahin ang mga ito bago mo i-enable.

Ang pagdaragdag ng plugin ay kumokopya lamang ng mga file. Dinada-download nito ang repo, sinusuri kung isa itong valid na plugin, tumatanggi kung may ibang plugin nang umaangkin sa parehong id, at inililipat ito sa `~/.config/omarchy/plugins/<id>/`. Hindi ito kailanman nagpapatakbo ng anuman mula sa plugin, hindi kailanman nagpapatupad ng install hook, at hindi kailanman humihingi ng sudo. Kung walang `--enable`, tinatanong nito kung gusto mo itong i-on ngayon, at maaari kang tumanggi at basahin muna ang code.

Para sabihin kung saan pupunta ang isang bar widget, bigyan ito ng placement: `--section tray`, `--index 2`, o `--before`/`--after` ng ibang widget. Ino-on niyon ito mismo roon, nang hindi nagtatanong.

### Pag-update

```
omarchy plugin update acme.weather
omarchy plugin update
```

Kapag walang id, ina-update nito ang bawat plugin na idinagdag mo mula sa git. Ipinapakita nito sa iyo ang diff bago ito ilapat, tumatangging mag-update kung mayroon kang mga lokal na pagbabago na hindi nito ma-fast-forward, at nagro-roll back kung nabigo ang bagong bersyon sa validation.

### Pag-aalis

```
omarchy plugin remove acme.weather
```

Tinatanggal muna ng pag-aalis ang enable ng plugin, pagkatapos ay binubura ito kung nanggaling ito sa git (nasa online pa rin ang repo), o ina-unlink ito kung isa itong symlink. Ang isang folder ng plugin na gawa ng kamay na walang git repo ay inililipat sa isang backup na may timestamp sa loob ng plugins directory sa halip na burahin nang tuluyan.

## Pag-clone ng built-in para baguhin ito

Ito ang paborito kong bahagi. Kung gusto mong baguhin kung paano kumikilos ang isang built-in na widget, huwag i-edit ang mga file sa ilalim ng `$OMARCHY_PATH`. Pag-aari iyon ng package at patungan ito ng susunod na update. I-clone mo na lang ito sa halip:

```
omarchy plugin clone omarchy.clock
```

Kinokopya niyon ang buong plugin sa `~/.config/omarchy/plugins/dhh.clock` (ang username mo, hindi ang sa akin), pinapalitan ang pangalan nito sa "My Clock", ine-enable ito, at inililipat ang shell mula sa built-in patungo sa iyong kopya, pinapanatili ang posisyon at mga setting ng isang umiiral na bar widget. Idagdag ang `--edit` para buksan agad ang bagong directory sa iyong `$EDITOR`, na siyang ginagawa para sa iyo ng _Setup > Plugins > Clone Plugin_ ng menu.

Pinapanatili ng prefix ng username na sa iyo ang id ng iyong clone, kaya hindi bumabangga ang pagbabahagi nito sa kahit kanino. Anumang tumukoy sa `omarchy.clock` ay idinadaan sa iyong clone, kaya wala nang iba pang kailangang i-update. At kung magkagulo ka rito, ibabalik ng `omarchy plugin remove dhh.clock` ang built-in.

Ang pag-save ng file kahit saan sa ilalim ng `~/.config/omarchy/plugins/` ay awtomatikong nagre-reload ng plugin, kaya maaari mong iwanang bukas ang editor at panoorin habang pumapasok ang iyong mga pagbabago.

## Pagsusulat ng sa iyo

Ang isang plugin ay isang directory na may `manifest.json` at ilang QML, ang wikang ginagamit sa pagsulat ng mga interface ng Quickshell. Ipinapahayag ng manifest ang `schemaVersion: 1`, isang `id`, `name`, `version`, isa o higit pang `kinds`, at isang `entryPoints` object na tumuturo sa QML file para sa bawat uri:

| Uri | Ano ito |
|------|------------|
| `bar-widget` | Isang component na maaaring ihulog ng aktibong bar sa isang section |
| `panel` | Isang persistent o ipinatawag na floating window |
| `overlay` | Isang fullscreen overlay |
| `menu` | Isang ipinatawag na menu surface |
| `service` | Isang headless singleton na walang UI |
| `bar` | Isang buong bar na pumapalit sa built-in |

Maaaring magpahayag ang isang plugin ng ilang uri nang sabay: ang media plugin ay kapwa isang `service` at isang `bar-widget`. Nakakakuha ang mga bar widget ng karagdagang `barWidget` block na may display name, isang category, isang opsyonal na `defaultSection`, at `allowMultiple`, na nagsasabi kung may katuturan bang magkaroon ng higit sa isa sa bar. Karamihan ng mga widget ay itinatakda ito sa `false`; itinatakda ito ng mga spacer at indicator sa `true`.

Bago ka mag-publish ng anuman, suriin mo ito:

```
omarchy plugin validate ./my-plugin
```

Pinapatakbo niyon ang parehong mga pagsusuri na ginagawa ng shell sa oras ng pag-load: ang bersyon ng schema, ang mga kinakailangang field, isang id na hindi nakareserba, mga entry point na ligtas na relative path at talagang umiiral, isang entry point para sa bawat uri na iyong inaangkin, at walang mga symlink kahit saan sa loob ng folder.

Para sa pag-develop ng plugin, tingnan ang [reference ng shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) at [catalog ng first-party na plugin](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ano ang maaari at hindi maaaring gawin ng mga third-party na plugin

- Nakakakuha ang isang third-party na plugin ng interface na saklaw lamang sa sarili nitong service at lifecycle, nang walang direktang access sa mga authentication service. Ibinabahagi pa rin ng mga visual plugin ang QML scene ng shell, at lahat ng plugin code ay tumatakbo kasama ang lahat ng maaabot ng iyong user account.
- Pinapanatili lamang ng isang clone ng built-in ang mga configuration at UI call na kinailangan ng orihinal nito.
- Maaaring magpakita ang isang kapalit na bar ng mga naka-install na widget, ngunit ang isang third-party na widget na umaasa sa sarili nitong background service ay maaaring may nabawasang functionality roon, dahil hindi pinapayagan ang bar na humiling ng live service ng ibang plugin. Bumalik sa built-in na `omarchy.bar` kung kailangan ng naturang widget ang kasama nitong service.

### Paano iniimbak ang enabled state

Ang enabled state ay nakatira sa `~/.config/omarchy/shell.json`. Ang isang third-party na plugin ay naka-enable eksakto kapag lumilitaw ang id nito kahit saan sa file na iyon: bilang isang entry sa bar layout, bilang isang entry sa `plugins[]`, o bilang `bar.id`. Baligtad naman ang mga built-in na plugin na hindi bar widget: naka-on sila bilang default at namamatay lamang kapag nakalista sa `disabledPlugins[]`.

## Pagbabahagi ng sa iyo sa mundo

Kapag nakagawa ka na ng bagay na nagustuhan mo, ilagay ito sa isang public na git repo. Iyon ang buong mekanismo ng pamamahagi: maaari nang patakbuhin ng sinuman ang `omarchy plugin add` laban sa iyong URL at mapatakbo ito sa loob ng ilang segundo.

Para matulungan ang mga tao na talagang mahanap ito, ilista ito sa [plugins.omarchy.org](https://plugins.omarchy.org). Ito rin ang unang lugar na titingnan kapag nagtataka ka kung may nakagawa na ba ng widget na isusulat mo pa lang. Mag-browse ka roon bago ka magsimula!
