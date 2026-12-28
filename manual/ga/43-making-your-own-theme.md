# Do Théama Féin a Dhéanamh

Is fillteán in `~/.config/omarchy/themes` é téama. Is é a chroí comhad dathanna amháin, `colors.toml`, a ndéanann Omarchy cumraíochtaí comhoiriúnacha de do gach aip a théamaíonn sé. Chomh fada is a bhíonn do théama istigh san fhillteán sin, tá sé san áireamh i roghchlár roghnúcháin na dtéamaí.

Tá trí bhealach ann chun ceann a dhéanamh:

- **Le gníomhaire.** Roghnaigh _Vibe Studios > Téama_ sa phainéal gníomhairí, oscail Theme Studio ón lainseálaí aipeanna, nó rith `omarchy studio theme`, agus cuir síos ar chuma, ar ghiúmar, nó ar áit. Tarraingíonn Theme Studio an téama mar dheasc agus do ghníomhaire ag obair air. Cliceáil an deasc chun an roghchlár agus na painéil a fheiceáil, agus arís chun an páipéar balla amháin a fheiceáil, athraigh aon dath nó páipéar balla tú féin, agus brúigh _Cuir an téama i bhfeidhm_ nuair a thaitníonn sé leat. Cuir tic le _Téama iomlán_ chun ceann a fháil le gach rud is féidir a bheith i dtéama: éadrom agus dorcha, coirnéil fuinneog, bearnaí agus teorainneacha, beochana, teirminéil thrédhearcacha, roghchláir, cúrsóirí, agus lógónna. Taispeánann _Sa téama seo_ a bhfuil i dtéama agus cuireann sé leis a bhfuil in easnamh air, ionas gur féidir le ceann simplí fás níos déanaí.
- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhonn (féach in `/usr/share/omarchy/themes`), ansin athraigh é go dtí go mbeidh tú breá sásta leis.
- **Le Aether.** Ligeann an feidhmchlár Aether, atá san áireamh, duit téama nua a chruthú le GUI álainn chun spraoi a bheith agat le dathanna agus cúlraí a chuardach. Tosnaigh ón eangach aipeanna ar `Super + Alt + Space` é.

### Cad a théamaíonn colors.toml

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainíonn sé an tacar dathanna a úsáidtear chun cumraíochtaí a ghiniúint do:

- An sceall Omarchy ar fad (an barra uachtarach, an roghchlár, fógraí, OSD, agus an scáileán glais) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Aipeanna Qt, deilbhíní na n-aipeanna, an modh ionchuir, agus roghnóir comhroinnte an scáileáin
- Soilsiú cúil an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mód éadrom

Má tá téama móid éadrom á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin péireálfar go huathoibríoch é le mód éadrom do na haipeanna ar fad. (Oibríonn sé freisin má scaoileann tú comhad folamh darb ainm `light.mode` i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag am tosaithe, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, agus an réimse pasfhocail ina `foreground` agus `red` le haghaidh pasfhocal mícheart. Níl aon rud breise le cur ar fáil dóibh, ach is féidir le téama: glacann `splash/unlock.png` áit an lógó, agus glacann `splash/shutdown.png` áit dheilbhín an scáileáin múchta. Tarraing mar ealaín picteilín iad suas le 320 faoi 200 picteilín agus 16 dath. Laghdaítear cinn níos mó go dtí sin. Ní úsáidtear `unlock.png` nó `preview-unlock.png` in aice le `colors.toml`. Ar Apple Silicon Macs, coinníonn scáileán pasfhocal an tiomántáin cuma réamhshocraithe Omarchy beag beann ar an téama.

### Fuaim thosaithe

Is féidir le téama fáilte a chur romhat le fuaim nuair a logálann tú isteach. Cuir `startup.mp3`, `startup.ogg` nó `startup.wav` de thart ar dhá shoicind le fréamh do théama; gearrtar aon rud thar dhá shoicind go leith. Bíonn fuaimeanna tosaithe múchta go dtí go gcuireann tú ar siúl iad faoi _Cuma > Fuaimeanna > Tosú_, áit a seinntear fuaim an téama reatha freisin ionas gur féidir leat í a chloisteáil. Chun í a chloisteáil arís, rith `omarchy theme startup sound play`.

### Deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna

Is féidir le téama dul thar dhathanna agus a chuid féin de gach ceann a thabhairt leis. Taispeántar iad fad atá do théama ar siúl, agus tagann an méid a bhí roghnaithe ag daoine iad féin ar ais leis an gcéad cheann eile:

- Tá deilbhíní aipeanna in `icons/`, leagtha amach cosúil le [tacar deilbhíní](39-themes.md).
- Tá cúrsóirí luiche in `cursors/`, leagtha amach cosúil le tacar cúrsóirí.
- Tá `screensaver.mp4` a dhéanann lúb in `screensaver/`, nó scáthaitheoir `screensaver.frag` le tarraingt ag an gcárta grafaicí.
- Tá clónna don bharra, do na roghchláir agus do na fógraí in `fonts/`. Roghnaíonn `family`, ainm an chló, agus `file`, a chomhad san fhillteán, ceann: faoi `[font]` in `shell.toml` do théama le `colors.toml`, nó faoi `[shell.font]` do cheann le `theme.toml`, ina bhfuil an téama ar fad agus a ghlacann áit `colors.toml`. Coinníonn an teirminéal an cló a roghnaigh daoine, mura bhfuil `font` faoi `[terminal]` ag `theme.toml`.

### Aipeanna a théamaáil nach gclúdaíonn Omarchy

Má úsáideann tú aip nach bhfuil sa liosta thuas, is féidir leat múineadh do Omarchy í a théamaáil tú féin le teimpléad. Scaoil comhad in `~/.config/omarchy/themed/` ainmnithe i ndiaidh na cumraíochta a ghineann sé móide iarmhír `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go `{{ color15 }}`, agus an chuid eile den phailéad mar shealbhóirí áite. Gach uair a athraíonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` lán-nótaí tráchta sa fhillteán sin le cóipeáil uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` d'aipeanna ar mian leo a ndathanna gan an `#` nó mar RGB deachúil. Tá tosaíocht ag do theimpléid thar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun sárú a dhéanamh ar an gcaoi a dtéamaítear aip ionsuite.

### Do théama a dháileadh

Chun do théama a roinnt, cuir ar fhreastalaí git poiblí é, cosúil le GitHub. Ansin is féidir le daoine é a shuiteáil le _Cuma > Téama > Suiteáil_ i roghchlár Omarchy (`Super + Space`) leis an URL sin.

Ainmnigh an repo `omarchy-[themename]-theme`, agus taispeántar an téama i gceart mar `[themename]` amháin i roghchlár roghnúcháin na dtéamaí tar éis na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire ar an téama, mar sin tá rialacha dó:

- Caithfidh sé tosú le litir, le digit, nó le fostríce.
- Féadfaidh litreacha, digití, `.`, `_`, `+`, agus `-` a bheith sa chuid eile.
- Íslítear ceannlitreacha duit.
- Diúltaítear d'aon rud eile, cosúil le spás, comhartha athfhriotail, nó carachtar nach Béarla é, ag am na suiteála.

Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go léir gan fhadhb.

Is féidir leat do théama a chur le [leathanach na dtéamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cad is féidir a bheith i dtéama suiteáilte

Ba chóir go n-athródh suiteáil téama duine éigin an chuma atá ar do dheasc, ní an méid a ritheann sé choíche. Mar sin caitheann Omarchy go difriúil leis an dá chineál téama:

- **Téama a scríobhann tú féin** in `~/.config/omarchy/themes` is féidir aon rud is mian leat a bheith ann. Is é do mheaisín agus do chomhad é, agus cuireann Omarchy é ar fad i bhfeidhm.
- **Téama a suiteáladh ó repo duine éigin eile** le `omarchy theme install` coinníonn sé gach rud a bhaineann le dath, agus cailleann sé an dornán comhad a rithfeadh cód ar do mheaisín.

Cad a scaoiltear ó théama suiteáilte, agus cén fáth:

| Comhad | Cén fáth a scaoiltear é |
| --- | --- |
| Aon chomhad `.lua` | Is Lua é `hyprland.lua` téama a ritheann do chumadóir ag am logála isteach |
| Cumraíochtaí an teirminéil (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Ainmníonn cumraíocht teirminéil an clár a thosaíonn do theirminéal |
| `vscode.json` | Ainmníonn sé eisínteacht VSCode le suiteáil |

Mura bhfuil `theme.toml` ag an téama, oibríonn gach rud eile fós díreach mar a scríobh údar an téama é: coinnítear `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí, na réamhamhairc, agus aon deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna. Ní athghintear ach an méid a scaoileadh ó `colors.toml` ar do mheaisín. Mar sin má tá téama á dháileadh agat, ná déan é a thógáil timpeall na gcomhad sin. Cuir na cuma chéanna in `theme.toml` ina ionad, agus oibríonn siad do gach duine a shuiteálann é.

Déanann Omarchy idirdhealú idir an dá chineál de réir an bhfuil a repo git féin istigh sa téama, arb é sin a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé é.

## Comhad amháin don téama ar fad

Is féidir le `theme.toml` gach rud a choinneáil: na dathanna, cé chomh trédhearcach is atá teirminéil, leagan amach na bhfuinneog, bearnaí, coirnéil, scáthanna, beochana, barraí teidil agus frámaí pictiúir, an barra, an roghchlár agus na painéil, cúrsóirí na luiche, agus an lógó in About. Ansin ní shuíonn ach na pictiúir in aice leis, agus déantar neamhaird de na comhaid níos sine. Is féidir leagan éadrom agus leagan dorcha den téama a bheith ann freisin:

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
