# Utatuzi wa Matatizo

Sura hii ni ya wakati kitu kimeharibika. Tafuta dalili yako hapa chini. Kwa maswali ya "je, ninafanyaje...", tazama [Maswali Yanayoulizwa Mara kwa Mara](51-faq.md).

Ikiwa tatizo lako halipo hapa, endesha `omarchy debug` katika terminal. Chagua _Upload log_ na ushiriki kiungo katika #omarchy-help kwenye [Discord](https://omarchy.org/discord). Ikiwa hauko mtandaoni, chagua _Save in current directory_ na ushiriki kumbukumbu ukisharudi mtandaoni.

## Kusakinisha na kuwasha

### Kifaa cha USB hakiwashi

Zima **Secure Boot** katika mipangilio yako ya UEFI (skrini ya usanidi wa firmware, pia huitwa BIOS) kabla ya kuwasha kifaa, lakini acha **TPM 2.0** ikiwa imewashwa. Kisakinishi hakiwezi kuanza Secure Boot ikiwa imewashwa. [Unaweka Secure Boot](49-security.md#secure-boot) tena baada ya Omarchy kusakinishwa. Tazama [Kusakinisha Omarchy](02-getting-started.md).

### Siwezi kuandika nenosiri la diski wakati wa kuwasha

Pengine unatumia kibodi ya Bluetooth. Nenosiri la diski haliwezi kuingizwa kutoka kwa kibodi moja kama hiyo wakati wa kuwasha, kama vile ambavyo huwezi kutumia kibodi ya Bluetooth kuingia BIOS kwenye PC. Tumia kibodi yenye kebo au dongle ya 2.4GHz. Tazama [Kusakinisha Omarchy](02-getting-started.md).

### Windows haipo tena kwenye menyu ya kuwasha

Endesha `omarchy boot backend` ili kuona ni bootloader gani unayo. Ukiwa na `systemd-boot`, shikilia `Space` kompyuta inapowasha ili kuonyesha menyu, na ikiwa Windows haijaorodheshwa, chagua Windows Boot Manager kutoka kwenye menyu ya kuwasha ya kompyuta yako mwenyewe badala yake. Ukiwa na `limine`, endesha `limine-scan` ili kuongeza Windows. Tazama [kuwasha mifumo miwili](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows inaomba ufunguo wa kurejesha wa BitLocker

Hilo hutokea wakati Windows yenye BitLocker inapowashwa kutoka kwenye menyu ya kuwasha ya Omarchy. Iwasha kutoka kwenye menyu ya kuwasha ya kompyuta yako mwenyewe badala yake. Tazama [kuwasha mifumo miwili](04-dual-boot-install.md#turning-bitlocker-back-on).

### Usanidi wa Secure Boot unashindwa au unaripoti hitilafu

Tazama [jedwali la utatuzi wa Secure Boot](49-security.md#troubleshooting).

## Masasisho

### Sasisho limeharibu mfumo wangu

Rejesha snapshot iliyochukuliwa kabla tu ya sasisho: tazama [snapshots za mfumo](48-system-snapshots.md). Ikiwa hiyo haitatui, endesha `omarchy debug`, chagua _Upload log_, na ushiriki kiungo katika #omarchy-help kwenye [Discord](https://omarchy.org/discord). Kama suluhisho la mwisho, `omarchy reinstall` inarejesha kila kifurushi na usanidi wa chaguo-msingi, na inafuta mabadiliko yako mwenyewe ya usanidi. Tazama [kuweka upya kwa chaguo-msingi](44-dotfiles.md#resetting-to-the-defaults).

## Kuingia

### Nenosiri langu linakataliwa wakati wa kuingia au sudo

Pengine uliliandika vibaya mara kumi na ukafungiwa nje. Kufungiwa huko huisha chenyewe baada ya dakika mbili.

Ikiwa una akaunti nyingine ya msimamizi, bonyeza `Ctrl + Alt + F2` ili kuingia kwayo kwenye console ya maandishi na uendeshe `sudo faillock --reset --user <your-username>`. Vinginevyo, subiri kufungiwa kuisha kabla ya kujaribu tena.

### Nenosiri langu linakubaliwa, lakini ninarudi kwenye skrini ya kuingia

Faili iliyoharibika ya mazingira ya kipindi inaweza kuzuia eneo-kazi kuanza hata wakati nenosiri lako ni sahihi. Hili linafaa sana kuangaliwa baada ya kuhariri `~/.config/uwsm/env.d/`.

Bonyeza `Ctrl + Alt + F2`, ingia kwa jina lako la kawaida la mtumiaji na nenosiri, na ukague journal ya mtumiaji ya kuwasha kwa sasa:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Tafuta hitilafu inayotaja moja ya faili zako za mazingira, kama vile `bad substitution`, kabla tu ya ujumbe kwamba alama ya matokeo ya env haikupatikana. Hamisha faili hiyo kutoka `env.d` kabla ya kujaribu kuingia tena. Kwa mfano, ikiwa hitilafu inataja `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, kidhibiti cha vipindi kinachoanzisha eneo-kazi, huruka faili yenye hitilafu ya sintaksia, lakini hitilafu mbaya inayoonekana tu faili inapofanya kazi, kama vile `bad substitution`, bado inaweza kuzuia eneo-kazi kuanza. Kurejesha snapshot ya mfumo hakurekebishi faili hizi, kwa sababu `/home` hairejeshwi.

Ukishaweza kuingia, rekebisha nakala iliyohifadhiwa kabla ya kuirudisha. `sh -n` hunasa hitilafu za sintaksia bila kuendesha faili, lakini haiwezi kunasa kila hitilafu inayotokea inapochukuliwa kama chanzo. Acha terminal inayofanya kazi ikiwa wazi wakati wa kujaribu mabadiliko.

### Eneo-kazi haliwashi, au mashine ina kumbukumbu ndogo sana kwa ajili yake

Tiny ni Omarchy ikiwa na kila kitu isipokuwa kidhibiti madirisha kimeondolewa. Unapata Hyprland ikiwa na hotkeys zako na madirisha halisi, mwambaa mdogo wa hali wenye maeneo ya kazi, saa, na betri, na kizindua kidogo kwenye `Super + Space` kinachofungua programu na kuwasha upya au kuzima. Mwambaa wa juu, paneli, arifa, na uhuishaji hubaki zimezimwa.

Ungeitaka katika hali mbili: kama njia ya kuingia tena wakati eneo-kazi kamili halitoki, au kuendesha mashine yenye kumbukumbu ndogo sana (laptop ya 2 GB, Raspberry Pi) au inayopaswa kutoa kumbukumbu yake yote kwa kazi moja, kama modeli ya ndani.

Ili kuingia kwa kuwasha mara moja, wakati eneo-kazi limeharibika:

1. Fungua menyu ya kuwasha kompyuta inapowasha. Kwenye systemd-boot, shikilia `Space`. Kwenye Limine, bonyeza kitufe chochote mara tu inapoonekana. (`omarchy boot backend` ilikuambia ni ipi uliyo nayo, wakati mambo yalipokuwa yanafanya kazi; ikiwa hujui, jaribu zote mbili.)
2. Kwenye systemd-boot, chagua _Tiny Omarchy_. Kwenye Limine, bonyeza `e` kwenye ingizo la Omarchy na uongeze `omarchy.tiny` mwishoni mwa mstari wa amri wa kernel.
3. Ingia, fungua terminal, na urekebishe kilichoharibika. Kuwasha kunakofuata ni eneo-kazi kamili tena.

Ili kubaki katika Tiny hadi useme vinginevyo:

1. Fungua menyu ya System (`Super + Escape`), shikilia `Ctrl`, na _Reboot_ inageuka kuwa _Reboot into Tiny_. Au endesha `omarchy system tiny on`.
2. Ili kurudi, endesha `omarchy system tiny off`, ambayo inawasha upya hadi kwenye eneo-kazi kamili.

`omarchy system tiny status` inakuambia ni ipi uliyo ndani yake na ni ipi kuwasha kunakofuata kutakuwa.

Mambo machache hufanya kazi tofauti katika Tiny, kwa sababu sehemu zinazozifanya kwa kawaida hazifanyi kazi:

- Kufunga kwa `Super + Ctrl + L`, kufunga kifuniko, au kusimamisha kunakutoa hadi kwenye skrini ya kuingia. Hakuna kinachofunga wakati mashine imekaa bila kazi.
- Hakuna arifa.
- Wi-Fi na Bluetooth huwekwa kutoka kwenye terminal: `nmtui` kwa Wi-Fi, na `omarchy bluetooth start` ili kuwasha Bluetooth kabla ya kutumia `omarchy bluetooth`.
- Kitu chochote ambacho kingefungua kidokezo cha nenosiri kinahitaji `sudo` katika terminal badala yake.
- Mandhari hubadilishwa kwa `omarchy theme set`.

## Kibodi na onyesho

### Hotkeys zangu zote za Super zimeacha kufanya kazi

Kwenye baadhi ya laptop za ASUS ROG na TUF, `Fn + Super` ni mchanganyiko rahisi kukosa unaogeuza ufungaji wa kitufe cha Windows wa firmware (umeundwa kwa ajili ya michezo ili usitoke kwenye mchezo kwa bahati mbaya). Hakuna kitu kwenye skrini kinachokuambia kimetokea. Ufungaji ukiwa umewashwa, Super haitoi chochote kabisa, kwa hiyo kila hotkey ya Omarchy inayotumia Super huacha tu, na inaonekana kama Hyprland imeharibika.

Bonyeza `Fn + Super` mara moja kabla ya kuchimba katika `~/.config/hypr/`, na ikiwa hiyo hairudishi Super, ibonyeze tena ili usiache ufungaji ukiwa umewashwa. Huu si Fn-lock, ambayo hubadilisha tu kile safu ya vitufe vya F inafanya.

### Baadhi ya programu ni kubwa sana kwenye onyesho langu

Programu za GTK na X11 huanza zikiwa zimechorwa kwa ajili ya onyesho la 2x. Ikiwa uko kwenye onyesho la 1x, lichagulie 1x katika paneli ya onyesho (`Super + Ctrl + D`), kisha uanzishe upya programu yoyote iliyo kubwa kupita kiasi. Tazama [maonyesho](34-monitors.md#when-some-apps-come-out-oversized).

Kwa Spotify, unaweza kutumia `Ctrl + Minus` ili kupunguza UI (na `Ctrl + Plus` ili kuifanya kuwa kubwa zaidi).

## Vifaa

### Je, vifaa vyangu vyote vinafanya kazi?

Endesha `omarchy rollcall` katika terminal. Inakagua mambo yanayoelekea kukosekana kwenye vifaa vipya au visivyo vya kawaida, na inasema fanikiwa, shindwa, au ruka kwa kila kimoja, pamoja na sababu:

| Kukagua | Hufanikiwa wakati |
| --- | --- |
| `wifi` | Adapta ya Wi-Fi ina driver na NetworkManager inaweza kuitumia |
| `bluetooth` | Kidhibiti cha Bluetooth kina driver na kimewashwa |
| `audio-output` | Spika au vipokea sauti vya masikioni vinafika kwenye mfumo wa sauti |
| `audio-input` | Maikrofoni iliyojengewa ndani inafanya hivyo pia (laptop) |
| `panel` | Skrini iliyojengewa ndani imeunganishwa (laptop) |
| `backlight` | Mwangaza wa skrini iliyojengewa ndani unaweza kuwekwa (laptop) |
| `touchpad` | Touchpad iliyojengewa ndani imegunduliwa (laptop) |
| `graphics` | Eneo-kazi linachorwa na GPU, si CPU |
| `battery` | Chaji na afya ya betri vinaweza kusomwa |
| `services` | Hakuna huduma ya mfumo iliyoshindwa |

Vifaa ambavyo mashine yako haina hurukwa, na vivyo hivyo redio uliyoizima mwenyewe. Vifaa vilivyopo bila driver inayofanya kazi ni kushindwa.

Taja ukaguzi wa kuendesha baadhi tu, kama vile `omarchy rollcall wifi bluetooth`. Haibadilishi chochote na haihitaji nenosiri.

Ripoti huacha nje kitu chochote cha kibinafsi, kama vile majina ya mitandao, nambari za serial, na jina lako la mtumiaji, kwa hiyo unaweza kuibandika moja kwa moja kwenye [GitHub issue](https://github.com/omacom/omarchy/issues) au #omarchy-help kwenye Discord.

### Wi-Fi, Bluetooth, sauti, au trackpad imeacha tu kufanya kazi

Kabla ya kuwasha upya, jaribu kuanzisha upya sehemu yenye kosa yenyewe. _Update > Hardware_ katika menyu ya Omarchy (`Super + Space`) ina Wi-Fi, Bluetooth, Audio, na Trackpad, na kupakia upya mojawapo ya hizo huondoa sehemu kubwa ya hali za "ilifanya kazi dakika tano zilizopita": headset ya Bluetooth isiyounganishwa tena, trackpad iliyokufa baada ya kusimamisha, sauti iliyopotea ulipotoa kifuatiliaji.

### Spika zangu za nje hazichezi

Pengine kwa sababu hazijawekwa kama matokeo ya msingi. Bofya aikoni ya spika upande wa kulia wa mwambaa wa juu, na inafungua paneli ya sauti ambapo unaweza kuchagua kifaa cha matokeo (na kuchanganya sauti za kila programu pia).

### Spika za laptop yangu zinasikika vibaya

Kwenye baadhi ya laptop, Omarchy hutumia kiotomatiki urekebishaji wa spika unaosahihisha mwitikio wa masafa wa spika zilizojengewa ndani. `omarchy audio tuning status` inakuambia ikiwa mmoja unafanya kazi kwenye mashine yako, na `omarchy audio tuning off` huizima ikiwa ungependelea kusikia spika zikiwa mbichi.

### Kusimamisha au hibernation haifanyi kazi kwa uhakika

Si vifaa vyote hulala vizuri. Unaweza kuficha kusimamisha kwa `omarchy toggle suspend` na kuondoa hibernation kwa `omarchy hibernation remove`. Tazama [nguvu, usingizi na hibernation](37-system-sleep.md).

### Kamera kwenye Intel Mac yangu haionekani

Firmware yake hupakuliwa mara Mac inapokuwa mtandaoni. Tazama [kamera ya FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Programu

### Vidokezo vya idhini vya 1Password kwa ajili ya SSH agent au CLI havionekani

Kuna sababu mbili zinazowezekana:

1. Uharakishaji wa vifaa umezimwa. Ili kidokezo kizuri cha idhini kionekane, _Settings > Advanced > Use Hardware Acceleration_ lazima kiwashwe katika 1Password. Hii inahitaji kuwasha upya ili kuanza kufanya kazi.
2. Hujaanzisha 1Password tangu ulipowasha. Ianzishe, na vidokezo vitaonekana.

![Mipangilio ya Advanced ya 1Password ikiwa na Use Hardware Acceleration imechaguliwa](images/troubleshooting-1password.webp)
