# Urambazaji

Kila kitu katika Omarchy hufanyika kupitia kibodi — _KILA KITU!_ Mfumo unapoanza kwa mara ya kwanza, kihalisi huwezi kufanya chochote kwa kipanya pekee. Lakini unaweza kubonyeza `Super + Space` ili kufunua Menyu ya Omarchy na kuanzia hapa unaweza kufanya karibu kila kitu.

Lakini menyu ya Omarchy hata haikukusudiwa kuwa njia kuu ya kuendesha mfumo kwa sehemu kubwa ya muda. Tunaweza kuwa wepesi zaidi kuliko hivyo! Programu zote muhimu zaidi zimefungwa moja kwa moja kwenye vitufe vya haraka vya kibinafsi. Unaanzisha terminal kwa `Super + Return` na kivinjari kwa `Super + Shift + Return`. Jaribu kufanya moja baada ya nyingine, na utaona uchawi wa upangaji wa madirisha kama vigae wa Hyprland ukifanya kazi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Unaweza kisha kubonyeza `Super + J` ili kuziweka moja juu ya nyingine badala ya kando kwa kando:

 ![navigation-stacked](images/navigation-stacked.webp)

Bonyeza `Super + J` tena ili kuzirudisha kwenye nafasi zao za kando kwa kando. Kisha jaribu `Super + Shift + Arrow Right` ukiwa kwenye kivinjari ili kubadilishana madirisha.

Sasa jaribu `Super + Shift + T` ili kuanzisha Activity monitor. Hiyo itaonekana kama dirisha linaloelea, lenye upau wa kichwa wa kulivuta na vitufe vya kupunguza, kukuza, kupanga kama kigae, na kulifunga. Kila dirisha linaloelea huupata, popote lilipo. Unaweza kulipanga kama kigae ukitumia kitufe chake cha kupanga kama kigae au `Super + T` (na bonyeza hiyo tena ili kulifanya lielee tena, kwa kuwa dirisha lililopangwa kama kigae halina upau wa kichwa). Sasa bonyeza `Super + Shift + F` ili kufungua kidhibiti cha faili. Utakuwa na mpangilio safi wa njia nne:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Unarambaza kati ya dirisha unalotaka liwe linalofanya kazi kwa `Super + Arrow`. Hii itabadilisha lengo na kuhamisha kishale hadi katikati ya programu mpya. Ukingoni mwa skrini, inaendelea hadi kwenye monitor iliyo upande huo.

Ukibonyeza `Super + Shift + 2`, utahamisha programu iliyolengwa sasa hadi kwenye nafasi ya kazi ya pili. `Super + Shift + 1` huirudisha. (Na `Super + Shift + Alt + 2` itahamisha programu iliyolengwa sasa hadi kwenye nafasi ya kazi ya pili bila kubadilisha kwenda kwayo).

Ukiwa na monitor zaidi ya moja, kila monitor ina nafasi zake za kazi 1 hadi 10. `Super + 2` huenda kwenye nafasi ya pili ya kazi ya monitor uliyopo, na upau wa juu wa kila monitor huonyesha nafasi zake za kazi na ile inayoonyesha. `Super + Tab` huzunguka kupitia nafasi za kazi kwenye monitor uliyopo. `Super + Shift + Ctrl + Arrows` huhamisha dirisha ulilopo hadi kwenye monitor iliyo upande huo, hadi kwenye nafasi ya kazi inayoonyesha, na `Super + Shift + Alt + Arrows` huhamisha nafasi ya kazi uliyopo hadi kwenye monitor iliyo upande huo, ambapo huchukua namba ile ile ikiwa iko wazi. Monitor huhifadhi nafasi zake za kazi unapoichomoa: huungana na za skrini nyingine, zikiwa na namba baada ya zile ilizonazo tayari, na hurudi chini ya namba zao za zamani monitor inaporejea.

Ukishikilia `Super` na kutumia kipanya kubofya dirisha, utaweza kupanga upya mahali lilipoketi. Ukishikilia `Super` na kutumia kitufe cha kulia kwenye kipanya, unaweza kubadilisha ukubwa wa dirisha kwa uhuru.

Unafunga dirisha kwa `Super + W` au `Super + Q` (na kufunga madirisha yote kwa `Ctrl + Alt + Delete`).

Unaweza pia kwenda skrini nzima kwa `Super + F` au hata upana kamili tu (huku ukiweka upau wa juu) kwa `Super + Alt + F` au skrini nzima ndani ya dirisha kwa `Super + Ctrl + F` (nzuri kwa YouTube!).

### Mpangilio wa dwindle dhidi ya scrolling

Mpangilio chaguomsingi wa Omarchy unaitwa dwindle. Huweka madirisha yote unayofungua kwenye nafasi moja ya kazi yaonekane wakati wote, hata ikiwa inabidi kuyapunguza.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Lakini unaweza pia kuchagua kugeuza nafasi ya kazi kuwa mpangilio wa scrolling ambapo madirisha yamepangwa kando kwa kando, zaidi ya ukingo unaoonekana wa onyesho. Au unaweza kuifanya ielee, ambapo madirisha huingiliana kwa uhuru na unayaweka mwenyewe.

Kubonyeza `Super + L` hugeuza nafasi moja ya kazi kuwa inayoelea, kuibonyeza tena hugeuza kuwa scrolling, na kubonyeza kwa mara ya tatu huirudisha kuwa dwindle. `Super + Alt + L` hupitia hivyo kwa mwelekeo mwingine. Dirisha linaloelea vyovyote vile — lile ulilotoa kwa `Super + T`, au programu ambayo kila mara hufunguka ikielea — hubaki likielea wakati nafasi ya kazi inaporejea kwenye upangaji wa vigae. Upau wa juu huweka alama kwenye nafasi ya kazi uliyopo kwa mpangilio wake: mraba kwa dwindle, pembetatu kwa floating, na duara kwa scrolling. Kubofya alama hiyo pia huzungusha mpangilio, na vivyo hivyo kitufe cha onyesho kwenye laptop zilizo nacho.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Uchaguzi ni kwa kila nafasi ya kazi, na hukaa. Hivyo unaweza kuweka nafasi ya kazi 1 kwenye dwindle kwa kuvinjari na nafasi ya kazi 2 kwenye scrolling kwa code, na zitarudi hivyo baada ya kuwasha upya.

Ukitaka kutumia mpangilio wa scrolling kama chaguomsingi, unaweza kuweka hiyo katika `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Nafasi za kazi zinazoelea

Nafasi ya kazi inayoelea hufanya kazi kama desktop ya kawaida: madirisha huingiliana, na unayahamisha na kuyabadilisha ukubwa mwenyewe. Kila dirisha hupata upau wa kichwa katika rangi za mandhari yako, wenye vitufe vya kupunguza, kukuza, kupanga kama kigae, na kufunga. `Super + M` hupunguza pia dirisha lililolengwa. Dirisha lililopunguzwa husubiri kwenye dock; bofya programu yake ili kulirudisha. Bofya dirisha ili kulileta mbele. Libadilishe ukubwa kutoka ukingo au pembe yoyote. Bofya mara mbili upau wa kichwa ili kukuza dirisha huku ukiweka upau wa juu uonekane, na tena ili kupata ukubwa wake wa zamani. Chrome na vivinjari vingine vinavyotegemea Chromium, Disks na Document Viewer huruka upau wa kichwa na kutumia kichwa chao wenyewe badala yake; `Super + Alt + F` huzikuza, na `Super + M` huzipunguza.

Kila nafasi ya kazi ina dock, yenye programu zako ulizobandika, kila kitu kinachoendeshwa, na gridi ya kila programu nyuma ya kitufe cha programu, ambayo `Super + Alt + Space` na _Apps_ katika menyu ya Omarchy pia hufungua. Bofya kulia programu kwenye gridi, au bonyeza `Delete`, ili kuiondoa. Bofya programu ili kuifungua, au kuleta dirisha lake mbele; bofya tena ili kuzunguka kupitia madirisha yake. Files hurudisha tu dirisha kutoka nafasi ya kazi uliyopo na vinginevyo hufungua jipya, na Terminal na Agent kila mara huanzisha nyingine, ingawa dirisha lililopunguzwa hurudi kwanza. Kubofya katikati hufungua dirisha jipya. Vuta ikoni kando ya dock ili kuihamisha; kuvuta programu inayoendeshwa kati ya nyingine huiweka pale. Bofya kulia ili kuweka programu kwenye dock, kuitoa, au kuifunga. Dock hubaki nje wakati nafasi ya kazi iko tupu, na mara tu nafasi ya kazi inapokuwa na dirisha hufichika hadi kishale kifike ukingoni mwake. Dirisha la skrini nzima huificha kabisa. Vuta kitufe cha programu kuelekea ukingo mwingine wa skrini ili kuhamisha dock huko. Ibofye kulia kwa _Position_, ili kuchagua ukingo, _Layout_, ili kuweka mpangilio chaguomsingi kama _Appearance > Workspace Layout_ inavyofanya, na _Visibility_, ili kuweka dock iwepo daima, kufanya programu ya kwanza kuificha, au kuiweka imefichika daima. `omarchy dock visibility always` huweka hiyo kutoka kwenye terminal. Ikoni husimama tupu kwenye nafasi ya kazi tupu, na kwenye rafu yenye kioo inayotia ukungu chochote kilicho nyuma yake mara tu nafasi ya kazi inapokuwa na dirisha; _Background_ katika menyu ile ile huziweka _Glassy_ au _Clear_ daima badala yake, kama _Appearance > Dock > Dock Background_ na `omarchy dock background glassy` zinavyofanya. Nafasi pia iko chini ya _Appearance > Dock > Dock Position_, na `omarchy dock position left` huiweka kutoka kwenye terminal. Programu unazoziweka kwenye dock zimefifia wakati haziendeshwi. Ili kuzima dock, tumia _Appearance > Dock > Dock Visibility > Disable Dock_ au `omarchy dock visibility off`.

Nafasi mpya za kazi, na yoyote ambayo hujaipa mpangilio wake mwenyewe kwa `Super + L`, hutumia mpangilio chaguomsingi. Kubadilisha chaguomsingi huweka upya kila nafasi ya kazi isiyo na madirisha kwake, wakati ile yenye madirisha juu yake huhifadhi mpangilio ilionao. Dirisha lililopunguzwa hadi kwenye dock bado huhesabika kama dirisha kwenye nafasi ya kazi iliyoiacha. Iichague chini ya _Appearance > Workspace Layout_: Tiling, Floating, au Scrolling. `omarchy hyprland workspace layout default scrolling` huiweka kutoka kwenye terminal.

### Kupanga madirisha katika vikundi

Madirisha yanaweza kupangwa katika vikundi ukitumia `Super + G`. Mara tu unapokuwa kwenye kikundi, kila dirisha unaloanzisha wakati hicho kinafanya kazi litakuwa la kikundi. Unaweza kuhama kati ya madirisha haya yaliyopangwa katika vikundi ukitumia `Super + Ctrl + Arrow Left/Right` au `Super + Alt + 1/2/3/4` ili kwenda moja kwa moja kwenye madirisha yaliyopangwa katika vikundi kwa mpangilio.

Unaweza kuhamisha dirisha kutoka kwenye kikundi kwa `Super + Alt + G` au kuvunja kikundi chote kwa kubonyeza `Super + G` tena. Hatimaye, unaweza kuhamisha madirisha yaliyo nje ya kikundi ndani yake kwa `Super + Alt + Arrows`.

### Kutoa madirisha nje

Unaweza kutoa dirisha nje ya mgao wake wa nafasi ya kazi kwa `Super + O`. Hiyo italibandika kama dirisha linaloelea linalokufuata kwenye nafasi yoyote ya kazi unayokwenda. Nzuri sana kwa vicheza video na vingine kama hivyo.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Nafasi ya kazi ya scratchpad

Kuna nafasi maalum ya kazi ya scratchpad yenye ukubwa kamili inayojiweka juu ya nafasi yoyote ya kazi uliyopo sasa. Unafikia kilicho juu yake ukitumia `Super + S`, na unaweka madirisha huko ukitumia `Super + Alt + S`.

Inafanya kazi vizuri kwa vidhibiti au terminal unayotaka kuingiliana nayo haraka bila kuondoka kwenye nafasi ya sasa ya kazi.

### Console ya Quake

Hatimaye, kuna console ya Quake yenye nusu urefu inayoshuka juu ya nafasi yoyote ya kazi uliyopo sasa. Ibadilishe kwa `Super + the key above Tab` (grave kwenye mipangilio ya US), na uweke dirisha huko ukitumia `Super + Shift + the key above Tab`.

Mara ya kwanza inapofunguka, huanzisha agent wako chaguomsingi, au hukuomba kuchagua mmoja ikiwa bado hujachagua. Wakati console inashikilia dirisha moja, hushuka kama paneli iliyowekwa katikati badala ya kutandaa skrini. Weka programu ya pili juu yake na inarudi kwenye upana kamili, ili hizo mbili ziwe na nafasi ya kuketi kando kwa kando.

Ili kuhamisha dirisha kutoka kwenye scratchpad au console, litume moja kwa moja hadi nafasi nyingine ya kazi kwa kitu kama `Super + Shift + 1`.

### Inachukua kuzoea kidogo!

Inachukua muda kidogo kuzoea kurambaza desktop yako hivi, lakini mara tu unapofanya hivyo, itakuwa ngumu kurudi kwenye uzoefu wa desktop wa kawaida unaoendeshwa na kipanya!
