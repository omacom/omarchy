# Do Théama Féin a Dhéanamh

Is fillteán i `~/.config/omarchy/themes` é téama. Is é croí an téama comhad dathanna amháin, `colors.toml`, a iompaíonn Omarchy ina chumraíochtaí meaitseála do gach feidhmchlár a théamaíonn sé. Fad is atá do théama taobh istigh den fhillteán sin, tá sé san áireamh sa roghchlár roghnaithe téamaí.

Tá trí bhealach ann ceann a dhéanamh:

- **Le gníomhaire.** Roghnaigh _Vibe Studios > Theme_ sa phainéal gníomhairí, oscail Theme Studio ón seoltóir feidhmchlár, nó rith `omarchy studio theme`, agus déan cur síos ar chuma, ar ghiúmar, nó ar áit. Tarraingíonn Theme Studio an téama mar dheasc agus do ghníomhaire ag obair air. Cliceáil an deasc chun an roghchlár agus na painéil a fheiceáil, agus arís chun an páipéar balla amháin a fheiceáil, athraigh aon dath nó páipéar balla tú féin, agus brúigh _Apply theme_ nuair a thaitníonn sé leat. Cuir tic le _A full theme_ chun ceann a fháil a bhfuil gach rud is féidir le téama a choinneáil ann: geal agus dorcha, coirnéil fuinneog, bearnaí agus teorainneacha, beochaintí, teirminéil thrédhearcacha, roghchláir, cúrsóirí, agus lógónna. Taispeánann _In this theme_ a bhfuil ag téama agus cuireann sé leis a bhfuil in easnamh air, mar sin is féidir le ceann simplí fás níos déanaí.
- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhonn (féach i `/usr/share/omarchy/themes`), ansin athraigh é mar is mian leat.
- **Le Aether.** Leis an bhfeidhmchlár Aether atá san áireamh is féidir leat téama nua a chruthú trí GUI álainn a úsáid chun spraoi a bhaint as dathanna agus cúlraí a chuardach. Tosaigh é ón eangach feidhmchlár ar `Super + Alt + Space`.

### Cad a théamaíonn colors.toml

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainmhíníonn sé an tacar dathanna a úsáidtear chun cumraíochtaí a ghiniúint do:

- An bhlaosc Omarchy ar fad (an barra barr, an roghchlár, fógraí, OSD, agus an scáileán glasála) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Feidhmchláir Qt, deilbhíní na bhfeidhmchlár, an modh ionchuir, agus an roghnóir comhroinnte scáileáin
- Soilsiú chúlra an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mód geal

Má tá téama móid ghil á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin péireálfar go huathoibríoch é le mód geal do na feidhmchláir ar fad. (Oibríonn sé freisin comhad folamh darb ainm `light.mode` a chur i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag am tosaithe, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, agus an réimse pasfhocail ina `foreground` agus `red` le haghaidh pasfhocal mícheart. Níl aon rud breise le cur ar fáil dóibh, ach is féidir le téama: glacann `splash/unlock.png` áit an lógó, agus glacann `splash/shutdown.png` áit dheilbhín an scáileáin múchta. Tarraing iad mar ealaín phicteilíní suas le 320 faoi 200 picteilín agus 16 dhath. Laghdaítear cinn níos mó go dtí sin. Ní úsáidtear `unlock.png` nó `preview-unlock.png` in aice le `colors.toml`. Ar Apple Silicon Macs, coinníonn scáileán pasfhocal an tiomántáin cuma réamhshocraithe Omarchy beag beann ar an téama.

### Fuaim tosaithe

Is féidir le téama beannú duit le fuaim nuair a logálann tú isteach. Cuir `startup.mp3`, `startup.ogg` nó `startup.wav` de thart ar dhá shoicind le fréamh do théama; gearrtar aon rud thar dhá shoicind go leith. Bíonn fuaimeanna tosaithe múchta go dtí go gcuireann tú ar siúl iad faoi _Appearance > Sounds > Startup_, áit a seinntear fuaim an téama reatha freisin ionas gur féidir leat í a chloisteáil. Chun í a chloisteáil arís, rith `omarchy theme startup sound play`.

### Deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna

Is féidir le téama dul thar dhathanna agus a chuid féin de gach ceann díobh seo a thabhairt leis. Taispeántar iad fad is atá do théama ar siúl, agus tagann an méid a bhí roghnaithe ag daoine iad féin ar ais leis an gcéad cheann eile:

- Coimeádann `icons/` deilbhíní feidhmchlár, leagtha amach mar [thacar deilbhíní](39-themes.md).
- Coimeádann `cursors/` cúrsóirí luiche, leagtha amach mar thacar cúrsóirí.
- Coimeádann `screensaver/` `screensaver.mp4` a dhéanann lúb, nó scáthánóir `screensaver.frag` le tarraingt ag an gcárta grafaicí.
- Coimeádann `fonts/` clónna don bharra, do na roghchláir agus do na fógraí. Roghnaíonn `family`, ainm an chló, agus `file`, a chomhad san fhillteán, ceann amháin: faoi `[font]` in `shell.toml` le haghaidh téama a bhfuil `colors.toml` aige, nó faoi `[shell.font]` le haghaidh téama a bhfuil `theme.toml` aige, a choimeádann an téama ar fad agus a ghlacann áit `colors.toml`. Coinníonn an teirminéal an cló a roghnaigh daoine.

### Feidhmchláir nach gcumhdaíonn Omarchy a théamú

Má úsáideann tú feidhmchlár nach bhfuil sa liosta thuas, is féidir leat a mhúineadh do Omarchy é a théamú tú féin le teimpléad. Cuir comhad in `~/.config/omarchy/themed/` a bhfuil ainm na cumraíochta a ghineann sé air móide iarmhír `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go `{{ color15 }}`, agus an chuid eile den phailéad mar shealbhóirí áite. Gach uair a athraíonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` lán-nótaithe san fhillteán sin le cóipeáil uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` d'fheidhmchláir ar mian leo a ndathanna gan an `#` nó mar RGB deachúil. Tugtar tús áite do do theimpléid thar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun an chaoi a dtéamaítear feidhmchlár ionsuite a shárú.

### Do théama a dháileadh

Chun do théama a roinnt, cuir ar fhreastalaí git poiblí é, cosúil le GitHub. Ansin is féidir le daoine é a shuiteáil leis an URL sin trí _Appearance > Theme > Install_ a úsáid sa roghchlár Omarchy (`Super + Space`).

Ainmnigh an repo mar `omarchy-[themename]-theme`, agus taispeántar an téama i gceart mar `[themename]` amháin sa roghchlár roghnaithe téamaí tar éis na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire ar an téama, mar sin tá rialacha ann dó:

- Caithfidh sé tosú le litir, le digit, nó le fostríce.
- Féadfaidh litreacha, digití, `.`, `_`, `+`, agus `-` a bheith sa chuid eile.
- Íslítear litreacha móra duit.
- Diúltaítear ag am suiteála d'aon rud eile, cosúil le spás, comhartha athfhriotail, nó carachtar neamh-Bhéarla.

Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` ar fad gan fadhb.

Is féidir do théama a chur le [an leathanach téamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [an repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### A bhféadfaidh a bheith i dtéama suiteáilte

Ba cheart go n-athródh suiteáil téama duine éigin cuma do dheisce, ní an méid a ritheann sé go deo. Mar sin caitheann Omarchy leis an dá chineál téama ar bhealach difriúil:

- **Téama a scríobhann tú féin** in `~/.config/omarchy/themes` is féidir aon rud is mian leat a bheith ann. Is é do mheaisín agus do chomhad é, agus cuireann Omarchy é ar fad i bhfeidhm.
- **Téama a suiteáladh ó repo duine éigin eile** le `omarchy theme install` coinníonn sé gach rud a bhaineann le dath, agus cailleann sé an dornán comhad a rithfeadh cód ar do mheaisín.

A gcaitear amach ó théama suiteáilte, agus cén fáth:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Mura bhfuil `theme.toml` ag an téama, oibríonn gach rud eile fós díreach mar a scríobh údar an téama é: coimeádtar `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí, na réamhamhairc, agus aon deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna ar fad. Ní athghintear ó `colors.toml` ar do mheaisín ach an méid a caitheadh amach. Mar sin má tá téama á dháileadh agat, ná déan é a thógáil timpeall ar na comhaid sin. Cuir na cumaí céanna in `theme.toml` ina ionad, agus oibreoidh siad do gach duine a shuiteálann é.

Déanann Omarchy idirdhealú idir an dá chineál de réir an bhfuil a repo git féin taobh istigh ag an téama, agus is é sin a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé.

## Comhad amháin don téama ar fad

Is féidir le `theme.toml` gach rud a choinneáil: na dathanna, cé chomh trédhearcach is atá teirminéil, leagan amach na bhfuinneog, bearnaí, coirnéil, scáthanna, beochaintí, barraí teidil agus frámaí pictiúr, an barra, an roghchlár agus na painéil, cúrsóirí na luiche, agus an lógó in About. Ansin ní shuíonn ach na pictiúir in aice leis, agus déantar neamhaird de na comhaid níos sine. Is féidir leagan geal agus leagan dorcha den téama a bheith ann freisin:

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

Aistrigh eatarthu le `omarchy theme mode light` agus `omarchy theme mode dark`. [Tá gach socrú liostaithe anseo](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
