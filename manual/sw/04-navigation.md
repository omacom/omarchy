# Urambazaji

Kila kitu katika Omarchy hutokea kupitia kibodi — _KILA KITU!_ Mfumo unapoanza kwa mara ya kwanza, kihalisi huwezi kufanya chochote kwa kipanya pekee. Lakini unaweza kubonyeza `Super + Space` ili kufichua Menyu ya Omarchy na kuanzia hapa unaweza kufanya karibu kila kitu.

Lakini menyu ya Omarchy hata haijakusudiwa kuwa njia kuu ya kuendesha mfumo kwa sehemu kubwa ya muda. Tunaweza kuwa haraka zaidi kuliko hivyo! Programu zote muhimu zaidi zimeunganishwa moja kwa moja na hotkey za binafsi. Unaanzisha terminal kwa `Super + Return` na kivinjari kwa `Super + Shift + Return`. Jaribu kufanya moja baada ya nyingine, na utaona uchawi wa upangaji vigae wa Hyprland ukifanya kazi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Kisha unaweza kubonyeza `Super + J` ili kuziweka moja juu ya nyingine badala ya kando kwa kando:

 ![navigation-stacked](images/navigation-stacked.webp)

Bonyeza `Super + J` tena ili kuzirudisha kwenye nafasi zao za kando kwa kando. Kisha jaribu `Super + Shift + Arrow Right` ukiwa kwenye kivinjari ili kubadilishana madirisha.

Sasa jaribu `Super + Shift + T` ili kuanzisha Activity monitor. Hiyo itaonekana kama dirisha linaloelea, lenye upau wa kichwa wa kuliburuta na vitufe vya kulipunguza, kulikuza, kulipanga kwa vigae, na kulifunga. Kila dirisha linaloelea hupata mmoja, popote lilipo. Unaweza kulipanga kwa vigae kwa kutumia kitufe chake cha vigae au `Super + T` (na kubonyeza hiyo tena ili kulifanya lielee tena, kwa kuwa dirisha lililopangwa kwa vigae halina upau wa kichwa). Sasa bonyeza `Super + Shift + F` ili kufungua kidhibiti faili. Utakuwa na mpangilio nadhifu wa njia nne:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Unasogea kati ya dirisha unalotaka liwe linalofanya kazi kwa `Super + Arrow`. Hii itabadilisha fokasi na kusogeza kielekezi katikati ya programu mpya. Kwenye ukingo wa skrini, huendelea hadi kwenye monita iliyo upande huo.

Ukibonyeza `Super + Shift + 2`, utasogeza programu iliyolengwa sasa hadi kwenye nafasi ya pili ya kazi. `Super + Shift + 1` huirudisha. (Na `Super + Shift + Alt + 2` itasogeza programu iliyolengwa sasa hadi kwenye nafasi ya pili ya kazi bila kubadilisha kwenda kwake).

Ikiwa na monita zaidi ya moja, kila monita ina nafasi zake za kazi 1 hadi 10. `Super + 2` huenda kwenye nafasi ya pili ya kazi ya monita uliyopo, na upau wa juu wa kila monita huonyesha nafasi zake za kazi na ile inayoonyesha. `Super + Tab` huzunguka kupitia nafasi za kazi kwenye monita uliyopo. `Super + Shift + Ctrl + Arrows` husogeza dirisha ulilopo hadi kwenye monita katika mwelekeo huo, hadi kwenye nafasi ya kazi inayoonyesha, na `Super + Shift + Alt + Arrows` husogeza nafasi ya kazi uliyopo hadi kwenye monita katika mwelekeo huo, ambapo huchukua nambari ile ile ikiwa iko wazi. Monita huhifadhi nafasi zake za kazi unapoichomoa: huungana na za skrini nyingine, zikiwa na nambari baada ya zile ilizonazo tayari, na hurudi chini ya nambari zake za zamani monita inapourudi.

Ukishikilia `Super` na kutumia kipanya kubofya dirisha, utaweza kupanga upya mahali linapokaa. Ukishikilia `Super` na kutumia kitufe cha kulia kwenye kipanya, unaweza kupima ukubwa wa dirisha kwa uhuru.

Unafunga dirisha kwa `Super + W` au `Super + Q` (na kufunga madirisha yote kwa `Ctrl + Alt + Delete`).

Pia unaweza kwenda skrini nzima kwa `Super + F` au hata upana kamili tu (ukiweka upau wa juu) kwa `Super + Alt + F` au skrini nzima ndani ya dirisha kwa `Super + Ctrl + F` (nzuri kwa YouTube!).

### Dwindle dhidi ya mpangilio wa scrolling

Mpangilio chaguomsingi wa Omarchy unaitwa dwindle. Huweka madirisha yote unayofungua kwenye nafasi moja ya kazi yaonekane wakati wote, hata kama inabidi kuyapunguza ukubwa.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Lakini pia unaweza kuchagua kugeuza nafasi ya kazi kuwa mpangilio wa scrolling ambapo madirisha yamepangwa kando kwa kando, zaidi ya ukingo unaoonekana wa onyesho. Au unaweza kuifanya ielee, ambapo madirisha huingiliana kwa uhuru na unayaweka mwenyewe.

Kubonyeza `Super + L` hugeuza nafasi moja ya kazi ielee, kuibonyeza tena huigeuza kuwa scrolling, na kubonyeza mara ya tatu huirudisha kwenye dwindle. `Super + Alt + L` hupitia hivyo kwa upande wa pili. Dirisha linaloelea hata hivyo — lile ulilolitoa kwa `Super + T`, au programu ambayo kila mara hufunguka ikielea — huendelea kuelea nafasi ya kazi inapourudi kwenye upangaji vigae. Upau wa juu huweka alama kwenye nafasi ya kazi uliyopo kwa mpangilio wake: mraba kwa dwindle, pembetatu kwa kuelea, na duara kwa scrolling. Kubofya alama hiyo pia huzungusha mpangilio, na vivyo hivyo kitufe cha onyesho kwenye laptop zilizo nacho hufanya.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Chaguo ni kwa kila nafasi ya kazi, na hubaki. Hivyo unaweza kuweka nafasi ya kazi 1 kwenye dwindle kwa kuvinjari na nafasi ya kazi 2 kwenye scrolling kwa msimbo, na zitarudi hivyo baada ya kuwasha upya.

Ikiwa unataka kutumia mpangilio wa scrolling kama chaguomsingi, unaweza kuweka hiyo katika `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Nafasi za kazi zinazoelea

Nafasi ya kazi inayoelea hufanya kazi kama desktop ya kitamaduni: madirisha huingiliana, na unayasogeza na kupima ukubwa mwenyewe. Kila dirisha hupata upau wa kichwa katika rangi za mandhari yako, wenye vitufe vya kupunguza, kukuza, kupanga kwa vigae, na kufunga. `Super + M` pia hupunguza dirisha lililolengwa. Dirisha lililopunguzwa husubiri katika dock; bofya programu yake ili kulirudisha. Bofya dirisha ili kulileta mbele. Lipime ukubwa upya kutoka kwenye ukingo au kona yoyote. Bofya mara mbili upau wa kichwa ili kukuza dirisha huku ukiweka upau wa juu uonekane, na tena ili kupata ukubwa wake wa zamani. Chrome na vivinjari vingine vinavyotegemea Chromium, Disks na Document Viewer huruka upau wa kichwa na kutumia kichwa chake chenyewe badala yake; `Super + Alt + F` huzikuza, na `Super + M` huzipunguza.

Kila nafasi ya kazi ina dock, yenye programu zako ulizobandika, kila kitu kinachoendeshwa, na gridi ya kila programu nyuma ya kitufe cha programu, ambayo `Super + Alt + Space` na _Apps_ katika menyu ya Omarchy pia hufungua. Bofya kulia programu kwenye gridi, au bonyeza `Delete`, ili kuiondoa. Bofya programu ili kuifungua, au kuleta dirisha lake mbele; bofya tena ili kuzunguka kupitia madirisha yake. Files hurudisha tu dirisha kutoka kwenye nafasi ya kazi uliyopo na vinginevyo hufungua jipya, na Terminal na Agent kila mara huanzisha nyingine, ingawa dirisha lililopunguzwa hurudi kwanza. Kubofya katikati hufungua dirisha jipya. Buruta ikoni kando ya dock ili kuisogeza; kuburuta programu inayoendeshwa kati ya zingine huiweka hapo. Bofya kulia ili kuibakisha programu katika dock, kuitoa, au kuiacha. Dock hubaki nje wakati nafasi ya kazi iko tupu, na mara tu nafasi ya kazi inapokuwa na dirisha huficha hadi kielekezi kifike kwenye ukingo wake. Dirisha la skrini nzima huificha kabisa. Buruta kitufe cha programu kuelekea ukingo mwingine wa skrini ili kusogeza dock huko. Ibofye kulia kwa _Position_, ili kuchagua ukingo, _Layout_, ili kuweka mpangilio chaguomsingi kama _Appearance > Workspace Layout_ inavyofanya, na _Visibility_, ili kuweka dock iwepo kila mara, kufanya programu ya kwanza iifiche, au kuiweka imefichwa kila mara. `omarchy dock visibility always` huweka hiyo kutoka kwenye terminal. Ikoni husimama tupu juu ya chochote kilicho nyuma yao; _Backdrop_ katika menyu hiyo hiyo huweka rafu iliyofifishwa chini yao, kama _Appearance > Dock > Dock Backdrop_ na `omarchy dock backdrop on` zinavyofanya. Nafasi pia iko chini ya _Appearance > Dock > Dock Position_, na `omarchy dock position left` huiweka kutoka kwenye terminal. Programu unazoziweka katika dock zimefifishwa wakati haziendeshwi. Ili kuzima dock, tumia _Appearance > Dock > Dock Visibility > Disable Dock_ au `omarchy dock visibility off`.

Nafasi mpya za kazi, na yoyote ambayo hujapa mpangilio wake yenyewe kwa `Super + L`, hutumia mpangilio chaguomsingi. Kubadilisha chaguomsingi huweka upya kila nafasi ya kazi isiyo na madirisha kwake, wakati ile yenye madirisha juu yake hubakiza mpangilio ilio nao. Dirisha lililopunguzwa hadi kwenye dock bado huhesabika kama dirisha kwenye nafasi ya kazi iliyoiacha. Ichague chini ya _Appearance > Workspace Layout_: Tiling, Floating, au Scrolling. `omarchy hyprland workspace layout default scrolling` huiweka kutoka kwenye terminal.

### Kupanga madirisha kwa vikundi

Madirisha yanaweza kupangwa kwa vikundi kwa kutumia `Super + G`. Ukiwa katika kikundi, kila dirisha unaloanzisha wakati huo likiwa linafanya kazi litakuwa la kikundi. Unaweza kusogea kati ya madirisha haya yaliyopangwa kwa vikundi kwa kutumia `Super + Ctrl + Arrow Left/Right` au `Super + Alt + 1/2/3/4` ili kwenda moja kwa moja kwenye madirisha yaliyopangwa kwa vikundi kwa mpangilio.

Unaweza kusogeza dirisha kutoka kwenye kikundi kwa `Super + Alt + G` au kuvunja kikundi chote kwa kubonyeza `Super + G` tena. Mwishowe, unaweza kusogeza madirisha yaliyo nje ya kikundi kuingia ndani yake kwa `Super + Alt + Arrows`.

### Kutoa madirisha nje

Unaweza kutoa dirisha kutoka kwenye mgawo wake wa nafasi ya kazi kwa `Super + O`. Hiyo itaibandika kama dirisha linaloelea linalokufuata kwenye nafasi yoyote ya kazi unayoenda. Nzuri kwa vicheza video na vingine kama hivyo.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Nafasi ya kazi ya scratchpad

Kuna nafasi maalum ya kazi ya scratchpad yenye ukubwa kamili ambayo huweka juu ya nafasi yoyote ya kazi uliyopo kwa sasa. Unafikia kilicho juu yake kwa kutumia `Super + S`, na unaweka madirisha huko kwa kutumia `Super + Alt + S`.

Hufanya kazi vizuri kwa vidhibiti au terminal unayotaka kuingiliana nayo haraka bila kuondoka kwenye nafasi ya kazi ya sasa.

### Dashibodi ya Quake

Hatimaye, kuna dashibodi ya Quake yenye nusu urefu ambayo hushuka juu ya nafasi yoyote ya kazi uliyopo kwa sasa. Ibadilishe kwa `Super + the key above Tab` (grave kwenye mipangilio ya US), na weka dirisha huko kwa kutumia `Super + Shift + the key above Tab`.

Mara ya kwanza inapofunguka, huanzisha agent yako chaguomsingi, au hukuomba uchague mmoja ikiwa bado hujachagua. Wakati dashibodi inashikilia dirisha moja, hushuka kama paneli iliyowekwa katikati badala ya kuenea skrini. Weka programu ya pili juu yake na inarudi kwenye upana kamili, ili hizi mbili ziwe na nafasi ya kukaa kando kwa kando.

Ili kusogeza dirisha kutoka kwenye scratchpad au dashibodi, litume moja kwa moja kwenye nafasi nyingine ya kazi kwa kitu kama `Super + Shift + 1`.

### Inachukua muda kuzoea!

Inachukua muda kidogo kuzoea kurambaza desktop yako hivi, lakini mara tu unapozoea, itakuwa vigumu kurudi kwenye uzoefu wa kitamaduni wa desktop inayoendeshwa kwa kipanya!
