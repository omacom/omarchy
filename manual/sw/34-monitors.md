# Monita

Karibu kila kitu kuhusu skrini zako kimewekwa mahali pamoja: paneli ya kuonyesha iliyo kwenye upau wa juu, ambayo unaifungua kwa kubofya aikoni ya kuonyesha au kubonyeza `Super + Ctrl + D`. Inaweka kwa kila monita ukubwa wa kuonyesha, mwangaza, azimio, kasi ya kuonyesha upya, mzunguko, na mahali, pamoja na ukubwa wa maandishi kwa dawati lote. Sura hii inahusu paneli hiyo, vitufe vya haraka vinavyoenda nayo, na faili ya usanidi kwa mambo machache ambayo paneli haifikii.

![Paneli ya kuonyesha yenye kitelezi cha ukubwa wa maandishi, vitufe vya ukubwa wa kuonyesha kutoka 1x hadi 4x, na mpangilio wa monita mbili](images/monitors-display-panel.webp)

### Ukubwa wa kuonyesha

Ukubwa wa kuonyesha ndio jinsi kila kitu kinavyochorwa kikubwa. Omarchy inaruhusu Hyprland kuchagua ukubwa wa kuonyesha kwa kila monita, hivyo skrini yenye msongamano mdogo hailazimishwi kutumia 2x. Kama chaguo hilo halikupendezi, tuseme kwenye 4K ya 27" au 32", libadilishe:

- Chagua ukubwa wa kuonyesha kwenye paneli ya kuonyesha (`Super + Ctrl + D`), au
- Pitia zile kuu (1x, 1.25x, 1.6x, 2x, 3x, 4x) kwa `Super + /` kwenda juu zaidi na `Super + Alt + /` kwenda chini zaidi.

Kwa njia yoyote, mabadiliko yanatumika tu kwa monita uliyolenga, hivyo skrini ya laptop na skrini ya nje kila moja inaweza kuwa na ukubwa wake wa kuonyesha.

Chaguo zako kwenye paneli huhifadhiwa kwa kila monita halisi katika `~/.local/state/omarchy/monitors/settings`, hivyo zinadumu hata baada ya kuwasha upya na zinafuata monita kwenye mlango au doki yoyote itakayochomekwa baadaye.

#### Wakati baadhi ya programu zinapotoka kubwa kupita kiasi

Programu za GTK na X11 ndizo ubaguzi kwa ukubwa wa kuonyesha wa kila monita. Zinashiriki ukubwa mmoja wa kuonyesha kwa skrini zote, uliowekwa na kibadilika cha mazingira kinachoitwa `GDK_SCALE`, na zinaanza kuchorwa kwa skrini ya 2x hadi uchague ukubwa wa kuonyesha kwenye paneli ya kuonyesha. Hivyo kwenye skrini ya 1080p au 1440p zinaweza kutoka kubwa kupita kiasi.

Suluhisho ni kuchagua 1x kwa monita hiyo kwenye paneli, kisha funga na ufungue upya programu zilizokuwa kubwa kupita kiasi, kwa kuwa mabadiliko yanafikia tu programu zilizozinduliwa baada yake. (Unaweza kufunga madirisha yote mara moja kwa `Ctrl + Alt + Del`!)

Ukishachagua ukubwa wa kuonyesha, `GDK_SCALE` inafuata monita yenye ukubwa wa chini zaidi wa kuonyesha, hivyo ukiwa na skrini mbili tofauti, programu hizi hutoka ndogo kidogo kwenye ile yenye msongamano mkubwa zaidi badala ya kuwa kubwa kupita kiasi kwenye nyingine.

### Kufanya maandishi yawe makubwa au madogo

Ukubwa wa kuonyesha wa monita hubadilisha ukubwa wa kila kitu. Kama unachotaka ni _maandishi_ makubwa au madogo tu, tumia kitelezi cha ukubwa wa maandishi kwenye paneli ya kuonyesha, au amri iliyo nyuma yake:

```
omarchy display text size 14
```

Hiyo inachukua ukubwa wa pikseli kati ya 9 na 20, na inasogeza ganda la Omarchy, programu za GTK, na terminal yako pamoja, hivyo dawati lote linabaki kwa uwiano. Iendeshe bila hoja yoyote kuona ulipo, na `omarchy display text size reset` kurudi kwenye chaguo-msingi. Foot ndiyo iliyobaki nyuma: haina njia ya kupakia upya usanidi wake, hivyo terminal zinazoendeshwa hubaki na ukubwa wao wa zamani hadi ufungue mpya.

### Kudhibiti mwangaza

Mwangaza wa monita unadhibitiwa na vitufe maalum vya utendaji vya kuongeza/kupunguza mwangaza. Shikilia `Shift` huku ukivibonyeza kwenda kwenye mwangaza wa juu zaidi au wa chini zaidi. Vitufe vinadhibiti skrini uliyolenga, hivyo monita za nje zinazozungumza DDC/CI (kiwango cha kudhibiti monita kupitia kebo yake) hurekebishwa kwa njia sawa na skrini ya laptop.

### Kupanua na kunakili skrini za laptop

Unapounganisha skrini ya nje kwenye laptop yako, onyesho hupanuliwa kiotomatiki. Unaweza kubadilisha hilo kuwa kunakili badala yake kwa _Extend_ | _Mirror_ kwenye paneli ya kuonyesha, _Trigger > Hardware_ kwenye menyu ya Omarchy, au `Super + Ctrl + Alt + Delete`. Hii ni muhimu hasa kama skrini hiyo ya nje ni projekta, na unataka kuonyesha kitu huku ukifanya kazi.

Unapopanua, kufunga kifuniko cha laptop huzima skrini ya ndani kiotomatiki, na kufungua kifuniko huiwasha tena. Unaweza pia kudhibiti hii mwenyewe kwa kutumia _Trigger > Hardware_ kwenye menyu ya Omarchy au `Super + Ctrl + Delete`.

Kile ambacho kufunga kifuniko hufanya kinategemea nishati na skrini:

| Hali | Kufunga kifuniko |
| --- | --- |
| Imechomekwa kwenye umeme, skrini ya nje imeunganishwa | Laptop inabaki macho, hata kama skrini ya nje itajiondoa kwa muda mfupi |
| Imechomekwa kwenye umeme, hakuna skrini ya nje | Laptop inafunga, lakini hailali |
| Inatumia betri | Laptop inasimamishwa kama kawaida |

### Kupanga skrini nyingi

Paneli ya kuonyesha huchora skrini zako mahali zilipo: buruta moja dhidi ya upande wa nyingine kuihamisha huko, na mpangilio huhifadhiwa pamoja na mipangilio mingine ya kila monita.

Kwa chochote ambacho paneli haishughulikii, ongeza maingizo ya `hl.monitor` kwenye `~/.config/hypr/monitors.lua`. Faili linakuja na mifano iliyotiwa maoni ya kuweka monita ikiwa imezimwa, modi ambazo paneli haitoi, rangi ya 10-bit, na kasi inayobadilika ya kuonyesha upya, na [nyaraka za monita za Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) zina mengine. Unaweza pia kuangalia [Hyprmon](https://github.com/erans/hyprmon/), kama ungependa TUI ikusaidie na upangaji wa skrini nyingi.

Omarchy haihariri kamwe `monitors.lua`, na chaguo zilizofanywa kwenye paneli hutangulia kuliko kanuni yoyote ya monita hiyo hiyo iliyomo. Kama ungependa kuweka monita zako kabisa kwenye faili hilo, ongeza `omarchy_monitor_panel_settings = false` ndani yake, na mabadiliko ya paneli yatadumu tu hadi Hyprland ipakie upya.

### Kusonga kati ya skrini

Vitufe vya mishale vinafanya kazi kupitia monita zinazoshiriki ukingo kwenye mpangilio wako. Skrini zinazogusana tu kwenye kona, au zenye pengo kati yao, si majirani, hivyo tumia `Ctrl + Alt + Tab` kusonga kati yao.

| Vitufe vya haraka | Kupitia monita |
| --- | --- |
| `Super + Arrow` | Husogeza lengo kwenye monita iliyo upande huo mara tu pasipobaki dirisha lolote kuelekea mwelekeo huo |
| `Super + Shift + Arrow` | Hubadilishana na dirisha lililo kwenye monita iliyo upande huo |
| `Super + Alt + Arrow` | Husogeza dirisha kwenye kikundi kwenye monita iliyo upande huo |
| `Super + Shift + Ctrl + Arrow` | Husogeza dirisha kwenye monita iliyo upande huo, kwenye eneo la kazi inalolionyesha |
| `Super + Shift + Alt + Arrow` | Husogeza eneo la kazi kwenye monita iliyo upande huo, ikihifadhi nambari yake kama iko wazi |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Husogeza lengo kwenye monita inayofuata au iliyotangulia, bila kujali mpangilio |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Hubaki kwenye monita uliyopo |

### Maeneo ya kazi kwenye kila monita

Kila monita ina maeneo yake ya kazi 1 hadi 10, hivyo `Super + 1` daima inamaanisha eneo la kazi la kwanza la monita uliyopo.

Unahitaji mengine haya tu kama unaandika [kanuni za maeneo ya kazi](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) za Hyprland au kanuni za madirisha kwa monita maalum. Nyuma ya pazia, Hyprland bado huweka nambari za maeneo ya kazi kupitia monita zote: skrini yako ya laptop (au monita ya kwanza) hupata 1–10, monita inayofuata 11–20, na kuendelea, na kila monita huhifadhi kizuizi chake kila unapoichomeka. Tumia nambari hizo kwenye kanuni zako, hivyo eneo la kazi 12 ni eneo la kazi la pili la monita yako ya pili. `~/.local/state/omarchy/monitors/workspaces` inaorodhesha ni kizuizi gani kila monita inacho.

### Skrini za Apple

Kama unatumia skrini ya Apple, vitufe vya kawaida vya mwangaza vya kibodi pia hufanya kazi kiotomatiki unapolenga skrini hiyo. Hii inafanywa kupitia amri ya `asdcontrol`.

Kwenye mashine za Intel, unganisha kwenye skrini za Apple kwa kutumia kebo ya kawaida ya Thunderbolt. Kwenye mashine nyingine zisizo na Thunderbolt, kwa kawaida itakubidi utumie [kebo ya DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) ili ifanye kazi. Kebo hiyo pia ndiyo inayofanya spika na kamera ya wavuti ya Studio Display kufanya kazi kwa uhakika.

Kama unatumia skrini ya Apple 6K XDR, unaweza kuona skrini hewa kwenye orodha yako ya `hyprctl monitors`. Unaweza kuzima hii kwa kitu kama `hl.monitor({ output = "DP-2", disabled = true })` katika `~/.config/hypr/monitors.lua`.

### Monita gani ya kununua

Omarchy inafanya kazi vizuri zaidi kwenye skrini ya kiwango cha retina yenye uwezo wa 2x. Hiki ndicho unachohitaji kupata fonti hizo nzuri, kali za wapangaji programu, na ndicho karibu laptop zote mpya za hali ya juu zenye skrini za azimio la juu zimeboreshwa kwa ajili yake. Kwenye dawati, hiyo inamaanisha 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) au 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
