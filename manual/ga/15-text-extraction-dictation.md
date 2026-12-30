# Eastóscadh Téacs & Deachtú

Dhá bhealach chun téacs a fháil gan é a chlóscríobh: é a tharraingt amach as aon ní ar an scáileán, nó é a labhairt.

### Eastóscadh Téacs

Buail `Super + Ctrl + Print Screen` chun réigiún ar an scáileán a roghnú le haghaidh eastóscadh téacs. Ansin tiontóidh Tesseract, inneall OCR (aitheantas téacs) foinse oscailte, an roghnúchán sin ina théacs go tapa agus cuirfidh sé ar an ngearrthaisce é. Ansin níl le déanamh agat ach `Super + V` a bhualadh chun é a ghreamú. Tá sé faoi _Trigger > Capture_ freisin sa roghchlár Omarchy, in éineacht leis an gcuid eile de na [huirlisí gabhála](14-screenshots-recording.md).

Tá sé seo an-chabhrach chun seoltaí a ghabháil as buntásca íomhánna nó uimhreacha gutháin atá leabaithe i gceannlínte suíomhanna gréasáin.

![Fógra a dheimhníonn gur cóipeáladh téacs ón roghnúchán chuig an ngearrthaisce](images/text-extraction.webp)

### Deachtú

Coinnigh `Right Alt` síos agus labhair, agus beidh an téacs deachtaithe le feiceáil sa limistéar ionchuir atá i bhfócas. Nó brúigh `Alt + Space` chun tosú ag deachtú agus arís chun stopadh.

Tacaítear le ceithre backend deachtaithe (na cláir a dhéanann an tras-scríobh), agus oibríonn na heochracha teo céanna le gach ceann acu. Roghnaigh ceann trí _Setup > Defaults > Dictation_ sa roghchlár Omarchy. Má roghnaíonn tú backend, suiteálfar é más gá agus déanfar é mar réamhshocrú don deachtú é.

| Backend | Conas a oibríonn sé | Socruithe |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | An réamhshocrú ar shuiteálacha úra i ngach teanga eile, ag úsáid próiseála néil gan íoslódálacha samhlacha as líne | A fhuinneog socruithe féin, áit a roghnaíonn tú próiseáil néil nó áitiúil. Coinnítear cothrom le dáta é le `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | An réamhshocrú ar shuiteálacha úra san Araibis, sa tSínis, san Ollainnis, sa Bhéarla, sa Fhraincis, sa Ghearmáinis, sa Ghréigis, san Iodáilis, sa tSeapáinis, sa Cóiréis, sa Pholainnis, sa Phortaingéilis, sa Spáinnis agus sa Vítneamis, agus airíonn sé leis féin cé acu díobh atá á labhairt agat. Ritheann sé go hiomlán ar do mheaisín, gan aon chuntas nó seirbhís chúlra. Íoslódáil 430MB, móide thart ar 440MB ar Intel Panther Lake, áit a ritheann sé ar an NPU. Baineann sé "um"anna agus tosuithe bréagacha amach freisin | Níl aon rud le socrú. Clóscríobhann sé de réir mar a labhraíonn tú, nó go léir in éineacht nuair a stopann tú le `omarchy dictation live off`. Fad is atá sé ag éisteacht, sosann ceol agus físeáin, taispeántar deilbhín micreafóin sa bharra uachtarach agus leanann lonrú do ghuth feadh bhun na fuinneoige |
| [Voxtype](https://voxtype.io/) | Ritheann sé ar do mheaisín. Lódálann sé bunchlár samhla Béarla a thógann 150MB | Athraigh an tsamhail le `voxtype setup model`, agus socruithe eile in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Ritheann sé ar do mheaisín. Íoslódálann sé a shamhmhail cainte le linn an tsocraithe agus ritheann sé mar an tseirbhís úsáideora `hex.service` | Oscail a fhuinneog ó dheilbhín an tráidire sa bharra uachtarach nó trí `hex` a rith chun an tsamhail agus socruithe eile a athrú |

Rith `omarchy default dictation` chun a fheiceáil cé acu atá roghnaithe.

Cúpla rud ba chóir a bheith ar eolas agat faoi na heochracha:

- Cuireann `Right Alt` tús le deachtú freisin nuair a úsáidtear é in éineacht le modhnóir eile, mar sin bain úsáid as `Left Alt` le haghaidh eochracha teo a dteastaíonn Alt uathu.
- Ar leagan amach méarchláir ina bhfuil `Right Alt` ina AltGr, lena n-áirítear nuair is leagan amach é a aistríonn tú chuige, coinnigh síos leis féin é ar feadh nóiméid chun deachtú. Má bhrúnn tú AltGr in éineacht le heochair eile, clóscríobhann sé a charachtar fós.
- Má roghnaíonn tú Superwhisper, díchumasaítear a eochair theas choinnithe féin agus socraítear a scorán féin go `Ctrl + Alt + Space`, á choinneáil ar leithligh ó eochracha taifeadta Omarchy. Teastaíonn ó Superwhisper ar a laghad eochair theas taifeadta amháin dá chuid féin, agus fanann a eochair theas cealaithe ar fáil. Níl aon chumraíocht Superwhisper de dhíth i `~/.config/hypr/`.
- Má shocraigh tú deachtú sula ndearnadh réamhshocrú de `Alt + Space`, d'fhéadfadh sé go bhfuil `F9` agat fós le haghaidh brú-chun-labhairt nó `Super + Ctrl + X` chun deachtú a scoránú. Úsáideann painéal na ngníomhairí `Super + Ctrl + X` freisin. Chun na heochracha sin a shaoradh d'aipeanna agus don phainéal, bain aon cheangail deachtaithe oidhreachta faoi _Setup > Keyboard > Keybindings_.

Le haghaidh d'eochracha teo agus do scripteanna féin, bain úsáid as `omarchy dictation start`, `omarchy dictation stop`, agus `omarchy dictation toggle`. Láimhseálann an backend roghnaithe an taifeadadh agus an tras-scríobh.

### Backend eile a chur leis

Is féidir le backends breise comhtháthú gan Omarchy a athrú:

- Cuir ar fáil comhad inrite darb ainm `omarchy-dictation-<backend>` ar `PATH` a ghlacann le `start`, `stop`, agus `toggle` agus a fhilleann go pras, le stádas neamh-nialasach ar theip. Caithfidh `stop` a bheith rathúil nuair atá an soláthraí díomhaoin nó nach bhfuil sé ar fáil.
- Cuir `omarchy-install-dictation-<backend>` ar fáil don socrú; seolann `omarchy default dictation <backend>` é. Cumraíonn sé an soláthraí agus glaonn sé `omarchy-dictation-use <backend>` tar éis socrú rathúil, rud a stopann an backend roimhe seo agus a shábhálann an roghnúchán.
- Úsáideann ainmneacha backend litreacha cás íochtair, digití, agus fleiscíní.
- Cuir iontráil roghchláir Defaults leis trí shíneadh roghchláir Omarchy chun an roghnóir sin a ghlaoch.
- Is féidir comhtháthú deisce roghnach a bheith in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
