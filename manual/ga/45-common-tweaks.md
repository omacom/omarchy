# Mionathruithe Coitianta

Is iad seo na hathruithe beaga is minice a dhéanann daoine ar Omarchy. Féach [comhaid chumraíochta](44-dotfiles.md) chun a fháil amach cá gcónaíonn na comhaid chumraíochta agus conas a oibríonn siad.

Uaireanta caithfidh nuashonrú córais cumraíocht a chur ar ais mar a bhí sí ar dtús. Má tharlaíonn sé sin, ní chaillfear do chuid athruithe, ach cuirfear iad i gcomhad `.bak.<timestamp>` in aice leis an mbunchomhad.

Má dhéanann tú praiseach de rud éigin, is féidir leat cumraíocht ar leith a chur ar ais trí _Nuashonrú > Cumraíocht_ i roghchlár Omarchy (`Super + Space`). Má dhéanann tú praiseach cheart de gach rud, féach [athshocrú chuig na réamhshocruithe](44-dotfiles.md#resetting-to-the-defaults).

### Nocht na deilbhíní tráidire go léir an t-am ar fad

De réir réamhshocraithe, bíonn deilbhíní tráidire, ar nós Dropbox, 1Password, nó Steam, i bhfolach taobh thiar de shaighead leathnaithe an tráidire sa bharra uachtarach, a nochtann iad nuair a luíonn tú an luch os a cionn. Más mian leat iad a bheith le feiceáil an t-am ar fad, deaschliceáil saighead an leathnaithe chun bainisteoir deilbhíní an tráidire a oscailt, ansin pináil na deilbhíní is mian leat a choinneáil le feiceáil. Is féidir leat na cinn nach mian leat a fheiceáil choíche a chur i bhfolach freisin.

### Coirnéil chruinne na bhfuinneog

Is éard is dearadh réamhshocraithe Omarchy ann ná coirnéil chearnacha, ach más mian leat é sin a mhaolú beagán, roghnaigh _Dealramh > Fuinneoga > Coirnéil > Cruinn_ i roghchlár Omarchy, nó rith `omarchy hyprland corners rounded`. Téann _Téama_ ar ais chuig cibé rud a úsáideann an téama.

Chun do gha féin a roghnú, fan ar _Téama_ (`omarchy hyprland corners theme`), mar lódálann Cruinn agus Géar i ndiaidh do chumraíochta agus sáraíonn siad í. Ansin bain an nóta tráchta den chothromú in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Bain na bearnaí fuinneoige

Ar thaispeántais ríomhairí glúine, is fearr le roinnt daoine gan aon phicteilíní a chur amú ar bhearnaí fuinneoige (nó ar bharra uachtarach fiú, ar féidir leat é a scoránaigh as le `Super + Shift + Space`). Múch na bearnaí agus na himill go léir le _Dealramh > Fuinneoga > Bearnaí As_ i roghchlár Omarchy, nó le `Super + Shift + Backspace`. Fanann siad múchta go dtí go gcuireann tú ar siúl arís iad.

### Déan rudaí níos éasca le feiceáil

Tá dornán socruithe ag Omarchy do chásanna ina bhfuil an scáileán deacair le léamh nó róghnóthach:

- **Zúmáil an scáileán ar fad.** Zúmálann `Super + Ctrl + Z` isteach san áit a bhfuil an pointeoir, agus leanann an radharc an pointeoir de réir mar a bhogann tú é. Brúigh arís é chun tuilleadh zúmála, agus `Super + Ctrl + Alt + Z` chun zúmáil amach ar fad ar ais.
- **Téacs níos mó i ngach áit.** Tá socrú méide téacs ag an bpainéal taispeána sa bharra uachtarach a scálaíonn téacs i roghchláir agus i bpainéil Omarchy féin, in aipeanna, agus i dteirminéil, gan gach rud eile a dhéanamh níos mó. Déanann `omarchy display text size 16` é ó theirminéal, agus téann `omarchy display text size reset` ar ais.
- **Gach rud níos mó.** Méadaíonn `Super + /` scálú an taispeána céim ar chéim agus laghdaíonn `Super + Alt + /` é. Féach [monatóirí](34-monitors.md).
- **Gan gluaiseacht.** Múchann _Dealramh > Beochaintí As_ i roghchlár Omarchy beochaintí, doiléire, agus scáthanna.
- **Fuinneoga sholadacha.** Cuireann _Dealramh > Fuinneoga > Teimhneacht > Teimhneach_ stop le haon rud a bheith le feiceáil tríd an méid atá á léamh agat.
- **Deachtú in ionad clóscríobh.** Coinnigh `Right Alt` síos agus labhair. Féach [deachtú](15-text-extraction-dictation.md).

Ní thagann léitheoir scáileáin, méarchlár ar an scáileán, ná eochracha greamaitheacha le Omarchy.

### Teanga agus réigiún

Labhraíonn Omarchy 50 teanga, an tacar céanna le omarchy.org, agus is é Béarla an réamhshocrú. Chun aistriú, oscail roghchlár Omarchy agus téigh go _Socrú > Réigiún > Teanga_, nó rith `omarchy language <code>` i dteirminéal (taispeánann `omarchy language list` na cóid). Athraíonn an roghchlár, an deasc, agus fógraí Omarchy féin teanga láithreach, agus leanann gach aip a osclaíonn tú ina dhiaidh sin í freisin. Aistríonn aipeanna a bhí oscailte cheana a luaithe a atosóidh tú iad.

![Roghchlár Omarchy ag aistriú idir Béarla, Catalóinis, Gréigis, Polainnis, agus Siolóinis](images/language-menu.webp)

Chun an teanga a choinneáil ach dátaí, amanna, uimhreacha, airgead, aonaid agus méideanna páipéir a scríobh mar a dhéanann réigiún eile iad (Béarla le dátaí Eorpacha agus clog 24 uair an chloig, abair), roghnaigh réigiún faoi _Socrú > Réigiún > Formáidí_, áit a dtaispeánann gach rogha sampla, nó rith `omarchy region formats <code>` (taispeánann `omarchy region formats list` na cóid). Téann _Mar an gcéanna leis an teanga_ ar ais chuig formáidí na teanga féin. Cosúil le haistriú teanga, sroicheann sé na haipeanna a osclaíonn tú ina dhiaidh sin.

Tagann Omarchy in dhá eagrán. Tá scátháin Síneacha Omarchy ag eagrán na Síne (na freastalaithe óna n-íoslódáiltear nuashonruithe), agus aipeanna a oibríonn i mórthír na Síne in ionad na cinn a bhfuil cosc orthu, lena n-eochracha teo. Is éard atá in eagrán domhanda ná gach rud eile. Roghnaíonn an suiteálaí eagrán na Síne ó chrios ama i mórthír na Síne.

Chun aistriú, roghnaigh _An tSín_ nó _Domhanda_ faoi _Socrú > Réigiún > Eagrán_, nó rith `omarchy region set cn` nó `omarchy region set global`. Cuireann sé aipeanna agus eochracha teo an eagráin leis agus nuashonraíonn sé an córas óna scátháin láithreach; leanann uirlisí forbróra ar nós npm, pip agus Go ina dhiaidh sin i ndiaidh d'atosaithe ina dhiaidh sin.
