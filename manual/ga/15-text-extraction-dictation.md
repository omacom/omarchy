# Eastóscadh Téacs & Deachtú

Dhá bhealach le téacs a fháil gan é a chlóscríobh: tarraing amach as rud ar bith ar an scáileán é, nó labhair é.

### Eastóscadh Téacs

Buail `Super + Ctrl + Print Screen` chun réigiún ar an scáileán a roghnú le haghaidh eastóscadh téacs. Déanfaidh Tesseract, inneall OCR (aithint téacs) foinse oscailte, an rogha sin a thiontú go téacs go tapa ansin agus é a chur ar an ngearrthaisce. Ansin ní gá duit ach `Super + V` a bhualadh chun é a ghreamú. Tá sé ar fáil freisin faoi _Truicear > Gabháil_ sa roghchlár Omarchy, in éineacht leis na [huirlisí gabhála](14-screenshots-recording.md) eile.

Tá sé seo an-chabhrach chun seoltaí a ghabháil as buntásca íomhánna nó uimhreacha gutháin atá leabaithe i gceannlínte suíomhanna gréasáin.

![Fógra a dheimhníonn gur cóipeáladh téacs ón rogha chuig an ngearrthaisce](images/text-extraction.webp)

### Deachtú

Coinnigh `Right Alt` síos agus labhair, agus beidh an téacs deachtaithe le feiceáil sa réimse ionchuir atá i bhfócas. Nó brúigh `Alt + Space` chun tosú ag deachtú agus arís chun stopadh.

Tacaítear le ceithre chúlsheirbhís deachtaithe (na cláir a dhéanann an tras-scríobh), agus oibríonn na heochracha aicearra céanna le gach ceann acu. Roghnaigh ceann trí _Socrú > Réamhshocruithe > Deachtú_ sa roghchlár Omarchy. Má roghnaíonn tú cúlchóras, suiteálfar é más gá agus déanfar é mar réamhshocrú don deachtú é.

| Cúlchóras | Conas a oibríonn sé | Socruithe |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | An réamhshocrú ar shuiteálacha úra i ngach teanga eile, ag úsáid próiseála néil gan íoslódálacha samhlacha as líne | A fhuinneog socruithe féin, áit a roghnaíonn tú próiseáil néil nó próiseáil áitiúil. Coinníonn `omarchy update` suas chun dáta é |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | An réamhshocrú ar shuiteálacha úra in Araibis, i Sínis, in Ollainnis, i mBéarla, i bhFraincis, i nGearmáinis, i nGréigis, in Iodáilis, i Seapáinis, i gCóiréis, i bPolainnis, i bPortaingéilis, i Spáinnis agus i Vítneaimis, agus aithníonn sé leis féin cé acu díobh atá á labhairt agat. Ritheann sé go hiomlán ar do mheaisín, gan chuntas ná seirbhís chúlra ar bith. Íoslódáil 430MB, móide thart ar 440MB ar Intel Panther Lake, áit a ritheann sé ar an NPU. Baineann sé “um”anna agus tosuithe bréagacha amach freisin | Níl aon rud le socrú. Clóscríobhann sé ag gach sos agus tú ag labhairt. Fad a bhíonn sé ag éisteacht, sosann ceol agus físeáin, taispeántar deilbhín micreafóin sa bharra uachtarach agus leanann lonrú do ghuth feadh bhun na fuinneoige |
| [Voxtype](https://voxtype.io/) | Ritheann sé ar do mheaisín. Lódálann sé bunmhúnla Béarla a thógann 150MB | Athraigh an múnla le `voxtype setup model`, agus socruithe eile in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Ritheann sé ar do mheaisín. Íoslódálann sé a mhúnla cainte le linn an tsocraithe agus ritheann sé mar sheirbhís úsáideora `hex.service` | Oscail a fhuinneog ón deilbhín tráidire sa bharra uachtarach nó trí `hex` a rith chun an múnla agus socruithe eile a athrú |

Rith `omarchy default dictation` chun a fheiceáil cé acu ceann atá roghnaithe.

Cúpla rud ba chóir a bheith ar eolas agat faoi na heochracha:

- Tosaíonn `Right Alt` an deachtú freisin nuair a úsáidtear in éineacht le mionathraitheoir eile é, mar sin bain úsáid as `Left Alt` le haghaidh eochracha aicearra a dteastaíonn Alt uathu.
- Ar leagan amach méarchláir ina bhfuil `Right Alt` ina AltGr, lena n-áirítear nuair is leagan amach é sin a aistríonn tú chuige, coinnigh síos leis féin é ar feadh nóiméid chun deachtú. Nuair a bhrúitear AltGr in éineacht le heochair eile, clóscríobhann sé a charachtar fós.
- Má roghnaíonn tú Superwhisper, díchumasaítear a eochair aicearra choinneála féin agus socraítear a scorán féin go `Ctrl + Alt + Space`, rud a choinníonn ar leith ó eochracha taifeadta Omarchy é. Teastaíonn ar a laghad eochair aicearra taifeadta amháin dá chuid féin ó Superwhisper, agus fanann a eochair aicearra chealaithe ar fáil. Ní gá aon chumraíocht Superwhisper in `~/.config/hypr/`.
- Má shocraigh tú an deachtú sular tháinig `Alt + Space` chun bheith ina réamhshocrú, d’fhéadfadh sé go bhfuil `F9` agat fós le haghaidh brú-agus-labhair nó `Super + Ctrl + X` chun an deachtú a scoránú. Úsáideann painéal na ngníomhairí `Super + Ctrl + X` freisin. Chun na heochracha sin a shaoradh d’aipeanna agus don phainéal, bain aon cheangail deachtaithe oidhreachta faoi _Socrú > Méarchlár > Ceangail Eochracha_.

Le haghaidh d’eochracha aicearra agus do scripteanna féin, bain úsáid as `omarchy dictation start`, `omarchy dictation stop`, agus `omarchy dictation toggle`. Láimhseálann an cúlchóras roghnaithe an taifeadadh agus an tras-scríobh.

### Cúlchóras eile a chur leis

Is féidir le cúlchórais bhreise comhtháthú gan Omarchy a athrú:

- Cuir comhad inrite ar fáil darb ainm `omarchy-dictation-<backend>` ar `PATH` a ghlacann le `start`, `stop`, agus `toggle` agus a fhilleann go pras, le stádas neamh-nialasach ar theip. Caithfidh `stop` a bheith rathúil nuair atá an soláthraí díomhaoin nó nuair nach bhfuil sé ar fáil.
- Cuir `omarchy-install-dictation-<backend>` ar fáil le haghaidh an tsocraithe; seolann `omarchy default dictation <backend>` é. Cumraíonn sé an soláthraí agus glaonn sé `omarchy-dictation-use <backend>` tar éis socrú rathúil, rud a stopann an cúlchóras roimhe seo agus a shábhálann an rogha.
- Úsáideann ainmneacha cúlchóras litreacha beaga, digití, agus fleiscíní.
- Cuir iontráil roghchláir Réamhshocruithe leis trí shíneadh roghchláir Omarchy chun an roghnóir sin a ghlaoch.
- Is féidir le comhtháthú roghnach deisce a bheith in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
