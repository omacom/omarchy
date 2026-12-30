# Monita

Karibu kila kitu kuhusu skrini zako huwekwa katika sehemu moja: paneli ya maonyesho iliyo kwenye upau wa juu, ambayo huifungua kwa kubofya ikoni ya onyesho au kubonyeza `Super + Ctrl + D`. Hupanga ukubwa wa kuongeza, mwangaza, azimio, kiwango cha kuonyesha upya, mzunguko, na nafasi ya kila monita, pamoja na ukubwa wa maandishi kwa eneo-kazi lote. Sura hii inahusu paneli hiyo, vitufe vya haraka vinavyoambatana nayo, na faili ya usanidi kwa mambo machache ambayo paneli haiyafikii.

![Paneli ya maonyesho yenye kitelezi cha ukubwa wa maandishi, vitufe vya ukubwa wa kuongeza kutoka 1x hadi 4x, na mpangilio wa monita mbili](images/monitors-display-panel.webp)

### Kuongeza ukubwa

Ukubwa wa kuongeza ni jinsi kila kitu kinavyochorwa kikubwa. Omarchy inaruhusu Hyprland kuchagua kiwango kwa kila monita, hivyo onyesho lenye msongamano wa chini halilazimishwi kutumia 2x. Kama chaguo halikupendezi, kwa mfano kwenye 4K ya inchi 27" au 32", libadilishe:

- Chagua kiwango katika paneli ya maonyesho (`Super + Ctrl + D`), au
- Pitia vile vikuu (1x, 1.25x, 1.5x, 2x, 3x, 4x) kwa `Super + /` kwenda juu zaidi na `Super + Alt + /` kwenda chini zaidi.

Vyovyote vile, mabadiliko hayo hutumika tu kwenye monita unayoiangazia, hivyo skrini ya laptop na onyesho la nje kila moja inaweza kuwa na kiwango chake.

Chaguo zako katika paneli huhifadhiwa kwa kila monita halisi katika `~/.local/state/omarchy/monitors/settings`, hivyo hubaki hata baada ya kuwasha upya na huifuata monita hadi kwenye mlango au kituo chochote itakachochomekwa baadaye.

#### Wakati programu nyingine zinapotoka zikiwa kubwa kupita kiasi

Programu za GTK na X11 hutumia kiwango kimoja kwa skrini zote. Omarchy huweka `GDK_SCALE` kutoka kiwango cha chini kabisa cha monita iliyounganishwa, kikizungushwa hadi namba kamili, hata kabla hujafungua paneli ya maonyesho. Kwenye skrini mbili tofauti, programu hizo zinaweza kuonekana ndogo kidogo kwenye ile yenye msongamano mkubwa zaidi.

Kama kiwango cha kiotomatiki si sahihi kwa onyesho lako, chagua kiwango katika paneli na uanzishe upya programu zinazoonekana vibaya. Kama programu zilizofunguliwa kutoka kwa kianzishi bado zinatumia kiwango cha awali, ondoka kisha uingie tena. Unaweza pia kuweka `GDK_SCALE` kwa mstari kama `hl.env("GDK_SCALE", "1")` katika `~/.config/hypr/monitors.lua`. Kiwango kilichohifadhiwa katika paneli kwa monita iliyounganishwa hutangulia.

### Kufanya maandishi yawe makubwa au madogo zaidi

Kuongeza ukubwa wa monita hubadilisha ukubwa wa kila kitu. Kama unachotaka ni _maandishi_ makubwa au madogo zaidi tu, tumia kitelezi cha ukubwa wa maandishi katika paneli ya maonyesho, au amri iliyo nyuma yake:

```
omarchy display text size 14
```

Hiyo huchukua ukubwa wa pikseli kati ya 9 na 20, na huhamisha kiolesura cha Omarchy, programu za GTK, na terminal yako pamoja, hivyo eneo-kazi lote hubaki katika uwiano. Itumie bila hoja kuona ulipo, na `omarchy display text size reset` kurudi kwenye chaguo-msingi. Foot ndiyo iliyobaki nyuma: haina njia ya kupakia upya usanidi wake, hivyo terminal zinazoendelea hubaki na ukubwa wake wa zamani hadi ufungue mpya.

### Kudhibiti mwangaza

Mwangaza wa monita hudhibitiwa na vitufe maalum vya utendaji vya kuongeza/kupunguza mwangaza. Shikilia `Shift` huku ukivibonyeza kwenda kwenye mwangaza wa juu kabisa au wa chini kabisa. Vitufe hudhibiti onyesho unaloliangazia, hivyo monita za nje hurekebishwa kwa njia sawa na skrini ya laptop, ama kupitia mwanga wa nyuma wa kernel ambao monita huuweka wazi au kupitia DDC/CI (kiwango cha kudhibiti monita kupitia kebo yake).

### Kupanua na kuakisi maonyesho ya laptop

Unapounganisha skrini ya nje kwenye laptop yako, onyesho hupanuliwa kiotomatiki. Unaweza kubadilisha hilo kuwa kuakisi badala yake kwa _Extend_ | _Mirror_ katika paneli ya maonyesho, _Trigger > Hardware_ katika menyu ya Omarchy, au `Super + Ctrl + Alt + Delete`. Hii husaidia hasa kama skrini hiyo ya nje ni projekta, na unataka kuonyesha kitu huku ukifanya kazi.

Unapopanua, kufunga kifuniko kwenye laptop huzima skrini ya ndani kiotomatiki, na kufungua kifuniko huirudisha. Unaweza pia kudhibiti hili mwenyewe kwa kutumia _Trigger > Hardware_ katika menyu ya Omarchy au `Super + Ctrl + Delete`.

Kinachofanywa na kufunga kifuniko hutegemea umeme na skrini:

| Hali | Kufunga kifuniko |
| --- | --- |
| Imeunganishwa kwenye umeme, skrini ya nje imeambatishwa | Laptop hubaki macho, hata kama skrini ya nje itajiondoa kwa muda mfupi |
| Imeunganishwa kwenye umeme, hakuna skrini ya nje | Laptop hujifunga, lakini hailali |
| Kwenye betri | Laptop husimamishwa kama kawaida |

### Kupanga skrini nyingi

Paneli ya maonyesho huchora skrini zako mahali zilipo: buruta moja dhidi ya upande wa nyingine kuihamisha huko, na mpangilio huhifadhiwa pamoja na mipangilio mingine ya kila monita.

Kwa chochote ambacho paneli haikifikii, ongeza maingizo ya `hl.monitor` kwenye `~/.config/hypr/monitors.lua`. Faili hiyo huja na mifano yenye maelezo ya kuweka monita ikiwa imezimwa, hali ambazo paneli haitoi, rangi ya 10-bit, na kiwango cha kuonyesha upya kinachobadilika, na [nyaraka za monita za Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) zina mengine yote. Unaweza pia kuangalia [Hyprmon](https://github.com/erans/hyprmon/), kama ungependa TUI ikusaidie katika kuweka skrini nyingi katika nafasi zake.

Omarchy haihariri kamwe `monitors.lua`, na chaguo zilizofanywa katika paneli hutangulia kuliko kanuni yoyote ya monita hiyo hiyo iliyomo humo. Kama ungependa kuweka monita zako kabisa katika faili hiyo, ongeza `omarchy_monitor_panel_settings = false` humo, na mabadiliko ya paneli yatadumu tu hadi Hyprland ipakie upya.

### Kuhama kati ya skrini

Vitufe vya mishale hufanya kazi katika monita zinazoshiriki ukingo katika mpangilio wako. Skrini zinazogusana tu kwenye kona, au zenye pengo kati yake, si majirani, hivyo tumia `Ctrl + Alt + Tab` kufika kati yake.

| Kitufe cha haraka | Kati ya monita |
| --- | --- |
| `Super + Arrow` | Huhamisha mwelekeo hadi monita iliyo upande huo mara tu kunapokuwa hakuna dirisha lililobaki katika mwelekeo huo |
| `Super + Shift + Arrow` | Hubadilishana na dirisha lililo kwenye monita iliyo upande huo |
| `Super + Alt + Arrow` | Huhamisha dirisha kwenye kikundi kilicho kwenye monita iliyo upande huo |
| `Super + Shift + Ctrl + Arrow` | Huhamisha dirisha hadi monita iliyo upande huo, kwenye eneo la kazi inalolionyesha |
| `Super + Shift + Alt + Arrow` | Huhamisha eneo la kazi hadi monita iliyo upande huo, likihifadhi namba yake ikiwa ni huru |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Huhamisha mwelekeo hadi monita inayofuata au iliyotangulia, bila kujali mpangilio |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Hubaki kwenye monita uliyo juu yake |

### Maeneo ya kazi kwenye kila monita

Kila monita ina maeneo yake ya kazi 1 hadi 10, hivyo `Super + 1` humaanisha daima eneo la kwanza la kazi la monita uliyo juu yake.

Unahitaji mengine haya tu kama unaandika [kanuni za maeneo ya kazi](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) za Hyprland au kanuni za madirisha kwa monita maalum. Nyuma ya pazia, Hyprland bado huweka namba za maeneo ya kazi katika monita zote: skrini yako ya laptop (au monita ya kwanza) hupata 1–10, monita inayofuata 11–20, na kuendelea, na kila monita huhifadhi kundi lake kila unapoichomeka. Tumia namba hizo katika kanuni zako, hivyo eneo la kazi 12 ni eneo la pili la kazi la monita yako ya pili. `~/.local/state/omarchy/monitors/workspaces` huorodhesha kundi gani kila monita inalo.

### Maonyesho ya Apple

Kama unatumia onyesho la Apple, vitufe vya kawaida vya mwangaza vya kibodi pia hufanya kazi kiotomatiki unapoliangazia. Hii hufanywa kupitia mwanga wa nyuma wa kernel wakati onyesho huuweka wazi, na kupitia amri ya `asdcontrol` vinginevyo.

Kwenye mashine za Intel, unganisha kwenye maonyesho ya Apple kwa kutumia kebo ya kawaida ya Thunderbolt. Kwenye mashine nyingine zisizo na Thunderbolt, kwa kawaida itakubidi utumie [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) ili ifanye kazi. Kebo hiyo pia ndiyo inayofanya spika na kamera ya wavuti ya Studio Display zifanye kazi kwa uhakika.

Kama unatumia onyesho la Apple 6K XDR, unaweza kuona skrini ya mzuka katika orodha yako ya `hyprctl monitors`. Unaweza kuzima hii kwa kitu kama `hl.monitor({ output = "DP-2", disabled = true })` katika `~/.config/hypr/monitors.lua`.

### Monita ya kununua

Omarchy iko bora zaidi kwenye onyesho lenye uwezo wa 2x la kiwango cha retina. Hiki ndicho unachohitaji kupata fonti hizo nzuri, kali za watengenezaji programu, na ndicho karibu laptop zote mpya za hali ya juu zenye skrini za azimio kubwa zimeboreshwa kwa ajili yake. Kwenye eneo-kazi, hiyo inamaanisha 5K ya inchi 27" [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) au 6K ya inchi 32" [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
