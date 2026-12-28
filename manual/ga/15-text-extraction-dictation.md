# Eastóscadh Téacs & Deachtú

Dhá bhealach chun téacs a fháil gan é a chlóscríobh: é a tharraingt amach as rud ar bith ar an scáileán, nó é a labhairt.

### Eastóscadh Téacs

Brúigh `Super + Ctrl + Print Screen` chun réigiún ar an scáileán a roghnú le haghaidh eastóscadh téacs. Déanfaidh Tesseract, inneall OCR (aithint téacs) foinse oscailte, an roghnúchán sin a thiontú go téacs go tapa ansin agus é a chur ar an ngearrthaisce. Ansin níl le déanamh agat ach `Super + V` a bhrú chun é a ghreamú. Tá sé ar fáil freisin faoi _Spreagadh > Gabháil_ i roghchlár Omarchy, leis an gcuid eile de na [uirlisí gabhála](14-screenshots-recording.md).

Tá sé seo an-chabhrach chun seoltaí a thógáil as buntásca íomhánna nó uimhreacha gutháin atá leabaithe i gceannlínte suíomhanna gréasáin.

![Fógra a dheimhníonn gur cóipeáladh téacs ón roghnúchán chuig an ngearrthaisce](images/text-extraction.webp)

### Deachtú

Coinnigh `Right Alt` brúite agus labhair, agus beidh an téacs deachtaithe le feiceáil sa limistéar ionchuir atá i bhfócas nuair a scaoileann tú é. Nó brúigh `Alt + Space` chun tosú ag deachtú agus arís chun stopadh.

Tacaítear le ceithre chúlbhrainse deachtúcháin (na cláir a dhéanann an tras-scríobh), agus oibríonn na heochracha teo céanna le gach ceann acu. Roghnaigh ceann trí _Socruithe > Réamhshocruithe > Deachtú_ i roghchlár Omarchy. Má roghnaíonn tú cúlbhrainse, shuiteálfar é más gá agus déanfar é mar réamhshocrú don deachtú é.

| Cúlbhrainse | Mar a oibríonn sé | Socruithe |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | An réamhshocrú ar shuiteálacha úra, ag úsáid próiseála néil gan íoslódálacha samhlacha as líne | A fhuinneog socruithe féin, áit a roghnaíonn tú próiseáil néil nó áitiúil. Coinnítear cothrom le dáta é le `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ritheann sé go hiomlán ar do mheaisín, gan chuntas ná seirbhís chúlra. Íoslódáil 420MB. Bainneann sé "um"anna agus tosuithe bréagacha amach freisin, i mBéarla amháin | Níl aon rud le socrú. Taispeántar deilbhín micreafóin sa bharra uachtarach agus é ag éisteacht |
| [Voxtype](https://voxtype.io/) | Ritheann sé ar do mheaisín. Lódálann sé samhail bhunúsach Bhéarla a thógann 150MB | Athraigh an tsamhail le `voxtype setup model`, agus socruithe eile i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Ritheann sé ar do mheaisín. Íoslódálann sé a shamhail cainte le linn an tsocraithe agus ritheann sé mar an tseirbhís úsáideora `hex.service` | Oscail a fhuinneog ón deilbhín tráidire sa bharra uachtarach nó trí `hex` a rith chun an tsamhail agus socruithe eile a athrú |

Rith `omarchy default dictation` chun a fheiceáil cé acu ceann a roghnaíodh.

Cúpla rud ar cheart a bheith ar eolas agat faoi na heochracha:

- Tosaíonn `Right Alt` deachtú freisin nuair a úsáidtear é in éineacht le mionathraitheoir eile, mar sin bain úsáid as `Left Alt` le haghaidh eochracha teo a dteastaíonn Alt uathu.
- Ar leagan amach méarchláir ina bhfuil `Right Alt` ina AltGr, lena n-áirítear nuair is leagan amach é a aistríonn tú chuige, coinnigh brúite leis féin é ar feadh nóiméid chun deachtú. Clóscríobhann AltGr a charachtar fós nuair a bhrúitear é in éineacht le heochair eile.
- Má roghnaíonn tú Superwhisper, díchumasaítear a eochair teo coinnigh féin agus socraítear a scorán féin go `Ctrl + Alt + Space`, rud a choinníonn ar leithligh ó eochracha taifeadta Omarchy é. Éilíonn Superwhisper eochair teo taifeadta amháin ar a laghad dá chuid féin, agus fanann a eochair teo cealaithe ar fáil. Níl aon chumraíocht Superwhisper ag teastáil i `~/.config/hypr/`.
- Má shocraigh tú deachtú sular tháinig `Alt + Space` chun bheith ina réamhshocrú, d'fhéadfadh go bhfuil `F9` agat fós le haghaidh brú-chun-labhairt nó `Super + Ctrl + X` chun deachtú a scoránú. Úsáideann painéal na ngníomhairí `Super + Ctrl + X` freisin. Chun na heochracha sin a shaoradh d'aipeanna agus don phainéal, bain aon cheangail deachtúcháin oidhreachta faoi _Socruithe > Méarchlár > Ceangail Eochracha_.

Le haghaidh d'eochracha teo agus do scripteanna féin, bain úsáid as `omarchy dictation start`, `omarchy dictation stop`, agus `omarchy dictation toggle`. Láimhseálann an cúlbhrainse roghnaithe an taifeadadh agus an tras-scríobh.

### Cúlbhrainse eile a chur leis

Is féidir le cúlbhrainsí breise comhtháthú gan Omarchy a athrú:

- Cuir comhad inrite ar fáil darbh ainm `omarchy-dictation-<backend>` ar `PATH` a ghlacann le `start`, `stop`, agus `toggle` agus a fhilleann go pras, le stádas neamh-nialasach ar theip. Caithfidh `stop` éirí leis nuair atá an soláthraí díomhaoin nó nach bhfuil sé ar fáil.
- Cuir `omarchy-install-dictation-<backend>` ar fáil don socrú; seolann `omarchy default dictation <backend>` é. Cumraíonn sé an soláthraí agus glaonn sé `omarchy-dictation-use <backend>` tar éis socrú rathúil, rud a stopann an cúlbhrainse roimhe sin agus a shábhálann an roghnúchán.
- Úsáideann ainmneacha cúlbhrainsí litreacha cás íochtair, digití, agus fleiscíní.
- Cuir iontráil roghchláir Réamhshocruithe leis trí bhreiseán roghchláir Omarchy chun an roghnóir sin a ghlaoch.
- Is féidir le comhtháthú deisce roghnach a bheith in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
