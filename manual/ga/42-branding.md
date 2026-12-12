# Brandáil

Taispeánann an spárálaí scáileáin agus an scáileán About araon lógó Omarchy, tarraingthe le carachtair téacs. Is féidir leat lógó do chuideachta, d'ealaín féin, nó cúpla focal a chur ina áit. Athraítear an dá cheann faoi _Appearance > Branding_ i roghchlár Omarchy (`Super + Space`).

### Spárálaí scáileáin

Athraigh lógó an spárálaí scáileáin faoi _Appearance > Branding > Screensaver_. Is lógó ASCII é, mar sin is féidir leat an téacs a chur in eagar go díreach, ach is féidir leat íomhá png nó svg a thabhairt dó freisin, agus tiontaíonn Omarchy í sin go ASCII. Breathnaíonn sé an-fhionnuar.

![An spárálaí scáileáin ag beochan lógó Omarchy le carachtair téacs](images/branding-screensaver.webp)

Tá trí iontráil sa roghchlár sin:

- **Edit Text** osclaíonn sé `~/.config/omarchy/branding/screensaver.txt` i d'eagarthóir. Clóscríobh nó greamaigh cibé rud is mian leat: ealaín ASCII, d'ainm, focal drochbhéasach. Sábháil agus scoir, agus tosaíonn an spárálaí scáileáin láithreach ionas gur féidir leat é a fheiceáil.
- **Set From Image** osclaíonn sé roghnóir comhad le haghaidh png nó svg, tiontaíonn sé go ASCII é, agus taispeánann sé an toradh duit. Oibríonn lógónna a bhfuil scáthchruth soiléir acu i bhfad níos fearr ná grianghraif.
- **Restore Default** cuireann sé lógó Omarchy ar ais.

### Scáileán About

Tá na trí rogha chéanna faoi _Appearance > Branding > About_ le haghaidh an scáileáin _About_ a fhaigheann tú ó roghchlár Omarchy, agus oibríonn siad ar an mbealach céanna. Is é `~/.config/omarchy/branding/about.txt` an comhad, agus preabann fuinneog About aníos tar éis gach athraithe. Tiontaítear ealaín About go méid níos lú ná ealaín an spárálaí scáileáin, mar go gcaithfidh sí luí i bhfuinneog seachas do thaispeántas a líonadh.

Le linn na fuinneoige a bheith oscailte, scuabann banda de sholas geal bán trasna na healaíne gach cúpla soicind. Faigheann d'ealaín féin é freisin, chomh fada is go bhfuil gach carachtar inti aon cholún ar leithead, rud atá amhlaidh maidir le haon rud a tháirgeann _Set From Image_. Fanann ealaín a rinneadh as emoji nó carachtair dhúbailte-leithead socair, agus fanann an scáileán socair freisin má choinníonn tú cumraíocht fastfetch de do chuid féin. Is ar intinn é sin, ní fabht é.

![An scáileán About le lógó Omarchy in aice le sonraí crua-earraí agus bogearraí](images/branding-about.webp)

### Íomhánna a thiontú tú féin

Níl sa dá rogha _Set From Image_ ach iad ag glaoch ar `omarchy transcode ascii`, ar féidir leat a rith go díreach más mian leat smacht a bheith agat ar an tiontú:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Glacann sé le `--width` agus `--height` i gcolúin agus i sraitheanna teirminéil, `--mode` de `braille` (an réamhshocrú, agus i bhfad níos míne) nó `block`, céatadán `--threshold` chun cinneadh a dhéanamh cé na picteilíní a áirítear mar chuid den lógó, agus `--invert` nuair atá do lógó éadrom ar chúlra dorcha. Má thagann tiontú amach mar bhall, is gnách gurb é an tairseach an cnaipe le casadh.

### Focail in ionad lógó

Tarraingíonn `omarchy ascii` téacs in Delta Corps Priest 1, an cló FIGlet ina bhfuil sainmharc focal Omarchy féin tarraingthe, mar sin is féidir le spárálaí scáileáin rud éigin a rá seachas pictiúr a thaispeáint:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Glacann sé leis an téacs mar argóintí, nó léann sé ó phíopa é nuair nach dtugtar aon cheann. Níl sa chló ach litreacha agus spásanna, gan digití ná poncaíocht, mar sin fágtar aon rud eile ar lár, agus insíonn an t-ordú duit cé na carachtair a scaoil sé.
