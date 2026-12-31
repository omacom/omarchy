# Eastóscadh Téacs & Deachtú

Dhá bhealach chun téacs a fháil gan é a chlóscríobh: é a tharraingt amach as rud ar bith ar an scáileán, nó é a labhairt.

### Eastóscadh Téacs

Buail `Super + Ctrl + Print Screen` chun réigiún ar an scáileán a roghnú chun téacs a eastóscadh. Déanfaidh Tesseract, inneall OCR (aithint téacs) foinse oscailte, an rogha sin a iompú ina théacs go tapa ansin agus é a chur ar an ghearrthaisce. Ansin níl le déanamh agat ach `Super + V` a bhualadh chun greamú. Tá sé faoi _Spreagadh > Gabháil_ i roghchlár Omarchy freisin, in éineacht leis na [huirlisí gabhála](14-screenshots-recording.md) eile.

Tá sé seo an-úsáideach chun seoltaí a ghabháil as bunréimsí íomhánna nó uimhreacha gutháin atá leabaithe i gceannlínte suíomhanna gréasáin.

![Fógra a dhearbhaíonn gur cóipeáladh téacs ón rogha go dtí an ghearrthaisce](images/text-extraction.webp)

### Deachtú

Coinnigh síos `Right Alt` agus labhair, agus beidh an téacs deachtaithe le feiceáil sa limistéar ionchuir atá faoi fhócas. Nó brúigh `Alt + Space` chun deachtú a thosú agus arís chun stopadh.

Tacaítear le trí inneall deachtúcháin (na cláir a dhéanann an tras-scríobh), agus oibríonn na heochracha teo céanna le gach ceann acu. Roghnaigh ceann acu trí _Socrú > Deachtú > Inneall_ i roghchlár Omarchy. Má roghnaíonn tú inneall, suiteálfar é más gá agus déanfar é mar réamhshocrú don deachtú.

| Inneall | Conas a oibríonn sé | Socruithe |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | An réamhshocrú ar shuiteálacha úra i ngach teanga eile, áit a suiteálann brú ar `Alt + Space` den chéad uair é (íoslódáil 65MB). Úsáideann sé próiseáil scamall gan íoslódálacha samhlacha as líne | A fhuinneog socruithe féin, áit a roghnaíonn tú próiseáil scamall nó áitiúil. Coinníonn `omarchy update` cothrom le dáta é |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | An réamhshocrú ar shuiteálacha úra in Araibis, Sínis, Ollainnis, Béarla, Fraincis, Gearmáinis, Gréigis, Iodáilis, Seapáinis, Cóiréis, Polainnis, Portaingéilis, Spáinnis agus Vítneaimis, agus cloiseann sé leis féin cé acu díobh atá á labhairt agat. Oibríonn sé go hiomlán ar do mheaisín, gan chuntas ná seirbhís chúlra. Íoslódáil 430MB, móide thart ar 440MB ar Intel Panther Lake, áit a rithíonn sé ar an NPU. Baineann sé "um"anna agus tosaithe bréige amach freisin | Níl aon rud le socrú. Clóscríobhann sé go léir ag an am céanna nuair a stopann tú, nó de réir mar a labhraíonn tú le _Socrú > Deachtú > Beo_. Tagann ainmneacha san fhuinneog ina ndeachtaíonn tú amach i gceart, mar léann sé an fhuinneog agus tú ag labhairt, gan aon rud a stóráil ná a sheoladh. Liostaigh ainmneacha agus téarmaí eile a dhéanann sé mícheart faoi _Socrú > Deachtú > Focail_, ceann ar gach líne. Agus é ag éisteacht, stopann ceol agus físeáin, taispeántar deilbhín micreafóin sa bharra uachtarach agus leanann lonrú do ghuth feadh bhun na fuinneoige |
| [Hex](https://anoma.ly/hex/) | Oibríonn sé ar do mheaisín. Íoslódálann sé a shamhail urlabhra le linn an tsocraithe agus rithíonn sé mar an tseirbhís úsáideora `hex.service` | Oscail a fhuinneog ón deilbhín sa tráidire sa bharra uachtarach nó trí `hex` a rith chun an tsamhail agus socruithe eile a athrú |

Rith `omarchy default dictation` chun a fheiceáil cé acu ceann atá roghnaithe.

Cúpla rud ar chóir a bheith ar an eolas agat fúthu maidir leis na heochracha:

- Tosaíonn `Right Alt` deachtú freisin nuair a úsáidtear é in éineacht le modhnóir eile, mar sin úsáid `Left Alt` le haghaidh eochracha teo a bhfuil Alt de dhíth orthu.
- Ar leagan amach méarchláir ina bhfuil `Right Alt` ina AltGr, lena n-áirítear nuair a bhíonn leagan amach den sórt sin ar ceann a aistríonn tú chuige, coinnigh síos é leis féin ar feadh nóiméid chun deachtú. Clóscríobhann AltGr a charachtar fós nuair a bhrúitear é in éineacht le heochair eile.
- Má roghnaíonn tú Superwhisper, díchumasaítear a eochair te coinnigh-síos féin agus socraítear a scorán féin go `Ctrl + Alt + Space`, ionas go gcoimeádtar ar leithligh é ó eochracha taifeadta Omarchy. Éilíonn Superwhisper eochair te taifeadta dá chuid féin ar a laghad, agus fanann a eochair te cealaithe ar fáil. Níl aon chumraíocht Superwhisper ag teastáil in `~/.config/hypr/`.
- Má shocraigh tú deachtú sula ndearnadh `Alt + Space` mar réamhshocrú, seans go bhfuil `F9` agat fós le haghaidh brú-chun-labhairt nó `Super + Ctrl + X` chun deachtú a scoránú. Úsáideann painéal na ngníomhairí `Super + Ctrl + X` freisin. Chun na heochracha sin a shaoradh d'aipeanna agus don phainéal, bain aon sean-cheangail deachtúcháin faoi _Socrú > Méarchlár > Ceangail Eochracha_.

Le haghaidh d'eochracha teo agus do scripteanna féin, úsáid `omarchy dictation start`, `omarchy dictation stop`, agus `omarchy dictation toggle`. Láimhseálann an t-inneall roghnaithe an taifeadadh agus an tras-scríobh.

### Inneall eile a chur leis

Is féidir le hinnill bhreise comhtháthú gan Omarchy a athrú:

- Cuir comhad inrite ar fáil darbh ainm `omarchy-dictation-<backend>` ar `PATH` a ghlacann le `start`, `stop`, agus `toggle` agus a fhilleann go pras, le stádas neamh-nialasach ar theip. Caithfidh `stop` éirí leis nuair atá an soláthraí díomhaoin nó dorochtana.
- Cuir `omarchy-install-dictation-<backend>` ar fáil don socrú; seolann `omarchy default dictation <backend>` é. Cumraíonn sé an soláthraí agus glaonn sé `omarchy-dictation-use <backend>` tar éis socrú rathúil, rud a stopann an t-inneall roimhe seo agus a shábhálann an rogha.
- Úsáideann ainmneacha inneall litreacha cás íochtair, digití, agus fleiscíní.
- Cuir iontráil roghchláir leis faoi `setup.dictation.engine` trí shíneadh roghchláir Omarchy chun an roghnóir sin a ghlaoch.
- Is féidir le comhtháthú deisce roghnach a bheith in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
