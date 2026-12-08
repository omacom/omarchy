# Baint Téacs & Deachtú

Dhá bhealach le téacs a fháil gan é a chlóscríobh: é a tharraingt amach as rud ar bith ar an scáileán, nó é a labhairt.

### Baint Téacs

Buail `Super + Ctrl + Print Screen` chun réigiún ar an scáileán a roghnú le haghaidh baint téacs. Ansin tiontóidh Tesseract, inneall OCR (aithint téacs) foinse oscailte, an rogha sin go téacs go tapa agus cuirfidh sé ar an ngearrthaisce é. Ansin ní gá ach `Super + V` a bhualadh chun é a ghreamú. Tá sé faoi _Trigger > Capture_ freisin i roghchlár Omarchy, in éineacht leis na [huirlisí gabhála](14-screenshots-recording.md) eile.

Tá sé seo an-chabhrach chun seoltaí a ghabháil as buntásca íomhánna nó uimhreacha gutháin atá leabaithe i gceannlínte suíomhanna gréasáin.

![Fógra ag deimhniú gur cóipeáladh téacs ón rogha chuig an ngearrthaisce](images/text-extraction.webp)

### Deachtú

Coinnigh `Right Alt` síos agus labhair, agus beidh an téacs deachtaithe le feiceáil sa limistéar ionchuir atá i bhfócas nuair a scaoileann tú é. Nó brúigh `Alt + Space` chun deachtú a thosú agus arís chun stopadh.

Tacaítear le trí chúlra deachtaithe (na cláir a dhéanann an tras-scríobh), agus oibríonn na heochracha teo céanna le gach ceann acu. Roghnaigh ceann acu trí _Setup > Defaults > Dictation_ i roghchlár Omarchy. Má roghnaíonn tú cúlra, suiteálfar é más gá agus déanfar é mar réamhshocrú don deachtú.

| Cúlra | Conas a oibríonn sé | Socruithe |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | An réamhshocrú ar shuiteálacha úra, ag úsáid próiseála néil gan íoslódálacha samhlacha as líne | A fhuinneog socruithe féin, áit a roghnaíonn tú próiseáil néil nó áitiúil. Coinnítear cothrom le dáta é le `omarchy update` |
| [Voxtype](https://voxtype.io/) | Ritheann sé ar do ríomhaire. Lódálann sé bunmhúnla Béarla a thógann 150MB | Athraigh an tsamhail le `voxtype setup model`, agus socruithe eile in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Ritheann sé ar do ríomhaire. Íoslódálann sé a mhúnla cainte le linn na suiteála agus ritheann sé mar an tseirbhís úsáideora `hex.service` | Oscail a fhuinneog ón deilbhín tráidire sa bharra uachtarach nó trí `hex` a rith chun an tsamhail agus socruithe eile a athrú |

Rith `omarchy default dictation` chun a fheiceáil cé acu atá roghnaithe.

Cúpla rud ar cheart duit a bheith ar an eolas fúthu maidir leis na heochracha:

- Tosaíonn `Right Alt` deachtú freisin nuair a úsáidtear é in éineacht le modhnóir eile, mar sin bain úsáid as `Left Alt` le haghaidh eochracha teo a dteastaíonn Alt uathu.
- Ar leagan amach méarchláir ina bhfuil `Right Alt` ina AltGr, lena n-áirítear nuair is leagan amach é sin a aistríonn tú chuige, coinnigh síos leis féin é ar feadh nóiméid chun deachtú. Clóscríobhann AltGr a charachtar fós nuair a bhrúitear é in éineacht le heochair eile.
- Má roghnaíonn tú Superwhisper, díchumasaítear a eochair theo coinneála féin agus socraítear a scorán féin go `Ctrl + Alt + Space`, á choinneáil ar leithligh ó eochracha taifeadta Omarchy. Teastaíonn ar a laghad eochair theo taifeadta amháin dá chuid féin ó Superwhisper, agus fanann a eochair theo cealaithe ar fáil. Ní theastaíonn aon chumraíocht Superwhisper in `~/.config/hypr/`.
- Má shocraigh tú deachtú sular tháinig `Alt + Space` chun bheith ina réamhshocrú, d'fhéadfadh sé go bhfuil `F9` agat fós le haghaidh brúigh-chun-labhairt nó `Super + Ctrl + X` chun deachtú a scoránú. Úsáideann painéal na ngníomhairí `Super + Ctrl + X` freisin. Chun na heochracha sin a shaoradh le haghaidh aipeanna agus an phainéil, bain aon cheangail deachtaithe oidhreachta faoi _Setup > Keyboard > Keybindings_.

Le haghaidh d'eochracha teo agus do scripteanna féin, bain úsáid as `omarchy dictation start`, `omarchy dictation stop`, agus `omarchy dictation toggle`. Láimhseálann an cúlra roghnaithe an taifeadadh agus an tras-scríobh.

### Cúlra eile a chur leis

Is féidir le cúlraí breise comhtháthú gan Omarchy a athrú:

- Cuir inrite ar fáil darb ainm `omarchy-dictation-<backend>` ar `PATH` a ghlacann le `start`, `stop`, agus `toggle` agus a fhilleann go pras, le stádas neamh-nialasach ar theip. Caithfidh `stop` éirí leis nuair a bhíonn an soláthraí díomhaoin nó gan a bheith ar fáil.
- Cuir `omarchy-install-dictation-<backend>` ar fáil le haghaidh suiteála; seolann `omarchy default dictation <backend>` é. Cumraíonn sé an soláthraí agus glaonn sé ar `omarchy-dictation-use <backend>` tar éis suiteála rathúla, rud a stopann an cúlra roimhe seo agus a shábhálann an rogha.
- Úsáideann ainmneacha cúlra litreacha cás íochtair, digití, agus fleiscíní.
- Cuir iontráil roghchláir Defaults leis trí shíneadh roghchláir Omarchy chun glaoch ar an roghnóir sin.
- Is féidir le comhtháthú deisce roghnach a bheith in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
