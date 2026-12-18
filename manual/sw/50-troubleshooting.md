# Utatuzi wa matatizo

Sura hii ni ya wakati kitu kimeharibika. Tafuta dalili yako hapa chini. Kwa maswali ya "ninawezaje...", tazama [Maswali Yanayoulizwa Mara kwa Mara](51-faq.md).

Ikiwa tatizo lako halipo hapa, endesha `omarchy debug` kwenye terminal. Chagua _Upload log_ na ushiriki kiungo katika #omarchy-help kwenye [Discord](https://omarchy.org/discord). Ikiwa hauko mtandaoni, chagua _Save in current directory_ na ushiriki logi utakaporudi mtandaoni.

## Kuweka na kuwasha

### Fimbo ya USB haitaanza

Zima **Secure Boot** katika mipangilio yako ya UEFI (skrini ya usanidi wa firmware, ambayo pia inaitwa BIOS) kabla ya kuwasha fimbo, lakini acha **TPM 2.0** ikiwa imewashwa. Kisakinishi hakiwezi kuanza Secure Boot ikiwa imewashwa. [Unaweka Secure Boot](49-security.md#secure-boot) tena mara Omarchy ikiisha kuwekwa. Tazama [Kuweka Omarchy](02-getting-started.md).

### Siwezi kuandika nenosiri la diski wakati wa kuwasha

Pengine unatumia kibodi ya Bluetooth. Nenosiri la diski haliwezi kuingizwa kutoka kwa kibodi hiyo wakati wa kuwasha, kama vile huwezi kutumia kibodi ya Bluetooth kuingia BIOS kwenye PC. Tumia kibodi yenye kebo au dongle ya 2.4GHz. Tazama [Kuweka Omarchy](02-getting-started.md).

### Windows haipo tena kwenye menyu ya kuwasha

Endesha `omarchy boot backend` ili kuona bootloader uliyonayo. Ukiwa na `systemd-boot`, shikilia `Space` kompyuta inapoanza ili kuonyesha menyu, na ikiwa Windows haijaorodheshwa, chagua Windows Boot Manager kutoka kwenye menyu ya kuwasha ya kompyuta yako badala yake. Ukiwa na `limine`, endesha `limine-scan` ili kuongeza Windows. Tazama [kuwasha mifumo miwili](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows inaomba ufunguo wa kurejesha wa BitLocker

Hilo hutokea Windows yenye BitLocker inapowashwa kutoka kwenye menyu ya kuwasha ya Omarchy. Iwashe kutoka kwenye menyu ya kuwasha ya kompyuta yako badala yake. Tazama [kuwasha mifumo miwili](04-dual-boot-install.md#turning-bitlocker-back-on).

### Usanidi wa Secure Boot unashindwa au unaonyesha hitilafu

Tazama [jedwali la utatuzi wa Secure Boot](49-security.md#troubleshooting).

## Masasisho

### Sasisho limeharibu mfumo wangu

Rudi kwenye snapshot iliyochukuliwa kabla tu ya sasisho: tazama [snapshot za mfumo](48-system-snapshots.md). Ikiwa hilo halitatui, endesha `omarchy debug`, chagua _Upload log_, na ushiriki kiungo katika #omarchy-help kwenye [Discord](https://omarchy.org/discord). Kama suluhisho la mwisho, `omarchy reinstall` hurejesha kila kifurushi na usanidi chaguomsingi, na huandika juu ya mabadiliko yako mwenyewe ya usanidi. Tazama [kurejesha chaguomsingi](44-dotfiles.md#resetting-to-the-defaults).

## Kuingia

### Nenosiri langu linakataliwa ninapoingia au ninapotumia sudo

Pengine umeliandika vibaya mara kumi na umefungiwa nje. Kufungiwa huko huisha chenyewe baada ya dakika mbili.

Ikiwa una akaunti nyingine ya msimamizi, bonyeza `Ctrl + Alt + F2` ili kuingia kwenye akaunti hiyo kwenye console ya maandishi na uendeshe `sudo faillock --reset --user <your-username>`. Vinginevyo, subiri kufungiwa kuishe kabla ya kujaribu tena.

### Nenosiri langu linakubaliwa, lakini ninarudi kwenye skrini ya kuingia

Faili iliyoharibika ya mazingira ya kipindi inaweza kuzuia eneo-kazi kuanza hata kama nenosiri lako ni sahihi. Hili linafaa sana kuangaliwa baada ya kuhariri `~/.config/uwsm/env.d/`.

Bonyeza `Ctrl + Alt + F2`, ingia kwa jina lako la kawaida la mtumiaji na nenosiri, na ukague journal ya mtumiaji ya kuwasha kwa sasa:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Tafuta hitilafu inayotaja mojawapo ya faili zako za mazingira na uhamishe faili hiyo nje ya `env.d` kabla ya kujaribu kuingia tena. Kwa mfano, ikiwa hitilafu inataja `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Hitilafu mbaya wakati kiwekelezi kinaendeshwa inaweza kuzuia eneo-kazi kuanza. Kurudi kwenye snapshot ya mfumo huacha faili hizi katika `/home` kama zilivyo.

Mara unapoweza kuingia, rekebisha nakala iliyohifadhiwa kabla ya kuirudisha. `bash -n` hunasa hitilafu za sintaksia bila kuendesha faili. Weka terminal inayofanya kazi wazi unapojaribu mabadiliko.

### Eneo-kazi halitaanza, au mashine ina kumbukumbu kidogo sana kwa ajili yake

Tiny ni Omarchy ambayo kila kitu kimeondolewa isipokuwa kidhibiti cha madirisha. Unapata Hyprland ukiwa na hotkeys zako na madirisha halisi, mwambaa mdogo wa hali wenye maeneo ya kazi, saa, na betri, na kizindua kidogo kwa `Super + Space` kinachofungua programu na kuwasha upya au kuzima. Mwambaa wa juu, paneli, arifa, na uhuishaji vinasalia vimezimwa.

Ungeitaka katika hali mbili: kama njia ya kuingia tena eneo-kazi kamili linapokataa kujitokeza, au kuendesha mashine yenye kumbukumbu kidogo sana (laptop ya 2 GB, Raspberry Pi) au mashine inayopaswa kutoa kumbukumbu yake yote kwa kazi moja, kama modeli ya ndani.

Ili kuingia kwa kuwasha mara moja tu, wakati eneo-kazi limeharibika:

1. Fungua menyu ya kuwasha kompyuta inapoanza. Kwenye systemd-boot, shikilia `Space`. Kwenye Limine, bonyeza kitufe chochote mara inapoonekana. (`omarchy boot backend` ilikuambia una ipi, wakati mambo yalipokuwa yanafanya kazi; ikiwa hujui, jaribu zote mbili.)
2. Kwenye systemd-boot, chagua _Tiny Omarchy_. Kwenye Limine, bonyeza `e` kwenye ingizo la Omarchy na uongeze `omarchy.tiny` mwishoni mwa mstari wa amri wa kernel.
3. Ingia, fungua terminal, na urekebishe kilichoharibika. Kuwasha kunakofuata ni eneo-kazi kamili tena.

Ili kubaki katika Tiny hadi useme vinginevyo:

1. Fungua menyu ya System (`Super + Escape`), shikilia `Ctrl`, na _Reboot_ inakuwa _Reboot into Tiny_. Au endesha `omarchy system tiny on`.
2. Ili kurudi, endesha `omarchy system tiny off`, ambayo huwasha upya hadi kwenye eneo-kazi kamili.

`omarchy system tiny status` inakuambia uko katika ipi na kuwasha kunakofuata kutakuwa kupi.

Mambo machache hufanya kazi tofauti katika Tiny, kwa sababu sehemu zinazoyafanya kwa kawaida hazifanyi kazi:

- Kufunga kwa `Super + Ctrl + L`, kufunga mfuniko, au kusimamisha hukutoa hadi kwenye skrini ya kuingia. Hakuna kinachofunga mashine inapokaa bila kutumika, lakini kwenye laptop skrini huzimika baada ya dakika kumi bila kuandika au kusogeza kielekezi (kuskroli, kubofya au kugusa pekee hakuhesabiki), na kitufe chochote huiwasha tena. Video na michezo huifanya iendelee kuwaka.
- Hakuna arifa.
- Wi-Fi na Bluetooth huwekwa kutoka kwenye terminal: `nmtui` kwa Wi-Fi, na `omarchy bluetooth start` ili kuwasha Bluetooth kabla ya kutumia `omarchy bluetooth`.
- Kitu chochote ambacho kingefungua kidokezo cha nenosiri kinahitaji `sudo` kwenye terminal badala yake.
- Mandhari hubadilishwa kwa `omarchy theme set`.

## Kibodi na skrini

### Hotkeys zangu zote za Super zimeacha kufanya kazi

Kwenye baadhi ya laptop za ASUS ROG na TUF, `Fn + Super` ni mchanganyiko rahisi kupitwa ambao hugeuza ufungaji wa kitufe cha Windows wa firmware (umeundwa kwa michezo ili usitoke kwenye mchezo kwa bahati mbaya). Hakuna kitu kwenye skrini kinachokuambia kimetokea. Ufungaji ukiwa umewashwa, Super haitoi chochote kabisa, hivyo kila hotkey ya Omarchy inayotumia Super huacha tu kufanya kazi, na inaonekana kama Hyprland imeharibika.

Bonyeza `Fn + Super` mara moja kabla ya kuchimba katika `~/.config/hypr/`, na ikiwa hilo halirudishi Super, ibonyeze tena ili usiache ufungaji ukiwa umewashwa. Hii sio Fn-lock, ambayo hubadilisha tu kile safu ya vitufe vya F hufanya.

### Baadhi ya programu ni kubwa sana kwenye skrini yangu

Programu za GTK na X11 huanza zikiwa zimechorwa kwa skrini ya 2x. Ikiwa uko kwenye skrini ya 1x, ichague 1x katika paneli ya skrini (`Super + Ctrl + D`), kisha uanzishe upya programu yoyote iliyo kubwa kupita kiasi. Tazama [skrini](34-monitors.md#when-some-apps-come-out-oversized).

Kwa Spotify, unaweza kutumia `Ctrl + Minus` kupunguza UI (na `Ctrl + Plus` kuifanya kuwa kubwa zaidi).

## Vifaa

### Je, vifaa vyangu vyote vinafanya kazi?

Endesha `omarchy rollcall` kwenye terminal. Huikagua mambo ambayo huwa yanakosekana kwenye vifaa vipya au visivyo vya kawaida, na husema imefaulu, imeshindwa, au imerukwa kwa kila kimoja, pamoja na sababu:

| Ukaguzi | Hufaulu wakati |
| --- | --- |
| `wifi` | Adapta ya Wi-Fi ina driver na NetworkManager inaweza kuitumia |
| `bluetooth` | Kidhibiti cha Bluetooth kina driver na kimewashwa |
| `audio-output` | Spika au vipokea sauti vya masikioni hufikia mfumo wa sauti |
| `audio-input` | Maikrofoni iliyojengwa ndani pia hufanya hivyo (laptop) |
| `panel` | Skrini iliyojengwa ndani imeunganishwa (laptop) |
| `backlight` | Mwangaza wa skrini iliyojengwa ndani unaweza kuwekwa (laptop) |
| `touchpad` | Touchpad iliyojengwa ndani inatambuliwa (laptop) |
| `graphics` | Eneo-kazi linachorwa na GPU, sio CPU |
| `battery` | Chaji na afya ya betri vinaweza kusomwa |
| `services` | Hakuna huduma ya mfumo iliyoshindwa |

Vifaa ambavyo mashine yako haina hurukwa, na pia redio uliyoizima wewe mwenyewe. Vifaa vilivyopo bila driver inayofanya kazi ni kushindwa.

Taja ukaguzi ili kuendesha baadhi tu, kama `omarchy rollcall wifi bluetooth`. Haibadilishi chochote na haihitaji nenosiri.

Ripoti huacha nje kitu chochote cha kibinafsi, kama majina ya mitandao, nambari za serial, na jina lako la mtumiaji, hivyo unaweza kuibandika moja kwa moja kwenye [GitHub issue](https://github.com/omacom/omarchy/issues) au #omarchy-help kwenye Discord.

### Wi-Fi, Bluetooth, sauti, au trackpad imeacha tu kufanya kazi

Kabla ya kuwasha upya, jaribu kuanzisha upya sehemu yenye tatizo yenyewe. _Update > Hardware_ katika menyu ya Omarchy (`Super + Space`) ina Wi-Fi, Bluetooth, Audio, na Trackpad, na kupakia upya mojawapo ya hizo huondoa sehemu kubwa ya hali za "ilifanya kazi dakika tano zilizopita": headset ya Bluetooth ambayo haitaki kuunganika tena, trackpad iliyokufa baada ya kusimamisha, sauti iliyopotea ulipochomoa skrini.

### Spika zangu za nje hazichezi

Pengine kwa sababu hazijawekwa kama chanzo kikuu cha sauti. Bofya aikoni ya spika upande wa kulia wa mwambaa wa juu, na itafungua paneli ya sauti ambapo unaweza kuchagua kifaa cha kutoa sauti (na kuchanganya sauti za kila programu pia).

### Spika za laptop yangu zinasikika vibaya

Kwenye baadhi ya laptop, Omarchy hutumia kiatomatiki urekebishaji wa spika ambao hurekebisha mwitikio wa masafa wa spika zilizojengwa ndani. `omarchy audio tuning status` inakuambia ikiwa mmoja unafanya kazi kwenye mashine yako, na `omarchy audio tuning off` huizima ikiwa ungependelea kusikia spika kama zilivyo.

### Kusimamisha au hibernation haifanyi kazi kwa uhakika

Sio vifaa vyote hulala vizuri. Unaweza kuficha kusimamisha kwa `omarchy toggle suspend` na kuondoa hibernation kwa `omarchy hibernation remove`. Tazama [nishati, kulala na hibernation](37-system-sleep.md).

### Kamera kwenye Intel Mac yangu haionekani

Firmware yake hupakuliwa mara Mac ikiisha kuwa mtandaoni. Tazama [kamera ya FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Programu

### Vidokezo vya idhini vya 1Password kwa SSH agent au CLI havionekani

Kuna sababu mbili zinazowezekana:

1. Uharakishaji wa vifaa umezimwa. Ili kidokezo tajiri cha idhini kionekane, _Settings > Advanced > Use Hardware Acceleration_ lazima kiwashwe katika 1Password. Hii inahitaji kuwasha upya ili kuanza kufanya kazi.
2. Hujaanzisha 1Password tangu ulipowasha. Ianzishe, na vidokezo vitaonekana.

![Mipangilio ya Advanced ya 1Password ikiwa Use Hardware Acceleration imewashwa](images/troubleshooting-1password.webp)
