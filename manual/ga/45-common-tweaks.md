# Mionathruithe Coitianta

Is iad seo na mionathruithe a dhéanann daoine is minice ar chuma Omarchy. Chun a fháil amach cá gcónaíonn na comhaid chumraíochta agus conas a oibríonn siad, féach [comhaid chumraíochta](44-dotfiles.md).

Ó am go chéile, bíonn ar nuashonrú córais cumraíocht a chur ar ais mar a bhí sí ar dtús. Má tharlaíonn sé sin, ní chailltear do chuid athruithe, ach cuirtear i gcomhad `.bak.<timestamp>` iad in aice leis an mbunchomhad.

Má dhéanann tú praiseach de rud éigin, is féidir leat cumraíocht aonair a chur ar ais trí _Update > Config_ i roghchlár Omarchy (`Super + Space`). Má dhéanann tú praiseach de gach rud i ndáiríre, féach [athshocrú go dtí na réamhshocruithe](44-dotfiles.md#resetting-to-the-defaults).

### Taispeáin gach deilbhín tráidire an t-am ar fad

De réir réamhshocraithe, bíonn deilbhíní tráidire, ar nós Dropbox, 1Password, nó Steam, i bhfolach taobh thiar den tsaighead leathnaithe tráidire sa bharra ag an mbarr, a thaispeánann iad nuair a bhogann tú an pointeoir os a cionn. Más mian leat iad a bheith le feiceáil an t-am ar fad, deaschliceáil ar an tsaighead leathnaithe chun bainisteoir na ndeilbhíní tráidire a oscailt, ansin pionnáil na deilbhíní is mian leat a choinneáil le feiceáil. Is féidir leat na cinn nach mian leat a fheiceáil choíche a chur i bhfolach freisin.

### Coirnéil fuinneoge chruinne

Is dearadh le coirnéil chearnacha é dearadh réamhshocraithe Omarchy, ach más maith leat é sin a mhaolú beagán, roghnaigh _Appearance > Windows > Corners > Rounded_ i roghchlár Omarchy, nó rith `omarchy hyprland corners rounded`. Téann _Theme_ ar ais chuig cibé rud a úsáideann an téama.

Chun do gha féin a roghnú, fan ar _Theme_ (`omarchy hyprland corners theme`), ós rud é go lódálann Rounded agus Sharp i ndiaidh do chumraíochta agus go sáraíonn siad í. Ansin bain an nóta tráchta den chruinniú in `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Bain bearnaí na bhfuinneog

Ar thaispeántais ríomhaire glúine, is fearr le roinnt daoine gan picteilín ar bith a chur amú ar bhearnaí fuinneoge (ná fiú ar bharra ag an mbarr, ar féidir leat é a scoránú as le `Super + Shift + Space`). Múch gach bearna agus imeall le _Appearance > Windows > Gaps Off_ i roghchlár Omarchy, nó le `Super + Shift + Backspace`. Fanann siad múchta go dtí go gcuireann tú ar ais iad.

### Ag déanamh rudaí níos éasca le feiceáil

Tá dornán socruithe ag Omarchy do chásanna ina bhfuil an scáileán deacair le léamh nó róghnóthach:

- **Zúmáil an scáileán ar fad.** Zúmálann `Super + Ctrl + Z` isteach ar an áit a bhfuil an pointeoir, agus leanann an radharc an pointeoir agus tú ag bogadh. Brúigh arís é le haghaidh níos mó, agus `Super + Ctrl + Alt + Z` chun zúmáil amach ar fad ar ais.
- **Téacs níos mó i ngach áit.** Tá socrú méide téacs ag an bpainéal taispeána sa bharra ag an mbarr a scálann téacs i roghchláir agus i bpainéil Omarchy féin, in aipeanna, agus i dteirminéil, gan gach rud eile a dhéanamh níos mó. Déanann `omarchy display text size 16` ó theirminéal é, agus téann `omarchy display text size reset` ar ais.
- **Gach rud níos mó.** Céimníonn `Super + /` scálú na taispeána in airde agus céimníonn `Super + Alt + /` síos é. Féach [monatóirí](34-monitors.md).
- **Gan gluaiseacht.** Múchann _Appearance > Animations Off_ i roghchlár Omarchy beochan, doiléire agus scáthanna.
- **Fuinneoga soladacha.** Cuireann _Appearance > Windows > Opacity > Opaque_ cosc ar aon rud a bheith le feiceáil tríd an rud atá á léamh agat.
- **Deachtú in ionad clóscríobh.** Coinnigh `Right Alt` síos agus labhair. Féach [deachtú](15-text-extraction-dictation.md).

Ní thagann léitheoir scáileáin, méarchlár ar an scáileán, ná eochracha greamaitheacha le Omarchy.
