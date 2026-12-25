# Feidhmeanna Blaoisce

Tagann sraith feidhmeanna blaoisce le Omarchy: orduithe gearra a chlóscríobhann tú sa teirminéal a shimplíonn tascanna coitianta agus a chuimsíonn glaonna casta ar pharaiméadair.

## Comhbhrú

- `compress [file/dir]`: Cruthaigh cartlann tar.gz ón gcomhad/ón eolaire.
- `decompress [file.tar.gz]`: Leathnaigh comhad tar.gz.

## Tiomántáin

- `iso2sd [image.iso]`: Cruthaigh tiomántán intosaithe ar chárta SD leis an gcomhad iso dá dtagraítear agus an tiomántán á roghnú go hidirghníomhach.
- `format-drive [device] [name]`: Formáidigh diosca iomlán le críochdheighilt exFAT amháin (a oibríonn ar Windows agus ar macOS freisin). Rith gan argóintí é chun na tiomántáin atá ar fáil a fheiceáil. Bí cúramach!

## Leaganacha amach forbartha

Leaganacha amach forbartha ilphána ar an toirt do Tmux. Féach [Feidhmeanna leagan amach Tmux](25-terminal.md#tmux-layout-functions) chun a fheiceáil cén chuma atá ar gach ceann acu.

- `tdl [ai]`: Cruthaigh Leagan Amach Forbartha Tmux le d'eagarthóir, le gníomhaire AI, agus le teirminéal. Úsáid ailiasanna na ngníomhairí, amhail `tdl c` do opencode nó `tdl cx` do Claude Code, nó cuir an dara gníomhaire ar aghaidh chun an dá cheann a rith, amhail `tdl c cx`. Socraigh eagarthóir teirminéil amhail Neovim faoi _Socrú > Réamhshocruithe > Eagarthóir_ chun é a fháil sa phána ar chlé; osclaíonn Plain ina fhuinneog féin.
- `tds`: Cruthaigh Cearnóg Fhorbartha Tmux le Neovim, le faire ar dhifríochtaí (trí `hunk diff --watch`), le teirminéal, agus le opencode. Suiteáil Hunk ó _Suiteáil > CLI_ agus OpenCode ó _Suiteáil > AI > CLI_ ar dtús.
- `tdlm [ai]`: Cruthaigh fuinneog `tdl` do gach fo-eolaire san eolaire reatha.
- `tsl [count] [command]`: Cruthaigh saithe pánaí tílithe i ngreille, iad go léir ag rith an ordaithe chéanna (iontach do ghníomhairí AI).

Tá na leaganacha amach céanna ar fáil do [Herdr](29-tuis.md#herdr) mar `hdl`, `hds`, `hdlm`, agus `hsl`.

## Crainn oibre Git

Is éard is crann oibre ann ná an dara seiceáil amach den stór céanna ina eolaire féin, ionas gur féidir leat oibriú ar dhá bhrainse ag an am céanna.

- `ga [branch]`: Cruthaigh crann oibre agus brainse nua in aice leis an stór reatha agus léim isteach ann.
- `gd`: Bain an crann oibre reatha agus a bhrainse (iarrann sé deimhniú ar dtús).

## Faireoirí Rsync

- `rsw [source] [destination]`: Tosaigh faireoir cúlra a dhéanann rsync ón bhfoinse go dtí an ceann scríbe aon uair a athraíonn aon rud. Is féidir gur óstach cianda a bheidh sa cheann scríbe, amhail `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Liostaigh gach faireoir gníomhach.
- `dsw`: Stop gach faireoir gníomhach.

## Cur ar aghaidh port SSH

Idéalach chun forbairt gréasáin a dhéanamh le pribhléidí comhthéacs shláin localhost i gcoinne bosca cianda.

- `fip`: Cuir port amháin nó níos mó ar aghaidh ó óstach cianda go localhost trí SSH.
- `dip`: Dínasc port amháin nó níos mó a cuireadh ar aghaidh.
- `lip`: Liostaigh gach cur ar aghaidh port SSH atá gníomhach.

Abair go dtosaíonn tú freastalaí forbartha ar phort `3000` ar mheaisín atá inrochtana mar `nyc-dev`, ansin is féidir leat `fip nyc-dev 3000` a rith chun an port sin a chur ar aghaidh, ionas go sroicheann `localhost:3000` `nyc-dev:3000` i ndáiríre, ach gan gá le teastais SSL chun an comhthéacs slán a bhunú a theastaíonn chun soicéid ghréasáin nó a leithéid a thástáil.

## Athnascadh SSH

Tá `ssh` féin cuimsithe i bhfeidhm a ghlanann an teirminéal má fhaigheann nasc bás agus Tmux, Herdr, nó eagarthóir cianda tar éis é a éileamh, agus a athnascaíonn go huathoibríoch ansin nuair a thiteann seisiún idirghníomhach (`Ctrl + C` stopann an lúb athiarrachta).
