# Monita

Omarchy iko bora zaidi kwenye onyesho la daraja la retina lenye uwezo wa 2x. Hii ndiyo unayohitaji ili kupata fonti hizo nzuri na kali za kiprogramu. Ndicho karibu kompyuta mpakato zote mpya za kifahari zenye skrini za msongo wa juu zimeboreshwa kukitumia. Ndicho ungependa kutumia kwenye 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) au 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy huruhusu Hyprland kuchagua kipimo kwa kila monita, kwa hivyo onyesho lenye msongamano wa chini halilazimishwi kuwa 2x. Ikiwa chaguo halijakufaa, kwa mfano kwenye 27" au 32" 4K, chagua kipimo cha sehemu kutoka kwenye paneli ya onyesho iliyo kwenye upau wa juu (`Super + Ctrl + D`), au weka chaguo-msingi kwa kila monita kwa kufungua `~/.config/hypr/monitors.lua` na kubadilisha kwenda kwenye pendekezo la mchanganyiko huo:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

Programu za GTK na X11 ndizo tofauti: huanza kuchorwa kwa onyesho la 2x hadi uchague kipimo kwenye paneli ya onyesho. Ikiwa unatumia onyesho la 1080p au 1440p na zinatokea kubwa kupita kiasi, chagua 1x kwenye paneli, au jiwekee mwenyewe:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Mabadiliko ya `GDK_SCALE` hutumika kwa programu zinazoanzishwa baada ya mabadiliko (na GTK hutambua nambari kamili tu, kwa hivyo iweke kwenye nambari kamili iliyo karibu zaidi na kipimo cha monita yako). Kwa hivyo hakikisha unafunga madirisha uliyo nayo ambayo ni makubwa kupita kiasi baada ya mabadiliko (au funga madirisha yote kwa `Ctrl + Alt + Del`!).

Unaweza pia kupita haraka kwenye uwiano mkuu wa kupima monita (1x, 1.25x, 1.6x, 2x, 3x, 4x) kwa kutumia `Super + /` kwenda juu zaidi na `Super + Alt + /` kwenda chini zaidi, au chagua moja kutoka kwenye paneli ya onyesho iliyo kwenye upau wa juu. Haya hubadilisha monita uliyolenga tu, kwa hivyo skrini ya kompyuta mpakato na onyesho la nje kila moja inaweza kuwa na kipimo chake. Paneli pia huweka mwangaza, msongo, kiwango cha kuonyesha upya na mzunguko wa kila monita, na ina kitelezi cha ukubwa wa maandishi kilichoelezwa hapa chini. Machaguo yako huhifadhiwa kwa monita hiyo halisi katika `~/.local/state/omarchy/monitors/settings`, kwa hivyo hudumu baada ya kuwasha upya na huifuata monita kwenda kwenye mlango au doki yoyote itakayochomekwa baadaye. Huchukua nafasi ya kwanza kuliko kanuni yoyote ya monita hiyo hiyo katika `~/.config/hypr/monitors.lua`, ambayo Omarchy haihariri kamwe. Ikiwa ungependa kuweka monita zako zote katika faili hiyo, ongeza `omarchy_monitor_panel_settings = false` humo, na mabadiliko ya paneli yatadumu tu hadi Hyprland inapopakizwa upya. Kwa kuwa `GDK_SCALE` ni thamani moja kwa skrini zote, kipimo kilichochaguliwa huiweka kutoka kwenye monita yenye kipimo cha chini zaidi, kwa hivyo programu za X11 hutokea ndogo kidogo kwenye skrini yenye msongamano mkubwa zaidi badala ya kuwa kubwa kupita kiasi kwenye nyingine.

### Kufanya maandishi kuwa makubwa au madogo zaidi

Kupima monita hubadilisha ukubwa wa kila kitu. Ikiwa unachotaka ni maandishi makubwa au madogo _zaidi_ tu, kuna kifundo kimoja kwa ajili ya hilo:

```
omarchy display text size 14
```

Hiyo huchukua ukubwa wa pikseli kati ya 9 na 20, na husogeza ganda la Omarchy, programu za GTK, na terminali yako kwa pamoja, kwa hivyo eneo-kazi lote hubaki kwa uwiano. Iendeshe bila hoja ili kuona ulipo sasa, na `omarchy display text size reset` ili kurudi kwenye chaguo-msingi. Foot ndiyo iliyobaki nyuma pekee: haina njia ya kupakiza upya usanidi wake, kwa hivyo terminali zinazoendelea huendelea na ukubwa wao wa zamani hadi ufungue mpya.

### Kupanua na kuakisi maonyesho ya kompyuta mpakato

Unapounganisha skrini ya nje kwenye kompyuta mpakato yako, onyesho hupanuliwa kiotomatiki. Lakini unaweza kubadilisha hilo kuwa kuakisi badala yake kwa _Extend_ | _Mirror_ katika paneli ya onyesho iliyo kwenye upau wa juu, _Trigger > Hardware_ katika menyu ya Omarchy, au `Super + Ctrl + Alt + Delete`. Hii ni muhimu hasa ikiwa skrini hiyo ya nje ni projekta, na unataka kuonyesha kitu huku ukifanya kazi.

Unapopanua, kufunga kifuniko cha kompyuta mpakato kutazima skrini ya ndani kiotomatiki. Kufungua kifuniko kutairejesha. Unaweza pia kudhibiti hili mwenyewe kwa kutumia _Trigger > Hardware_ katika menyu ya Omarchy au `Super + Ctrl + Delete`.

Wakati kompyuta mpakato imechomekwa kwenye nishati, kufunga kifuniko kamwe hakuiweki usingizini, kwa hivyo kompyuta mpakato iliyodokiwa hubaki macho hata kama skrini ya nje itajiondoa kwa muda mfupi. Bila skrini ya nje iliyoambatishwa, kufunga kifuniko ukiwa kwenye nishati huifunga tu. Kwenye betri, kufunga kifuniko husimamisha kama kawaida.

### Kupanga skrini nyingi

Hyprland hufanya kazi vizuri sana na skrini nyingi. Paneli ya onyesho iliyo kwenye upau wa juu huzichora mahali zilipo: buruta moja dhidi ya upande wa nyingine ili kuihamishia huko, na mpangilio huhifadhiwa pamoja na mipangilio mingine ya kila monita. Kwa chochote ambacho paneli haishughulikii, soma zaidi kuhusu jinsi ya kuzipanga katika [nyaraka za monita za Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/). Katika Omarchy, hizi huingia katika `~/.config/hypr/monitors.lua` kama viingilio vya `hl.monitor` — faili huja na mifano iliyotiwa maoni kwa ajili ya kuweka monita imezimwa, modi ambazo paneli haitoi, rangi ya 10-bit, na kiwango cha kuonyesha upya kinachobadilika.

Kila monita ina nafasi zake za kazi 1 hadi 10, kwa hivyo `Super + 1` daima humaanisha nafasi ya kwanza ya kazi ya monita uliyo nayo. Nyuma ya pazia, Hyprland bado huweka nambari za nafasi za kazi kwenye monita zote: skrini ya kompyuta mpakato yako (au monita ya kwanza) hupata 1–10, monita inayofuata 11–20, na kuendelea hivyo, na kila monita huhifadhi kitalu chake kila unapoichomeka. Tumia nambari hizo ikiwa unaandika [kanuni za nafasi za kazi](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) au kanuni za madirisha kwa monita maalum, kwa hivyo nafasi ya kazi 12 ni nafasi ya pili ya kazi ya monita yako ya pili. `~/.local/state/omarchy/monitors/workspaces` huorodhesha kitalu ambacho kila monita inacho.

Vitufe vya mishale hufanya kazi kwenye monita zinazoshiriki ukingo katika mpangilio wako. Skrini zinazogusana kwenye kona tu, au zenye pengo kati yake, si majirani, kwa hivyo tumia `Ctrl + Alt + Tab` kufika kati yake.

| Hotkey | Across monitors |
| --- | --- |
| `Super + Arrow` | Husogeza ulengaji kwenye monita iliyo upande huo mara tu pasipokuwa na dirisha lililobaki katika mwelekeo huo |
| `Super + Shift + Arrow` | Hubadilishana na dirisha lililo kwenye monita iliyo upande huo |
| `Super + Alt + Arrow` | Husogeza dirisha kwenye kikundi kilicho kwenye monita iliyo upande huo |
| `Super + Shift + Ctrl + Arrow` | Husogeza dirisha kwenye monita iliyo upande huo, kwenye nafasi ya kazi inayoonyesha |
| `Super + Shift + Alt + Arrow` | Husogeza nafasi ya kazi kwenye monita iliyo upande huo, ikihifadhi nambari yake ikiwa iko wazi |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Husogeza ulengaji kwenye monita inayofuata au iliyotangulia, vyovyote mpangilio ulivyo |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Hubaki kwenye monita uliyo nayo |

Unaweza pia kuangalia [Hyprmon](https://github.com/erans/hyprmon/), ikiwa ungependa TUI ikusaidie katika uwekaji wa skrini nyingi.

### Kudhibiti mwangaza

Mwangaza wa monita hudhibitiwa na vitufe maalum vya utendaji vya kuongeza/kupunguza mwangaza. Ikiwa utashikilia shift huku ukibonyeza vitufe hivi, utaenda kwenye mwangaza wa juu zaidi au wa chini zaidi. Vitufe hudhibiti onyesho ulilolenga, kwa hivyo monita za nje zinazozungumza DDC/CI hurekebishwa kwa njia sawa na skrini ya kompyuta mpakato.

### Maonyesho ya Apple

Ikiwa unatumia onyesho la Apple, vitufe vya kawaida vya mwangaza vya kibodi pia vitafanya kazi kiotomatiki, ikiwa umelenga onyesho la Apple. Hii hufanywa kupitia amri ya `asdcontrol`.

Kumbuka kuwa ikiwa unatumia onyesho la Apple 6K XDR, unaweza kuona skrini ya mzuka katika orodha yako ya `hyprctl monitors`. Unaweza kuzima hii kwa kitu kama `hl.monitor({ output = "DP-2", disabled = true })` katika `~/.config/hypr/monitors.lua`.

Kwenye mashine za Intel, unapaswa kuunganisha kwenye maonyesho ya Apple kwa kutumia kebo ya kawaida ya Thunderbolt. Kwenye mashine nyingine zisizo na Thunderbolt, kwa kawaida itakubidi utumie [kebo ya DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) ili ifanye kazi.
