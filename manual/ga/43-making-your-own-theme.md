# Do Théama Féin a Dhéanamh

Is fillteán in `~/.config/omarchy/themes` é téama. Is é a chroí comhad dathanna amháin, `colors.toml`, a iompaíonn Omarchy ina chumraíochtaí meaitseála do gach aip a théamaíonn sé. Fad is atá do théama taobh istigh den fhillteán sin, tá sé san áireamh sa roghchlár roghnaithe téama.

Tá trí bhealach ann chun ceann a dhéanamh:

- **Le gníomhaire.** Roghnaigh _Vibe Studios > Theme_ sa phainéal gníomhairí, oscail Theme Studio ón seoladóir aipeanna, nó rith `omarchy studio theme`, agus cuir síos ar chuma, ar ghiúmar, nó ar áit. Tarraingíonn Theme Studio an téama mar dheasc fad is a oibríonn do ghníomhaire air. Cliceáil an deasc chun an páipéar balla a fheiceáil gan fuinneoga, athraigh aon dath nó páipéar balla tú féin, agus brúigh _Apply theme_ nuair a thaitníonn sé leat.
- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhunús (féach in `/usr/share/omarchy/themes`), ansin athraigh é go dtí go mbeidh tú sásta leis.
- **Le Aether.** Ligeann an aip Aether atá san áireamh duit téama nua a chruthú le GUI álainn chun imirt le dathanna agus cúlraí a chuardach. Tosaigh é ón eangach aipeanna ar `Super + Alt + Space`.

### Cad a théamaíonn colors.toml

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainíonn sé an tacar dathanna a úsáidtear chun cumraíochtaí a ghiniúint do:

- Blaosc iomlán Omarchy (an barra barr, an roghchlár, fógraí, OSD, agus an scáileán glais) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Aipeanna Qt, deilbhíní na n-aipeanna, an modh ionchuir, agus an roghnóir comhroinnte scáileáin
- Soilsiú cúil an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mód éadrom

Má tá téama móid éadrom á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin péireálfar go huathoibríoch é le mód éadrom do na haipeanna go léir. (Oibríonn sé freisin má scaoileann tú comhad folamh darb ainm `light.mode` i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag an tosú, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, agus an réimse pasfhocail ina `foreground` agus `red` do phasfhocal mícheart. Níl aon rud breise le cur ar fáil dóibh, agus ní úsáidtear `unlock.png` ná `preview-unlock.png` téama. Ar ríomhairí Apple Silicon Mac, coinníonn scáileán phasfhocal an tiomántáin cuma réamhshocraithe Omarchy is cuma cén téama atá ann.

### Aipeanna nach gclúdaíonn Omarchy a théamú

Má úsáideann tú aip nach bhfuil sa liosta thuas, is féidir leat a mhúineadh do Omarchy conas í a théamú tú féin le teimpléad. Scaoil comhad in `~/.config/omarchy/themed/` ainmnithe i ndiaidh na cumraíochta a ghineann sé móide iarmhír `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go `{{ color15 }}`, agus an chuid eile den phailéad mar shealbhóirí áite. Gach uair a athraíonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` go hiomlán tráchtaithe sa fhillteán sin le cóipeáil uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` d'aipeanna ar mian leo a ndathanna gan an `#` nó mar RGB deachúil. Tá tosaíocht ag do theimpléid ar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun an chaoi a dtéamaítear aip ionsuite a shárú.

### Do théama a dháileadh

Chun do théama a roinnt, cuir ar fhreastalaí git poiblí é, cosúil le GitHub. Ansin is féidir le daoine é a shuiteáil le _Appearance > Theme > Install_ i roghchlár Omarchy (`Super + Space`) leis an URL sin.

Ainmnigh an stór `omarchy-[themename]-theme`, agus taispeántar an téama i gceart mar `[themename]` amháin sa roghchlár roghnaithe téama tar éis na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire ar an téama, mar sin tá rialacha ann dó:

- Caithfidh sé tosú le litir, le digit, nó le fostríce.
- Féadfaidh litreacha, digití, `.`, `_`, `+`, agus `-` a bheith sa chuid eile.
- Íslítear ceannlitreacha duit.
- Diúltaítear d'aon rud eile, cosúil le spás, comhartha athfhriotail, nó carachtar neamh-Bhéarla, ag am na suiteála.

Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go breá go léir.

Is féidir leat do théama a chur le [an leathanach téamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [stór omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cad is féidir a bheith i dtéama suiteáilte

Ba chóir go n-athródh suiteáil téama duine éigin an chuma atá ar do dheasc, ní an méid a ritheann sé choíche. Mar sin caitheann Omarchy go difriúil leis an dá chineál téama:

- **Téama a scríobhann tú féin** in `~/.config/omarchy/themes` is féidir leis aon rud is maith leat a bheith ann. Is leatsa an ríomhaire agus is leatsa an comhad, agus cuireann Omarchy é go léir i bhfeidhm.
- **Téama a shuiteáiltear ó stór duine éigin eile** le `omarchy theme install` coimeádann sé gach rud a bhaineann le dath, agus cailleann sé an dornán comhad a rithfeadh cód ar do ríomhaire.

Cad a scaoiltear ó théama suiteáilte, agus cén fáth:

| Comhad | Cén fáth a scaoiltear é |
| --- | --- |
| Aon chomhad `.lua` | Is Lua é `hyprland.lua` téama a ritheann do chumadóir ag am logála isteach |
| Cumraíochtaí an teirminéil (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Ainmníonn cumraíocht teirminéil an clár a thosaíonn do theirminéal |
| `vscode.json` | Ainmníonn sé síneadh VSCode le suiteáil |

Mura bhfuil `theme.toml` ag an téama, oibríonn gach rud eile fós díreach mar a scríobh údar an téama é: coimeádtar `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí agus na réamhamhairc go léir. Ní athghintear ach an méid a scaoileadh ó `colors.toml` ar do ríomhaire. Mar sin má tá téama á dháileadh agat, ná tóg é thart ar na comhaid sin. Cuir na cumaí céanna in `theme.toml` ina ionad, agus oibreoidh siad do gach duine a shuiteálann é.

Idirdhealaíonn Omarchy an dá chineál óna chéile de réir an bhfuil a stór git féin taobh istigh ag an téama, agus is é sin a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé.

## Comhad amháin don téama ar fad

Is féidir le `theme.toml` gach rud a choimeád: na dathanna, cé chomh tréshoilseach is atá teirminéil, leagan amach na bhfuinneog, bearnaí, coirnéil, scáthanna agus beochana, an barra, an roghchlár agus na painéil, cúrsóirí na luiche, agus an lógó in About. Ansin ní shuíonn ach na pictiúir in aice leis, agus déantar neamhaird de na comhaid níos sine. Is féidir leagan éadrom agus leagan dorcha den téama a bheith ann freisin:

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
