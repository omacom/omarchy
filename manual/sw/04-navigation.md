# Urambazaji

Kila kitu katika Omarchy hufanyika kupitia kibodi — _KILA KITU!_ Mfumo unapoanza kwa mara ya kwanza, kihalisi huwezi kufanya jambo lolote kwa kipanya pekee. Lakini unaweza kubonyeza `Super + Space` ili kufichua Menyu ya Omarchy na kutoka hapa unaweza kufanya takriban kila kitu.

Lakini menyu ya Omarchy hata haikukusudiwa kuwa njia kuu ya kuendesha mfumo mara nyingi. Tunaweza kwenda haraka zaidi kuliko hivyo! Programu zote muhimu zaidi zimeunganishwa moja kwa moja na mikato ya kibodi ya kila moja. Unafungua terminal kwa `Super + Return` na kivinjari kwa `Super + Shift + Return`. Jaribu kufanya moja baada ya jingine, na utaona uchawi wa kupanga vigae wa Hyprland ukitenda kazi:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Kisha unaweza kubonyeza `Super + J` ili kuvirundika juu ya kila moja badala ya kando kwa kando:

 ![navigation-stacked](images/navigation-stacked.webp)

Bonyeza `Super + J` tena ili kuvirudisha kwenye nafasi zao za kando kwa kando. Kisha jaribu `Super + Shift + Arrow Right` ukiwa kwenye kivinjari ili kubadilishana madirisha.

Sasa jaribu `Super + Shift + T` ili kufungua kifuatiliaji cha Activity. Hicho kitaonekana kama dirisha linaloelea, lenye upau wa kichwa wa kuliburuta na vitufe vya kulipunguza, kulikuza, kulipanga vigae, na kulifunga. Kila dirisha linaloelea hupata upau mmoja, popote lilipo. Unaweza kulipanga vigae kwa kutumia kitufe chake cha vigae au `Super + T` (na kubonyeza tena ili kulifanya lielee tena, kwa kuwa dirisha lililopangwa vigae halina upau wa kichwa). Sasa bonyeza `Super + Shift + F` ili kufungua kidhibiti cha faili. Utakuwa na mpangilio nadhifu wa njia nne:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Unapita kati ya dirisha unalotaka liwe amilifu kwa `Super + Arrow`. Hii itabadilisha lengo na kuhamisha kielekezi hadi katikati ya programu mpya. Ukingoni mwa skrini, inaendelea hadi kwenye monita iliyo upande huo.

Ukibonyeza `Super + Shift + 2`, utahamisha programu iliyolengwa sasa hivi hadi kwenye nafasi ya kazi ya pili. `Super + Shift + 1` huirudisha. (Na `Super + Shift + Alt + 2` itahamisha programu iliyolengwa sasa hivi hadi kwenye nafasi ya kazi ya pili bila kubadili kwenda huko).

Ukiwa na monita zaidi ya moja, kila monita ina nafasi zake za kazi 1 hadi 10. `Super + 2` huenda kwenye nafasi ya kazi ya pili ya monita uliyo nayo, na upau wa juu wa kila monita huonyesha nafasi zake za kazi na ile inayoonyesha. `Super + Tab` huzunguka katika nafasi za kazi kwenye monita uliyo nayo. `Super + Shift + Ctrl + Arrows` huhamisha dirisha ulilo nalo hadi kwenye monita iliyo upande huo, kwenye nafasi ya kazi inayoonyesha, na `Super + Shift + Alt + Arrows` huhamisha nafasi ya kazi uliyo nayo hadi kwenye monita iliyo upande huo, ambapo inachukua nambari ile ile ikiwa iko wazi. Monita huhifadhi nafasi zake za kazi unapoichomoa: huungana na za skrini nyingine, zikiwa na nambari baada ya zile ilizonazo tayari, na hurudi chini ya nambari zao za zamani monita inapourudi.

Ukishikilia `Super` na kutumia kipanya kubofya dirisha, utaweza kupanga upya mahali linapokaa. Ukishikilia `Super` na kutumia kitufe cha kulia cha kipanya, unaweza kubadilisha ukubwa wa dirisha kwa uhuru.

Unafunga dirisha kwa `Super + W` au `Super + Q` (na kufunga madirisha yote kwa `Ctrl + Alt + Delete`).

Unaweza pia kwenda skrini nzima kwa `Super + F` au hata upana kamili tu (huku ukiweka upau wa juu) kwa `Super + Alt + F` au skrini nzima ndani ya dirisha kwa `Super + Ctrl + F` (nzuri kwa YouTube!).

### Mpangilio wa dwindle dhidi ya scrolling

Mpangilio chaguomsingi wa Omarchy unaitwa dwindle. Huweka madirisha yote unayofungua kwenye nafasi moja ya kazi yaonekane wakati wote, hata ikiwa inabidi iyapunguze ukubwa.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Lakini unaweza pia kuchagua kugeuza nafasi ya kazi kuwa mpangilio wa scrolling ambapo madirisha yamepangwa kando kwa kando, zaidi ya ukingo unaoonekana wa skrini. Au unaweza kuifanya ielee, ambapo madirisha huingiliana kwa uhuru na unayaweka mwenyewe.

Kubonyeza `Super + L` hugeuza nafasi moja ya kazi ielee, kuibonyeza tena huigeuza iwe scrolling, na kubonyeza mara ya tatu huirudisha kwenye dwindle. `Super + Alt + L` hupita kati yao kwa upande mwingine. Dirisha linaloelea hata hivyo — lile ulilotoa nje kwa `Super + T`, au programu ambayo daima hufunguka ikielea — huendelea kuelea nafasi ya kazi inapourudi kwenye kupanga vigae. Upau wa juu huweka alama kwenye nafasi ya kazi uliyo nayo kwa mpangilio wake: mraba kwa dwindle, pembetatu kwa kuelea, na duara kwa scrolling. Kubofya alama hiyo pia huzungusha mpangilio, na vivyo hivyo kitufe cha skrini kwenye laptop zenye kitufe hicho.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Chaguo ni kwa kila nafasi ya kazi, na hudumu. Hivyo unaweza kuweka nafasi ya kazi 1 kwenye dwindle kwa kuvinjari na nafasi ya kazi 2 kwenye scrolling kwa msimbo, na zitarudi hivyo baada ya kuanzisha upya.

Ukitaka kutumia mpangilio wa scrolling kama chaguomsingi, unaweza kuweka hilo katika `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Nafasi za kazi zinazoelea

Nafasi ya kazi inayoelea hufanya kazi kama eneo-kazi la kitamaduni: madirisha huingiliana, na unayahamisha na kuyapima mwenyewe. Kila dirisha hupata upau wa kichwa katika rangi za mandhari yako, wenye vitufe vya kupunguza, kukuza, kupanga vigae, na kufunga. `Super + M` hupunguza dirisha lililolengwa pia. Dirisha lililopunguzwa husubiri katika dock; bofya programu yake ili kulirudisha. Bofya dirisha ili kulileta mbele. Libadilishe ukubwa kutoka ukingo au kona yoyote. Bofya mara mbili upau wa kichwa ili kukuza dirisha huku ukiweka upau wa juu uonekane, na tena ili kupata ukubwa wake wa zamani. Chrome na vivinjari vingine vinavyotegemea Chromium, Disks na Document Viewer huruka upau wa kichwa na kutumia kichwa chao wenyewe badala yake; `Super + Alt + F` huyakuza, na `Super + M` huyapunguza.

Kila nafasi ya kazi ina dock, yenye programu zako zilizobandikwa, kila kitu kinachoendeshwa, na gridi ya kila programu nyuma ya kitufe cha programu, ambayo `Super + Alt + Space` na _Apps_ katika menyu ya Omarchy pia huifungua. Bofya kulia programu kwenye gridi, au bonyeza `Delete`, ili kuiondoa. Bofya programu ili kuifungua, au kuleta dirisha lake mbele; bofya tena ili kuzunguka katika madirisha yake. Files hurudisha tu dirisha kutoka nafasi ya kazi uliyo nayo na vinginevyo hufungua jipya, na Terminal na Agent daima huanzisha jingine, ingawa dirisha lililopunguzwa hurudi kwanza. Kubofya kwa kati hufungua dirisha jipya. Buruta aikoni kando ya dock ili kuihamisha; kuburuta programu inayoendeshwa ndani kati ya nyingine huiweka hapo. Bofya kulia ili kuweka programu katika dock, kuitoa, au kuiacha. Dock hubaki nje wakati nafasi ya kazi iko tupu, na mara tu nafasi ya kazi inapokuwa na dirisha hujificha hadi kielekezi kifike ukingoni mwake. Dirisha la skrini nzima huificha kabisa. Buruta kitufe cha programu kuelekea ukingo mwingine wa skrini ili kuhamisha dock huko. Ibofye kulia kwa _Position_, kuchagua ukingo, _Layout_, kuweka mpangilio chaguomsingi kama _Appearance > Workspace Layout_ inavyofanya, na _Visibility_, kuweka dock iwepo daima, kuwa na programu ya kwanza kuificha, au kuiweka imefichwa daima. `omarchy dock visibility always` huweka hilo kutoka kwenye terminal. Nafasi pia iko chini ya _Appearance > Dock > Dock Position_, na `omarchy dock position left` huiweka kutoka kwenye terminal. Programu unazoweka katika dock zimefifia wakati haziendeshwi. Ili kuzima dock, tumia _Appearance > Dock > Dock Visibility > Disable Dock_ au `omarchy dock visibility off`.

Nafasi mpya za kazi, na yoyote ambayo hujaipa mpangilio wake mwenyewe kwa `Super + L`, hutumia mpangilio chaguomsingi. Kubadilisha chaguomsingi huweka upya kila nafasi ya kazi isiyo na madirisha kwake, wakati ile yenye madirisha huweka mpangilio ilio nao. Dirisha lililopunguzwa hadi kwenye dock bado huhesabika kama dirisha kwenye nafasi ya kazi iliyoacha. Ichague chini ya _Appearance > Workspace Layout_: Tiling, Floating, au Scrolling. `omarchy hyprland workspace layout default scrolling` huiweka kutoka kwenye terminal.

### Kupanga madirisha katika vikundi

Madirisha yanaweza kupangwa katika vikundi kwa kutumia `Super + G`. Mara tu unapokuwa katika kikundi, kila dirisha unaloanzisha wakati hicho kiwa amilifu litakuwa la kikundi. Unaweza kuhama kati ya madirisha haya yaliyopangwa kwa kutumia `Super + Ctrl + Arrow Left/Right` au `Super + Alt + 1/2/3/4` ili kwenda moja kwa moja kwenye madirisha yaliyopangwa kwa mpangilio.

Unaweza kuhamisha dirisha kutoka kwenye kikundi kwa `Super + Alt + G` au kuvunja kikundi kizima kwa kubonyeza `Super + G` tena. Mwishowe, unaweza kuhamisha madirisha yaliyo nje ya kikundi kuingia ndani yake kwa `Super + Alt + Arrows`.

### Kutoa madirisha nje

Unaweza kutoa dirisha kutoka kwenye mgao wake wa nafasi ya kazi kwa `Super + O`. Hilo litalibandika kama dirisha linaloelea linalokufuata kwenye nafasi yoyote ya kazi unayoenda. Nzuri kwa vicheza video na vinginevyo.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Nafasi ya kazi ya scratchpad

Kuna nafasi maalum ya kazi ya scratchpad ya ukubwa kamili inayofunika nafasi yoyote ya kazi uliyo nayo sasa. Unafikia kilicho juu yake kwa kutumia `Super + S`, na unaweka madirisha hapo kwa kutumia `Super + Alt + S`.

Inafanya kazi vizuri kwa vidhibiti au terminal unayotaka kuingiliana nayo haraka bila kuacha nafasi ya kazi ya sasa.

### Kiweko cha Quake

Mwishowe, kuna kiweko cha Quake cha nusu urefu kinachoshuka juu ya nafasi yoyote ya kazi uliyo nayo sasa. Kigeuze kwa `Super + the key above Tab` (grave kwenye mipangilio ya US), na uweke dirisha hapo kwa kutumia `Super + Shift + the key above Tab`.

Mara ya kwanza kinapofunguka, huanzisha agent wako chaguomsingi, au hukuomba uchague mmoja ikiwa bado hujaamua. Wakati kiweko kinashikilia dirisha moja, hushuka kama paneli iliyowekwa katikati badala ya kuenea skrini. Weka programu ya pili juu yake na kinarudi kwenye upana kamili, ili hizi mbili ziwe na nafasi ya kukaa kando kwa kando.

Ili kuhamisha dirisha kutoka kwenye scratchpad au kiweko, litume moja kwa moja hadi nafasi nyingine ya kazi kwa kitu kama `Super + Shift + 1`.

### Inahitaji kuzoea kidogo!

Inachukua muda kidogo kuzoea kupita kwenye eneo-kazi lako kama hivi, lakini mara tu unapofanya hivyo, itakuwa vigumu kurudi kwenye uzoefu wa kitamaduni wa eneo-kazi unaoendeshwa kwa kipanya!
