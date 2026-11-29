# Urambazaji

Kila kitu katika Omarchy hufanyika kupitia kibodi — _KILA KITU!_ Mfumo unapoanza kwa mara ya kwanza, kihalisi huwezi kufanya chochote kwa kipanya pekee. Lakini unaweza kubonyeza `Super + Space` ili kufunua Menyu ya Omarchy na kutoka hapa unaweza kufanya takriban kila kitu.

Lakini menyu ya Omarchy hata haijakusudiwa kuwa njia kuu ya kuendesha mfumo mara nyingi. Tunaweza kuwa wepesi zaidi ya hivyo! Programu zote muhimu zaidi zimefungwa moja kwa moja kwenye vitufe vya mkato vya kibinafsi. Unaanzisha terminal kwa `Super + Return` na kivinjari kwa `Super + Shift + Return`. Jaribu kufanya moja baada ya nyingine, na utaona uchawi wa upigaji vigae wa Hyprland ukifanya kazi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Kisha unaweza kubonyeza `Super + J` ili kuzipanga moja juu ya nyingine badala ya kando kwa kando:

 ![navigation-stacked](images/navigation-stacked.webp)

Bonyeza `Super + J` tena ili kuzirudisha katika nafasi zao za kando kwa kando. Kisha jaribu `Super + Shift + Arrow Right` ukiwa kwenye kivinjari ili kubadilishana madirisha.

Sasa jaribu `Super + Shift + T` ili kuanzisha kifuatiliaji cha Activity. Hicho kitaonekana kama dirisha linaloelea, lenye mwambaa wa kichwa wa kuliburuta na vitufe vya kulipunguza, kulikuza, na kulifunga. Kila dirisha linaloelea hupata mmoja, popote lilipo. Unaweza kulipanga kwa vigae kwa kutumia `Super + T` (na bonyeza hiyo tena ili kulifanya lielee tena). Sasa bonyeza `Super + Shift + F` ili kufungua kidhibiti cha faili. Utakuwa na mpangilio nadhifu wa njia nne:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Unasogea kati ya dirisha unalotaka liwe amilifu kwa `Super + Arrow`. Hii itabadilisha lengo na kusogeza kishale hadi katikati ya programu mpya. Ukingoni mwa skrini, inaendelea hadi kwenye monita iliyo upande huo.

Ukibonyeza `Super + Shift + 2`, utasogeza programu iliyolengwa sasa hadi kwenye nafasi ya kazi ya pili. `Super + Shift + 1` huirudisha. (Na `Super + Shift + Alt + 2` itasogeza programu iliyolengwa sasa hadi kwenye nafasi ya kazi ya pili bila kubadili kwenda kwake).

Ukiwa na monita zaidi ya moja, kila monita ina nafasi zake za kazi 1 hadi 10. `Super + 2` huenda kwenye nafasi ya kazi ya pili ya monita uliyo nayo, na mwambaa wa juu wa kila monita huonyesha nafasi zake za kazi na ile inayoonyesha. `Super + Tab` huzunguka kupitia nafasi za kazi kwenye monita uliyo nayo. `Super + Shift + Ctrl + Arrows` husogeza dirisha ulilo nalo hadi kwenye monita iliyo uelekeo huo, hadi kwenye nafasi ya kazi inayoonyesha, na `Super + Shift + Alt + Arrows` husogeza nafasi ya kazi uliyo nayo hadi kwenye monita iliyo uelekeo huo, ambapo huchukua namba ile ile ikiwa iko wazi. Monita huhifadhi nafasi zake za kazi unapoichomoa: huungana na za skrini nyingine, zikipewa namba baada ya zile ilizo nazo tayari, na hurudi chini ya namba zao za zamani monita inapourudi.

Ukiwa umeshikilia `Super` na kutumia kipanya kubofya dirisha, utaweza kupanga upya mahali linapokaa. Ukishikilia `Super` na kutumia kitufe cha kulia cha kipanya, unaweza kubadilisha ukubwa wa dirisha kwa uhuru.

Unafunga dirisha kwa `Super + W` au `Super + Q` (na kufunga madirisha yote kwa `Ctrl + Alt + Delete`).

Unaweza pia kwenda skrini nzima kwa `Super + F` au hata upana kamili tu (ukiubakiza mwambaa wa juu) kwa `Super + Alt + F` au skrini nzima ndani ya dirisha kwa `Super + Ctrl + F` (nzuri kwa YouTube!).

### Mpangilio wa dwindle dhidi ya scrolling

Mpangilio chaguomsingi wa Omarchy unaitwa dwindle. Huweka madirisha yote unayofungua kwenye nafasi moja ya kazi yaonekane wakati wote, hata ikiwa inabidi kuyapunguza ukubwa.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Lakini unaweza pia kuchagua kugeuza nafasi ya kazi kuwa mpangilio wa scrolling ambapo madirisha yamepangwa kando kwa kando, kupita ukingo unaoonekana wa onyesho. Au unaweza kuifanya ielee, ambapo madirisha huingiliana kwa uhuru na unayaweka mwenyewe.

Kubonyeza `Super + L` hugeuza nafasi moja ya kazi ielee, kuibonyeza tena huigeuza kuwa scrolling, na kubonyeza mara ya tatu huirudisha kwenye dwindle. `Super + Alt + L` hupitia humo kwa uelekeo mwingine. Dirisha linaloelea hata hivyo — lile ulilotoa kwa `Super + T`, au programu ambayo kila mara hufunguka ikielea — hubaki likielea nafasi ya kazi inapourudi kwenye upigaji vigae. Mwambaa wa juu huweka alama kwenye nafasi ya kazi uliyo nayo kwa mpangilio wake: mraba kwa dwindle, pembetatu kwa kuelea, na duara kwa scrolling. Kubofya alama hiyo pia huzungusha mpangilio, na vivyo hivyo kitufe cha onyesho kwenye laptop zilizo nacho hufanya.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Chaguo ni kwa kila nafasi ya kazi, na hubaki. Kwa hivyo unaweza kuweka nafasi ya kazi 1 kwenye dwindle kwa kuvinjari na nafasi ya kazi 2 kwenye scrolling kwa msimbo, na zitarudi hivyo baada ya kuwasha upya.

Ukitaka kutumia mpangilio wa scrolling kama chaguomsingi, unaweza kuuweka katika `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Nafasi za kazi zinazoelea

Nafasi ya kazi inayoelea hufanya kazi kama eneo-kazi la kitamaduni: madirisha huingiliana, na unayasogeza na kuyabadilisha ukubwa mwenyewe. Kila dirisha hupata mwambaa wa kichwa katika rangi za mandhari yako, wenye vitufe vya kupunguza, kukuza, na kufunga. `Super + M` pia hupunguza dirisha lililolengwa. Dirisha lililopunguzwa husubiri kwenye doki; bofya programu yake ili kulirudisha. Bofya dirisha ili kulileta mbele. Libadilishe ukubwa kutoka ukingo au kona yoyote. Bofya mara mbili mwambaa wa kichwa ili kukuza dirisha huku ukiubakiza mwambaa wa juu uonekane, na tena ili kupata ukubwa wake wa zamani. Chrome na vivinjari vingine vinavyotegemea Chromium, Disks na Document Viewer huruka mwambaa wa kichwa na kutumia kichwa chao wenyewe badala yake; `Super + Alt + F` huzikuza, na `Super + M` huzipunguza.

Kila nafasi ya kazi ina doki, yenye programu zako zilizobandikwa, kila kitu kinachoendeshwa, na gridi ya kila programu nyuma ya kitufe cha programu, ambacho `Super + Alt + Space` na _Apps_ katika menyu ya Omarchy pia hufungua. Bofya kulia programu kwenye gridi, au bonyeza `Delete`, ili kuiondoa. Bofya programu ili kuifungua, au kuleta dirisha lake mbele; bofya tena ili kuzunguka kupitia madirisha yake. Files hurudisha tu dirisha kutoka nafasi ya kazi uliyo nayo na vinginevyo hufungua jipya, na Terminal na Agent kila mara huanzisha nyingine, ingawa dirisha lililopunguzwa hurudi kwanza. Bofya kwa kitufe cha kati hufungua dirisha jipya. Buruta aikoni kando ya doki ili kuisogeza; kuburuta programu inayoendeshwa kati ya nyingine huiweka hapo. Bofya kulia ili kuweka programu kwenye doki, kuitoa, au kuifunga. Doki hubaki nje nafasi ya kazi ikiwa tupu, na nafasi ya kazi inapokuwa na dirisha hufichika hadi kishale kifike ukingoni mwake. Dirisha la skrini nzima huificha kabisa. Buruta kitufe cha programu kuelekea ukingo mwingine wa skrini ili kusogeza doki huko. Bofya kulia kwa _Position_, kuchagua ukingo, _Layout_, kuweka mpangilio chaguomsingi kama _Appearance > Workspace Layout_ inavyofanya, na _Visibility_, kuweka doki iwepo kila mara, kufanya programu ya kwanza iifiche, au kuiweka imefichika kila mara. `omarchy dock visibility always` huweka hiyo kutoka kwenye terminal. Nafasi pia iko chini ya _Appearance > Dock > Dock Position_, na `omarchy dock position left` huiweka kutoka kwenye terminal. Programu unazoweka kwenye doki hufifia zikiwa haziendeshwi. Ili kuweka doki kwenye nafasi za kazi zinazoelea tu, tumia _Appearance > Dock > Dock Only on Floating_ au `omarchy dock tiling off`.

Nafasi mpya za kazi, na yoyote ambayo hujaipa mpangilio wake yenyewe kwa `Super + L`, hutumia mpangilio chaguomsingi. Kubadilisha chaguomsingi huweka upya kila nafasi ya kazi isiyo na madirisha kwake, ilhali yenye madirisha juu yake hubakiza mpangilio ilio nao. Dirisha lililopunguzwa hadi kwenye doki bado huhesabika kama dirisha kwenye nafasi ya kazi iliyoliacha. Lichague chini ya _Appearance > Workspace Layout_: Tiling, Floating, au Scrolling. `omarchy hyprland workspace layout default scrolling` huliweka kutoka kwenye terminal.

### Kupanga madirisha katika vikundi

Madirisha yanaweza kupangwa katika vikundi kwa kutumia `Super + G`. Ukishaingia kwenye kikundi, kila dirisha unaloanzisha hilo likiwa amilifu litakuwa la kikundi. Unaweza kusogea kati ya madirisha haya yaliyopangwa katika vikundi kwa kutumia `Super + Ctrl + Arrow Left/Right` au `Super + Alt + 1/2/3/4` ili kwenda moja kwa moja kwenye madirisha yaliyopangwa kwa mpangilio.

Unaweza kusogeza dirisha kutoka kwenye kikundi kwa `Super + Alt + G` au kuvunja kikundi chote kwa kubonyeza `Super + G` tena. Mwishowe, unaweza kusogeza madirisha yaliyo nje ya kikundi ndani yake kwa `Super + Alt + Arrows`.

### Kutoa madirisha

Unaweza kutoa dirisha kutoka kwenye mgawanyo wake wa nafasi ya kazi kwa `Super + O`. Hiyo italibandika kama dirisha linaloelea linalokufuata kwenye nafasi yoyote ya kazi unayoenda. Nzuri kwa vicheza video na vingine kama hivyo.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Nafasi ya kazi ya scratchpad

Kuna nafasi maalum ya kazi ya scratchpad ya ukubwa kamili ambayo hufunika nafasi yoyote ya kazi uliyo nayo sasa. Unafikia kilicho juu yake kwa kutumia `Super + S`, na unaweka madirisha huko kwa kutumia `Super + Alt + S`.

Inafanya kazi vizuri kwa vidhibiti au terminal unayotaka kuingiliana nayo haraka bila kuondoka kwenye nafasi ya kazi ya sasa.

### Konsoli ya Quake

Mwishowe, kuna konsoli ya Quake ya nusu urefu ambayo hushuka juu ya nafasi yoyote ya kazi uliyo nayo sasa. Ibadilishe kwa `Super + the key above Tab` (grave kwenye mipangilio ya US), na uweke dirisha huko kwa kutumia `Super + Shift + the key above Tab`.

Mara ya kwanza inapofunguka, huanzisha agent wako chaguomsingi, au hukuomba uchague mmoja ikiwa bado hujachagua. Konsoli ikiwa na dirisha moja, hushuka kama paneli iliyowekwa katikati badala ya kutandaa skrini. Weka programu ya pili juu yake na inarudi kwenye upana kamili, ili hizi mbili ziwe na nafasi ya kukaa kando kwa kando.

Ili kusogeza dirisha kutoka kwenye scratchpad au konsoli, lipeleke moja kwa moja kwenye nafasi nyingine ya kazi kwa kitu kama `Super + Shift + 1`.

### Inahitaji kuzoea kidogo!

Inachukua muda kidogo kuzoea kusogea kwenye eneo-kazi lako hivi, lakini ukishazoea, itakuwa vigumu kurudi kwenye uzoefu wa kitamaduni wa eneo-kazi linaloendeshwa kwa kipanya!
