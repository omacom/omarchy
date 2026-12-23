# Monita

Karibu kila kitu kuhusu skrini zako kimewekwa mahali pamoja: paneli ya onyesho kwenye upau wa juu, ambayo unaifungua kwa kubofya aikoni ya onyesho au kubonyeza `Super + Ctrl + D`. Inaweka kipimo, mwangaza, azimio, kasi ya kuonyesha upya, mzunguko na nafasi ya kila monita, pamoja na ukubwa wa maandishi kwa eneo-kazi lote. Sura hii inahusu paneli, hotiki zinazoendana nayo, na faili ya usanidi kwa mambo machache ambayo paneli haiyafikii.

![Paneli ya onyesho yenye kitelezi cha ukubwa wa maandishi, vitufe vya kipimo kutoka 1x hadi 4x, na mpangilio wa monita mbili](images/monitors-display-panel.webp)

### Kipimo

Kipimo ni jinsi kila kitu kinavyochorwa kikubwa. Omarchy inamruhusu Hyprland kuchagua kipimo kwa kila monita, hivyo onyesho lenye msongamano wa chini halilazimishwi kutumia 2x. Ikiwa chaguo halikupendezi, tuseme kwenye 4K ya inchi 27" au inchi 32", libadilishe:

- Chagua kipimo katika paneli ya onyesho (`Super + Ctrl + D`), au
- Pitia vile vikubwa (1x, 1.25x, 1.6x, 2x, 3x, 4x) kwa `Super + /` ili kwenda juu zaidi na `Super + Alt + /` ili kwenda chini zaidi.

Vyovyote vile, mabadiliko yanatumika tu kwa monita uliyoilenga, hivyo skrini ya kompyuta mpakato na onyesho la nje kila moja inaweza kuwa na kipimo chake.

Machaguo yako katika paneli yanahifadhiwa kwa kila monita halisi katika `~/.local/state/omarchy/monitors/settings`, hivyo yanabaki baada ya kuwasha upya na yanaifuata monita hadi kwenye mlango au doki yoyote itakayochomekwa baadaye.

#### Wakati baadhi ya programu zinatokea kubwa kupita kiasi

Programu za GTK na X11 ndizo tofauti na upimaji wa kila monita. Zinashiriki kipimo kimoja kwa skrini zote, kilichowekwa na kibadilika cha mazingira kinachoitwa `GDK_SCALE`, na zinaanza kuchorwa kwa ajili ya onyesho la 2x hadi uchague kipimo katika paneli ya onyesho. Hivyo kwenye onyesho la 1080p au 1440p zinaweza kutokea kubwa kupita kiasi.

Suluhisho ni kuchagua 1x kwa monita hiyo katika paneli, kisha kufunga na kufungua tena programu zilizokuwa kubwa kupita kiasi, kwa kuwa mabadiliko yanazifikia tu programu zilizoanzishwa baada yake. (Unaweza kufunga madirisha yote mara moja kwa `Ctrl + Alt + Del`!)

Ukishachagua kipimo, `GDK_SCALE` inaifuata monita yenye kipimo cha chini zaidi, hivyo ukiwa na skrini mbili tofauti, programu hizi zinatokea ndogo kidogo kwenye ile yenye msongamano mkubwa zaidi badala ya kuwa kubwa kupita kiasi kwenye nyingine.

### Kufanya maandishi yawe makubwa au madogo zaidi

Upimaji wa monita unabadilisha ukubwa wa kila kitu. Ikiwa unachotaka ni _maandishi_ makubwa au madogo zaidi tu, tumia kitelezi cha ukubwa wa maandishi katika paneli ya onyesho, au amri iliyo nyuma yake:

```
omarchy display text size 14
```

Hiyo inachukua ukubwa wa pikseli kati ya 9 na 20, na inasogeza ganda la Omarchy, programu za GTK, na terminali yako pamoja, hivyo eneo-kazi lote linabaki kwa uwiano. Iendeshe bila hoja ili kuona ulipo, na `omarchy display text size reset` ili kurudi kwenye chaguo-msingi. Foot ndiyo iliyochelewa pekee: haina njia ya kupakia upya usanidi wake, hivyo terminali zinazoendeshwa zinabaki na ukubwa wake wa zamani hadi ufungue mpya.

### Kudhibiti mwangaza

Mwangaza wa monita unadhibitiwa na vitufe maalum vya utendaji vya kuongeza/kupunguza mwangaza. Shikilia `Shift` unapovibonyeza ili kwenda kwenye mwangaza wa juu zaidi au wa chini zaidi. Vitufe vinadhibiti onyesho ulilolilenga, hivyo monita za nje zinarekebishwa kwa njia sawa na skrini ya kompyuta mpakato, ama kupitia mwangaza wa nyuma wa kernel ambao monita inauonyesha au kupitia DDC/CI (kiwango cha kudhibiti monita kupitia kebo yake).

### Kupanua na kuakisi maonyesho ya kompyuta mpakato

Unapounganisha skrini ya nje kwenye kompyuta yako mpakato, onyesho linapanuliwa kiotomatiki. Unaweza kubadilisha hilo kuwa kuakisi badala yake kwa _Extend_ | _Mirror_ katika paneli ya onyesho, _Trigger > Hardware_ katika menyu ya Omarchy, au `Super + Ctrl + Alt + Delete`. Hii inasaidia hasa ikiwa skrini hiyo ya nje ni projekta, na unataka kuonyesha kitu unapofanya kazi.

Unapopanua, kufunga kifuniko kwenye kompyuta mpakato kunazima skrini ya ndani kiotomatiki, na kufungua kifuniko kunaiwasha tena. Unaweza pia kudhibiti hii mwenyewe kwa kutumia _Trigger > Hardware_ katika menyu ya Omarchy au `Super + Ctrl + Delete`.

Kile ambacho kufunga kifuniko hufanya kinategemea nishati na skrini:

| Hali | Kufunga kifuniko |
| --- | --- |
| Imechomekwa, skrini ya nje imeunganishwa | Kompyuta mpakato inabaki macho, hata kama skrini ya nje itajiondoa kwa muda mfupi |
| Imechomekwa, hakuna skrini ya nje | Kompyuta mpakato inajifunga, lakini hailali |
| Kwenye betri | Kompyuta mpakato inasimama kama kawaida |

### Kupanga skrini nyingi

Paneli ya onyesho inachora skrini zako mahali zilipo: buruta moja dhidi ya upande wa nyingine ili kuihamishia huko, na mpangilio unahifadhiwa pamoja na mipangilio mingine ya kila monita.

Kwa chochote ambacho paneli haikishughulikii, ongeza ingizo za `hl.monitor` kwenye `~/.config/hypr/monitors.lua`. Faili linakuja na mifano iliyotiwa maoni ya kuweka monita ikiwa imezimwa, modi ambazo paneli haitoi, rangi ya biti 10, na kasi ya kuonyesha upya inayobadilika, na [nyaraka za monita za Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) zina mengine. Unaweza pia kuangalia [Hyprmon](https://github.com/erans/hyprmon/), ikiwa ungependa TUI ikusaidie kupanga nafasi za skrini nyingi.

Omarchy haihariri kamwe `monitors.lua`, na machaguo yaliyofanywa katika paneli yanachukua nafasi ya kwanza kuliko kanuni yoyote ya monita hiyo hiyo iliyomo humo. Ikiwa ungependa kuweka monita zako yote katika faili hiyo, ongeza `omarchy_monitor_panel_settings = false` humo, na mabadiliko ya paneli yatadumu tu hadi Hyprland ipakie upya.

### Kusonga kati ya skrini

Vitufe vya mishale vinafanya kazi kati ya monita zinazoshiriki ukingo katika mpangilio wako. Skrini zinazogusana tu kwenye kona, au zenye pengo kati yake, si majirani, hivyo tumia `Ctrl + Alt + Tab` kusonga kati yake.

| Hotiki | Kati ya monita |
| --- | --- |
| `Super + Arrow` | Inahamisha mwelekeo hadi kwenye monita iliyo upande huo mara tu pasipobaki dirisha katika mwelekeo huo |
| `Super + Shift + Arrow` | Inabadilishana na dirisha kwenye monita iliyo upande huo |
| `Super + Alt + Arrow` | Inahamisha dirisha hadi kwenye kikundi kwenye monita iliyo upande huo |
| `Super + Shift + Ctrl + Arrow` | Inahamisha dirisha hadi kwenye monita iliyo upande huo, kwenye nafasi ya kazi inayoiionyesha |
| `Super + Shift + Alt + Arrow` | Inahamisha nafasi ya kazi hadi kwenye monita iliyo upande huo, ikiweka namba yake ikiwa iko huru |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Inahamisha mwelekeo hadi kwenye monita inayofuata au iliyotangulia, vyovyote mpangilio ulivyo |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Inabaki kwenye monita uliyo nayo |

### Nafasi za kazi kwenye kila monita

Kila monita ina nafasi za kazi 1 hadi 10 za kwake, hivyo `Super + 1` daima inamaanisha nafasi ya kwanza ya kazi ya monita uliyo nayo.

Unahitaji tu sehemu iliyobaki ya hii ikiwa unaandika [kanuni za nafasi za kazi](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) za Hyprland au kanuni za madirisha kwa monita maalum. Nyuma ya pazia, Hyprland bado inahesabu nafasi za kazi katika monita zote: skrini yako ya kompyuta mpakato (au monita ya kwanza) inapata 1–10, monita inayofuata 11–20, na kadhalika, na kila monita inaweka kitalu chake kila unapoichomeka. Tumia namba hizo katika kanuni zako, hivyo nafasi ya kazi 12 ni nafasi ya pili ya kazi ya monita yako ya pili. `~/.local/state/omarchy/monitors/workspaces` inaorodhesha ni kitalu gani kila monita inacho.

### Maonyesho ya Apple

Ikiwa unatumia onyesho la Apple, vitufe vya kawaida vya mwangaza vya kibodi pia vinafanya kazi kiotomatiki unapolilenga. Hii inafanywa kupitia mwangaza wa nyuma wa kernel wakati onyesho linauonyesha, na kupitia amri ya `asdcontrol` vinginevyo.

Kwenye mashine za Intel, unganisha kwenye maonyesho ya Apple kwa kutumia kebo ya kawaida ya Thunderbolt. Kwenye mashine nyingine zisizo na Thunderbolt, kwa kawaida itabidi utumie [kebo ya DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) ili ifanye kazi. Kebo hiyo pia ndiyo inayofanya spika na kamera ya wavuti ya Studio Display zifanye kazi kwa uhakika.

Ikiwa unatumia onyesho la Apple 6K XDR, unaweza kuona skrini hewa katika orodha yako ya `hyprctl monitors`. Unaweza kuzima hii kwa kitu kama `hl.monitor({ output = "DP-2", disabled = true })` katika `~/.config/hypr/monitors.lua`.

### Monita gani ya kununua

Omarchy iko bora zaidi kwenye onyesho la daraja la retina lenye uwezo wa 2x. Hiki ndicho unachohitaji kupata fonti hizo nzuri, kali za watengenezaji programu, na ndicho ambacho karibu kompyuta mpakato zote mpya za hali ya juu zenye skrini za azimio la juu zimeboreshwa kwa ajili yake. Kwenye eneo-kazi, hiyo inamaanisha [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ya inchi 27" ya 5K au [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) ya inchi 32" ya 6K.
