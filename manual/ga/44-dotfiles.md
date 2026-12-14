# Comhaid Chumraíochta (Dotfiles)

Tá beagnach gach rud faoi Omarchy socraithe i gcomhaid ghnáth-théacs, agus ciallaíonn athrú a dhéanamh ar do shocrú go gcuirfidh tú ceann acu in eagar. Tugtar dotfiles orthu seo ar Linux, mar go gcónaíonn siad i bhfillteáin fholaithe a dtosaíonn a n-ainmneacha le ponc. Tá dhá áit ar ghá duit aithne a bheith agat orthu:

- Coinníonn `~/.config` do chomhaid, do d’athruithe féin. Fágann nuashonruithe ina n-aonar iad, ach amháin ar an ócáid neamhchoitianta nuair a chaithfidh nuashonrú cumraíocht a chur ar ais chuig a bunfhoirm, agus ansin coimeádtar do leagan in aice leis mar chomhad `.bak.<timestamp>`.
- Coinníonn `/usr/share/omarchy` réamhshocruithe Omarchy féin. Ná cuir iad seo in eagar: baineann siad le pacáiste Omarchy, agus mar sin forscríobhtar do chuid athruithe go simplí ag an gcéad nuashonrú eile. Chun réamhshocrú a athrú, sáraigh a luach in `~/.config` ina ionad.

Is é roghchlár Omarchy (`Super + Space`) an bealach is éasca isteach: osclaíonn _Setup > Keyboard > Keybindings_, _Setup > Input_, agus _Setup > Config > [file]_ na príomhchumraíochtaí i d’eagarthóir (Plain ar shuiteálacha nua, Neovim ar mheaisíní a suiteáladh roimh 4.6; athraigh é faoi _Setup > Defaults > Editor_). Nuair a chuireann tú comhad in eagar ar an mbealach seo, atosaítear aon rud a chaithfear a atosú ar do shon nuair a dhúnann tú an t-eagarthóir.

### Na príomhchomhaid

| Comhad                  | Cuspóir              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | An phríomhchumraíocht Hyprland. Lódálann sé réamhshocruithe Omarchy móide do chomhaid sáraithe thíos. [Foghlaim tuilleadh faoi chumraíochtaí Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | D’aicearraí méarchláir féin agus sáruithe ar na réamhshocruithe. |
| `~/.config/hypr/monitors.lua` | Socruithe monatóra nach gclúdaíonn an painéal monatóra, cosúil le rothlú, modhanna breise, nó monatóir a choinneáil múchta. |
| `~/.config/hypr/input.lua` | Rialaíonn sé leagan amach do mhéarchláir, do luiche, agus socruithe do thaibhléid rianaithe. |
| `~/.config/hypr/looknfeel.lua` | Rialaíonn sé bearnaí, imill, beochana, agus an chuid eile den chuma. |
| `~/.config/hypr/autostart.lua` | Rialaíonn sé próisis bhreise a thosaítear leis an seisiún. |
| `~/.config/omarchy/shell.json` | Rialaíonn sé blaosc Omarchy: suíomh an bharra, leagan amach, agus giuirléidí, móide amanna an spárálaí scáileáin, an ghlais, agus na neamhghníomhaíochta. |
| `~/.config/foot/foot.ini` | Rialaíonn sé do theirminéal (is é foot an réamhshocrú). |
| `~/.XCompose` | Sainíonn sé d’emoji mear-rochtana agus d’uathchríochnú ainm agus ríomhphoist. Bí cinnte `omarchy restart xcompose` a rith tar éis duit athruithe a dhéanamh. |

Má dhéanann tú go leor athruithe sa deireadh chun do shocrú féin a mhionathrú, is smaoineamh maith é cúltaca a dhéanamh de na dotfiles seo go léir. [Is bealach iontach é Stow chun é sin a dhéanamh](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Athshocrú chuig na réamhshocruithe

Má dhéanann tú praiseach de do chumraíocht, tá trí leibhéal cealaithe ann, ó éadrom go dian:

| Cad | Conas | Cad a dhéanann sé |
| --- | --- | --- |
| Cumraíocht amháin | _Update > Config_ i roghchlár Omarchy | Athshocraíonn sé an chumraíocht a roghnaíonn tú chuig réamhshocrú Omarchy |
| Gach cumraíocht | `omarchy reinstall configs` | Athshocraíonn sé gach cumraíocht chuig an réamhshocrú |
| Cumraíochtaí agus pacáistí | `omarchy reinstall` | Athshuiteálann sé gach pacáiste réamhshocraithe de chuid Omarchy, cuireann sé ar an gcainéal cobhsaí thú (edge ar Apple Silicon), íosghrádaíonn sé aon phacáistí atá ró-nua, agus athshocraíonn sé na comhaid chumraíochta go léir |

Forscríobhann na trí cinn do chuid athruithe féin ar na cumraíochtaí a athshocraíonn siad, agus mar sin cóipeáil aon rud ar mian leat a choinneáil ar dtús.

Má tháinig an fhadhb ó nuashonrú seachas ó d’eagarthóireacht féin, [déan rolladh siar chuig seat](48-system-snapshots.md) ina ionad.

### Aicearra méarchláir a athrú

Is féidir leat beagnach gach réamhshocrú a athrú ó `~/.config`, cosúil leis na haicearraí méarchláir réamhshocraithe. Cuir `~/.config/hypr/bindings.lua` in eagar chun, mar shampla, [Joplin](https://joplinapp.org/) a chur in ionad [Obsidian](https://obsidian.md/) (suiteáil le `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

Baineann `o.rebind` an ceangal atá ann cheana sula gcuireann sé a ionad leis. Glacann sé na hargóintí céanna le `o.bind`, lena n-áirítear cabhróirí seolta agus roghanna ceangail. Úsáid `o.bind` chun ceangal a chur leis, nó `hl.unbind` chun ceann a bhaint gan ionad a chur ina áit.

### D’aipeanna féin a thosú leis an seisiún

Más mian leat go rithfeadh rud éigin gach uair a logálann tú isteach, cosúil le deamhan sioncronaithe, aip chomhrá, nó do script féin, cuir isteach in `~/.config/hypr/autostart.lua` é:

```lua
o.launch_on_start("my-service")
```

Tosaíonn sé sin an t-ordú mar chuid den seisiún, agus mar sin glantar i gceart é nuair a logálann tú amach arís.

### D’easpórtálacha, d’fheidhmeanna agus d’ailiasanna féin sa bhlaosc a chur leis

Tagann go leor ailiasanna eirgeanamaíochta agus feidhmeanna cabhracha le Omarchy, ach is an-choitianta é gur mian leat do chinn féin a chur leis. Cuir ailiasanna, feidhmeanna agus easpórtálacha leis in `~/.bashrc`. Ní fhorscríobhfar an comhad seo le linn nuashonruithe. Más mian leat aon cheann de réamhshocruithe Omarchy a athrú, is féidir leat é sin a dhéanamh go sábháilte anseo freisin.

### Athróga timpeallachta a shocrú don deasc

Baineann athróga ba chóir don deasc ar fad a fheiceáil, aipeanna grafacha san áireamh, le comhaid faoi `~/.config/uwsm/env.d/`. Léann cabhróir seisiúin Omarchy na comhaid Bash seo sula dtosaíonn sé Hyprland. Coinnigh teirminéal atá ag obair ar oscailt agus tú á gcur in eagar. Chun sárú a dhíchumasú, bog amach as `env.d` é. Féach [aisghabháil logála isteach](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) má chuireann athrú cosc ort logáil isteach.

### Do hiontrálacha roghchláir féin a chur leis

Is féidir roghchlár Omarchy (`Super + Space`) a leathnú le do shraitheanna féin trí `~/.config/omarchy/extensions/omarchy-menu.jsonc` a chur in eagar. Déantar iontrálacha a eochrú le haitheantas poncaithe, agus is é an t-aitheantas a chuireann sa chrann iad, agus mar sin taispeántar `personal` ar an roghchlár fréimhe agus taispeántar `personal.notes` istigh ann:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Athúsáid aitheantas atá ann cheana agus sáraíonn tú an tsraith sin in ionad ceann nua a chur leis. Tagann gach réimse atá ar fáil sa chomhad agus iad doiciméadaithe mar thráchtaireachtaí.

### Scriptí a rith ar theagmhais chórais

Scaoileann Omarchy duáin ag roinnt chuimhneacháin, agus is féidir leat do scripteanna féin a chrochadh orthu. Cónaíonn siad in `~/.config/omarchy/hooks/<event>.d/`, eolaire amháin in aghaidh an teagmhais, agus ritheann gach comhad atá ann nach gcríochnaíonn le `.sample` le bash, mar do úsáideoir, nuair a tharlaíonn an teagmhas:

| Teagmhas | Cathain a ritheann sé |
| ----- | ------------ |
| `post-boot` | Díreach tar éis don deasc a bheith tosaithe |
| `post-update` | Ag druidim le deireadh `omarchy update`, tar éis pacáistí, imircí, agus atosuithe seirbhíse, sula nuashonraítear uirlisí mise |
| `pre-refresh-pacman` | Tar éis do `omarchy refresh pacman` an chumraíocht pacáiste a athshioncronú, sula nuashonraíonn sé pacáistí; ritheann athrú cainéil é le linn na céime athnuachana céanna sin |
| `theme-set` | Tar éis athrú téama (ainm an téama in `$1`) |
| `font-set` | Tar éis athrú cló (ainm an chló in `$1`) |
| `battery-low` | Nuair a éiríonn an ceallraí íseal (an céatadán in `$1`) |

Tá comhad `.sample` i ngach ceann de na heolairí sin cheana a thaispeánann cruth duáin. Bain an `.sample` den ainm chun é a chur ag obair. Chun script atá scríofa agat in áit eile a shuiteáil, úsáid `omarchy hook install post-boot ~/my-hook`, a chóipeálann isteach é agus a dhéanann inrite é.

Dhá nóta faoi na duáin phacáiste:

- Baineann stórtha saincheaptha nó línte `IgnorePkg` le `pre-refresh-pacman`, mar go ritheann sé roimh an idirbheart pacáiste.
- Ní iarrfaidh duán a úsáideann `sudo` do phasfhocal arís: ritheann `post-update` agus údarú sudo `omarchy update` fós úr, agus ritheann `pre-refresh-pacman` díreach tar éis do `omarchy refresh pacman` sudo a úsáid é féin.

### Hackáil ar Omarchy féin

Féach, is do ríomhaire féin é seo. Is féidir leat cibé rud is mian leat a dhéanamh leis. Ach má éilíonn tú comhaid inmheánacha Omarchy a athrú, ná cuir `/usr/share/omarchy` in eagar. Aistrigh chuig an gcainéal forbartha trí _Update > Channel > Dev_ ina ionad. Nascann sé sin Omarchy le cóip git den chód foinse in `~/omarchy`, a bhfuil cead agat a athrú mar is mian le do chroí. Níl aon duine anseo chun a rá leat cad ba chóir duit a dhéanamh!
