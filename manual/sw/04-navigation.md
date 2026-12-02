# Urambazaji

Kila kitu katika Omarchy hufanyika kupitia kibodi — _KILA KITU!_ Mfumo unapoanza kwa mara ya kwanza, kihalisi huwezi kufanya kitu chochote kwa kipanya pekee. Lakini unaweza kubonyeza `Super + Space` kufunua Menyu ya Omarchy na kuanzia hapa unaweza kufanya takriban kila kitu.

Lakini menyu ya Omarchy hata haikukusudiwa kuwa njia kuu ya kuendesha mfumo mara nyingi. Tunaweza kuwa haraka zaidi kuliko hiyo! Programu zote muhimu zaidi zimefungwa moja kwa moja kwenye hotkey za kibinafsi. Unaanzisha terminal kwa `Super + Return` na kivinjari kwa `Super + Shift + Return`. Jaribu kufanya moja baada ya nyingine, na utaona uchawi wa kupanga tiles wa Hyprland ukifanya kazi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Kisha unaweza kubonyeza `Super + J` kuzipanga moja juu ya nyingine badala ya kando kwa kando:

 ![navigation-stacked](images/navigation-stacked.webp)

Bonyeza `Super + J` tena kuzirudisha kwenye nafasi zao za kando kwa kando. Kisha jaribu `Super + Shift + Arrow Right` ukiwa kwenye kivinjari kubadilishana madirisha.

Sasa jaribu `Super + Shift + T` kuanzisha kichunguzi cha Activity. Hicho kitaonekana kama dirisha linaloelea, lenye titlebar ya kulivuta nayo na vitufe vya kupunguza, kupanua, kupanga tile, na kulifunga. Kila dirisha linaloelea hupata moja, popote lilipo. Unaweza kulipanga tile kwa kutumia kitufe chake cha tile au `Super + T` (na bonyeza hiyo tena kulifanya lielee tena, kwa kuwa dirisha lililopangwa tile halina titlebar). Sasa bonyeza `Super + Shift + F` kufungua kidhibiti cha faili. Utakuwa na mpangilio safi wa njia nne:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Unarambaza kati ya dirisha unalotaka liwe amilifu kwa `Super + Arrow`. Hii itabadilisha fokasi na kuhamisha kishale hadi katikati ya programu mpya. Ukingoni mwa skrini, huendelea hadi kwenye monitor iliyo upande huo.

Ukibonyeza `Super + Shift + 2`, utahamisha programu ya sasa iliyofokasiwa hadi kwenye nafasi ya kazi ya pili. `Super + Shift + 1` huirudisha. (Na `Super + Shift + Alt + 2` itahamisha programu ya sasa iliyofokasiwa hadi kwenye nafasi ya kazi ya pili bila kubadilisha kwenda kwayo).

Ukiwa na monitor zaidi ya moja, kila monitor ina nafasi za kazi 1 hadi 10 za kwake. `Super + 2` huenda kwenye nafasi ya kazi ya pili ya monitor uliyo, na upau wa juu wa kila monitor huonyesha nafasi zake za kazi na ile inayoonyesha. `Super + Tab` huzunguka katika nafasi za kazi kwenye monitor uliyo. `Super + Shift + Ctrl + Arrows` huhamisha dirisha ulilo hadi kwenye monitor katika mwelekeo huo, hadi kwenye nafasi ya kazi inayoonyesha, na `Super + Shift + Alt + Arrows` huhamisha nafasi ya kazi uliyo hadi kwenye monitor katika mwelekeo huo, ambapo huchukua nambari ile ile ikiwa iko wazi. Monitor huhifadhi nafasi zake za kazi unapoichomoa: huungana na za skrini nyingine, zikiwa na nambari baada ya zile ilizonazo tayari, na hurudi chini ya nambari zao za zamani monitor inaporudi.

Ukishikilia `Super` na kutumia kipanya kubofya dirisha, utaweza kupanga upya mahali linapokaa. Ukishikilia `Super` na kutumia kitufe cha kulia kwenye kipanya, unaweza kubadilisha ukubwa wa dirisha kwa uhuru.

Unafunga dirisha kwa `Super + W` au `Super + Q` (na unafunga madirisha yote kwa `Ctrl + Alt + Delete`).

Unaweza pia kwenda skrini nzima kwa `Super + F` au hata upana kamili tu (ukihifadhi upau wa juu) kwa `Super + Alt + F` au skrini nzima ndani ya dirisha kwa `Super + Ctrl + F` (nzuri kwa YouTube!).

### Muundo wa dwindle dhidi ya scrolling

Muundo chaguo-msingi wa Omarchy unaitwa dwindle. Huhifadhi madirisha yote unayofungua kwenye nafasi moja ya kazi yakiwa yanaonekana wakati wote, hata ikiwa inabidi iyapunguze.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Lakini unaweza pia kuchagua kubadilisha nafasi ya kazi kuwa muundo wa scrolling ambapo madirisha yamepangwa kando kwa kando, zaidi ya ukingo unaoonekana wa onyesho. Au unaweza kuifanya ielee, ambapo madirisha huingiliana kwa uhuru na unayaweka mwenyewe.

Kubonyeza `Super + L` hubadilisha nafasi moja ya kazi kuwa inayoelea, kuibonyeza tena huibadilisha kuwa scrolling, na kubonyeza kwa tatu huirudisha kuwa dwindle. `Super + Alt + L` hupitia hivyo kwa mwelekeo mwingine. Dirisha linaloelea vyovyote vile — lile ulilolitoa kwa `Super + T`, au programu ambayo kila mara hufunguka ikielea — hubaki likielea nafasi ya kazi inaporudi kwenye kupanga tiles. Upau wa juu huweka alama kwenye nafasi ya kazi uliyo kwa muundo wake: mraba kwa dwindle, pembetatu kwa inayoelea, na duara kwa scrolling. Kubofya alama hiyo pia huzungusha muundo, na vivyo hivyo kitufe cha onyesho kwenye laptop zilizo nacho.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Chaguo ni kwa kila nafasi ya kazi, na hubaki. Kwa hiyo unaweza kuweka nafasi ya kazi 1 kwenye dwindle kwa kuvinjari na nafasi ya kazi 2 kwenye scrolling kwa msimbo, na zitarudi hivyo baada ya kuwasha upya.

Ukitaka kutumia muundo wa scrolling kama chaguo-msingi, unaweza kuweka hiyo katika `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Nafasi za kazi zinazoelea

Nafasi ya kazi inayoelea hufanya kazi kama desktop ya kawaida: madirisha huingiliana, na unayahamisha na kuyabadilisha ukubwa mwenyewe. Kila dirisha hupata titlebar katika rangi za mandhari yako, yenye vitufe vya kupunguza, kupanua, kupanga tile, na kufunga. `Super + M` pia hupunguza dirisha lililofokasiwa. Dirisha lililopunguzwa husubiri kwenye dock; bofya programu yake kulirudisha. Bofya dirisha kulileta mbele. Libadilishe ukubwa kutoka ukingo au kona yoyote. Bofya mara mbili titlebar kupanua dirisha huku ukiweka upau wa juu ukionekana, na tena kupata ukubwa wake wa zamani. Chrome na vivinjari vingine vinavyotegemea Chromium, Disks na Document Viewer huruka titlebar na kutumia header yao wenyewe badala yake; `Super + Alt + F` huvipanua, na `Super + M` huvipunguza.

Kila nafasi ya kazi ina dock, yenye programu zako zilizobandikwa, kila kitu kinachoendeshwa, na gridi ya kila programu nyuma ya kitufe cha programu, ambacho `Super + Alt + Space` na _Apps_ katika menyu ya Omarchy pia hufungua. Bofya kulia programu kwenye gridi, au bonyeza `Delete`, kuiondoa. Bofya programu kuifungua, au kuleta dirisha lake mbele; bofya tena kuzunguka katika madirisha yake. Files hurudisha tu dirisha kutoka nafasi ya kazi uliyo na vinginevyo hufungua jipya, na Terminal na Agent kila mara huanzisha nyingine, ingawa dirisha lililopunguzwa hurudi kwanza. Bofya katikati hufungua dirisha jipya. Vuta ikoni kando ya dock kuihamisha; kuvuta programu inayoendeshwa kati ya nyingine huiweka hapo. Bofya kulia kuweka programu kwenye dock, kuitoa, au kuiacha. Dock hubaki nje nafasi ya kazi ikiwa tupu, na mara nafasi ya kazi inapokuwa na dirisha hufichika hadi kiashiria kifike ukingoni mwake. Dirisha la skrini nzima huificha kabisa. Vuta kitufe cha programu kuelekea ukingo mwingine wa skrini kuhamisha dock huko. Bofya kulia kwa _Position_, kuchagua ukingo, _Layout_, kuweka muundo chaguo-msingi kama _Appearance > Workspace Layout_ inavyofanya, na _Visibility_, kuweka dock iwashwe kila mara, kuifanya programu ya kwanza iifiche, au kuiweka imefichika kila mara. `omarchy dock visibility always` huweka hiyo kutoka kwenye terminal. Ikoni husimama kwenye rafu yenye kioo inayofifisha chochote kilicho nyuma yake; _Background > Clear_ katika menyu ile ile huziwacha wazi badala yake, kama _Appearance > Dock > Dock Background > Clear Dock_ na `omarchy dock background none` zinavyofanya. Nafasi pia iko chini ya _Appearance > Dock > Dock Position_, na `omarchy dock position left` huiweka kutoka kwenye terminal. Programu unazoweka kwenye dock hufifia zikiwa haziendeshwi. Kuzima dock, tumia _Appearance > Dock > Dock Visibility > Disable Dock_ au `omarchy dock visibility off`.

Nafasi mpya za kazi, na yoyote ambayo hujapa muundo wake mwenyewe kwa `Super + L`, hutumia muundo chaguo-msingi. Kubadilisha chaguo-msingi huweka upya kila nafasi ya kazi isiyo na madirisha kwake, ilhali yenye madirisha juu yake huhifadhi muundo ilionao. Dirisha lililopunguzwa hadi kwenye dock bado huhesabika kama dirisha kwenye nafasi ya kazi iliyoacha. Ichague chini ya _Appearance > Workspace Layout_: Tiling, Floating, au Scrolling. `omarchy hyprland workspace layout default scrolling` huiweka kutoka kwenye terminal.

### Kupanga madirisha katika vikundi

Madirisha yanaweza kupangwa katika vikundi kwa kutumia `Super + G`. Ukishaingia kwenye kikundi, kila dirisha unaloanzisha wakati huo likiwa amilifu litakuwa la kikundi. Unaweza kuhama kati ya madirisha haya yaliyopangwa katika vikundi kwa kutumia `Super + Ctrl + Arrow Left/Right` au `Super + Alt + 1/2/3/4` kwenda moja kwa moja kwenye madirisha yaliyopangwa katika vikundi kwa mpangilio.

Unaweza kuhamisha dirisha kutoka kwenye kikundi kwa `Super + Alt + G` au kuvunja kikundi kizima kwa kubonyeza `Super + G` tena. Mwishowe, unaweza kuhamisha madirisha yaliyo nje ya kikundi hadi ndani yake kwa `Super + Alt + Arrows`.

### Kutoa madirisha

Unaweza kutoa dirisha kutoka kwenye mgawo wake wa nafasi ya kazi kwa `Super + O`. Hiyo italibandika kama dirisha linaloelea linalokufuata kwenye nafasi yoyote ya kazi unayoenda. Nzuri kwa vicheza video na vingine kama hivyo.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Nafasi ya kazi ya scratchpad

Kuna nafasi maalum ya kazi ya scratchpad yenye ukubwa kamili inayofunika nafasi yoyote ya kazi uliyo sasa. Unafikia kilicho juu yake kwa kutumia `Super + S`, na unaweka madirisha huko kwa kutumia `Super + Alt + S`.

Inafanya kazi vizuri kwa vidhibiti au terminal unayotaka kuingiliana nayo haraka bila kuacha nafasi ya kazi ya sasa.

### Dashibodi ya Quake

Mwishowe, kuna dashibodi ya Quake yenye nusu urefu inayoshuka juu ya nafasi yoyote ya kazi uliyo sasa. Ibadilishe kwa `Super + the key above Tab` (grave kwenye mipangilio ya US), na uweke dirisha huko kwa kutumia `Super + Shift + the key above Tab`.

Mara ya kwanza inapofunguka, huanzisha agent wako chaguo-msingi, au hukuomba uchague mmoja ikiwa bado hujachagua. Dashibodi ikiwa na dirisha moja tu, hushuka kama paneli iliyowekwa katikati badala ya kuchukua skrini nzima. Weka programu ya pili juu yake na hurudi kwenye upana kamili, ili mbili ziwe na nafasi ya kukaa kando kwa kando.

Kuhamisha dirisha kutoka kwenye scratchpad au dashibodi, litume moja kwa moja hadi nafasi nyingine ya kazi kwa kitu kama `Super + Shift + 1`.

### Inachukua muda kuzoea!

Inachukua muda kidogo kuzoea kurambaza desktop yako hivi, lakini ukishazoea, itakuwa vigumu kurudi kwenye uzoefu wa desktop wa kawaida unaoendeshwa kwa kipanya!
