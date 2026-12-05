# Feidhmeanna Blaoisce

Tagann sraith feidhmeanna blaoisce le Omarchy chun tascanna coitianta a shimpliú agus glaonna casta ar pharaiméadair a chuimsiú.

## Comhbhrú

- `compress [file/dir]`: Cruthaigh cartlann tar.gz ón gcomhad/ón eolaire.
- `decompress [file.tar.gz]`: Leathnaigh comhad tar.gz.

## Tiomántáin

- `iso2sd [image.iso]`: Cruthaigh tiomántán intosaithe ar chárta SD agus an comhad iso dá dtagraítear á úsáid agus an tiomántán á roghnú go hidirghníomhach.
- `format-drive [device] [name]`: Formáidigh diosca iomlán le deighilt aonair exFAT (a oibríonn ar Windows agus ar macOS freisin). Rith gan argóintí é chun na tiomántáin atá ar fáil a fheiceáil. Bí cúramach!

## Leaganacha amach forbartha

Leaganacha amach forbartha ilphána ar an toirt do tmux:

- `tdl [ai]`: Cruthaigh Tmux Dev Layout le d'eagarthóir, le gníomhaire AI, agus le teirminéal. Úsáid ailiasanna na ngníomhairí, cosúil le `tdl c` do opencode nó `tdl cx` do Claude Code, nó cuir an dara gníomhaire ar aghaidh chun an dá cheann a rith, cosúil le `tdl c cx`. Socraigh eagarthóir teirminéil cosúil le Neovim faoi _Setup > Defaults > Editor_ chun é a fháil sa phána ar chlé; osclaíonn Plain ina fhuinneog féin.
- `tds`: Cruthaigh Tmux Dev Square le Neovim, le faire ar dhifríochtaí (trí `hunk diff --watch`), le teirminéal, agus le opencode. Suiteáil Hunk ó _Install > CLI_ agus OpenCode ó _Install > AI > CLI_ ar dtús.
- `tdlm [ai]`: Cruthaigh fuinneog `tdl` do gach fo-eolaire san eolaire reatha.
- `tsl [count] [command]`: Cruthaigh scata pánna tílithe i ngreille, iad go léir ag rith an ordaithe chéanna (iontach do ghníomhairí AI).

Tá na leaganacha amach céanna ar fáil do Herdr mar `hdl`, `hds`, `hdlm`, agus `hsl`.

## Crainn oibre Git

- `ga [branch]`: Cruthaigh crann oibre agus brainse nua in aice leis an stór reatha agus léim isteach ann.
- `gd`: Bain an crann oibre reatha agus a bhrainse (iarrann sé deimhniú ar dtús).

## Faireoirí Rsync

- `rsw [source] [destination]`: Tosaigh faireoir cúlra a dhéanann rsync ón bhfoinse go dtí an ceann scríbe aon uair a athraíonn rud ar bith. Is féidir gur óstach cianda a bheidh sa cheann scríbe, cosúil le `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Liostaigh gach faireoir gníomhach.
- `dsw`: Stop gach faireoir gníomhach.

## Seoladh port ar aghaidh SSH

Idéalach chun forbairt gréasáin a dhéanamh le pribhléidí comhthéacs shláin localhost i gcoinne bosca cianda.

- `fip`: Seol port amháin nó níos mó ar aghaidh ó óstach cianda go localhost trí SSH.
- `dip`: Dínasc port amháin nó níos mó a seoladh ar aghaidh.
- `lip`: Liostaigh gach seoladh ar aghaidh gníomhach de phoirt SSH.

Abair go dtosaíonn tú freastalaí forbartha ar phort `3000` ar mheaisín atá inrochtana mar `nyc-dev`, is féidir leat `fip nyc-dev 3000` a rith ansin chun an port sin a sheoladh ar aghaidh, ionas go sroicheann `localhost:3000` `nyc-dev:3000` i ndáiríre, ach gan gá le teastais SSL chun an comhthéacs slán a bhunú a theastaíonn chun soicéid gréasáin nó a leithéid a thástáil.

## Athnascadh SSH

Tá `ssh` féin cuachta i bhfeidhm a ghlanann an teirminéal má fhaigheann nasc bás fad is a bheidh tmux cianda, Herdr, nó eagarthóir tar éis é a éileamh, agus a athnascaidh go huathoibríoch ansin nuair a thiteann seisiún idirghníomhach (stopann Ctrl-C an lúb atrialach).
