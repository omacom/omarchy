# Ag Déanamh Do Théama Féin

Is fillteán in `~/.config/omarchy/themes` é téama. Is é a chroí comhad amháin dathanna, `colors.toml`, a ndéanann Omarchy cumraíochtaí meaitseála as do gach feidhmchlár a théamaíonn sé. Fad is atá do théama taobh istigh den bhfillteán sin, tá sé san áireamh sa roghchlár roghnúcháin téamaí.

Tá trí bhealach ann chun ceann a dhéanamh:

- **Le gníomhaire.** Roghnaigh _Vibe Studios > Theme_ sa phainéal gníomhairí, oscail Theme Studio ón tosaitheoir feidhmchlár, nó rith `omarchy studio theme`, agus déan cur síos ar chuma, ar ghiúmar, nó ar áit. Tarraingíonn Theme Studio an téama mar dheasc fad is atá do ghníomhaire ag obair air. Cliceáil an deasc chun an páipéar balla a fheiceáil gan fuinneoga, athraigh aon dath nó páipéar balla tú féin, agus brúigh _Apply theme_ nuair is maith leat é.
- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhonn (féach in `/usr/share/omarchy/themes`), ansin athraigh é mar is mian leat.
- **Le Aether.** Ligeann an feidhmchlár Aether atá san áireamh duit téama nua a chruthú le GUI álainn chun spraoi a bheith agat le dathanna agus cúlraí a chuardach. Tosaigh é ón eangach feidhmchlár ar `Super + Alt + Space`.

### Cad a théamaíonn colors.toml

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainmhíníonn sé an tacar dathanna a úsáidtear chun cumraíochtaí a ghiniúint do:

- Blaosc iomlán Omarchy (an barra uachtarach, an roghchlár, na fógraí, OSD, agus an scáileán glais) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Feidhmchláir Qt, deilbhíní na bhfeidhmchlár, an modh ionchuir, agus an roghnóir comhroinnte scáileáin
- Soilsiú cúil an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mód éadrom

Má tá téama móid éadroim á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin beidh sé péireáilte go huathoibríoch le mód éadrom do na feidhmchláir go léir. (Oibríonn sé freisin comhad folamh darb ainm `light.mode` a fhágáil i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag am tosaithe, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, agus réimse an phasfhocail ina `foreground` agus `red` le haghaidh pasfhocal mícheart. Níl aon rud breise le cur ar fáil dóibh, agus ní úsáidtear `unlock.png` nó `preview-unlock.png` téama. Ar ríomhairí Apple Silicon Mac, coinníonn scáileán pasfhocal an tiomántáin cuma réamhshocraithe Omarchy beag beann ar an téama.

### Feidhmchláir nach gcumhdaíonn Omarchy a théamú

Má úsáideann tú feidhmchlár nach bhfuil sa liosta thuas, is féidir leat a mhúineadh do Omarchy é a théamú leat féin le teimpléad. Fág comhad in `~/.config/omarchy/themed/` ainmnithe i ndiaidh na cumraíochta a ghineann sé móide síneadh `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go dtí `{{ color15 }}`, agus an chuid eile den phailéad mar shealbhóirí áite. Gach uair a athraíonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` lán-nótaí sa bhfillteán sin ar féidir leat cóipeáil uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` d'fheidhmchláir ar mian leo a ndathanna gan an `#` nó mar RGB deachúil. Tugtar tús áite do do theimpléid thar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun an chaoi a dtéamaítear feidhmchlár ionsuite a shárú.

### Do théama a dháileadh

Chun do théama a roinnt, cuir ar fhreastalaí git poiblí é, cosúil le GitHub. Ansin is féidir le daoine é a shuiteáil ag úsáid _Appearance > Theme > Install_ i roghchlár Omarchy (`Super + Space`) leis an URL sin.

Ainmnigh an repo `omarchy-[themename]-theme`, agus taispeántar an téama i gceart mar `[themename]` amháin sa roghchlár roghnúcháin téamaí i ndiaidh na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire ar an téama, mar sin tá rialacha ann dó:

- Caithfidh sé tosú le litir, le digit, nó le fostríce.
- Is féidir litreacha, digití, `.`, `_`, `+`, agus `-` a bheith sa chuid eile.
- Déantar ceannlitreacha a thiontú go litreacha beaga duit.
- Diúltaítear aon rud eile, cosúil le spás, comhartha athfhriotail, nó carachtar neamh-Bhéarla, ag am na suiteála.

Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go léir gan fadhb.

Is féidir leat do théama a chur le [leathanach na dtéamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cad is féidir a bheith i dtéama suiteáilte

Ba chóir go n-athródh suiteáil téama duine éigin cuma do dheisce, ní an rud a ritheann sé go deo. Mar sin caitheann Omarchy leis an dá chineál téama ar bhealach difriúil:

- **Téama a scríobhann tú féin** in `~/.config/omarchy/themes`, is féidir aon rud is mian leat a bheith ann. Is é do mheaisín agus do chomhad féin é, agus cuireann Omarchy é go léir i bhfeidhm.
- **Téama suiteáilte ó repo duine éigin eile** le `omarchy theme install`, coinníonn sé gach rud a bhaineann le dath, agus cailleann sé an dornán comhad a rithfeadh cód ar do mheaisín.

Cad a leagtar ó théama suiteáilte, agus cén fáth:

| Comhad | Cén fáth a leagtar é |
| --- | --- |
| Aon chomhad `.lua` | Is Lua é `hyprland.lua` téama a ritheann do chumadóir ag am logála isteach |
| Cumraíochtaí an teirminéil (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Ainmníonn cumraíocht teirminéil an clár a thosaíonn do theirminéal |
| `vscode.json` | Ainmníonn sé síneadh VSCode le suiteáil |

Oibríonn gach rud eile fós díreach mar a scríobh údar an téama é: coimeádtar `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí agus na réamhamhairc go léir. Ní athghintear ach an rud a leagadh ó `colors.toml` ar do mheaisín. Mar sin má tá téama á dháileadh agat, ná déan é a thógáil timpeall na gcomhad sin.

Déanann Omarchy idirdhealú idir an dá chineál de réir an bhfuil a repo git féin taobh istigh den téama, agus is é sin an rud a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé.
