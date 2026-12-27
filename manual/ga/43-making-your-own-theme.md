# Do Théama Féin a Dhéanamh

Is fillteán é téama i `~/.config/omarchy/themes`. Is é croí an téama comhad amháin dathanna, `colors.toml`, a ndéanann Omarchy cumraíochtaí meaitseála de do gach aip a dtéamaíonn sé. Fad is atá do théama taobh istigh den fhillteán sin, tá sé san áireamh sa roghchlár roghnúcháin téamaí.

Tá trí bhealach ann chun ceann a dhéanamh:

- **Le gníomhaire.** Roghnaigh _Vibe Studios > Téama_ sa phainéal gníomhairí, oscail Theme Studio ón lainseálaí aipeanna, nó rith `omarchy studio theme`, agus déan cur síos ar chuma, ar ghiúmar, nó ar áit. Tarraingíonn Theme Studio an téama mar dheasc agus do ghníomhaire ag obair air. Cliceáil an deasc chun an roghchlár agus na painéil a fheiceáil, agus arís chun an páipéar balla amháin a fheiceáil, athraigh dath nó páipéar balla ar bith tú féin, agus brúigh _Cuir an téama i bhfeidhm_ nuair a thaitníonn sé leat. Cuir tic le _Téama iomlán_ chun ceann a fháil a bhfuil gach rud is féidir a bheith i dtéama ann: solas agus dorchadas, coirnéil fuinneog, bearnaí agus imill, beochan, teirminéil thrédhearcacha, roghchláir, cúrsóirí, agus lógónna. Taispeánann _Sa téama seo_ a bhfuil i dtéama agus cuireann sé leis a bhfuil in easnamh air, mar sin is féidir le téama simplí fás níos déanaí.
- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhonn (féach i `/usr/share/omarchy/themes`), ansin athraigh é chun do shástachta.
- **Le Aether.** Ligeann aip Aether, atá san áireamh, duit téama nua a chruthú le GUI álainn chun spraoi a bheith agat le dathanna agus cúlraí a chuardach. Tosaigh é ón eangach aipeanna ar `Super + Alt + Space`.

### Cad a théamaíonn colors.toml

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainmhíníonn sé an tacar dathanna a úsáidtear chun cumraíochtaí a ghiniúint do:

- Blaosc iomlán Omarchy (an barra uachtarach, an roghchlár, fógraí, OSD, agus an scáileán glais) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Aipeanna Qt, deilbhíní na n-aipeanna, an modh ionchuir, agus roghnóir comhroinnte an scáileáin
- Cúlsholas an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mód geal

Má tá téama sa mhód geal á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin péireálfar go huathoibríoch é le mód geal do na haipeanna go léir. (Oibríonn sé freisin comhad folamh darb ainm `light.mode` a scaoileadh i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag am tosaithe, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, leis an réimse pasfhocail ina `foreground` agus `red` do phasfhocal mícheart. Níl aon rud breise le cur ar fáil dóibh, agus ní úsáidtear `unlock.png` nó `preview-unlock.png` téama. Ar ríomhairí Apple Silicon Mac, coinníonn scáileán phasfhocal an tiomántáin cuma réamhshocraithe Omarchy is cuma cén téama atá ann.

### Fuaim tosaithe

Is féidir le téama beannú duit le fuaim nuair a logálann tú isteach. Cuir `startup.mp3`, `startup.ogg` nó `startup.wav` de thart ar dhá shoicind le fréamh do théama; gearrtar aon rud thar dhá shoicind go leith. Tá fuaimeanna tosaithe múchta go dtí go gcuireann tú ar siúl iad faoi _Dealramh > Fuaimeanna > Tosú_, a sheinneann fuaim an téama reatha freisin ionas gur féidir leat í a chloisteáil. Chun í a chloisteáil arís, rith `omarchy theme startup sound play`.

### Aipeanna nach gclúdaíonn Omarchy a théamú

Má úsáideann tú aip nach bhfuil sa liosta thuas, is féidir leat a mhúineadh do Omarchy í a théamú tú féin le teimpléad. Scaoil comhad i `~/.config/omarchy/themed/` a ainmnítear as an gcumraíocht a ghineann sé móide iarmhír `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go `{{ color15 }}`, agus an chuid eile den phailéad mar shealbhóirí áite. Gach uair a athraíonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` lán-nótaí san fhillteán sin ar féidir leat cóipeáil uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` d'aipeanna ar mian leo a ndathanna gan an `#` nó mar RGB deachúil. Tá tosaíocht ag do theimpléid ar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun an chaoi a dtéamaítear aip ionsuite a shárú.

### Do théama a dháileadh

Chun do théama a roinnt, cuir ar fhreastalaí git poiblí é, cosúil le GitHub. Ansin is féidir le daoine é a shuiteáil leis an URL sin trí _Dealramh > Téama > Suiteáil_ a úsáid i roghchlár Omarchy (`Super + Space`).

Ainmnigh an stór `omarchy-[themename]-theme`, agus taispeántar an téama i gceart mar `[themename]` amháin sa roghchlár roghnúcháin téamaí tar éis na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire ar an téama, mar sin tá rialacha ann dó:

- Caithfidh sé tosú le litir, le digit, nó le fostríce.
- Féadfaidh litreacha, digití, `.`, `_`, `+`, agus `-` a bheith sa chuid eile.
- Íslítear ceannlitreacha duit.
- Diúltaítear d'aon rud eile, cosúil le spás, comhartha athfhriotail, nó carachtar neamh-Bhéarla, ag am na suiteála.

Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go breá.

Is féidir leat do théama a chur leis [an leathanach téamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [an stór omarchy-site](https://github.com/omacom-io/omarchy-site).

### A bhféadfaidh a bheith i dtéama suiteáilte

Ba chóir go n-athródh suiteáil téama duine éigin an chuma atá ar do dheasc, ní an rud a ritheann sé choíche. Mar sin caitheann Omarchy leis an dá chineál téama ar bhealaí éagsúla:

- **Téama a scríobhann tú féin** i `~/.config/omarchy/themes` is féidir aon rud is mian leat a bheith ann. Is leatsa an meaisín agus an comhad, agus cuireann Omarchy é go léir i bhfeidhm.
- **Téama a suiteáladh ó stór duine éigin eile** le `omarchy theme install` coinníonn sé gach rud a bhaineann le dath, agus cailleann sé an dornán comhad a rithfeadh cód ar do mheaisín.

A scaoiltear ó théama suiteáilte, agus an fáth:

| Comhad | An fáth a scaoiltear é |
| --- | --- |
| Aon chomhad `.lua` | Is é `hyprland.lua` téama Lua a ritheann do chumadóir ag am logála isteach |
| Cumraíochtaí an teirminéil (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Ainmníonn cumraíocht teirminéil an clár a thosaíonn do theirminéal |
| `vscode.json` | Ainmníonn sé síneadh VSCode atá le suiteáil |

Mura bhfuil `theme.toml` ag an téama, oibríonn gach rud eile fós díreach mar a scríobh údar an téama é: coimeádtar `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí agus na réamhamhairc go léir. Ní athghintear ar do mheaisín ach an rud a scaoileadh, ó `colors.toml`. Mar sin má tá téama á dháileadh agat, ná déan é a thógáil timpeall ar na comhaid sin. Cuir an chuma chéanna i `theme.toml` ina ionad, agus oibreoidh siad do gach duine a shuiteálann é.

Déanann Omarchy idirdhealú idir an dá chineál de réir an bhfuil a stór git féin taobh istigh den téama, agus is é sin a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé.

## Comhad amháin don téama ar fad

Is féidir le `theme.toml` gach rud a choinneáil: na dathanna, cé chomh trédhearcach is atá teirminéil, leagan amach na bhfuinneog, bearnaí, coirnéil, scáthanna agus beochan, an barra, an roghchlár agus na painéil, cúrsóirí na luiche, agus an lógó in About. Ansin níl ach na pictiúir ina suí taobh leis, agus déantar neamhaird de na comhaid níos sine. Is féidir leagan geal agus leagan dorcha den téama a bheith ann freisin:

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
