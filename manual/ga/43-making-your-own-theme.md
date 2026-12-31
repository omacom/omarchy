# Do Théama Féin a Dhéanamh

Is fillteán é téama i `~/.config/omarchy/themes`. Is é croí an téama comhad amháin dathanna, `colors.toml`, a ndéanann Omarchy cumraíochtaí meaitseála de do gach aip a dtéamaíonn sé. Fad is atá do théama istigh san fhillteán sin, tá sé san áireamh sa roghchlár roghnúcháin téamaí.

Tá trí bhealach ann chun ceann a dhéanamh:

- **Le gníomhaire.** Roghnaigh _Vibe Studios > Theme_ sa phainéal gníomhairí, oscail Theme Studio ón tosaitheoir aipeanna, nó rith `omarchy studio theme`, agus déan cur síos ar chuma, ar ghiúmar, nó ar áit. Tarraingíonn Theme Studio an téama mar dheasc agus do ghníomhaire ag obair air. Cliceáil an deasc chun an roghchlár agus na painéil a fheiceáil, agus arís chun an páipéar balla amháin a fheiceáil, athraigh aon dath nó páipéar balla tú féin, agus brúigh _Apply theme_ nuair is maith leat é. Cuir tic le _A full theme_ chun ceann a fháil le gach rud is féidir le téama a choinneáil: solas agus dorchadas, coirnéil fuinneog, bearnaí agus imill, beochan, teirminéil thrédhearcacha, roghchláir, cúrsóirí, agus lógónna. Taispeánann _In this theme_ a bhfuil ag téama agus cuireann sé leis a bhfuil in easnamh air, ionas gur féidir le ceann simplí fás níos déanaí.
- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhonn (féach i `/usr/share/omarchy/themes`), ansin athraigh é mar is mian leat.
- **Le Aether.** Ligeann an aip Aether atá san áireamh duit téama nua a chruthú le GUI álainn chun spraoi a bhaint as dathanna agus cúlraí a chuardach. Tosaigh é ó ghreille na n-aipeanna ar `Super + Alt + Space`.

### Cad a théamaíonn colors.toml

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainíonn sé an tacar dathanna a úsáidtear chun cumraíochtaí a ghiniúint do:

- Blaosc iomlán Omarchy (an barra barr, an roghchlár, fógraí, OSD, agus an scáileán glais) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Aipeanna Qt, deilbhíní na n-aipeanna, an modh ionchuir, agus roghnóir na comhroinnte scáileáin
- Cúlsolas an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mód solais

Má tá téama sa mhód solais á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin péireálfar go huathoibríoch é leis an mód solais do na haipeanna go léir. (Oibríonn sé freisin má scaoileann tú comhad folamh darb ainm `light.mode` i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag am tosaithe, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, agus an réimse pasfhocail ina `foreground` agus `red` le haghaidh pasfhocal mícheart. Níl aon rud breise le cur ar fáil dóibh, ach is féidir le téama é sin a dhéanamh: glacann `splash/unlock.png` áit an lógó, agus glacann `splash/shutdown.png` áit dheilbhín an scáileáin múchta. Caitear le híomhánna beaga suas le 320 faoi 200 picteilín mar ealaín picteilíní agus méadaítear iad i gcéimeanna iomlána; taispeántar íomhánna níos mó go réidh ag lántaifeach (suas le 1920 faoi 1200 le haghaidh díghlasála agus 960 faoi 540 le haghaidh múchta). Chun ceann a chur ag gluaiseacht, cuir a fhrámaí ina dhiaidh sin in aice leis mar `unlock-2.png`, `unlock-3.png` agus mar sin de (nó `shutdown-2.png`), suas le 16 cinn den mhéid céanna: seinntear an pictiúr díghlasála fad is a dhíghlasáiltear an tiomántán, agus an pictiúr múchta go dtí go múchtar an meaisín. Ní úsáidtear `unlock.png` ná `preview-unlock.png` in aice le `colors.toml`. Ar Mhacaí Apple Silicon, coinníonn scáileán pasfhocail an tiomántáin cuma réamhshocraithe Omarchy is cuma cén téama atá ann.

### Fuaim tosaithe

Is féidir le téama beannú duit le fuaim nuair a logálann tú isteach. Cuir `startup.mp3`, `startup.ogg` nó `startup.wav` de thart ar dhá shoicind le fréamh do théama; gearrtar aon rud thar dhá shoicind go leith. Tá fuaimeanna tosaithe múchta go dtí go gcuireann tú ar siúl iad faoi _Appearance > Sounds > Startup_, áit a seinntar fuaim an téama reatha freisin ionas gur féidir leat í a chloisteáil. Chun í a chloisteáil arís, rith `omarchy theme startup sound play`.

### Deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna

Is féidir le téama dul thar dathanna agus a chuid féin de gach ceann acu a thabhairt leis. Taispeántar iad fad is atá do théama ar siúl, agus tagann an méid a bhí roghnaithe ag daoine iad féin ar ais leis an gcéad cheann eile:

- Coinníonn `icons/` deilbhíní aipeanna, leagtha amach mar [thacar deilbhíní](39-themes.md). Chun tacar atá ag Omarchy cheana a úsáid, ainmnigh é i `theme.toml` ina ionad sin: `name = "Cutout"` faoi `[icons]`.
- Coinníonn `cursors/` cúrsóirí luiche, leagtha amach mar thacar cúrsóirí.
- Coinníonn `screensaver/` `screensaver.mp4` a lúbann, nó scáthán `screensaver.frag` don chárta grafaicí le tarraingt.
- Coinníonn `fonts/` clónna don bharra, do roghchláir agus d'fhógraí. Roghnaíonn `family`, ainm an chló, agus `file`, a chomhad san fhillteán, ceann amháin: faoi `[font]` i `shell.toml` le haghaidh téama le `colors.toml`, nó faoi `[shell.font]` le haghaidh téama le `theme.toml`, ina bhfuil an téama ar fad agus a ghlacann áit `colors.toml`. Coinníonn an teirminéal an cló a roghnaigh daoine, mura bhfuil `font` faoi `[terminal]` ag `theme.toml`.

### Aipeanna nach gclúdaíonn Omarchy a théamú

Má úsáideann tú aip nach bhfuil sa liosta thuas, is féidir leat Omarchy a mhúineadh chun í a théamú tú féin le teimpléad. Scaoil comhad i `~/.config/omarchy/themed/` a bhfuil ainm an chomhaid chumraíochta a ghineann sé air móide iarmhír `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go `{{ color15 }}`, agus an chuid eile den phailéad mar shealbhóirí áite. Gach uair a athraíonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` lán-nótaí san fhillteán sin le cóipeáil uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` le haghaidh aipeanna ar mian leo a ndathanna gan an `#` nó mar RGB deachúil. Tá tosaíocht ag do theimpléid thar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun an dóigh a dtéamaítear aip ionsuite a shárú.

### Do théama a dháileadh

Chun do théama a roinnt, cuir ar fhreastalaí git poiblí é, cosúil le GitHub. Ansin is féidir le daoine é a shuiteáil le _Appearance > Theme > Install_ i roghchlár Omarchy (`Super + Space`) leis an URL sin.

Ainmnigh an stór `omarchy-[themename]-theme`, agus taispeántar an téama i gceart mar `[themename]` amháin sa roghchlár roghnúcháin téamaí tar éis na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire ar an téama, mar sin tá rialacha ann dó:

- Caithfidh sé tosú le litir, le digit, nó le fostríce.
- Is féidir litreacha, digití, `.`, `_`, `+`, agus `-` a bheith sa chuid eile.
- Íslítear ceannlitreacha duit.
- Diúltaítear ag am na suiteála d'aon rud eile, cosúil le spás, comhartha athfhriotail, nó carachtar neamh-Bhéarla.

Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go léir gan fadhb.

Is féidir leat do théama a chur le [leathanach na dtéamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [stór omarchy-site](https://github.com/omacom-io/omarchy-site).

### A bhféadfaidh a bheith i dtéama suiteáilte

Ba chóir go n-athródh suiteáil téama duine éigin an chuma atá ar do dheasc, ní an méid a ritheann sé choíche. Mar sin caitheann Omarchy leis an dá chineál téama ar bhealaí difriúla:

- **Téama a scríobhann tú féin** i `~/.config/omarchy/themes` is féidir aon rud is mian leat a bheith ann. Is é do mheaisín agus do chomhad é, agus cuireann Omarchy é go léir i bhfeidhm.
- **Téama a suiteáladh ó stór duine éigin eile** le `omarchy theme install` coinníonn sé gach rud a bhaineann le dath, agus cailleann sé an dornán comhad a rithfeadh cód ar do mheaisín.

A scaoiltear ó théama suiteáilte, agus an fáth:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Mura bhfuil `theme.toml` ag an téama, oibríonn gach rud eile fós díreach mar a scríobh údar an téama é: coimeádtar `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí, na réamhamhairc, agus aon deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna go léir. Athghintear ón `colors.toml` ar do mheaisín amháin an méid a scaoileadh. Mar sin má tá téama á dháileadh agat, ná déan é a thógáil thart ar na comhaid sin. Cuir na cumaí céanna i `theme.toml` ina ionad sin, agus oibríonn siad do gach duine a shuiteálann é.

Insíonn Omarchy an dá chineál óna chéile de réir an bhfuil a stór git féin istigh sa téama, agus is é sin a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé.

## Comhad amháin don téama ar fad

Is féidir le `theme.toml` gach rud a choinneáil: na dathanna, a thrédhearcaí atá teirminéil, leagan amach na bhfuinneog, bearnaí, coirnéil, scáthanna, beochan, barraí teidil agus frámaí pictiúr, an barra, an roghchlár agus na painéil, cúrsóirí na luiche, agus an lógó in About. Is féidir leis an barra, an duga agus na deilbhíní ar an deasc a shocrú freisin, agus tagann do chuid féin ar ais nuair a athraíonn tú go téama eile. Ansin níl ach na pictiúir in aice leis, agus déantar neamhaird de na comhaid níos sine. Is féidir leagan solais agus leagan dorcha den téama a bheith ann freisin:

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

Athraigh eatarthu le `omarchy theme mode light` agus `omarchy theme mode dark`. [Tá gach socrú liostaithe anseo](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
