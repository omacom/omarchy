# Do Théama Féin a Dhéanamh

Is fillteán é téama in `~/.config/omarchy/themes`. Is é croí an téama comhad dathanna amháin, `colors.toml`, a iompaíonn Omarchy ina chumraíochtaí comhoiriúnacha do gach aip a dtéamaíonn sé. Chomh fada is a bhíonn do théama taobh istigh den fhillteán sin, cuirtear san áireamh é sa roghchlár roghnúcháin téamaí.

Tá trí bhealach ann chun ceann a dhéanamh:

- **Le gníomhaire.** Roghnaigh _Vibe Studios > Theme_ sa phainéal gníomhairí, oscail Theme Studio ón tosaitheoir aipeanna, nó rith `omarchy studio theme`, agus déan cur síos ar chuma, ar ghiúmar, nó ar áit. Tarraingíonn Theme Studio an téama mar dheasc agus do ghníomhaire ag obair air. Cliceáil an deasc chun an roghchlár agus na painéil a fheiceáil, agus arís chun an páipéar balla amháin a fheiceáil, athraigh aon dath nó páipéar balla tú féin, agus brúigh _Apply theme_ nuair a thaitníonn sé leat. Cuir tic le _A full theme_ chun ceann a fháil ina bhfuil gach rud is féidir a bheith i dtéama: éadrom agus dorcha, coirnéil fuinneog, bearnaí agus imill, beochan, teirminéil thrédhearcacha, roghchláir, cúrsóirí, agus lógónna. Taispeánann _In this theme_ cad atá ag téama agus cuireann sé leis an méid atá in easnamh air, ionas gur féidir le ceann simplí fás níos déanaí.
- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhonn (féach in `/usr/share/omarchy/themes`), ansin déan mionathruithe mar is mian leat.
- **Le Aether.** Leis an bhfeidhmchlár Aether atá san áireamh, is féidir leat téama nua a chruthú le GUI álainn chun spraoi a bheith agat le dathanna agus chun cúlraí a chuardach. Tosaigh é ó ghreille na n-aipeanna ar `Super + Alt + Space`.

### Cad a théamaíonn colors.toml

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainíonn sé an tacar dathanna a úsáidtear chun cumraíochtaí a ghiniúint do:

- Blaosc iomlán Omarchy (an barra uachtarach, an roghchlár, fógraí, OSD, agus an scáileán glais) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Aipeanna Qt, deilbhíní na n-aipeanna, an modh ionchuir, agus an roghnóir comhroinnte scáileáin
- Soilsiú cúil an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mód éadrom

Má tá téama móid éadroim á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin péireálfar go huathoibríoch é le mód éadrom do na haipeanna go léir. (Oibríonn sé freisin comhad folamh darb ainm `light.mode` a fhágáil ag fréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag am tosaithe, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, agus an réimse pasfhocail ina `foreground` agus `red` le haghaidh pasfhocal mícheart. Níl aon rud breise le cur ar fáil dóibh, ach is féidir le téama: glacann `splash/unlock.png` áit an lógó, agus glacann `splash/shutdown.png` áit dheilbhín an scáileáin múchta. Déileáiltear le híomhánna beaga suas le 320 faoi 200 picteilín mar ealaín phicteilíní agus méadaítear iad i gcéimeanna iomlána; rindreáiltear íomhánna níos mó go réidh ag lántaifeach (suas le 1920 faoi 1200 le haghaidh díghlasála agus 960 faoi 540 le haghaidh múchta). Chun ceann a chur ag gluaiseacht, cuir a chéad fhrámaí eile in aice leis mar `unlock-2.png`, `unlock-3.png` agus mar sin de (nó `shutdown-2.png`), suas le 16 den mhéid céanna: seinntear an pictiúr díghlasála agus an tiomántán á dhíghlasáil, agus an pictiúr múchta go dtí go mbíonn an meaisín múchta. Ní úsáidtear `unlock.png` nó `preview-unlock.png` in aice le `colors.toml`. Ar Macanna Apple Silicon, coinníonn scáileán pasfhocal an tiomántáin cuma réamhshocraithe Omarchy is cuma cad é an téama.

### Fuaim tosaithe

Is féidir le téama beannú duit le fuaim nuair a logálann tú isteach. Cuir `startup.mp3`, `startup.ogg` nó `startup.wav` de thart ar dhá shoicind le fréamh do théama; gearrtar aon rud thar dhá shoicind go leith. Bíonn fuaimeanna tosaithe múchta go dtí go gcuireann tú ar siúl iad faoi _Appearance > Sounds > Startup_, a sheinnfidh fuaim an téama reatha freisin ionas gur féidir leat í a chloisteáil. Chun í a chloisteáil arís, rith `omarchy theme startup sound play`.

### Deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna

Is féidir le téama dul thar dhathanna agus a chuid féin de gach ceann a thabhairt leis. Taispeántar iad agus do théama ar siúl, agus tagann an méid a bhí roghnaithe ag daoine iad féin ar ais leis an gcéad téama eile:

- I `icons/` tá deilbhíní aipeanna, leagtha amach mar [thacar deilbhíní](39-themes.md).
- I `cursors/` tá cúrsóirí luiche, leagtha amach mar thacar cúrsóirí.
- I `screensaver/` tá `screensaver.mp4` a lúbann, nó scáthaitheoir `screensaver.frag` le haghaidh an chárta grafaicí chun é a tharraingt.
- I `fonts/` tá clónna don bharra, do na roghchláir agus do na fógraí. Roghnaíonn `family`, ainm an chló, agus `file`, a chomhad san fhillteán, ceann: faoi `[font]` in `shell.toml` le haghaidh téama a bhfuil `colors.toml` aige, nó faoi `[shell.font]` le haghaidh ceann a bhfuil `theme.toml` aige, a chuimsíonn an téama iomlán agus a ghlacann áit `colors.toml`. Coinníonn an teirminéal an cló a roghnaigh daoine, mura bhfuil `font` faoi `[terminal]` ag `theme.toml`.

### Aipeanna a théamú nach gclúdaíonn Omarchy

Má úsáideann tú aip nach bhfuil sa liosta thuas, is féidir leat a mhúineadh do Omarchy í a théamú tú féin le teimpléad. Fág comhad in `~/.config/omarchy/themed/` ainmnithe i ndiaidh na cumraíochta a ghineann sé móide síneadh `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go dtí `{{ color15 }}`, agus an chuid eile den phailéad mar áitshealbhóirí. Gach uair a athraíonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` a bhfuil nótaí iomlána leis san fhillteán sin ar féidir cóipeáil uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnaitheoirí `_strip` agus `_rgb` le haghaidh aipeanna a theastaíonn a ndathanna uathu gan an `#` nó mar RGB deachúil. Tá tosaíocht ag do theimpléid ar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun sárú a dhéanamh ar an gcaoi a dtéamaítear aip ionsuite.

### Do théama a dháileadh

Chun do théama a roinnt, cuir ar fhreastalaí git poiblí é, cosúil le GitHub. Ansin is féidir le daoine é a shuiteáil leis an URL sin trí _Appearance > Theme > Install_ a úsáid i roghchlár Omarchy (`Super + Space`).

Ainmnigh an repo `omarchy-[themename]-theme`, agus taispeántar an téama i gceart mar `[themename]` amháin sa roghchlár roghnúcháin téamaí tar éis na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire don téama, mar sin tá rialacha ann dó:

- Caithfidh sé tosú le litir, le digit, nó le fostríce.
- Féadfaidh litreacha, digití, `.`, `_`, `+`, agus `-` a bheith sa chuid eile.
- Déantar litreacha móra a iompú ina litreacha beaga duit.
- Diúltaítear d'aon rud eile, amhail spás, comhartha athfhriotail, nó carachtar nach carachtar Béarla é, ag am na suiteála.

Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go breá.

Is féidir leat do théama a chur le [leathanach na dtéamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cad is féidir a bheith i dtéama suiteáilte

Ba cheart go n-athródh suiteáil téama duine éigin cuma do dheisce, ní an rud a ritheann sé go deo. Mar sin caitheann Omarchy leis an dá chineál téama ar bhealaí éagsúla:

- **Téama a scríobhann tú féin** in `~/.config/omarchy/themes`, is féidir aon rud is mian leat a bheith ann. Is leat an meaisín agus an comhad, agus cuireann Omarchy gach ceann de i bhfeidhm.
- **Téama a suiteáladh ó repo duine éigin eile** le `omarchy theme install`, coinníonn sé gach rud a bhaineann le dath, agus cailleann sé an dornán beag comhad a rithfeadh cód ar do mheaisín.

Cad a bhaintear de théama suiteáilte, agus cén fáth:

| Comhad | Cén fáth a mbaintear é |
| --- | --- |
| Aon chomhad `.lua` | Is é `hyprland.lua` téama Lua a ritheann do chumadóir ag am logála isteach |
| Cumraíochtaí an teirminéil (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Ainmníonn cumraíocht teirminéil an clár a thosaíonn do theirminéal |
| `vscode.json` | Ainmníonn sé síneadh VSCode le suiteáil |

Mura bhfuil `theme.toml` ag an téama, oibríonn gach rud eile fós díreach mar a scríobh údar an téama é: coinnítear `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí, na réamhamhairc, agus aon deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna. Ní athghintear ó `colors.toml` ar do mheaisín ach an méid a baineadh. Mar sin má tá téama á dháileadh agat, ná déan é a thógáil timpeall ar na comhaid sin. Cuir an chuma chéanna i `theme.toml` ina ionad sin, agus oibreoidh siad do gach duine a shuiteálann é.

Déanann Omarchy idirdhealú idir an dá chineál de réir an bhfuil a repo git féin taobh istigh den téama, arb é sin a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé é.

## Comhad amháin don téama iomlán

Is féidir le `theme.toml` gach rud a chuimsiú: na dathanna, cé chomh trédhearcach is atá teirminéil, leagan amach na bhfuinneog, bearnaí, coirnéil, scáthanna, beochan, barraí teidil agus frámaí pictiúr, an barra, an roghchlár agus na painéil, cúrsóirí na luiche, agus an lógó in About. Is féidir leis an barra, an duga agus na deilbhíní ar an deasc a shocrú freisin, agus bíonn do chuid féin ar ais nuair a athraíonn tú go dtí téama eile. Ansin ní bhíonn ach na pictiúir in aice leis, agus déantar neamhaird de na comhaid níos sine. Is féidir leis leagan éadrom agus leagan dorcha den téama a chuimsiú freisin:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Aistrigh eatarthu le `omarchy theme mode light` agus `omarchy theme mode dark`. [Liostaítear gach socrú anseo](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
