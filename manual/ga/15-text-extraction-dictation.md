# Eastóscadh Téacs & Deachtú

Dhá bhealach le téacs a fháil gan é a chlóscríobh: tarraing amach as aon rud ar an scáileán é, nó labhair é.

### Eastóscadh Téacs

Brúigh `Super + Ctrl + Print Screen` chun réigiún ar an scáileán a roghnú le haghaidh eastóscadh téacs. Déanfaidh Tesseract, inneall OCR (aithint optúil carachtar) foinse oscailte, an rogha sin a thiontú go téacs go tapa ansin agus é a chur ar an ngearrthaisce. Ansin níl le déanamh agat ach `Super + V` a bhrú chun é a ghreamú. Tá sé ar fáil freisin faoi _Spreagadh > Gabháil_ i roghchlár Omarchy, in éineacht leis na [huirlisí gabhála](14-screenshots-recording.md) eile.

Tá sé seo an-úsáideach chun seoltaí a tharraingt amach as buntásca íomhánna nó uimhreacha gutháin atá leabaithe i gceannlínte suíomhanna gréasáin.

![Fógra a dheimhníonn gur cóipeáladh téacs ón rogha chuig an ngearrthaisce](images/text-extraction.webp)

### Deachtú

Coinnigh `Right Alt` brúite síos agus labhair, agus beidh an téacs deachtaithe le feiceáil sa limistéar ionchuir atá i bhfócas nuair a scaoilfidh tú é. Nó brúigh `Alt + Space` chun tosú ag deachtú agus arís chun stopadh.

Tacaítear le ceithre chúltaca deachtaithe (na cláir a dhéanann an tras-scríobh), agus oibríonn na heochracha teo céanna le gach ceann acu. Roghnaigh ceann trí _Socrú > Réamhshocruithe > Deachtú_ i roghchlár Omarchy. Má roghnaíonn tú cúltaca, suiteálfar é más gá agus déanfar é mar an réamhshocrú don deachtú.

| Cúltaca | Conas a oibríonn sé | Socruithe |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | An réamhshocrú ar shuiteálacha úra, ag úsáid próiseáil scamall gan íoslódálacha múnlaí as líne | A fhuinneog socruithe féin, áit a roghnaíonn tú próiseáil scamall nó áitiúil. Coinníonn `omarchy update` suas chun dáta é |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ritheann sé go hiomlán ar do mheaisín, gan cuntas ná seirbhís chúlra. Íoslódáil 420MB. Baineann sé "um"anna agus tosuithe bréagacha amach freisin, i mBéarla amháin | Níl aon rud le socrú. Fad is a bhíonn sé ag éisteacht, taispeántar deilbhín micreafóin sa bharra uachtarach agus leanann lonrú do ghuth feadh bhun na fuinneoige |
| [Voxtype](https://voxtype.io/) | Ritheann sé ar do mheaisín. Lódálann sé bunmhúnla Béarla a thógann 150MB | Athraigh an múnla le `voxtype setup model`, agus socruithe eile in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Ritheann sé ar do mheaisín. Íoslódálann sé a mhúnla cainte le linn an tsocraithe agus ritheann sé mar an tseirbhís úsáideora `hex.service` | Oscail a fhuinneog ón deilbhín tráidire sa bharra uachtarach nó trí `hex` a rith chun an múnla agus socruithe eile a athrú |

Rith `omarchy default dictation` chun a fheiceáil cé acu ceann atá roghnaithe.

Cúpla rud ar cheart duit a bheith ar an eolas fúthu maidir leis na heochracha:

- Tosaíonn `Right Alt` an deachtú freisin nuair a úsáidtear é in éineacht le modhnóir eile, mar sin bain úsáid as `Left Alt` le haghaidh eochracha teo a dteastaíonn Alt uathu.
- Ar leagan amach méarchláir ina bhfuil `Right Alt` ina AltGr, lena n-áirítear nuair is leagan amach é sin a aistríonn tú chuige, coinnigh brúite é leis féin ar feadh nóiméid chun deachtú. Nuair a bhrúitear AltGr in éineacht le heochair eile, clóscríobhann sé a charachtar fós.
- Má roghnaíonn tú Superwhisper, díchumasaítear a eochair teo coinnigh-síos féin agus socraítear a scorán féin go `Ctrl + Alt + Space`, á choinneáil ar leithligh ó eochracha taifeadta Omarchy. Teastaíonn ar a laghad eochair teo taifeadta amháin dá chuid féin ó Superwhisper, agus fanann a eochair teo cealaithe ar fáil. Ní theastaíonn aon chumraíocht Superwhisper in `~/.config/hypr/`.
- Má shocraigh tú deachtú sular tháinig `Alt + Space` chun bheith ina réamhshocrú, d'fhéadfadh go mbeadh `F9` fós agat le haghaidh brú-chun-labhairt nó `Super + Ctrl + X` chun deachtú a scoránú. Úsáideann painéal na ngníomhairí `Super + Ctrl + X` freisin. Chun na heochracha sin a shaoradh d'fheidhmchláir agus don phainéal, bain aon cheangaltáin deachtaithe oidhreachta faoi _Socrú > Méarchlár > Ceangaltáin Eochracha_.

Le haghaidh d'eochracha teo agus do scripteanna féin, bain úsáid as `omarchy dictation start`, `omarchy dictation stop`, agus `omarchy dictation toggle`. Láimhseálann an cúltaca roghnaithe an taifeadadh agus an tras-scríobh.

### Cúltaca eile a chur leis

Is féidir le cúltacaí breise comhtháthú gan Omarchy a athrú:

- Cuir clár inrite ar fáil dar ainm `omarchy-dictation-<backend>` ar `PATH` a ghlacann le `start`, `stop`, agus `toggle` agus a fhilleann go pras, le stádas neamhnialasach ar theip. Caithfidh `stop` éirí leis nuair a bhíonn an soláthraí díomhaoin nó ar neamh-fáil.
- Cuir `omarchy-install-dictation-<backend>` ar fáil don socrú; seolann `omarchy default dictation <backend>` é. Cumraíonn sé an soláthraí agus glaonn sé ar `omarchy-dictation-use <backend>` tar éis socrú rathúil, rud a stopann an cúltaca roimhe seo agus a shábhálann an rogha.
- Úsáideann ainmneacha cúltaca litreacha beaga, digití, agus fleiscíní.
- Cuir iontráil roghchláir Réamhshocruithe leis trí shíneadh roghchláir Omarchy chun an roghnóir sin a ghlaoch.
- Is féidir le comhtháthú deisce roghnach a bheith in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
