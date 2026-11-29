# Urambazaji

Kila kitu katika Omarchy hufanyika kupitia kibodi — _KILA KITU!_ Mfumo unapoanza kwa mara ya kwanza, kihalisi huwezi kufanya chochote kwa kipanya pekee. Lakini unaweza kubonyeza `Super + Space` ili kufunua Menyu ya Omarchy na kuanzia hapa unaweza kufanya karibu kila kitu.

Lakini menyu ya Omarchy hata haijakusudiwa kuwa njia kuu ya kuendesha mfumo kwa sehemu kubwa ya muda. Tunaweza kuwa wepesi zaidi kuliko hivyo! Programu zote muhimu zaidi zimefungamanishwa moja kwa moja na vitufe vya mkato vya pekee. Unaanzisha terminali kwa `Super + Return` na kivinjari kwa `Super + Shift + Return`. Jaribu kufanya moja baada ya jingine, na utaona uchawi wa upangaji wa vigae wa Hyprland ukifanya kazi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Kisha unaweza kubonyeza `Super + J` ili kuviweka juu ya kila kimoja badala ya kando kwa kando:

 ![navigation-stacked](images/navigation-stacked.webp)

Bonyeza `Super + J` tena ili kuvirudisha katika nafasi zao za kando kwa kando. Kisha jaribu `Super + Shift + Arrow Right` ukiwa kwenye kivinjari ili kubadilishana madirisha.

Sasa jaribu `Super + Shift + T` ili kuanzisha kichunguzi cha shughuli. Hicho kitaonekana kama dirisha linaloelea, lenye upau wa kichwa wa kulivuta na vitufe vya kulipunguza, kulikuza, kulipanga kwa vigae, na kulifunga. Kila dirisha linaloelea hupata upau mmoja, popote lilipo. Unaweza kulipanga kwa vigae kwa kutumia kitufe chake cha kupanga kwa vigae au `Super + T` (na kubonyeza hiyo tena ili kulifanya lielee tena, kwa kuwa dirisha lililopangwa kwa vigae halina upau wa kichwa). Sasa bonyeza `Super + Shift + F` ili kufungua meneja wa faili. Utakuwa na mpangilio nadhifu wa njia nne:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Unasafiri kati ya dirisha unalotaka liwe amilifu kwa `Super + Arrow`. Hii itabadilisha lengo na kusogeza kiashiria katikati ya programu mpya. Ukingoni mwa skrini, inaendelea hadi kwenye monita iliyo upande huo.

Ukibonyeza `Super + Shift + 2`, utasogeza programu iliyolengwa sasa hadi kwenye nafasi ya kazi ya pili. `Super + Shift + 1` huirudisha. (Na `Super + Shift + Alt + 2` itasogeza programu iliyolengwa sasa hadi kwenye nafasi ya kazi ya pili bila kubadili kwenda kwake).

Ukiwa na monita zaidi ya moja, kila monita ina nafasi zake za kazi 1 hadi 10. `Super + 2` huenda kwenye nafasi ya kazi ya pili ya monita uliyopo, na upau wa juu wa kila monita huonyesha nafasi zake za kazi na ile inayoionyesha. `Super + Tab` huzunguka kupitia nafasi za kazi kwenye monita uliyopo. `Super + Shift + Ctrl + Arrows` husogeza dirisha ulilopo hadi kwenye monita katika mwelekeo huo, hadi kwenye nafasi ya kazi inayoionyesha, na `Super + Shift + Alt + Arrows` husogeza nafasi ya kazi uliyopo hadi kwenye monita katika mwelekeo huo, ambapo huchukua namba ile ile ikiwa iko wazi. Monita huhifadhi nafasi zake za kazi unapoichomoa: hujiunga na za skrini nyingine, zikiwa na namba baada ya zile ilizonazo tayari, na hurudi kwa namba zao za zamani monita inapourejea.

Ukishikilia `Super` na kutumia kipanya kubofya dirisha, utaweza kupanga upya mahali linapokaa. Ukishikilia `Super` na kutumia kitufe cha kulia cha kipanya, unaweza kubadilisha ukubwa wa dirisha kwa uhuru.

Unalifunga dirisha kwa `Super + W` au `Super + Q` (na kufunga madirisha yote kwa `Ctrl + Alt + Delete`).

Unaweza pia kwenda skrini nzima kwa `Super + F` au hata upana kamili tu (huku ukiweka upau wa juu) kwa `Super + Alt + F` au skrini nzima ndani ya dirisha kwa `Super + Ctrl + F` (vizuri kwa YouTube!).

### Dwindle dhidi ya mpangilio wa kuteleza

Mpangilio chaguomsingi wa Omarchy unaitwa dwindle. Huweka madirisha yote unayofungua kwenye nafasi moja ya kazi yaonekane wakati wote, hata ikiwa inabidi iyapunguze ukubwa.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Lakini unaweza pia kuchagua kugeuza nafasi ya kazi kuwa mpangilio wa kuteleza ambapo madirisha yamepangwa kando kwa kando, zaidi ya ukingo unaoonekana wa skrini. Au unaweza kuifanya ielee, ambapo madirisha huingiliana kwa uhuru na unayaweka mwenyewe.

Kubonyeza `Super + L` hugeuza nafasi moja ya kazi kuwa inayoelea, kuibonyeza tena huigeuza kuwa ya kuteleza, na bonyezo la tatu huirudisha kwenye dwindle. `Super + Alt + L` hupitia hayo kwa mwelekeo mwingine. Dirisha linaloelea hata hivyo — lile ulilotoa nje kwa `Super + T`, au programu ambayo daima hufunguka ikielea — hubaki likielea wakati nafasi ya kazi inarudi kwenye upangaji wa vigae. Upau wa juu huweka alama kwenye nafasi ya kazi uliyopo kwa mpangilio wake: mraba kwa dwindle, pembetatu kwa kuelea, na duara kwa kuteleza. Kubofya alama hiyo huzungusha mpangilio pia, na vivyo hivyo kitufe cha skrini kwenye laptopu zilizo nacho hufanya.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Chaguo ni kwa kila nafasi ya kazi, na hukaa. Hivyo unaweza kuweka nafasi ya kazi 1 kwenye dwindle kwa kuvinjari na nafasi ya kazi 2 kwenye kuteleza kwa msimbo, na zitarudi hivyo baada ya kuwasha upya.

Ikiwa unataka kutumia mpangilio wa kuteleza kama chaguomsingi, unaweza kuweka hiyo katika `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Nafasi za kazi zinazoelea

Nafasi ya kazi inayoelea hufanya kazi kama eneo-kazi la kitamaduni: madirisha huingiliana, na unayasogeza na kubadilisha ukubwa wake mwenyewe. Kila dirisha hupata upau wa kichwa katika rangi za mandhari yako, wenye vitufe vya kupunguza, kukuza, kupanga kwa vigae, na kufunga. `Super + M` hupunguza dirisha lililolengwa pia. Dirisha lililopunguzwa husubiri kwenye dock; bofya programu yake ili kulirudisha. Bofya dirisha ili kulileta mbele. Libadilishe ukubwa kutoka ukingo au kona yoyote. Bofya mara mbili upau wa kichwa ili kukuza dirisha huku ukiweka upau wa juu uonekane, na tena ili kupata ukubwa wake wa zamani. Chrome na vivinjari vingine vinavyotegemea Chromium, Disks na Document Viewer huruka upau wa kichwa na kutumia kichwa chao wenyewe badala yake; `Super + Alt + F` huvikuza, na `Super + M` huvipunguza.

Kila nafasi ya kazi ina dock, yenye programu zako zilizobandikwa, kila kitu kinachoendeshwa, na gridi ya kila programu nyuma ya kitufe cha programu, ambacho `Super + Alt + Space` na _Programu_ katika menyu ya Omarchy hufungua pia. Bofya kulia programu kwenye gridi, au bonyeza `Delete`, ili kuiondoa. Bofya programu ili kuifungua, au kuleta dirisha lake mbele; bofya tena ili kuzunguka kupitia madirisha yake. Files hurudisha tu dirisha kutoka nafasi ya kazi uliyopo na vinginevyo hufungua jipya, na Terminal na Agent daima huanzisha jingine, ingawa dirisha lililopunguzwa hurudi kwanza. Bofya katikati hufungua dirisha jipya. Vuta aikoni kando ya dock ili kuisogeza; kuvuta programu inayoendeshwa kati ya nyingine huiweka hapo. Bofya kulia ili kuweka programu kwenye dock, kuitoa, au kuiacha. Dock hubaki nje wakati nafasi ya kazi iko tupu, na mara tu nafasi ya kazi inapokuwa na dirisha hujificha hadi kiashiria kifike ukingoni mwake. Dirisha la skrini nzima huificha kabisa. Vuta kitufe cha programu kuelekea ukingo mwingine wa skrini ili kusogeza dock huko. Ibofye kulia kwa _Nafasi_, kuchagua ukingo, _Mpangilio_, kuweka mpangilio chaguomsingi kama _Mwonekano > Mpangilio wa Nafasi ya Kazi_ inavyofanya, na _Uonekanaji_, kuweka dock iwe wazi kila wakati, kufanya programu ya kwanza iifiche, au kuiweka imefichwa kila wakati. `omarchy dock visibility always` huweka hiyo kutoka kwenye terminali. Nafasi pia iko chini ya _Mwonekano > Dock > Nafasi ya Dock_, na `omarchy dock position left` huiweka kutoka kwenye terminali. Programu unazoweka kwenye dock hufifia wakati haziendeshwi. Ili kuweka dock kwenye nafasi za kazi zinazoelea tu, tumia _Mwonekano > Dock > Dock Kwenye Zinazoelea Tu_ au `omarchy dock tiling off`.

Nafasi mpya za kazi, na yoyote ambayo hujaipa mpangilio wake mwenyewe kwa `Super + L`, hutumia mpangilio chaguomsingi. Kubadilisha chaguomsingi huweka upya kila nafasi ya kazi isiyo na madirisha kwake, wakati ile yenye madirisha huhifadhi mpangilio ilio nao. Dirisha lililopunguzwa hadi kwenye dock bado huhesabika kama dirisha kwenye nafasi ya kazi iliyoiacha. Ichague chini ya _Mwonekano > Mpangilio wa Nafasi ya Kazi_: Kupanga kwa Vigae, Kuelea, au Kuteleza. `omarchy hyprland workspace layout default scrolling` huiweka kutoka kwenye terminali.

### Kupanga madirisha katika vikundi

Madirisha yanaweza kupangwa katika vikundi kwa kutumia `Super + G`. Mara tu unapokuwa katika kikundi, kila dirisha unaloanzisha wakati hicho kiamilifu litakuwa la kikundi. Unaweza kusafiri kati ya madirisha haya yaliyopangwa katika vikundi kwa kutumia `Super + Ctrl + Arrow Left/Right` au `Super + Alt + 1/2/3/4` kwenda moja kwa moja kwenye madirisha yaliyopangwa katika vikundi kwa mpangilio.

Unaweza kusogeza dirisha kutoka kwenye upangaji wa vikundi kwa `Super + Alt + G` au kuvunja kikundi chote kwa kubonyeza `Super + G` tena. Mwishowe, unaweza kusogeza madirisha yaliyo nje ya kikundi kuingia ndani yake kwa `Super + Alt + Arrows`.

### Kutoa madirisha nje

Unaweza kutoa dirisha kutoka kwenye ugawaji wake wa nafasi ya kazi kwa `Super + O`. Hiyo italibandika kama dirisha linaloelea linalokufuata kwenye nafasi yoyote ya kazi unayoenda. Nzuri kwa vicheza video na vingine kama hivyo.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Nafasi ya kazi ya scratchpad

Kuna nafasi maalum ya kazi ya scratchpad yenye ukubwa kamili ambayo hufunika nafasi yoyote ya kazi uliyopo sasa. Unafikia kilichomo kwa kutumia `Super + S`, na unaweka madirisha huko kwa kutumia `Super + Alt + S`.

Hufanya kazi vizuri kwa vidhibiti au terminali unayotaka kuingiliana nayo haraka bila kuondoka kwenye nafasi ya kazi ya sasa.

### Konsoli ya Quake

Mwishowe, kuna konsoli ya Quake yenye nusu urefu ambayo hushuka juu ya nafasi yoyote ya kazi uliyopo sasa. Igeuze kwa `Super + the key above Tab` (grave kwenye mipangilio ya Marekani), na uweke dirisha huko kwa kutumia `Super + Shift + the key above Tab`.

Mara ya kwanza inapofunguka, huanzisha agent wako chaguomsingi, au hukuomba uchague mmoja ikiwa bado hujachagua. Wakati konsoli ina dirisha moja tu, hushuka kama paneli iliyo katikati badala ya kuenea skrini. Weka programu ya pili juu yake na inarudi kwenye upana kamili, hivyo hizo mbili zina nafasi ya kukaa kando kwa kando.

Ili kusogeza dirisha kutoka kwenye scratchpad au konsoli, lipeleke moja kwa moja kwenye nafasi nyingine ya kazi kwa kitu kama `Super + Shift + 1`.

### Inahitaji kuzoea kidogo!

Inachukua muda kidogo kuzoea kusafiri kwenye eneo-kazi lako hivi, lakini mara tu unapofanya hivyo, itakuwa ngumu kurudi kwenye uzoefu wa kitamaduni wa eneo-kazi unaoendeshwa kwa kipanya!
