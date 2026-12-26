# Brabhsálaithe

Tagann Omarchy le [Google Chrome](https://www.google.com/chrome/) mar an brabhsálaí réamhshocraithe. Osclaíonn `Super + Shift + Return` (nó `Super + Shift + B`) é, agus osclaíonn `Super + Shift + Alt + B` fuinneog phríobháideach. Tá sé téamaithe chun meaitseáil leis an gcuid eile de do chóras, agus is é an áit a ritheann gach [aip ghréasáin](19-web-apps.md) ann.

![Google Chrome i dtéama Omarchy ag taispeáint omarchy.org](images/browsers-chrome.webp)

Osclaíonn Chrome díreach chuig fuinneog brabhsálaí: níl aon scáileán fáilte ná leid síniú isteach ann, ní sheoltar staitisticí úsáide agus tuairiscí tuairteála chuig Google, agus tá na leideanna príobháideachais fógraíochta múchta. Is féidir leat síniú isteach i do chuntas Google ón gcnaipe próifíle fós aon uair a theastaíonn sioncronú uait.

Mura dtaitníonn Chrome leat, níl tú sáinnithe leis. Faoi _Install > Browser_ i roghchlár Omarchy gheobhaidh tú [Chromium](https://www.chromium.org/) (an leagan simplí foinse oscailte a ndéantar Chrome as), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/), agus [Ladybird](https://ladybird.org/) (Edge ar mheaisíní x86 amháin). Roghnaigh ceann amháin agus suiteálfaidh Omarchy é, socróidh sé suas é le réamhshocruithe ciallmhara, agus cuirfidh sé do théama reatha i bhfeidhm air.

## Ceann a dhéanamh mar an réamhshocrú

Ní chuireann suiteáil brabhsálaí chun cinn é mar an réamhshocrú. Chun athrú, téigh chuig _Setup > Defaults > Browser_ agus roghnaigh ceann. Tá an réamhshocrú reatha marcáilte le tic, agus má roghnaíonn tú brabhsálaí nach bhfuil agat fós, suiteálfar é ar dtús.

Ón teirminéal is é:

```bash
omarchy default browser firefox
```

Rith é gan argóint ar bith agus inseoidh sé duit an réamhshocrú reatha. Socraíonn sé seo an réamhshocrú don chóras ar fad, mar sin ní heochracha te Omarchy amháin a leanann é. Téann aon rud a osclaíonn nasc, ó aip comhrá go hordú teirminéil, chuig an mbrabhsálaí a roghnaigh tú.

## Copy URL agus Download Video

Tagann trí shíneadh Omarchy leis na brabhsálaithe de theaghlach Chromium (Chromium féin, Chrome, Edge, Brave, agus Brave Origin): dhá cheann a shíneann amach ón mbrabhsálaí agus isteach sa chuid eile de do chóras, agus ceann a chuireann slacht ar WhatsApp.

Cuireann **Copy URL** seoladh an chluaisín reatha ar do ghearrtchlár le `Alt + Shift + L`. Tá sé sin níos tapúla ná cliceáil isteach sa bharra seoltaí agus cóipeáil, agus toisc go dtéann sé trí ghearrtchlár an chórais seachas gearrtchlár an bhrabhsálaí, faigheann tú fógra Omarchy á dheimhniú agus bíonn an URL ar fáil láithreach i [stair an ghearrtchláir](11-unified-clipboard-history.md) agus i ngach aip eile. Tá cnaipe ar an mbarra uirlisí ann freisin, más fearr leat cliceáil.

Glacann **Download Video** an físeán atá á sheinm ar an leathanach a bhfuil tú ag breathnú air le `Alt + Shift + D`. Tugann sé an URL chuig [yt-dlp](https://github.com/yt-dlp/yt-dlp), mar sin oibríonn sé ar i bhfad níos mó ná YouTube, agus tuirlingíonn an íoslódáil in `~/Videos`. Leanann fógra an íoslódáil lena hainm agus lena mhéid, agus seinneann sé an físeán nuair a chliceálann tú air ag an deireadh. Má theipeann ar an íoslódáil, deir sé cén fáth agus tairgeann sé triail eile a bhaint as. Socraigh `OMARCHY_YTDLP_DIR` más fearr leat go rachadh na comhaid go dtí áit éigin eile. Féach an [FAQ](51-faq.md) le fáil amach cá gcuirtear athróga timpeallachta.

Labhraíonn an dá shíneadh le Omarchy trí chúntóir beag a shuiteáiltear duit in éineacht leis an mbrabhsálaí. Sin é an píosa a ligeann d'fhíseán leathanach gréasáin críochnú i do eolaire baile agus d'URL críochnú i stair do ghearrtchláir, rud nach féidir le síneadh gnáth a dhéanamh leis féin.

Déanann **WhatsApp Slim** WhatsApp Web a leanúint téama do chórais agus claoíonn sé a liosta comhrá nuair a bhíonn an fhuinneog cúng.

Ní bhaineann siad seo ach le teaghlach Chromium. Ní fhaigheann Firefox agus Zen iad.

## Firefox agus Zen

Is teaghlach difriúil iad Firefox agus Zen, mar sin faigheann siad cóireáil difriúil: socraíonn Omarchy suas iad le réamhshocruithe ciallmhara agus athraíonn sé iad go mód dúchasach Wayland (is é Wayland an córas taispeána a ritheann Omarchy air), rud atá uait le haghaidh scálú codánach agus scrollú réidh ar an gceap tadhaill.

Ní fhaigheann siad na síntí Chromium thuas, agus níl siad téamaithe ag Omarchy, mar sin is fútsa na codanna sin den eispéireas a shocrú suas.

## Ladybird

Is brabhsálaí é Ladybird a scríobhadh ón tús, lena inneall féin seachas inneall Chromium nó Firefox. Tá sé fós in alfa, mar sin bí ag súil le suíomhanna nach n-oibríonn go fóill, agus suiteálann Omarchy é mar a thagann sé: gan síntí, gan téama, gan polasaithe. Níl fuinneog phríobháideach aige ach an oiread, mar sin osclaíonn `Super + Shift + Alt + B` é le próifíl shealadach a scriostar nuair a dhúnann tú é. Coinníonn [aipeanna gréasáin](19-web-apps.md) orthu ag rith in Chrome nó Chromium.

## Ceann a bhaint arís

Is féidir aon cheann de na brabhsálaithe seo, Chrome san áireamh, a bhaint arís faoi _Remove > Browser_. Téann naisc ansin chuig Chrome nó Chromium má tá an ceann eile fós suiteáilte.
