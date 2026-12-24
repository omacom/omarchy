# Mga Plugin ng Shell

Halos lahat ng nakikita mo sa desktop ng Omarchy ay plugin: ang top bar at bawat widget dito, ang mga panel na bumababa mula rito, ang mga full-screen na overlay tulad ng emoji picker at clipboard manager, ang mismong menu ng Omarchy, ang lock screen, at ang mga background service na nagbabantay sa baterya mo at nagpapainit sa screen mo sa gabi. Lahat sila ay tumatakbo sa loob ng isang programang matagal na tumatakbo na tinatawag na `omarchy-shell`, na binuo sa Quickshell.

Mahalaga ito sa iyo dahil ibig sabihin nito ay maaari mong patayin ang mga bahagi ng desktop, palitan ang mga ito, magdagdag ng mga ginawa ng ibang tao, o sumulat ng sarili mo, nang hindi ginagalaw ang kahit isang linya ng source ng Omarchy.

May dalawang uri:

- **Mga built-in na plugin** ang kasama ng Omarchy at nakatira sa `$OMARCHY_PATH/shell/plugins/`. Nagsisimula lahat ang mga id nila sa `omarchy.`, tulad ng `omarchy.clock`, `omarchy.network`, at `omarchy.notifications`. Nakareserba ang prefix na iyon, kaya walang plugin ng iba ang makakaangkin nito.
- **Mga third-party na plugin** ang anumang idinagdag mo mismo, ang sarili mong mga eksperimento o isang bagay na nakita mo online. Nakatira sila sa `~/.config/omarchy/plugins/`, at nakakakuha sila ng mas limitadong view ng shell kaysa sa mga built-in.

## Tingnan kung ano ang mayroon ka

```
omarchy plugin list
```

Ipinapakita nito ang bawat plugin kasama ang id nito, kung naka-enable ba ito, kung built-in ba ito o third-party, ang mga uri nito, at ang display name nito. Idagdag ang `--json` kung ibibigay mo ito sa iba pang bagay.

## Pag-on at pag-off sa mga ito

Gamitin ang _Setup > Plugins_ sa menu ng Omarchy (`Super + Space`), na may Enable, Disable, Add, Clone, at Remove, bawat isa ay may picker na nag-aalok lamang ng mga plugin na may katuturan para sa aksyong iyon. O mula sa terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Ang bar mismo ay isang plugin na walang off na estado. Palaging may eksaktong isang bar, kaya pinapalitan mo ito sa pamamagitan ng pag-enable ng iba pa. Sakop sa [ang top bar](09-the-top-bar.md) kung saan nakaupo ang mga widget sa bar.

## Pagdagdag ng plugin na ginawa ng iba

Magsimula sa [plugins.omarchy.org](https://plugins.omarchy.org), ang marketplace para sa mga plugin ng shell ng Omarchy. Ang isang third-party na plugin ay isang git repo lang na may `manifest.json` sa root nito, kaya magdadagdag ka ng isa gamit ang URL nito, mula sa _Setup > Plugins > Add_ o sa terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Bago ito gumawa ng anuman, ipapakita nito sa iyo ang URL at hihilingin sa iyo na kumpirmahin. Seryosohin mo iyan: ang plugin ay code na walang sandbox na tumatakbo sa loob ng desktop mo, kasama ang lahat ng maaabot ng user account mo. Inilalayo ng Omarchy ang mga authentication service nito mula sa maaabot ng isang third-party na plugin, pero iyon lang ang tanging harang. Magdagdag lang ng mga repo na handa mong patakbuhin, at basahin mo muna ang mga ito bago mo i-enable.

Ang pagdagdag ng plugin ay kumokopya lang ng mga file. Dinadownload nito ang repo, sinusuri kung isa itong wastong plugin, tumatanggi kung inaangkin na ng ibang plugin ang parehong id, at inililipat ito sa `~/.config/omarchy/plugins/<id>/`. Hindi ito nagpapatakbo ng anuman mula sa plugin, hindi kailanman nagpapatupad ng install hook, at hindi kailanman humihingi ng sudo. Kung walang `--enable`, tatanungin nito kung gusto mo itong i-on ngayon, at maaari kang tumanggi at basahin muna ang code.

Para sabihin kung saan pupunta ang isang bar widget, bigyan ito ng placement: `--section tray`, `--index 2`, o `--before`/`--after` ng isa pang widget. I-o-on nito ito roon kaagad, nang hindi nagtatanong.

### Pag-update

```
omarchy plugin update acme.weather
omarchy plugin update
```

Kung walang id, ina-update nito ang bawat plugin na idinagdag mo mula sa git. Ipinapakita nito sa iyo ang diff bago ito ilapat, tumatanggi itong mag-update kung mayroon kang mga lokal na pagbabago na hindi nito mai-fast-forward, at nagro-roll back ito kung nabigo sa validation ang bagong bersyon.

### Pagtanggal

```
omarchy plugin remove acme.weather
```

Idini-disable muna ng pagtanggal ang plugin, pagkatapos ay binubura ito kung nanggaling ito sa git (online pa rin ang repo), o ina-unlink ito kung isa itong symlink. Ang isang folder ng plugin na ginawa nang manu-mano na walang git repo ay inililipat sa isang backup na may timestamp sa loob ng directory ng mga plugin sa halip na burahin nang tuluyan.

## Pag-clone ng built-in para baguhin ito

Ito ang paborito kong bahagi. Kung gusto mong baguhin kung paano kumikilos ang isang built-in na widget, huwag i-edit ang mga file sa ilalim ng `$OMARCHY_PATH`. Pag-aari ng package ang mga iyon at papalitan sila ng susunod na update. I-clone mo na lang ito sa halip:

```
omarchy plugin clone omarchy.clock
```

Kinokopya nito ang buong plugin sa `~/.config/omarchy/plugins/dhh.clock` (ang username mo, hindi ang sa akin), pinapalitan ang pangalan nito ng "My Clock", ini-enable ito, at inililipat ang shell mula sa built-in papunta sa kopya mo, habang pinapanatili ang posisyon at mga setting ng isang umiiral nang bar widget. Idagdag ang `--edit` para buksan kaagad ang bagong directory sa iyong `$EDITOR`, na siyang ginagawa para sa iyo ng _Setup > Plugins > Clone_ ng menu.

Pinapanatili ng prefix ng username na sa iyo ang id ng clone mo, kaya hindi ito mababangga sa kahit kanino kapag ibinahagi mo ito. Anumang bagay na tumutukoy sa `omarchy.clock` ay iruruta sa clone mo, kaya walang ibang kailangang i-update. At kung magkagulo ka rito, ibabalik ng `omarchy plugin remove dhh.clock` ang built-in.

Ang pag-save ng file kahit saan sa ilalim ng `~/.config/omarchy/plugins/` ay awtomatikong nagre-reload ng plugin, kaya maaari mong iwanang bukas ang editor at panoorin habang pumapasok ang mga pagbabago mo.

## Pagsulat ng sarili mo

Ang plugin ay isang directory na may `manifest.json` at ilang QML, ang wikang ginagamit sa pagsulat ng mga interface ng Quickshell. Idinedeklara ng manifest ang `schemaVersion: 1`, isang `id`, `name`, `version`, isa o higit pang `kinds`, at isang `entryPoints` object na tumuturo sa QML file para sa bawat uri:

| Uri | Ano ito |
|------|------------|
| `bar-widget` | Isang component na maaaring ilagay ng aktibong bar sa isang section |
| `panel` | Isang persistent o ipinatawag na floating window |
| `overlay` | Isang fullscreen na overlay |
| `menu` | Isang ipinatawag na menu surface |
| `service` | Isang headless na singleton na walang UI |
| `bar` | Isang buong bar na pumapalit sa built-in |

Maaaring magdeklara ang isang plugin ng ilang uri nang sabay-sabay: ang media plugin ay parehong `service` at `bar-widget`. Nakakakuha ang mga bar widget ng karagdagang `barWidget` block na may display name, isang category, isang opsyonal na `defaultSection`, at `allowMultiple`, na nagsasabi kung may katuturan bang magkaroon ng higit sa isa sa bar. Karamihan sa mga widget ay itinatakda ito sa `false`; itinatakda ito ng mga spacer at indicator sa `true`.

Bago ka mag-publish ng anuman, suriin mo ito:

```
omarchy plugin validate ./my-plugin
```

Pinapatakbo nito ang parehong mga pagsusuri na ginagawa ng shell sa oras ng pag-load: ang bersyon ng schema, ang mga kinakailangang field, isang id na hindi nakareserba, mga entry point na ligtas na relative path at talagang umiiral, isang entry point para sa bawat uri na inaangkin mo, at walang symlink kahit saan sa loob ng folder.

Para sa pagbuo ng plugin, tingnan ang [sanggunian ng shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) at [catalog ng mga first-party na plugin](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ano ang maaari at hindi maaaring gawin ng mga third-party na plugin

- Nakakakuha ang isang third-party na plugin ng isang interface na nakasaklaw sa sarili nitong service at lifecycle, nang walang direktang access sa mga authentication service. Ibinabahagi pa rin ng mga visual na plugin ang QML scene ng shell, at tumatakbo ang lahat ng code ng plugin kasama ang lahat ng maaabot ng user account mo.
- Pinapanatili lang ng isang clone ng built-in ang mga configuration at UI call na kinailangan ng orihinal nito.
- Maaaring ipakita ng isang kapalit na bar ang mga naka-install na widget, pero maaaring mabawasan ang functionality roon ng isang third-party na widget na umaasa sa sarili nitong background service, dahil hindi pinapayagan ang bar na humiling ng live service ng ibang plugin. Bumalik sa built-in na `omarchy.bar` kung kailangan ng naturang widget ang kasama nitong service.

### Paano iniimbak ang enabled na estado

Nakatira ang enabled na estado sa `~/.config/omarchy/shell.json`. Naka-enable ang isang third-party na plugin eksakto kapag lumitaw ang id nito kahit saan sa file na iyon: bilang isang entry sa layout ng bar, bilang isang entry sa `plugins[]`, o bilang `bar.id`. Ang mga built-in na plugin na hindi bar widget ay kabaligtaran: naka-on sila bilang default at nag-o-off lang kapag nakalista sila sa `disabledPlugins[]`.

## Pagbabahagi ng sa iyo sa mundo

Kapag nakagawa ka na ng isang bagay na gusto mo, ilagay mo ito sa isang pampublikong git repo. Iyon ang buong mekanismo ng pamamahagi: maaari nang gamitin ng sinuman ang `omarchy plugin add` sa URL mo at mapatakbo ito sa loob ng ilang segundo.

Para tulungan ang mga tao na talagang mahanap ito, ilista ito sa [plugins.omarchy.org](https://plugins.omarchy.org). Ito rin ang unang lugar na titingnan kapag nagtataka ka kung may nakagawa na ba ng widget na isusulat mo pa lang. Mag-browse ka roon bago ka magsimula!
