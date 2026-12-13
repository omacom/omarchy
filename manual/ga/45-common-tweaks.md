# Mionathruithe Coitianta

Seo iad na hathruithe beaga is minice a dhéanann daoine ar chuma Omarchy. Chun eolas a fháil faoi cá bhfuil na comhaid chumraíochta agus conas a oibríonn siad, féach [comhaid chumraíochta](44-dotfiles.md).

Ó am go chéile, caithfidh nuashonrú córais comhad cumraíochta a chur ar ais ina riocht bunaidh. Má tharlaíonn sé sin, ní chailltear do chuid athruithe, ach cuirtear i gcomhad `.bak.<timestamp>` in aice leis an mbunchomhad iad.

Má chuireann tú rud éigin ó rath, is féidir leat comhad cumraíochta aonair a chur ar ais trí _Update > Config_ sa roghchlár Omarchy (`Super + Space`). Má chuireann tú _gach rud_ ó rath i ndáiríre, féach [athshocrú go dtí na réamhshocruithe](44-dotfiles.md#resetting-to-the-defaults).

### Nocht gach deilbhín tráidire an t-am ar fad

De réir réamhshocraithe, bíonn deilbhíní tráidire, cosúil le Dropbox, 1Password, nó Steam, i bhfolach taobh thiar de shaighead leathnaithe an tráidire sa bharra uachtarach, a nochtann iad nuair a luíonn tú os a cionn. Más mian leat iad a bheith nochta an t-am ar fad, cliceáil ar dheis saighead an leathnaithe chun bainisteoir deilbhíní an tráidire a oscailt, ansin pionnáil na deilbhíní is mian leat a choinneáil infheicthe. Is féidir leat na cinn nach mian leat a fheiceáil choíche a chur i bhfolach freisin.

### Coirnéil chruinne na bhfuinneog

Is é dearadh réamhshocraithe Omarchy coirnéil chearnacha, ach más maith leat é sin a mhaolú beagán, roghnaigh _Appearance > Windows > Window Corners > Rounded Corners_ sa roghchlár Omarchy, nó rith `omarchy hyprland corners rounded`. Tugann _Theme Corners_ ar ais go dtí cibé rud a úsáideann an téama thú.

Chun do gha féin a roghnú, fan ar _Theme Corners_ (`omarchy hyprland corners theme`), óir luchtóidh Rounded agus Sharp i ndiaidh do chumraíochta agus sáróidh siad í. Ansin bain an nóta tráchta de rounding in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Bain bearnaí na bhfuinneog

Ar thaispeántais ríomhaire glúine, is fearr le roinnt daoine gan aon phicteilín a chur amú ar bhearnaí fuinneog (ná fiú ar bharra uachtarach, ar féidir leat é a mhúchadh le `Super + Shift + Space`). Múch gach bearna agus teorainn le _Appearance > Windows > Window Gaps Off_ sa roghchlár Omarchy, nó le `Super + Shift + Backspace`. Fanann siad múchta go dtí go gcuireann tú ar siúl arís iad.

### Rudaí a dhéanamh níos éasca le feiceáil

Tá dornán socruithe ag Omarchy don uair a bhíonn an scáileán deacair a léamh nó róghnóthach:

- **Zúmáil an scáileán ar fad.** Zúmálann `Super + Ctrl + Z` isteach san áit a bhfuil an pointeoir, agus leanann an radharc an pointeoir agus tú ag bogadh. Brúigh arís é le haghaidh tuilleadh, agus `Super + Ctrl + Alt + Z` chun zúmáil ar ais amach go hiomlán.
- **Téacs níos mó i ngach áit.** Tá socrú méide téacs i bpainéal na taispeána sa bharra uachtarach a scálann téacs i roghchláir agus i bpainéil Omarchy féin, in aipeanna, agus i gcríochfoirt, gan gach rud eile a dhéanamh níos mó. Déanann `omarchy display text size 16` é ó chríochfort, agus filleann `omarchy display text size reset` ar an méid roimhe seo.
- **Gach rud níos mó.** Méadaíonn `Super + /` scálú na taispeána céim ar chéim agus laghdaíonn `Super + Alt + /` céim ar chéim é. Féach [monatóirí](34-monitors.md).
- **Gan gluaiseacht.** Múchann _Appearance > Animations Off_ sa roghchlár Omarchy beochan, doiléiriú agus scáthanna.
- **Fuinneoga soladacha.** Cuireann _Appearance > Windows > Window Opacity > Opaque Windows_ cosc ar aon rud teacht chun cinn taobh thiar den rud atá á léamh agat.
- **Deachtú in ionad clóscríofa.** Coinnigh `Right Alt` síos agus labhair. Féach [deachtú](15-text-extraction-dictation.md).

Ní thagann Omarchy le léitheoir scáileáin, méarchlár ar an scáileán, ná eochracha greamaitheacha.
