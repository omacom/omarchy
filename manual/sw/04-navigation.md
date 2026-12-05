# Urambazaji

Kila kitu katika Omarchy hutokea kupitia kibodi — _KILA KITU!_ Wakati mfumo unapoanza kwa mara ya kwanza, unapata eneo la kazi tupu lenye upau wa juu na dock, na unaweza kubofya programu katika dock au nembo ya Omarchy katika upau huo. Lakini njia ya haraka ni kubonyeza `Super + Space` ili kufunua Menyu ya Omarchy, na kuanzia hapa unaweza kufanya takriban kila kitu.

Lakini menyu ya Omarchy hata haijakusudiwa kuwa njia kuu ya kuendesha mfumo kwa muda mwingi. Tunaweza kwenda haraka zaidi kuliko hivyo! Programu zote muhimu zaidi zimefungwa moja kwa moja kwenye vitufe vya mkato vya kibinafsi. Unaianzisha terminal kwa `Super + Return` na kivinjari kwa `Super + Shift + Return`. Jaribu kufanya moja baada ya nyingine, na utaona uchawi wa upangaji wa vigae wa Hyprland ukifanya kazi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Kisha unaweza kubonyeza `Super + J` ili kuyarundika juu ya kila moja badala ya kando kwa kando:

 ![navigation-stacked](images/navigation-stacked.webp)

Bonyeza `Super + J` tena ili kuyarudisha katika nafasi zao za kando kwa kando. Kisha jaribu `Super + Shift + Arrow Right` ukiwa katika kivinjari ili kubadilishana madirisha.

Sasa jaribu `Super + Shift + T` ili kuanzisha kifuatiliaji cha Activity. Hicho kitaonekana kama dirisha linaloelea, lenye upau wa kichwa wa kuliburuta na vitufe vya kulipunguza, kulikuza, kulipanga kama kigae, na kulifunga. Kila dirisha linaloelea hupata moja, popote lilipo. Unaweza kulipanga kama kigae kwa kutumia kitufe chake cha kigae au `Super + T` (na kubonyeza hiyo tena ili kulifanya lielee tena, kwa kuwa dirisha lililopangwa kama kigae halina upau wa kichwa). Sasa bonyeza `Super + Shift + F` ili kufungua kidhibiti cha faili. Utakuwa na mpangilio nadhifu wa njia nne:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Unasogea kati ya dirisha unalotaka liwe linalofanya kazi kwa `Super + Arrow`. Hiyo itabadilisha mwelekeo na kusogeza kishale hadi katikati ya programu mpya. Ukingoni mwa skrini, inaendelea hadi kwenye monita iliyo upande huo.

Ukibonyeza `Super + Shift + 2`, utasogeza programu ya sasa iliyolengwa hadi kwenye eneo la pili la kazi. `Super + Shift + 1` inairudisha. (Na `Super + Shift + Alt + 2` itasogeza programu ya sasa iliyolengwa hadi kwenye eneo la pili la kazi bila kubadili kwenda huko).

Ukiwa na monita zaidi ya moja, kila monita ina maeneo yake ya kazi 1 hadi 10. `Super + 2` inaenda kwenye eneo la pili la kazi la monita uliyo juu yake, na upau wa juu wa kila monita unaonyesha maeneo yake ya kazi na lile inaloonyesha. `Super + Tab` inazunguka katika maeneo ya kazi kwenye monita uliyo juu yake. `Super + Shift + Ctrl + Arrows` inasogeza dirisha ulilopo hadi kwenye monita katika mwelekeo huo, hadi kwenye eneo la kazi inaloonyesha, na `Super + Shift + Alt + Arrows` inasogeza eneo la kazi ulilopo hadi kwenye monita katika mwelekeo huo, ambapo linachukua namba sawa ikiwa ni wazi. Monita huhifadhi maeneo yake ya kazi unapoichomoa: yanaungana na ya skrini nyingine, yakihesabiwa baada ya yale ambayo tayari inayo, na hurudi chini ya namba zao za zamani monita inaporudi.

Ukishikilia `Super` na kutumia kipanya kubofya dirisha, utaweza kupanga upya mahali linapokaa. Ukishikilia `Super` na kutumia kitufe cha kulia cha kipanya, unaweza kubadilisha ukubwa wa dirisha kwa uhuru.

Unafunga dirisha kwa `Super + W` au `Super + Q` (na unafunga madirisha yote kwa `Ctrl + Alt + Delete`).

Unaweza pia kwenda skrini nzima kwa `Super + F` au hata upana kamili tu (ukiubakiza upau wa juu) kwa `Super + Alt + F` au skrini nzima ndani ya dirisha kwa `Super + Ctrl + F` (nzuri kwa YouTube!).

### Mpangilio wa dwindle dhidi ya scrolling

Mpangilio chaguomsingi wa Omarchy unaitwa dwindle. Unaweka madirisha yote unayofungua kwenye eneo moja la kazi yaonekane wakati wote, hata ikiwa inabidi kuyapunguza.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Lakini unaweza pia kuchagua kugeuza eneo la kazi kuwa mpangilio wa scrolling ambapo madirisha yamepangwa kando kwa kando, zaidi ya ukingo unaoonekana wa onyesho. Au unaweza kulifanya lielee, ambapo madirisha huingiliana kwa uhuru na unayaweka mwenyewe.

Kubonyeza `Super + L` kunageuza eneo moja la kazi kuwa linaloelea, kubonyeza tena kunaligeuza kuwa scrolling, na kubonyeza mara ya tatu kunalirudisha kwenye dwindle. `Super + Alt + L` inapitia kwa njia nyingine. Dirisha ambalo huelea vyovyote vile — lile ulilotoa nje kwa `Super + T`, au programu ambayo kila mara hufunguka ikielea — hubaki likielea eneo la kazi linaporudi kwenye upangaji wa vigae. Upau wa juu huweka alama kwenye eneo la kazi ulilopo kwa mpangilio wake: mraba kwa dwindle, pembetatu kwa kuelea, na duara kwa scrolling. Kubofya alama hiyo pia huzungusha mpangilio, na vivyo hivyo kitufe cha onyesho kwenye laptops zenye kimoja.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Chaguo ni kwa kila eneo la kazi, na linadumu. Hivyo unaweza kubakiza eneo la kazi 1 kwenye dwindle kwa kuvinjari na eneo la kazi 2 kwenye scrolling kwa msimbo, na vitarejea hivyo baada ya kuwasha upya.

Ikiwa unataka kutumia mpangilio wa scrolling kama chaguomsingi, unaweza kuweka hiyo katika `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Maeneo ya kazi yanayoelea

Eneo la kazi linaloelea hufanya kazi kama desktop ya kitamaduni: madirisha huingiliana, na unayasogeza na kuyapima mwenyewe. Kila dirisha hupata upau wa kichwa katika rangi za mandhari yako, wenye vitufe vya kupunguza, kukuza, kupanga kama kigae, na kufunga. `Super + M` pia hupunguza dirisha lililolengwa. Dirisha lililopunguzwa husubiri katika dock; bofya programu yake ili kulirudisha. Bofya dirisha ili kulileta mbele. Badilisha ukubwa wake kutoka ukingo au kona yoyote. Bofya mara mbili upau wa kichwa ili kukuza dirisha huku ukiubakiza upau wa juu uonekane, na tena ili kupata ukubwa wake wa zamani. Chrome na vivinjari vingine vinavyotegemea Chromium hupata upau huo huo wa kichwa, kwa sababu Omarchy inaviweka vitumie upau wa kichwa wa mfumo. Kivinjari ambacho umekirudisha kwenye fremu yake mwenyewe huruka upau wa kichwa na badala yake hutumia kichwa chake mwenyewe; `Super + Alt + F` hukikuza, na `Super + M` hukipunguza.

Kila eneo la kazi lina dock, yenye programu zako zilizobandikwa, kila kitu kinachoendeshwa, na gridi ya kila programu nyuma ya kitufe cha programu, ambayo `Super + Alt + Space` na _Apps_ katika menyu ya Omarchy pia huifungua. Bofya kulia programu kwenye gridi, au bonyeza `Delete`, ili kuiondoa. Bofya programu ili kuifungua, au kuleta dirisha lake mbele; bofya tena ili kuzunguka katika madirisha yake. Files hurudisha tu dirisha kutoka eneo la kazi ulilopo na vinginevyo hufungua jipya, na Terminal na Agent kila mara huanzisha nyingine, ingawa dirisha lililopunguzwa hurudi kwanza. Kubofya katikati hufungua dirisha jipya. Buruta ikoni kando ya dock ili kuisogeza; kuburuta programu inayoendeshwa kati ya nyingine huibakiza hapo. Bofya kulia ili kubakiza programu katika dock, kuitoa nje, au kuifunga. Dock hubaki nje eneo la kazi likiwa tupu, na mara eneo la kazi linapokuwa na dirisha hujificha hadi kielekezi kinapofika ukingoni mwake. Dirisha la skrini nzima huificha kabisa. Buruta kitufe cha programu kuelekea ukingo mwingine wa skrini ili kusogeza dock huko. Bofya kulia kwa _Position_, kuchagua ukingo, _Layout_, kuweka mpangilio chaguomsingi kama _Appearance > Workspace Layout_ inavyofanya, na _Visibility_, ili kuweka dock ionekane kila mara, kufanya programu ya kwanza iifiche, au kuiweka imefichwa kila mara. `omarchy dock visibility always` huweka hiyo kutoka kwenye terminal. Ikoni husimama pekee kwenye eneo la kazi tupu, na kwenye rafu yenye mwonekano wa kioo inayotia ukungu chochote kilicho nyuma yake mara eneo la kazi linapokuwa na dirisha; _Background_ katika menyu hiyo hiyo huziweka _Glassy_ au _Clear_ kila mara badala yake, kama _Appearance > Dock > Dock Background_ na `omarchy dock background glassy` zinavyofanya. Nafasi pia iko chini ya _Appearance > Dock > Dock Position_, na `omarchy dock position left` huiweka kutoka kwenye terminal. Programu unazobakiza katika dock hufifia zikiwa haziendeshwi. Ili kuzima dock, tumia _Appearance > Dock > Dock Visibility > Disable Dock_ au `omarchy dock visibility off`.

Maeneo mapya ya kazi, na yoyote ambayo hujayapa mpangilio wao wenyewe kwa `Super + L`, hutumia mpangilio chaguomsingi. Kubadilisha chaguomsingi huweka upya kila eneo la kazi lisilo na madirisha kwake, ilhali lenye madirisha huubakiza mpangilio lililo nao. Dirisha lililopunguzwa hadi kwenye dock bado huhesabika kama dirisha kwenye eneo la kazi lililotoka. Ichague chini ya _Appearance > Workspace Layout_: Tiling, Floating, au Scrolling. `omarchy hyprland workspace layout default scrolling` huiweka kutoka kwenye terminal.

### Kuweka madirisha katika vikundi

Madirisha yanaweza kuwekwa katika vikundi kwa kutumia `Super + G`. Mara unapoingia katika kikundi, kila dirisha unaloanzisha wakati huo likiwa linafanya kazi litakuwa la kikundi hicho. Unaweza kusogea kati ya madirisha haya yaliyowekwa katika kikundi kwa kutumia `Super + Ctrl + Arrow Left/Right` au `Super + Alt + 1/2/3/4` ili kwenda moja kwa moja kwenye madirisha yaliyowekwa katika kikundi kwa mpangilio.

Unaweza kusogeza dirisha nje ya kikundi kwa `Super + Alt + G` au kuvunja kikundi kizima kwa kubonyeza `Super + G` tena. Mwishowe, unaweza kusogeza madirisha yaliyo nje ya kikundi kuingia ndani yake kwa `Super + Alt + Arrows`.

### Kutoa madirisha nje

Unaweza kutoa dirisha nje ya mgao wake wa eneo la kazi kwa `Super + O`. Hiyo italibandika kama dirisha linaloelea linalokufuata kwenye eneo lolote la kazi unaloenda. Nzuri sana kwa vicheza video na vingine kama hivyo.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Eneo la kazi la scratchpad

Kuna eneo maalum la kazi la scratchpad la ukubwa kamili linalofunika eneo lolote la kazi ulilopo kwa sasa. Unafikia kilicho juu yake kwa kutumia `Super + S`, na unaweka madirisha huko kwa kutumia `Super + Alt + S`.

Inafanya kazi vizuri kwa vidhibiti au terminal unayotaka kuingiliana nayo haraka bila kuondoka kwenye eneo la sasa la kazi.

### Konsoli ya Quake

Mwishowe, kuna konsoli ya Quake ya nusu urefu inayoshuka juu ya eneo lolote la kazi ulilopo kwa sasa. Ibadilishe kwa `Super + the key above Tab` (grave kwenye mipangilio ya US), na weka dirisha huko kwa kutumia `Super + Shift + the key above Tab`.

Mara ya kwanza inapofunguka, inaanzisha agent wako chaguomsingi, au inakuomba uchague mmoja ikiwa bado hujachagua. Wakati konsoli ina dirisha moja, hushuka kama paneli iliyo katikati badala ya kuenea skrini nzima. Weka programu ya pili juu yake na inarudi kwenye upana kamili, ili hizo mbili ziwe na nafasi ya kukaa kando kwa kando.

Ili kusogeza dirisha kutoka kwenye scratchpad au konsoli, lipeleke moja kwa moja kwenye eneo lingine la kazi kwa kitu kama `Super + Shift + 1`.

### Inahitaji kuzoea kidogo!

Inachukua muda kidogo kuzoea kuvinjari desktop yako kama hii, lakini mara unapofanya hivyo, itakuwa vigumu kurudi kwenye uzoefu wa kitamaduni wa desktop unaoendeshwa na kipanya!
