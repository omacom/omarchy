# Eastóscadh Téacs & Deachtú

Dhá bhealach le téacs a fháil gan é a chlóscríobh: tarraing amach é as rud ar bith ar an scáileán, nó labhair é.

### Eastóscadh Téacs

Buail `Super + Ctrl + Print Screen` chun réigiún ar an scáileán a roghnú le haghaidh eastóscadh téacs. Déanfaidh Tesseract, inneall OCR (aithint téacs) foinse oscailte, an roghnú sin a thiontú go téacs go tapa ansin agus é a chur ar an ngearrthaisce. Ansin níl le déanamh agat ach `Super + V` a bhualadh chun greamú. Tá sé faoi _Truicear > Gabáil_ i roghchlár Omarchy freisin, in éineacht leis na [huirlisí gabhála](14-screenshots-recording.md) eile.

Tá sé seo an-chabhrach chun seoltaí a tharraingt as buntásca íomhánna nó uimhreacha gutháin atá leabaithe i gceannlínte suíomhanna gréasáin.

![Fógra a dheimhníonn gur cóipeáladh téacs ón roghnú chuig an ngearrthaisce](images/text-extraction.webp)

### Deachtú

Coinnigh síos `Right Alt` agus labhair, agus beidh an téacs deachtaithe le feiceáil sa limistéar ionchuir atá i bhfócas nuair a scaoileann tú. Nó brúigh `Alt + Space` chun deachtú a thosú agus arís chun stopadh.

Tacaítear le ceithre chúlbhrainse deachtúcháin (na cláir a dhéanann an tras-scríobh), agus oibríonn na heochracha teo céanna le gach ceann acu. Roghnaigh ceann trí _Socrú > Réamhshocruithe > Deachtú_ i roghchlár Omarchy. Má roghnaíonn tú cúlbhrainse, shuiteálfar é más gá agus déanfar é mar réamhshocrú don deachtú.

| Cúlbhrainse | Conas a oibríonn sé | Socruithe |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | An réamhshocrú ar shuiteálacha úra i ngach teanga eile, ag úsáid próiseála scamall gan íoslódálacha samhlacha as líne | A fhuinneog socruithe féin, áit a roghnaíonn tú próiseáil scamall nó áitiúil. Coinnítear cothrom le dáta é le `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | An réamhshocrú ar shuiteálacha úra in Araibis, Sínis, Ollainnis, Béarla, Fraincis, Gearmáinis, Gréigis, Iodáilis, Seapáinis, Cóiréis, Polainnis, Portaingéilis, Spáinnis agus Vítneaimis, agus aithníonn sé leis féin cé acu díobh a labhraíonn tú. Ritheann sé go hiomlán ar do mheaisín, gan chuntas ná seirbhís cúlra. Íoslódáil 430MB, móide thart ar 440MB ar Intel Panther Lake, áit a ritheann sé ar an NPU. Baineann sé "um"anna agus túsanna bréagacha amach freisin | Níl aon rud le socrú. Fad a bhíonn sé ag éisteacht, sosann ceol agus físeáin, taispeántar deilbhín micreafóin sa bharra uachtarach agus leanann loinnir do ghuth feadh bhun na fuinneoige |
| [Voxtype](https://voxtype.io/) | Ritheann sé ar do mheaisín. Lódálann sé samhail bhunúsach Bhéarla a thógann 150MB | Athraigh an tsamhail le `voxtype setup model`, agus socruithe eile in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Ritheann sé ar do mheaisín. Íoslódálann sé a shamhail cainte le linn an tsocraithe agus ritheann sé mar sheirbhís úsáideora `hex.service` | Oscail a fhuinneog ón deilbhín tráidire sa bharra uachtarach nó trí `hex` a rith chun an tsamhail agus socruithe eile a athrú |

Rith `omarchy default dictation` chun a fheiceáil cé acu ceann a roghnaíodh.

Cúpla rud ar chóir duit a bheith ar an eolas fúthu faoi na heochracha:

- Tosaíonn `Right Alt` deachtú freisin nuair a úsáidtear é in éineacht le mionathraitheoir eile, mar sin bain úsáid as `Left Alt` le haghaidh eochracha teo a dteastaíonn Alt uathu.
- Ar leagan amach méarchláir ina bhfuil `Right Alt` ina AltGr, lena n-áirítear nuair is leagan amach den sórt sin é ceann a aistríonn tú chuige, coinnigh síos leis féin é ar feadh nóiméid chun deachtú a dhéanamh. Má bhrúitear AltGr in éineacht le heochair eile, clóscríobhann sé a charachtar fós.
- Má roghnaíonn tú Superwhisper, díchumasaítear a eochair teo coinneála féin agus socraítear a scorán féin go `Ctrl + Alt + Space`, agus é á choinneáil ar leithligh ó eochracha taifeadta Omarchy. Teastaíonn ó Superwhisper eochair teo taifeadta amháin ar a laghad dá chuid féin, agus fanann a eochair teo chealaithe ar fáil. Níl aon chumraíocht Superwhisper ag teastáil in `~/.config/hypr/`.
- Má shocraigh tú deachtú sula ndearnadh `Alt + Space` mar réamhshocrú, seans go bhfuil `F9` agat fós le haghaidh brú-chun-labhairt nó `Super + Ctrl + X` chun deachtú a scoránú. Úsáideann painéal na ngníomhairí `Super + Ctrl + X` freisin. Chun na heochracha sin a shaoradh le haghaidh aipeanna agus an phainéil, bain aon cheangail deachtúcháin oidhreachta faoi _Socrú > Méarchlár > Ceangail Eochracha_.

Le haghaidh d'eochracha teo agus do scripteanna féin, bain úsáid as `omarchy dictation start`, `omarchy dictation stop`, agus `omarchy dictation toggle`. Láimhseálann an cúlbhrainse roghnaithe an taifeadadh agus an tras-scríobh.

### Cúlbhrainse eile a chur leis

Is féidir le cúlbhrainsí breise comhtháthú gan Omarchy a athrú:

- Cuir comhad inrite ar fáil darbh ainm `omarchy-dictation-<backend>` ar `PATH` a ghlacann le `start`, `stop`, agus `toggle` agus a fhilleann go pras, le stádas neamhnialasach ar theip. Caithfidh `stop` éirí leis nuair a bhíonn an soláthraí díomhaoin nó neamh-infhaighte.
- Cuir `omarchy-install-dictation-<backend>` ar fáil le haghaidh socraithe; seolann `omarchy default dictation <backend>` é. Cumraíonn sé an soláthraí agus glaonn sé ar `omarchy-dictation-use <backend>` tar éis socrú rathúil, rud a stopann an cúlbhrainse roimhe seo agus a shábhálann an roghnú.
- Úsáideann ainmneacha cúlbhrainse litreacha cás íochtair, digití, agus fleiscíní.
- Cuir iontráil roghchláir Réamhshocruithe leis trí bhreiseán roghchláir Omarchy chun glaoch ar an roghnóir sin.
- Is féidir le comhtháthú deisce roghnach a bheith in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
