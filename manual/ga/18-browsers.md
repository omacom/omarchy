# Brabhsálaithe

Tagann Omarchy le [Google Chrome](https://www.google.com/chrome/) mar an brabhsálaí réamhshocraithe. Osclaíonn `Super + Shift + Return` (nó `Super + Shift + B`) é, agus osclaíonn `Super + Shift + Alt + B` fuinneog phríobháideach. Tá sé téamaithe chun meaitseáil leis an gcuid eile de do chóras, agus is é an rud a ritheann gach [aip gréasáin](19-web-apps.md) istigh ann.

![Google Chrome i dtéama Omarchy ag taispeáint omarchy.org](images/browsers-chrome.webp)

Osclaíonn Chrome díreach chuig fuinneog brabhsálaí: níl aon scáileán fáilte ná leid síniú isteach, ní sheoltar staitisticí úsáide ná tuairiscí tuairta chuig Google, agus tá na leideanna príobháideachais fógraíochta múchta. Is féidir leat síniú isteach i do chuntas Google fós ón gcnaipe próifíle aon uair is mian leat sioncronú.

Mura dtaitníonn Chrome leat, níl tú sáite leis. Faoi _Install > Browser_ i roghchlár Omarchy gheobhaidh tú [Chromium](https://www.chromium.org/) (an leagan glan foinse oscailte a ndéantar Chrome as), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/), agus [Ladybird](https://ladybird.org/) (Edge ar mheaisíní x86 amháin). Roghnaigh ceann agus suiteálann Omarchy é, socraíonn sé é le réamhshocruithe ciallmhara, agus cuireann sé do théama reatha i bhfeidhm air.

## Ceann acu a dhéanamh mar an réamhshocrú

Ní ardaíonn brabhsálaí a shuiteáil é. Chun aistriú, téigh chuig _Setup > Defaults > Browser_ agus roghnaigh ceann. Tá an réamhshocrú reatha marcáilte le seic, agus suiteálfar brabhsálaí nach bhfuil agat fós ar dtús má roghnaíonn tú é.

Ón teirminéal is é:

```bash
omarchy default browser firefox
```

Rith gan argóint é agus insíonn sé duit an réamhshocrú reatha. Socraíonn sé seo an réamhshocrú don chóras ar fad, mar sin ní hé cnaipí teo Omarchy amháin a leanann leis. Téann rud ar bith a osclaíonn nasc, ó aip comhrá go hordú teirminéil, chuig an mbrabhsálaí a roghnaigh tú.

## Cóipeáil URL agus Íoslódáil Físeán

Tagann trí shíneadh Omarchy leis na brabhsálaithe den teaghlach Chromium (Chromium féin, Chrome, Edge, Brave, agus Brave Origin): dhá cheann a shíneann amach as an mbrabhsálaí agus isteach sa chuid eile de do chóras, agus ceann a chuireann slacht ar WhatsApp.

Cuireann **Copy URL** seoladh an táb reatha ar do ghearrthaisce le `Alt + Shift + L`. Tá sé sin níos tapúla ná cliceáil isteach sa bharra seoltaí agus cóipeáil, agus toisc go dtéann sé tríd an ngearrthaisce chórais seachas gearrthaisce an bhrabhsálaí, faigheann tú fógra Omarchy á dheimhniú agus bíonn an URL ar fáil láithreach i [stair na gearrthaisce](11-unified-clipboard-history.md) agus i ngach aip eile. Tá cnaipe ar an mbarra uirlisí freisin, más fearr leat cliceáil.

Faigheann **Download Video** an físeán atá á sheinm ar an leathanach a bhfuil tú ag féachaint air le `Alt + Shift + D`. Tugann sé an URL do [yt-dlp](https://github.com/yt-dlp/yt-dlp), mar sin oibríonn sé ar i bhfad níos mó ná YouTube, agus tuirlingíonn an íoslódáil i `~/Videos`. Taispeántar an dul chun cinn sa taispeáint ar an scáileán céanna a úsáideann an fhuaim agus an ghile, ag nuashonrú ar an láthair seachas fógraí a chruachadh suas. Socraigh `OMARCHY_YTDLP_DIR` más fearr leat go rachadh na comhaid go dtí áit éigin eile. Féach na [Ceisteanna Coitianta](51-faq.md) chun a fháil amach cá gcuirfear athróga timpeallachta.

Labhraíonn an dá shíneadh le Omarchy trí chúntóir beag a shuiteáiltear duit in éineacht leis an mbrabhsálaí. Sin an píosa a ligeann d'fhíseán leathanaigh gréasáin críochnú i do eolaire baile agus do URL críochnú i stair do ghearrthaisce, rud nach féidir le síneadh gnáth a dhéanamh leis féin.

Déanann **WhatsApp Slim** WhatsApp Web a chur ag leanúint téama do chórais agus cuireann sé a liosta comhráite i gcruth dlúth nuair a bhíonn an fhuinneog cúng.

Níl siad seo ar fáil ach amháin don teaghlach Chromium. Ní fhaigheann Firefox agus Zen iad.

## Firefox agus Zen

Is teaghlach difriúil iad Firefox agus Zen, mar sin faigheann siad cóireáil difriúil: socraíonn Omarchy iad le réamhshocruithe ciallmhara agus athraíonn sé iad go mód dúchasach Wayland (is é Wayland an córas taispeána a ritheann Omarchy air), rud a theastaíonn uait le haghaidh scálú codánach agus scrollú réidh ar an gceap tadhaill.

Ní fhaigheann siad na síntí Chromium thuas, agus ní théamaíonn Omarchy iad, mar sin is leatsa na codanna sin den eispéireas a shocrú.

## Ladybird

Is brabhsálaí é Ladybird a scríobhadh ón tús, lena inneall féin seachas inneall Chromium nó Firefox. Tá sé fós in alfa, mar sin bí ag súil le suíomhanna nach n-oibríonn go fóill, agus suiteálann Omarchy é mar a thagann sé: gan síntí, gan téama, gan polasaithe. Níl fuinneog phríobháideach aige ach oiread, mar sin osclaíonn `Super + Shift + Alt + B` é le próifíl shealadach a scriostar nuair a dhúnann tú é. Coinníonn [aipeanna gréasáin](19-web-apps.md) orthu ag rith i Chrome nó Chromium.

## Ceann a bhaint arís

Is féidir aon cheann de na brabhsálaithe seo, Chrome san áireamh, a bhaint arís faoi _Remove > Browser_. Téann naisc ansin chuig Chrome nó Chromium má tá an ceann eile suiteáilte fós.
