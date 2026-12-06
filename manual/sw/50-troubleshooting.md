# Utatuzi wa Matatizo

Sura hii ni ya wakati kitu kimeharibika. Tafuta dalili yako hapa chini. Kwa maswali ya "nifanyaje...", angalia [Maswali Yanayoulizwa Mara kwa Mara](51-faq.md).

Ikiwa tatizo lako halipo hapa, endesha `omarchy debug` kwenye terminal. Chagua _Upload log_ na ushiriki kiungo katika #omarchy-help kwenye [Discord](https://omarchy.org/discord). Ikiwa hauko mtandaoni, chagua _Save in current directory_ na ushiriki logi ukisharudi mtandaoni.

## Kusakinisha na kuwasha

### Kijiti cha USB hakianzi

Zima **Secure Boot** katika mipangilio yako ya UEFI (skrini ya usanidi wa firmware, pia inaitwa BIOS) kabla ya kuwasha kijiti, lakini acha **TPM 2.0** ikiwa imewashwa. Kisakinishi hakiwezi kuanza Secure Boot ikiwa imewashwa. Una [weka Secure Boot tena](49-security.md#secure-boot) mara Omarchy inapokuwa imesakinishwa. Angalia [Kusakinisha Omarchy](02-getting-started.md).

### Siwezi kuandika nenosiri la diski wakati wa kuwasha

Labda unatumia kibodi ya Bluetooth. Nenosiri la diski haliwezi kuandikwa kutoka kwenye kibodi hiyo wakati wa kuwasha, kama vile huwezi kutumia kibodi ya Bluetooth kuingia BIOS kwenye PC. Tumia kibodi yenye kebo au dongle ya 2.4GHz. Angalia [Kusakinisha Omarchy](02-getting-started.md).

### Windows haionekani tena kwenye menyu ya kuwasha

Endesha `omarchy boot backend` kuona bootloader uliyo nayo. Ukiwa na `systemd-boot`, shikilia `Space` wakati kompyuta inaanza ili kuonyesha menyu, na ikiwa Windows haijaorodheshwa, chagua Windows Boot Manager kutoka kwenye menyu ya kuwasha ya kompyuta yako badala yake. Ukiwa na `limine`, endesha `limine-scan` kuongeza Windows. Angalia [uanzishaji wa mifumo miwili](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows inaomba ufunguo wa kurejesha wa BitLocker

Hilo hutokea wakati Windows yenye BitLocker inaanzishwa kutoka kwenye menyu ya kuwasha ya Omarchy. Ianzishe kutoka kwenye menyu ya kuwasha ya kompyuta yako badala yake. Angalia [uanzishaji wa mifumo miwili](04-dual-boot-install.md#turning-bitlocker-back-on).

### Usanidi wa Secure Boot unashindwa au unaripoti hitilafu

Angalia [jedwali la utatuzi wa Secure Boot](49-security.md#troubleshooting).

## Masasisho

### Sasisho limeharibu mfumo wangu

Rudi kwenye snapshot iliyochukuliwa kabla tu ya sasisho: angalia [snapshot za mfumo](48-system-snapshots.md). Ikiwa hilo halitatui, endesha `omarchy debug`, chagua _Upload log_, na ushiriki kiungo katika #omarchy-help kwenye [Discord](https://omarchy.org/discord). Kama hatua ya mwisho, `omarchy reinstall` hurejesha kila kifurushi na usanidi chaguomsingi, na huandika upya mabadiliko yako mwenyewe ya usanidi. Angalia [kurejesha chaguomsingi](44-dotfiles.md#resetting-to-the-defaults).

## Kuingia

### Nenosiri langu linakataliwa wakati wa kuingia au sudo

Labda uliliandika vibaya mara kumi na ukafungiwa nje. Kufungiwa huko huondoka chenyewe baada ya dakika mbili.

Ikiwa una akaunti nyingine ya msimamizi, bonyeza `Ctrl + Alt + F2` kuingia nayo kwenye console ya maandishi na uendeshe `sudo faillock --reset --user <your-username>`. Vinginevyo, subiri kufungiwa kuondoke kabla ya kujaribu tena.

### Nenosiri langu linakubaliwa, lakini narudi kwenye skrini ya kuingia

Faili iliyoharibika ya mazingira ya session inaweza kuzuia desktop kuanza hata wakati nenosiri lako ni sahihi. Hili linafaa kuangaliwa hasa baada ya kuhariri `~/.config/uwsm/env.d/`.

Bonyeza `Ctrl + Alt + F2`, ingia kwa jina lako la kawaida la mtumiaji na nenosiri, na ukague journal ya mtumiaji ya uanzishaji wa sasa:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Tafuta hitilafu inayotaja mojawapo ya faili zako za mazingira, kama vile `bad substitution`, kabla tu ya ujumbe kwamba alama ya matokeo ya env haikupatikana. Hamisha faili hiyo kutoka `env.d` kabla ya kujaribu kuingia tena. Kwa mfano, ikiwa hitilafu inataja `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, kidhibiti cha session kinachoanzisha desktop, huruka faili yenye hitilafu ya sintaksia, lakini hitilafu mbaya inayoonekana tu wakati faili inaendeshwa, kama `bad substitution`, bado inaweza kuzuia desktop kuanza. Kurejesha snapshot ya mfumo hakurekebishi faili hizi, kwa sababu `/home` hairejeshwi.

Ukishaweza kuingia, rekebisha nakala iliyohifadhiwa kabla ya kuirudisha. `sh -n` hunasa hitilafu za sintaksia bila kuendesha faili, lakini haiwezi kunasa kila hitilafu inayotokea inapochukuliwa kama chanzo. Weka terminal inayofanya kazi wazi wakati unajaribu mabadiliko.

### Desktop haitaki kuanza, au mashine ina kumbukumbu kidogo sana kwa ajili yake

Tiny ni Omarchy ambayo kila kitu isipokuwa kidhibiti cha madirisha kimeondolewa. Unapata Hyprland yenye hotkeys zako na madirisha halisi, mwambaa mdogo wa hali wenye workspaces, saa, na betri, na kianzishi kidogo kwenye `Super + Space` kinachofungua programu na kuwasha upya au kuzima. Mwambaa wa juu, paneli, arifa, na uhuishaji hubaki zimezimwa.

Ungeitaka katika hali mbili: kama njia ya kurudi ndani wakati desktop kamili haitaki kuja, au kuendesha mashine yenye kumbukumbu kidogo sana (laptop ya 2 GB, Raspberry Pi) au inayopaswa kutoa kumbukumbu yake yote kwa kazi moja, kama modeli ya ndani.

Kuingia kwa uanzishaji mmoja, wakati desktop imeharibika:

1. Leta menyu ya kuwasha wakati kompyuta inaanza. Kwenye systemd-boot, shikilia `Space`. Kwenye Limine, bonyeza kitufe chochote mara tu inapoonekana. (`omarchy boot backend` ilikuambia uliyo nayo, wakati mambo yalipokuwa yanafanya kazi; ikiwa hujui, jaribu zote mbili.)
2. Kwenye systemd-boot, chagua _Tiny Omarchy_. Kwenye Limine, bonyeza `e` kwenye ingizo la Omarchy na uongeze `omarchy.tiny` mwishoni mwa mstari wa amri wa kernel.
3. Ingia, fungua terminal, na urekebishe kilichoharibika. Uanzishaji unaofuata ni desktop kamili tena.

Kubaki katika Tiny hadi useme vinginevyo:

1. Fungua menyu ya System (`Super + Escape`), shikilia `Ctrl`, na _Reboot_ hubadilika kuwa _Reboot into Tiny_. Au endesha `omarchy system tiny on`.
2. Kurudi, endesha `omarchy system tiny off`, ambayo huwasha upya kuingia kwenye desktop kamili.

`omarchy system tiny status` inakuambia uko katika ipi na uanzishaji unaofuata utakuwa upi.

Vitu vichache hufanya kazi tofauti katika Tiny, kwa sababu sehemu zinazozifanya kwa kawaida haziendeshwi:

- Kufunga kwa `Super + Ctrl + L`, kufunga kifuniko, au kusimamisha hutoka na kukupeleka kwenye skrini ya kuingia. Hakuna kinachofunga wakati mashine imekaa bila kazi, lakini kwenye laptop skrini huzimika baada ya dakika kumi bila kuandika au kusogeza kielekezi (kuskroli, kubonyeza au kugusa pekee hakuhesabiki), na kitufe chochote huirudisha. Video na michezo huifanya ibaki imewashwa.
- Hakuna arifa.
- Wi-Fi na Bluetooth huwekwa kutoka kwenye terminal: `nmtui` kwa Wi-Fi, na `omarchy bluetooth start` kuwasha Bluetooth kabla ya kutumia `omarchy bluetooth`.
- Kitu chochote ambacho kingeleta ombi la nenosiri kinahitaji `sudo` kwenye terminal badala yake.
- Mandhari hubadilishwa kwa `omarchy theme set`.

## Kibodi na onyesho

### Hotkeys zangu zote za Super zimeacha kufanya kazi

Kwenye baadhi ya laptop za ASUS ROG na TUF, `Fn + Super` ni mchanganyiko wa vitufe rahisi kukosa unaowasha na kuzima kufuli ya firmware ya kitufe cha Windows (iliyokusudiwa kwa michezo ili usiondoke kwenye mchezo kwa bahati mbaya). Hakuna kitu kwenye skrini kinachokuambia kilichotokea. Wakati kufuli imewashwa, Super haitoi chochote kabisa, kwa hivyo kila hotkey ya Omarchy inayotumia Super huacha tu, na inaonekana kama Hyprland imeharibika.

Bonyeza `Fn + Super` mara moja kabla ya kuchimba ndani ya `~/.config/hypr/`, na ikiwa hilo halirudishi Super, libonyeze tena ili usiache kufuli ikiwa imewashwa. Hii si Fn-lock, ambayo hubadilisha tu kile safu ya vitufe vya F inafanya.

### Baadhi ya programu ni kubwa sana kwenye onyesho langu

Programu za GTK na X11 huanza kuchorwa kwa onyesho la 2x. Ikiwa uko kwenye onyesho la 1x, lichagulie 1x katika paneli ya onyesho (`Super + Ctrl + D`), kisha uanzishe upya programu yoyote iliyo kubwa kupita kiasi. Angalia [monita](34-monitors.md#when-some-apps-come-out-oversized).

Kwa Spotify, unaweza kutumia `Ctrl + Minus` kupunguza UI (na `Ctrl + Plus` kuifanya kubwa zaidi).

## Vifaa

### Je, vifaa vyangu vyote vinafanya kazi?

Endesha `omarchy rollcall` kwenye terminal. Hukagua vitu vinavyoelekea kukosekana kwenye vifaa vipya au visivyo vya kawaida, na kusema pass, fail, au skip kwa kila kimoja, pamoja na sababu:

| Ukaguzi | Hufaulu wakati |
| --- | --- |
| `wifi` | Adapta ya Wi-Fi ina driver na NetworkManager inaweza kuitumia |
| `bluetooth` | Kidhibiti cha Bluetooth kina driver na kimewashwa |
| `audio-output` | Spika au vipokea sauti vya masikioni hufikia mfumo wa sauti |
| `audio-input` | Maikrofoni iliyojengwa ndani pia hufanya hivyo (laptop) |
| `panel` | Skrini iliyojengwa ndani imeunganishwa (laptop) |
| `backlight` | Mwangaza wa skrini iliyojengwa ndani unaweza kuwekwa (laptop) |
| `touchpad` | Touchpad iliyojengwa ndani imegunduliwa (laptop) |
| `graphics` | Desktop inachorwa na GPU, si CPU |
| `battery` | Chaji ya betri na afya yake vinaweza kusomwa |
| `services` | Hakuna huduma ya mfumo iliyoshindwa |

Vifaa ambavyo mashine yako haina hurukwa, na pia redio uliyoizima wewe mwenyewe. Vifaa vilivyopo bila driver inayofanya kazi ni kushindwa.

Taja ukaguzi wa kuendesha baadhi tu, kama `omarchy rollcall wifi bluetooth`. Haibadilishi chochote na haihitaji nenosiri.

Ripoti huacha chochote cha kibinafsi, kama majina ya mtandao, nambari za serial, na jina lako la mtumiaji, kwa hivyo unaweza kuibandika moja kwa moja kwenye [GitHub issue](https://github.com/omacom/omarchy/issues) au #omarchy-help kwenye Discord.

### Wi-Fi, Bluetooth, sauti, au trackpad imeacha tu kufanya kazi

Kabla ya kuwasha upya, jaribu kuanzisha upya kipande kinachosumbua chenyewe. _Update > Hardware_ katika menyu ya Omarchy (`Super + Space`) ina Wi-Fi, Bluetooth, Audio, na Trackpad, na kupakia upya mojawapo ya hizo huondoa sehemu kubwa ya hali za "ilikuwa inafanya kazi dakika tano zilizopita": headset ya Bluetooth isiyotaka kuunganishwa tena, trackpad iliyokufa baada ya kusimamisha, sauti iliyopotea ulipochomoa monita.

### Spika zangu za nje hazichezi

Labda kwa sababu hazijawekwa kama matokeo ya msingi. Bonyeza ikoni ya spika upande wa kulia wa mwambaa wa juu, na itafungua paneli ya sauti ambapo unaweza kuchagua kifaa cha matokeo (na kuchanganya sauti kwa kila programu pia).

### Spika za laptop yangu zinasikika vibaya

Kwenye baadhi ya laptop, Omarchy hutumia kiotomatiki urekebishaji wa spika unaosahihisha mwitikio wa masafa wa spika zilizojengwa ndani. `omarchy audio tuning status` inakuambia ikiwa mmoja unafanya kazi kwenye mashine yako, na `omarchy audio tuning off` huizima ikiwa ungependa kusikia spika zikiwa kama zilivyo.

### Kusimamisha au hibernation haifanyi kazi kwa uhakika

Si vifaa vyote hulala vizuri. Unaweza kuficha suspend kwa `omarchy toggle suspend` na kuondoa hibernation kwa `omarchy hibernation remove`. Angalia [nguvu, kulala na hibernation](37-system-sleep.md).

### Kamera kwenye Intel Mac yangu haionekani

Firmware yake hupakuliwa mara Mac inapokuwa mtandaoni. Angalia [kamera ya FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Programu

### Maombi ya idhini ya 1Password kwa SSH agent au CLI hayaonekani

Kuna sababu mbili zinazowezekana:

1. Hardware acceleration imezimwa. Ili ombi la idhini lenye vipengele vingi lionekane, _Settings > Advanced > Use Hardware Acceleration_ lazima iwishwe katika 1Password. Hii inahitaji kuwasha upya ili kuanza kufanya kazi.
2. Hujaanzisha 1Password tangu kuwasha. Ianzishe, na maombi yataonekana.

![Mipangilio ya Advanced ya 1Password ikiwa Use Hardware Acceleration imechaguliwa](images/troubleshooting-1password.webp)
