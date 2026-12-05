# Mga Plugin ng Shell

Ang desktop ng Omarchy ay tumatakbo bilang iisang pangmatagalang proseso ng Quickshell na tinatawag na `omarchy-shell`, at halos lahat ng nakikita mo sa screen ay isang plugin sa loob nito. Ang bar ay isang plugin. Pati na rin ang mga panel na bumababa mula rito, ang mga fullscreen na overlay tulad ng emoji picker at clipboard manager, ang mismong menu ng Omarchy, ang lock screen, ang dialog ng polkit, at ang mga headless na serbisyo na nagbabantay sa iyong baterya at nagpapainit sa iyong screen sa gabi.

Hindi lang iyon detalye ng implementasyon. Ibig sabihin, maaari mong patayin ang ilang bahagi ng desktop, palitan ang mga ito, o gumawa ng sarili mo nang hindi gumagalaw ng kahit isang linya ng source ng Omarchy.

Ang mga first-party na plugin ay kasama ng Omarchy at nasa `$OMARCHY_PATH/shell/plugins/`. Anumang idagdag mo mismo — sarili mong mga eksperimento, o isang bagay na nakita mo sa GitHub — ay nasa `~/.config/omarchy/plugins/`. Pareho silang natutuklasan sa parehong paraan sa startup, ngunit ang mga built-in ay tumatanggap ng mga pinagkakatiwalaang interface ng shell habang ang mga third-party na plugin ay tumatanggap ng limitadong interface na nakasaklaw lamang sa sarili nilang serbisyo at lifecycle. Ang mga clone ng mga built-in ay nagpapanatili lamang ng configuration na partikular sa source at mga tawag sa UI na kailangan para sa orihinal na pag-uugali.

## Pagtingin sa kung ano ang mayroon ka

```
omarchy plugin list
```

Ipinapakita niyan ang bawat natuklasang plugin kasama ang id nito, kung naka-enable ba ito, kung first-party ba ito o third-party, ang mga uri nito, at ang display name nito. Idagdag ang `--json` kung ipapakain mo ito sa iba pang bagay.

May namespace ang mga id ng plugin. Lahat ng built-in ay nagsisimula sa `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — at nakareserba ang namespace na iyon, kaya hinding-hindi ito maaangkin ng isang third-party na plugin.

## Pag-enable at pag-disable sa kanila

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

O gamitin ang menu: ang _Setup > Mga Plugin_ ay may Enable, Disable, Add, Clone, at Remove, bawat isa ay may picker na nag-aalok lamang ng mga plugin na may katuturan para sa aksyong iyon.

Ang estado ng pagka-enable ay nakaimbak sa `~/.config/omarchy/shell.json`, at bahagyang magkaiba ang patakaran para sa dalawang uri ng plugin. Ang isang third-party na plugin ay naka-enable eksakto kapag lumitaw ang id nito sa isang lugar sa file na iyon — bilang isang entry sa layout ng bar, bilang isang entry sa `plugins[]`, o bilang `bar.id`. Ang mga first-party na plugin na hindi mga widget ng bar ay kabaligtaran: naka-on sila bilang default at namamatay lamang kapag nakalista sa `disabledPlugins[]`.

Ang isang buong plugin ng bar ay wala talagang off na estado. Palaging may eksaktong isang bar, kaya pinapalitan mo ito sa pamamagitan ng pag-enable ng isa pa. Sakop ang paglalagay ng widget ng bar sa [ang top bar](05-the-top-bar.md).

## Pagdaragdag ng plugin mula sa git

Ang isang third-party na plugin ay isang git repo lamang na may `manifest.json` sa root nito.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Bago ito gumawa ng anuman, tahasan nitong sinasabi sa iyo na ang mga plugin ay tumatakbo bilang arbitrary, hindi naka-sandbox na code sa loob ng iyong pangmatagalang proseso ng shell, ipinapakita sa iyo ang URL, at hinihingi ang iyong kumpirmasyon. Seryosohin mo iyan. Ang interface ng third-party na plugin ay hindi direktang naglalantad ng mga serbisyo ng authentication, at ang isang pamalit na bar ay tumatanggap lamang ng limitadong kakayahan para sa na-configure na UI na hindi pang-authentication. Ang mga visual na plugin ay patuloy na nakikibahagi sa QML scene ng shell at maaaring maglakad sa mga ordinaryong parent object, habang lahat ng code ng plugin ay tumatakbo nang may access sa lahat ng maaabot ng iyong user account. Hiwalay na pinoprotektahan ang estado ng authentication sa pamamagitan ng pagpapanatili sa mga serbisyong iyon sa labas ng naaabot na graph ng host object. Magdagdag lamang ng mga repo na handa mong patakbuhin, at basahin mo muna ang mga ito bago mo i-enable.

Maaaring i-render ng pamalit na bar ang mga naka-install na widget, ngunit ang mga third-party na widget na sinusuportahan ng serbisyo ay maaaring may nabawasang functionality doon dahil hindi pinapayagan ang bar na humiling ng live na service object ng ibang plugin. Bumalik sa built-in na `omarchy.bar` kung kailangan ng naturang widget ang kasama nitong serbisyo.

Pagkatapos ay ki-clone nito ang repo sa isang staging directory, bina-validate ang manifest, tinatanggihan ang pag-install kung may ibang plugin nang umaangkin sa id na iyon, at inililipat ito sa `~/.config/omarchy/plugins/<id>/`. Kung walang `--enable`, tatanungin ka nito kung gusto mo itong i-on ngayon, at maaari kang tumanggi at basahin muna ang code. Para sabihin kung saan pupunta ang isang widget ng bar, bigyan ito ng placement — `--section tray`, `--index 2`, o `--before`/`--after` ng ibang widget — na mag-o-on dito mismo roon, nang walang tanong-tanong. Hindi ito kailanman nagpapatakbo ng anuman mula sa plugin, hindi kailanman nagpapatupad ng install hook, at hindi kailanman humihingi ng sudo — nagko-clone ito ng mga file, sinusuri ang manifest, at nagfi-flip ng isang bit sa pamamagitan ng IPC.

Ang pag-update ay isang fast-forward pull ng parehong checkout na iyon:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Kung walang id, ina-update nito ang bawat plugin na pinamamahalaan ng git na mayroon ka. Ipinapakita nito sa iyo ang diff bago ito ilapat, tumatangging mag-update kung mayroon kang mga lokal na pagbabago na hindi nito mai-fast-forward, at nagro-roll back kung nabigo ang bagong revision sa validation.

```
omarchy plugin remove acme.weather
```

Unang dini-disable ng pag-alis ang plugin, pagkatapos ay binubura ito kung isa itong git checkout (nasa upstream pa rin ang repo) o ina-unlink ito kung isa itong symlink. Ang isang manwal na ginawang folder ng plugin na walang git repo ay inililipat sa isang backup na may timestamp sa loob ng directory ng mga plugin sa halip na burahin nang tuluyan.

## Pag-clone ng built-in para baguhin ito

Ito ang paborito kong bahagi. Kung gusto mong baguhin kung paano kumikilos ang isang built-in na widget, huwag i-edit ang mga file sa ilalim ng `$OMARCHY_PATH` — pag-aari ang mga iyon ng package at mapapatungan sila ng susunod na update. I-clone mo na lang ito sa halip:

```
omarchy plugin clone omarchy.clock
```

Kinokopya niyan ang buong plugin sa `~/.config/omarchy/plugins/dhh.clock` (ang username mo, hindi ang akin), pinapalitan ang pangalan nito ng "My Clock", ini-enable ito, at inililipat ang shell mula sa built-in patungo sa iyong kopya — pinapanatili ang posisyon at mga setting ng isang umiiral na widget ng bar. Idagdag ang `--edit` para buksan kaagad ang bagong directory sa iyong `$EDITOR`, na siyang ginagawa para sa iyo ng _Setup > Mga Plugin > Clone Plugin_ ng menu.

Pinapanatili ng prefix ng username na sa iyo ang id ng iyong clone, kaya ang pagbabahagi nito ay hindi babangga sa kahit kanino pa. Ang mga tawag na ginawa sa orihinal na built-in na id ay iruruta sa iyong clone, kaya walang anumang tumutukoy sa `omarchy.clock` ang kailangang i-update. At kung magulo mo ito, ibabalik ng `omarchy plugin remove dhh.clock` ang built-in.

Ang pag-save ng file saanman sa ilalim ng `~/.config/omarchy/plugins/` ay awtomatikong nagre-reload ng code ng plugin, kaya maaari mong iwanang bukas ang editor at panoorin habang pumapasok ang iyong mga pagbabago.

## Pagsusulat ng sarili mo

Ang plugin ay isang directory na may `manifest.json` at ilang QML. Nagdedeklara ang manifest ng `schemaVersion: 1`, isang `id`, `name`, `version`, isa o higit pang `kinds`, at isang object na `entryPoints` na tumuturo sa QML file para sa bawat uri:

| Uri | Ano ito |
|------|------------|
| `bar-widget` | Isang component na maaaring ilagay ng aktibong bar sa isang section |
| `panel` | Isang persistent o ipinatawag na floating window |
| `overlay` | Isang fullscreen na overlay |
| `menu` | Isang ipinatawag na surface ng menu |
| `service` | Isang headless na singleton na walang UI |
| `bar` | Isang buong bar na pumapalit sa built-in |

Maaaring magdeklara ang isang plugin ng maraming uri nang sabay — ang plugin ng media ay parehong `service` at `bar-widget`. Ang mga widget ng bar ay nakakakuha ng karagdagang block na `barWidget` na may display name, isang category, isang opsyonal na `defaultSection`, at `allowMultiple`, na nagsasabi kung may katuturan bang magkaroon ng higit sa isa sa bar. Karamihan ng mga widget ay nagtatakda nito sa `false`; ang mga spacer at indicator ay nagtatakda nito sa `true`.

Bago ka mag-publish ng anuman, suriin mo ito:

```
omarchy plugin validate ./my-plugin
```

Pinapatakbo niyan ang parehong mga pagsusuri na ginagawa ng shell sa oras ng pag-load: ang bersyon ng schema, ang mga kinakailangang field, isang id na hindi nakareserba, mga entry point na ligtas na relative path at talagang umiiral, isang entry point para sa bawat uri na inaangkin mo, at walang mga symlink saanman sa loob ng folder.

Para sa pag-develop ng plugin, tingnan ang [sanggunian sa shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) at [katalogo ng mga first-party na plugin](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Pagbabahagi ng sa iyo sa mundo

Kapag nakagawa ka na ng isang bagay na gusto mo, ilagay ito sa isang pampublikong git repo. Iyan ang buong mekanismo ng distribusyon — maaaring patakbuhin ng sinuman ang `omarchy plugin add` laban sa iyong URL at mapatakbo ito sa loob ng ilang segundo.

Para matulungan ang mga tao na talagang mahanap ito, ilista ito sa [plugins.omarchy.org](https://plugins.omarchy.org). Iyan ang marketplace para sa mga plugin ng shell ng Omarchy, at iyon ang unang lugar na titingnan kapag nagtataka ka kung may nakagawa na ng widget na isusulat mo pa lang. Mag-browse doon bago ka magsimula!
