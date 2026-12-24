# Skrini

Karibu kila kitu kuhusu skrini zako kimewekwa mahali pamoja: paneli ya onyesho kwenye upau wa juu, ambayo unaifungua kwa kubofya aikoni ya onyesho au kubonyeza `Super + Ctrl + D`. Inaweka kipimo, mwangaza, azimio, kasi ya uonyeshaji upya, mzunguko, na mahali pa kila skrini, pamoja na ukubwa wa maandishi kwa eneo-kazi lote. Sura hii inashughulikia paneli, hotkey zinazoambatana nayo, na faili ya usanidi kwa mambo machache ambayo paneli haiyafikii.

![Paneli ya onyesho yenye kitelezi cha ukubwa wa maandishi, vitufe vya kipimo kutoka 1x hadi 4x, na mpangilio wa skrini mbili](images/monitors-display-panel.webp)

### Kipimo

Kipimo ni ukubwa wa jinsi kila kitu kinavyochorwa. Omarchy inamruhusu Hyprland kuchagua kipimo kwa kila skrini, ili onyesho lenye msongamano wa chini lisilazimishwe kuwa 2x. Kama chaguo halikupendezi, tuseme kwenye 4K ya inchi 27" au inchi 32", libadilishe:

- Chagua kipimo katika paneli ya onyesho (`Super + Ctrl + D`), au
- Pitia vile vikubwa (1x, 1.25x, 1.5x, 2x, 3x, 4x) kwa `Super + /` kwenda juu zaidi na `Super + Alt + /` kwenda chini zaidi.

Vyovyote vile, mabadiliko yanatumika tu kwa skrini uliyolenga, hivyo skrini ya laptop na onyesho la nje kila moja inaweza kuwa na kipimo chake.

Chaguo zako katika paneli zinahifadhiwa kwa kila skrini halisi katika `~/.local/state/omarchy/monitors/settings`, hivyo zinadumu baada ya kuwasha upya na zinafuata skrini hadi kwenye mlango au doki yoyote itakayochomekwa baadaye.

#### Wakati programu zingine zinatoka kubwa kupita kiasi

Programu za GTK na X11 ndizo ubaguzi kwa ukubwa wa kila skrini. Zinashiriki kipimo kimoja kwa skrini zote, kilichowekwa na kigezo cha mazingira kiitwacho `GDK_SCALE`, na zinaanza kuchorwa kwa onyesho la 2x hadi utakapochagua kipimo katika paneli ya onyesho. Hivyo kwenye onyesho la 1080p au 1440p zinaweza kutoka kubwa kupita kiasi.

Suluhisho ni kuchagua 1x kwa skrini hiyo katika paneli, kisha kuacha na kufungua upya programu zilizokuwa kubwa kupita kiasi, kwa kuwa mabadiliko yanafikia tu programu zilizozinduliwa baada yake. (Unaweza kufunga madirisha yote mara moja kwa `Ctrl + Alt + Del`!)

Ukishachagua kipimo, `GDK_SCALE` inafuata skrini yenye kipimo cha chini zaidi, hivyo ukiwa na skrini mbili tofauti, programu hizi zinatoka ndogo kidogo kwenye ile yenye msongamano mkubwa zaidi badala ya kuwa kubwa kupita kiasi kwenye nyingine.

### Kufanya maandishi kuwa makubwa au madogo zaidi

Ukubwa wa skrini hubadilisha ukubwa wa kila kitu. Kama unachotaka ni _maandishi_ makubwa au madogo zaidi tu, tumia kitelezi cha ukubwa wa maandishi katika paneli ya onyesho, au amri iliyo nyuma yake:

```
omarchy display text size 14
```

Hiyo inachukua ukubwa wa pikseli kati ya 9 na 20, na inasogeza shell ya Omarchy, programu za GTK, na terminali yako pamoja, hivyo eneo-kazi lote linabaki kwa uwiano. Iendeshe bila hoja yoyote kuona ulipo, na `omarchy display text size reset` kurudi kwenye chaguo-msingi. Foot ndiyo iliyobaki nyuma: haina njia ya kupakia upya usanidi wake, hivyo terminali zinazoendeshwa zinabaki na ukubwa wao wa zamani hadi ufungue mpya.

### Kudhibiti mwangaza

Mwangaza wa skrini unadhibitiwa na vitufe maalum vya utendaji vya kuongeza/kupunguza mwangaza. Shikilia `Shift` unapovibonyeza kwenda kwenye mwangaza wa juu zaidi au wa chini zaidi. Vitufe vinadhibiti onyesho ulilolenga, hivyo skrini za nje zinarekebishwa kwa njia sawa na skrini ya laptop, ama kupitia mwangaza wa nyuma wa kernel ambao skrini inaonyesha au kupitia DDC/CI (kiwango cha kudhibiti skrini kupitia kebo yake).

### Kupanua na kuakisi maonyesho ya laptop

Unapounganisha skrini ya nje kwenye laptop yako, onyesho linapanuliwa kiotomatiki. Unaweza kubadilisha hilo kuwa kuakisi badala yake kwa _Extend_ | _Mirror_ katika paneli ya onyesho, _Trigger > Hardware_ katika menyu ya Omarchy, au `Super + Ctrl + Alt + Delete`. Hii inasaidia hasa kama skrini hiyo ya nje ni projekta, na unataka kuonyesha kitu huku ukifanya kazi.

Unapopanua, kufunga mfuniko kwenye laptop kunazima skrini ya ndani kiotomatiki, na kufungua mfuniko kunairejesha. Unaweza pia kudhibiti hili mwenyewe kwa kutumia _Trigger > Hardware_ katika menyu ya Omarchy au `Super + Ctrl + Delete`.

Kile ambacho kufunga mfuniko hufanya kinategemea nishati na skrini:

| Hali | Kufunga mfuniko |
| --- | --- |
| Imechomekwa kwenye nishati, skrini ya nje imeambatishwa | Laptop inabaki macho, hata kama skrini ya nje itajiondoa kwa muda mfupi |
| Imechomekwa kwenye nishati, hakuna skrini ya nje | Laptop inajifunga, lakini hailali |
| Kwenye betri | Laptop inasimama kama kawaida |

### Kupanga skrini nyingi

Paneli ya onyesho inachora skrini zako zilipo: buruta moja dhidi ya upande wa nyingine kuisogeza hapo, na mpangilio unahifadhiwa pamoja na mipangilio mingine ya kila skrini.

Kwa chochote ambacho paneli haishughulikii, ongeza maingizo ya `hl.monitor` kwenye `~/.config/hypr/monitors.lua`. Faili linakuja na mifano iliyotiwa maoni kwa ajili ya kuweka skrini ikiwa imezimwa, modi ambazo paneli haitoi, rangi ya biti 10, na kasi ya uonyeshaji upya inayobadilika, na [nyaraka za skrini za Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) zina mengine. Unaweza pia kuangalia [Hyprmon](https://github.com/erans/hyprmon/), kama ungependa TUI ikusaidie na uwekaji wa skrini nyingi.

Omarchy haihariri kamwe `monitors.lua`, na chaguo zilizofanywa katika paneli zinatangulia kuliko kanuni yoyote ya skrini hiyo hiyo iliyomo. Kama ungependelea kuweka skrini zako kabisa katika faili hilo, ongeza `omarchy_monitor_panel_settings = false` ndani yake, na mabadiliko ya paneli yatadumu tu hadi Hyprland ipakie upya.

### Kusonga kati ya skrini

Vitufe vya mishale vinafanya kazi kupitia skrini zinazoshiriki ukingo katika mpangilio wako. Skrini zinazogusana tu kwenye kona, au zenye pengo kati yazo, si majirani, hivyo tumia `Ctrl + Alt + Tab` kupita kati yazo.

| Kitufe cha mkato | Kupitia skrini |
| --- | --- |
| `Super + Arrow` | Inasogeza mwelekeo kwenye skrini iliyo upande huo mara tu hakuna dirisha lililobaki katika mwelekeo huo |
| `Super + Shift + Arrow` | Inabadilishana na dirisha kwenye skrini iliyo upande huo |
| `Super + Alt + Arrow` | Inasogeza dirisha kwenye kundi kwenye skrini iliyo upande huo |
| `Super + Shift + Ctrl + Arrow` | Inasogeza dirisha kwenye skrini iliyo upande huo, kwenye eneo la kazi inalolionyesha |
| `Super + Shift + Alt + Arrow` | Inasogeza eneo la kazi kwenye skrini iliyo upande huo, ikiweka namba yake kama iko wazi |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Inasogeza mwelekeo kwenye skrini inayofuata au iliyotangulia, vyovyote mpangilio ulivyo |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Inabaki kwenye skrini uliyopo |

### Maeneo ya kazi kwenye kila skrini

Kila skrini ina maeneo ya kazi 1 hadi 10 yake yenyewe, hivyo `Super + 1` daima inamaanisha eneo la kazi la kwanza la skrini uliyopo.

Unahitaji tu sehemu iliyobaki ya hii kama unaandika [kanuni za eneo la kazi](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) za Hyprland au kanuni za madirisha kwa skrini maalum. Nyuma ya pazia, Hyprland bado inaweka namba za maeneo ya kazi kupitia skrini zote: skrini ya laptop yako (au skrini ya kwanza) inapata 1–10, skrini inayofuata 11–20, na kadhalika, na kila skrini inabaki na fungu lake kila unapoichomeka. Tumia namba hizo katika kanuni zako, hivyo eneo la kazi 12 ni eneo la kazi la pili la skrini yako ya pili. `~/.local/state/omarchy/monitors/workspaces` inaorodhesha ni fungu gani kila skrini inalo.

### Maonyesho ya Apple

Kama unatumia onyesho la Apple, vitufe vya kawaida vya mwangaza vya kibodi pia vinafanya kazi kiotomatiki unapolilenga. Hii inafanywa kupitia mwangaza wa nyuma wa kernel wakati onyesho linaonyesha moja, na kupitia amri ya `asdcontrol` vinginevyo.

Kwenye mashine za Intel, unganisha kwenye maonyesho ya Apple kwa kutumia kebo ya kawaida ya Thunderbolt. Kwenye mashine zingine zisizo na Thunderbolt, kwa kawaida itakubidi utumie [kebo ya DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) ili ifanye kazi. Kebo hiyo pia ndiyo inayofanya spika na webcam ya Studio Display zifanye kazi kwa uhakika.

Kama unatumia onyesho la Apple 6K XDR, unaweza kuona skrini ya mzuka katika orodha yako ya `hyprctl monitors`. Unaweza kuzima hii kwa kitu kama `hl.monitor({ output = "DP-2", disabled = true })` katika `~/.config/hypr/monitors.lua`.

### Skrini gani ya kununua

Omarchy iko bora zaidi kwenye onyesho la kiwango cha retina lenye uwezo wa 2x. Hiki ndicho unachohitaji kupata fonti hizo nzuri, kali za watengenezaji programu, na ndicho ambacho karibu laptop zote mpya za premium zenye skrini za azimio la juu zimeboreshwa kwa ajili yake. Kwenye eneo-kazi, hiyo inamaanisha 5K ya inchi 27" [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) au 6K ya inchi 32" [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
