# Mga Plugin ng Shell

Halos lahat ng nakikita mo sa desktop ng Omarchy ay isang plugin: ang bar sa itaas at bawat widget dito, ang mga panel na bumababa mula rito, ang mga full-screen na overlay tulad ng emoji picker at clipboard manager, ang mismong menu ng Omarchy, ang lock screen, at ang mga background service na nagbabantay sa iyong baterya at nagpapainit sa iyong screen tuwing gabi. Lahat sila ay tumatakbo sa loob ng isang program na matagal nang tumatakbo na tinatawag na `omarchy-shell`, na binuo sa Quickshell.

Mahalaga iyon para sa iyo dahil nangangahulugan ito na maaari mong i-off ang mga bahagi ng desktop, palitan ang mga ito, magdagdag ng mga ginawa ng ibang tao, o sumulat ng sarili mo, nang hindi humahawak ng kahit isang linya ng source ng Omarchy.

May dalawang uri:

- **Mga built-in na plugin** ay kasama ng Omarchy at nakatira sa `$OMARCHY_PATH/shell/plugins/`. Lahat ng id nila ay nagsisimula sa `omarchy.`, tulad ng `omarchy.clock`, `omarchy.network`, at `omarchy.notifications`. Nakareserba ang prefix na iyon, kaya walang plugin ng iba ang makakaangkin nito.
- **Mga third-party na plugin** ay anumang idinagdag mo mismo, sarili mong mga eksperimento o isang bagay na nakita mo online. Nakatira sila sa `~/.config/omarchy/plugins/`, at mas limitado ang nakikita nila sa shell kaysa sa mga built-in.

## Pagtingin sa kung ano ang mayroon ka

```
omarchy plugin list
```

Ini-print niyon ang bawat plugin kasama ang id nito, kung naka-enable ba ito, kung built-in ba ito o third-party, ang mga uri nito, at ang display name nito. Idagdag ang `--json` kung ipapakain mo ito sa ibang bagay.

## Pag-on at pag-off sa kanila

Gamitin ang _Setup > Plugins_ sa menu ng Omarchy (`Super + Space`), na may Enable, Disable, Add, Clone, at Remove, bawat isa ay may picker na nag-aalok lamang ng mga plugin na may katuturan para sa aksyong iyon. O mula sa terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Ang bar mismo ay isang plugin na walang off na estado. Palaging may eksaktong isang bar, kaya pinapalitan mo ito sa pamamagitan ng pag-enable ng iba. Saklaw sa [ang bar sa itaas](09-the-top-bar.md) kung saan nakaupo ang mga widget sa bar.

Kailangan ng mga prompt para sa awtorisasyon sa desktop ng Omarchy (Polkit) ang lock screen para kumpirmahing naka-unlock ka. Kung idi-disable mo ang `omarchy.lock` nang walang gumaganang kapalit, tatanggihan ng desktop ang mga kahilingan nang hindi nagpapakita ng prompt, kahit habang ginagamit mo ang desktop. Patakbuhin ang `omarchy plugin enable omarchy.lock` at subukang muli ang aksyon. Hindi nito binabago kung paano gumagana ang `sudo` sa isang terminal.

## Pagdaragdag ng plugin na ginawa ng iba

Magsimula sa [plugins.omarchy.org](https://plugins.omarchy.org), ang marketplace para sa mga shell plugin ng Omarchy. Ang third-party na plugin ay isang git repo lang na may `manifest.json` sa root nito, kaya magdadagdag ka ng isa gamit ang URL nito, mula sa _Setup > Plugins > Add_ o sa terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Bago ito gumawa ng anuman, ipapakita nito sa iyo ang URL at hihingin nitong kumpirmahin mo. Seryosohin iyon: ang plugin ay unsandboxed na code na tumatakbo sa loob ng iyong desktop, kasama ang lahat ng maaabot ng iyong user account. Inilalayo ng Omarchy ang mga authentication service nito sa maaabot ng third-party na plugin, pero iyon lang ang tanging harang. Magdagdag lamang ng mga repo na handa kang patakbuhin, at basahin muna ang mga ito bago mo sila i-enable.

Ang pagdaragdag ng plugin ay kumokopya lamang ng mga file. Dina-download nito ang repo, sinusuri kung isa itong valid na plugin, tumatanggi kung may ibang plugin nang umaangkin sa parehong id, at inililipat ito sa `~/.config/omarchy/plugins/<id>/`. Hindi ito kailanman nagpapatakbo ng anuman mula sa plugin, hindi kailanman nagpapatakbo ng install hook, at hindi kailanman humihingi ng sudo. Kung walang `--enable`, tatanungin nito kung gusto mo itong i-on ngayon, at maaari mong sabihing hindi at basahin muna ang code.

Para sabihin kung saan pupunta ang isang bar widget, bigyan ito ng placement: `--section tray`, `--index 2`, o `--before`/`--after` ng isa pang widget. Io-on nito iyon mismo roon, nang hindi nagtatanong.

### Pag-update

```
omarchy plugin update acme.weather
omarchy plugin update
```

Kung walang id, ina-update nito ang bawat plugin na idinagdag mo mula sa git. Ipapakita nito sa iyo ang diff bago ito ilapat, tatanggi itong mag-update kung mayroon kang mga lokal na pagbabago na hindi nito ma-fast-forward, at magro-roll back ito kung mabigo sa validation ang bagong bersyon.

### Pagtanggal

```
omarchy plugin remove acme.weather
```

Idi-disable muna ng pagtanggal ang plugin, pagkatapos ay buburahin ito kung nagmula ito sa git (nasa online pa rin ang repo), o ia-unlink ito kung isa itong symlink. Ang isang folder ng plugin na ginawa ng kamay na walang git repo ay inililipat sa isang backup na may timestamp sa loob ng direktoryo ng mga plugin sa halip na burahin nang tuluyan.

## Pag-clone ng built-in para baguhin ito

Ito ang paborito kong bahagi. Kung gusto mong baguhin kung paano kumikilos ang isang built-in na widget, huwag i-edit ang mga file sa ilalim ng `$OMARCHY_PATH`. Pag-aari iyon ng package at buburahin iyon ng susunod na update. I-clone ito sa halip:

```
omarchy plugin clone omarchy.clock
```

Kinokopya niyon ang buong plugin sa `~/.config/omarchy/plugins/dhh.clock` (ang username mo, hindi ang sa akin), pinapalitan ang pangalan nito sa "My Clock", ini-enable ito, at inililipat ang shell mula sa built-in patungo sa kopya mo, pinapanatili ang posisyon at mga setting ng isang umiiral nang bar widget. Idagdag ang `--edit` para buksan agad ang bagong direktoryo sa iyong `$EDITOR`, na siyang ginagawa para sa iyo ng _Setup > Plugins > Clone_ ng menu.

Pinapanatili ng prefix ng username na iyo ang id ng clone mo, kaya hindi ito babangga sa kahit kanino kapag ibinahagi mo ito. Anumang bagay na tumutukoy sa `omarchy.clock` ay idinadaan sa clone mo, kaya wala nang iba pang kailangang i-update. At kung guguluhin mo ito, ibabalik ng `omarchy plugin remove dhh.clock` ang built-in.

Ang pag-save ng file kahit saan sa ilalim ng `~/.config/omarchy/plugins/` ay awtomatikong nagre-reload ng plugin, kaya maaari mong iwanang bukas ang editor at panoorin habang dumarating ang iyong mga pagbabago.

## Pagsusulat ng sarili mo

Ang plugin ay isang direktoryo na may `manifest.json` at ilang QML, ang wikang ginagamit sa pagsulat ng mga interface ng Quickshell. Idinedeklara ng manifest ang `schemaVersion: 1`, isang `id`, `name`, `version`, isa o higit pang `kinds`, at isang bagay na `entryPoints` na tumuturo sa QML file para sa bawat uri:

| Kind | What it is |
|------|------------|
| `bar-widget` | Isang component na maibabagsak ng aktibong bar sa isang section |
| `panel` | Isang persistent o ipinatawag na floating window |
| `overlay` | Isang fullscreen na overlay |
| `menu` | Isang ipinatawag na menu surface |
| `service` | Isang headless na singleton na walang UI |
| `bar` | Isang buong bar na pumapalit sa built-in |

Maaaring magdeklara ang isang plugin ng maraming uri nang sabay-sabay: ang media plugin ay parehong `service` at `bar-widget`. Nakakakuha ang mga bar widget ng karagdagang `barWidget` block na may display name, isang category, isang opsyonal na `defaultSection`, at `allowMultiple`, na nagsasabi kung may katuturan bang magkaroon ng higit sa isa sa bar. Itinatakda ito ng karamihan ng widget sa `false`; itinatakda ito ng mga spacer at indicator sa `true`.

Bago ka mag-publish ng anuman, suriin ito:

```
omarchy plugin validate ./my-plugin
```

Pinapatakbo niyon ang parehong mga pagsusuri na ginagawa ng shell sa load time: ang bersyon ng schema, ang mga kinakailangang field, isang id na hindi nakareserba, mga entry point na ligtas na relative path at talagang umiiral, isang entry point para sa bawat uri na inaangkin mo, at walang mga symlink kahit saan sa loob ng folder.

Para sa pagbuo ng plugin, tingnan ang [sanggunian sa shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) at [katalogo ng first-party na plugin](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ano ang kaya at hindi kayang gawin ng mga third-party na plugin

- Nakakakuha ang third-party na plugin ng interface na saklaw lamang sa sarili nitong service at lifecycle, nang walang direktang access sa mga authentication service. Ibinabahagi pa rin ng mga visual na plugin ang QML scene ng shell, at lahat ng code ng plugin ay tumatakbo kasama ang lahat ng maaabot ng iyong user account.
- Pinapanatili lamang ng clone ng built-in ang mga tawag sa configuration at UI na kinailangan ng orihinal nito.
- Maaaring magpakita ang kapalit na bar ng mga naka-install na widget, pero maaaring mabawasan ang functionality roon ng isang third-party na widget na umaasa sa sarili nitong background service, dahil hindi pinapayagan ang bar na humiling ng live service ng ibang plugin. Bumalik sa built-in na `omarchy.bar` kung kailangan ng ganoong widget ang kasama nitong service.

### Paano iniimbak ang enabled na estado

Nakatira ang enabled na estado sa `~/.config/omarchy/shell.json`. Naka-enable ang isang third-party na plugin eksakto kapag lumilitaw ang id nito kahit saan sa file na iyon: bilang entry sa bar layout, bilang entry sa `plugins[]`, o bilang `bar.id`. Ang mga built-in na plugin na hindi bar widget ay kabaligtaran: naka-on sila bilang default at nao-off lamang sa pamamagitan ng paglilista sa `disabledPlugins[]`.

## Pagbabahagi ng iyo sa mundo

Kapag nakagawa ka na ng isang bagay na gusto mo, ilagay ito sa isang public na git repo. Iyon ang buong mekanismo ng pamamahagi: maaari nang patakbuhin ng sinuman ang `omarchy plugin add` laban sa URL mo at mapatakbo ito sa loob ng ilang segundo.

Para matulungan ang mga tao na talagang mahanap ito, ilista ito sa [plugins.omarchy.org](https://plugins.omarchy.org). Iyon din ang unang lugar na titingnan kapag nagtataka ka kung may nakagawa na ba ng widget na isusulat mo pa lang. Mag-browse doon bago ka magsimula!
