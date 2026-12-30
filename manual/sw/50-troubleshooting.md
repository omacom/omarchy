# Utatuzi wa Matatizo

Sura hii ni kwa ajili ya wakati kitu kimeharibika. Tafuta dalili yako hapa chini. Kwa maswali ya "ninafanyaje...", angalia [maswali yanayoulizwa mara kwa mara](51-faq.md).

Kama tatizo lako halipo hapa, endesha `omarchy debug` kwenye terminal. Chagua _Upload log_ na ushiriki kiungo katika #omarchy-help kwenye [Discord](https://omarchy.org/discord). Kama hauko mtandaoni, chagua _Save in current directory_ na ushiriki logi utakaporudi mtandaoni.

## Kusakinisha na kuwasha

### Kifimbo cha USB hakitaki kuwasha

Zima **Secure Boot** katika mipangilio yako ya UEFI (skrini ya kusanidi firmware, pia inaitwa BIOS) kabla ya kuwasha kifimbo, lakini acha **TPM 2.0** ikiwa imewashwa. Kisakinishi hakiwezi kuanza Secure Boot ikiwa imewashwa. Unaweza [kuweka Secure Boot tena](49-security.md#secure-boot) baada ya Omarchy kusakinishwa. Angalia [Kusakinisha Omarchy](02-getting-started.md).

### Siwezi kuandika nenosiri la diski wakati wa kuwasha

Pengine unatumia kibodi ya Bluetooth. Nenosiri la diski haliwezi kuingizwa kutoka kwa kibodi hiyo wakati wa kuwasha, kama vile ambavyo huwezi kutumia kibodi ya Bluetooth kuingia BIOS kwenye PC. Tumia kibodi yenye kebo au dongle ya 2.4GHz. Angalia [Kusakinisha Omarchy](02-getting-started.md).

### Windows imepotea kwenye menyu ya kuwasha

Endesha `omarchy boot backend` ili kuona ni bootloader gani uliyo nayo. Ukiwa na `systemd-boot`, shikilia `Space` kompyuta inapoanza ili kuonyesha menyu, na kama Windows haijaorodheshwa, chagua Windows Boot Manager kutoka kwenye menyu ya kuwasha ya kompyuta yako badala yake. Ukiwa na `limine`, endesha `limine-scan` ili kuongeza Windows. Angalia [kuwasha mara mbili](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows inaomba ufunguo wa kurejesha wa BitLocker

Hilo hutokea Windows yenye BitLocker inapowashwa kutoka kwenye menyu ya kuwasha ya Omarchy. Iwache kutoka kwenye menyu ya kuwasha ya kompyuta yako badala yake. Angalia [kuwasha mara mbili](04-dual-boot-install.md#turning-bitlocker-back-on).

### Usanidi wa Secure Boot unashindwa au unaripoti hitilafu

Angalia [jedwali la utatuzi wa Secure Boot](49-security.md#troubleshooting).

## Masasisho

### Sasisho limeharibu mfumo wangu

Rudi kwenye snapshot iliyochukuliwa kabla tu ya sasisho: angalia [snapshot za mfumo](48-system-snapshots.md). Kama hilo halirekebishi, endesha `omarchy debug`, chagua _Upload log_, na ushiriki kiungo katika #omarchy-help kwenye [Discord](https://omarchy.org/discord). Kama suluhisho la mwisho, `omarchy reinstall` hurudisha kila kifurushi na usanidi chaguomsingi, na huandika juu ya mabadiliko yako mwenyewe ya usanidi. Angalia [kurejesha kwenye chaguomsingi](44-dotfiles.md#resetting-to-the-defaults).

## Kuingia

### Nenosiri langu linakataliwa wakati wa kuingia au sudo

Pengine uliliandika vibaya mara kumi na ukafungiwa nje. Kufungiwa huko huondoka peke yake baada ya dakika mbili.

Kama una akaunti nyingine ya msimamizi, bonyeza `Ctrl + Alt + F2` ili kuingia nayo kwenye koni ya maandishi na uendeshe `sudo faillock --reset --user <your-username>`. Vinginevyo, subiri kufungiwa kuondoke kabla ya kujaribu tena.

### Nenosiri langu linakubaliwa, lakini narudi kwenye skrini ya kuingia

Faili iliyoharibika ya mazingira ya kikao inaweza kuzuia eneo-kazi kuanza hata kama nenosiri lako ni sahihi. Hili linafaa kuangaliwa hasa baada ya kuhariri `~/.config/uwsm/env.d/`.

Bonyeza `Ctrl + Alt + F2`, ingia kwa jina lako la kawaida la mtumiaji na nenosiri, na ukague jarida la mtumiaji la kuwasha kwa sasa:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Tafuta hitilafu inayotaja mojawapo ya faili zako za mazingira na uhamishe faili hiyo kutoka `env.d` kabla ya kujaribu kuingia tena. Kwa mfano, kama hitilafu inataja `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Hitilafu mbaya wakati kiwekeo kinapoendeshwa inaweza kuzuia eneo-kazi kuanza. Kurudi kwenye snapshot ya mfumo huacha faili hizi katika `/home` kama zilivyo.

Ukishaweza kuingia, rekebisha nakala iliyohifadhiwa kabla ya kuirudisha. `bash -n` hugundua hitilafu za sintaksia bila kuendesha faili. Weka terminal inayofanya kazi wazi wakati unajaribu mabadiliko.

### Eneo-kazi halitaki kuanza, au mashine ina kumbukumbu ndogo sana kwa ajili yake

Tiny ni Omarchy ambayo kila kitu kimeondolewa isipokuwa kidhibiti cha madirisha. Unapata Hyprland pamoja na vitufe vyako vya mkato na madirisha halisi, upau mdogo wa hali wenye maeneo ya kazi, saa na betri, na kizindua kidogo kwenye `Super + Space` kinachofungua programu na kuwasha upya au kuzima. Upau wa juu, paneli, arifa na uhuishaji hubaki vimezimwa.

Utautaka katika hali mbili: kama njia ya kurudi ndani eneo-kazi kamili linaposhindwa kuja, au kuendesha mashine yenye kumbukumbu ndogo sana (laptop ya 2 GB, Raspberry Pi) au ambayo inapaswa kutoa kumbukumbu yake yote kwa kazi moja, kama modeli ya ndani.

Ili kuingia kwa kuwasha mara moja, eneo-kazi linapoharibika:

1. Fanya menyu ya kuwasha ionekane kompyuta inapoanza. Kwenye systemd-boot, shikilia `Space`. Kwenye Limine, bonyeza kitufe chochote mara tu kinapoonekana. (`omarchy boot backend` ilikuambia ni ipi uliyo nayo, wakati mambo yalipokuwa yanafanya kazi; kama hujui, jaribu zote mbili.)
2. Kwenye systemd-boot, chagua _Tiny Omarchy_. Kwenye Limine, bonyeza `e` kwenye kiingilio cha Omarchy na uongeze `omarchy.tiny` mwishoni mwa mstari wa amri wa kernel.
3. Ingia, fungua terminal, na urekebishe kilichoharibika. Kuwasha kunakofuata kutakuwa eneo-kazi kamili tena.

Ili kubaki katika Tiny hadi useme vinginevyo:

1. Fungua menyu ya System (`Super + Escape`), shikilia `Ctrl`, na _Reboot_ hubadilika kuwa _Reboot into Tiny_. Au endesha `omarchy system tiny on`.
2. Ili kurudi, endesha `omarchy system tiny off`, ambayo huwasha upya hadi kwenye eneo-kazi kamili.

`omarchy system tiny status` inakuambia uko katika ipi na kuwasha kunakofuata kutakuwa ipi.

Baadhi ya vitu hufanya kazi tofauti katika Tiny, kwa sababu sehemu zinazovifanya kwa kawaida hazifanyi kazi:

- Kufunga kwa `Super + Ctrl + L`, kufunga kifuniko, au kusimamisha hukutoa hadi kwenye skrini ya kuingia. Hakuna kinachofunga mashine inapokaa bila kutumika, lakini kwenye laptop skrini huzimika baada ya dakika kumi bila kuandika au kusogeza kielekezi (kuskroli, kubonyeza au kugusa pekee hakuhesabiki), na kitufe chochote huiwasha tena. Video na michezo huifanya ibaki imewashwa.
- Hakuna arifa.
- Wi-Fi na Bluetooth huwekwa kutoka kwenye terminal: `nmtui` kwa Wi-Fi, na `omarchy bluetooth start` ili kuwasha Bluetooth kabla ya kutumia `omarchy bluetooth`.
- Kitu chochote ambacho kingefanya kidukizo cha nenosiri kitokee kinahitaji `sudo` kwenye terminal badala yake.
- Mandhari hubadilishwa kwa `omarchy theme set`.

## Kibodi na onyesho

### Vitufe vyangu vyote vya mkato vya Super vimeacha kufanya kazi

Kwenye baadhi ya laptop za ASUS ROG na TUF, `Fn + Super` ni mchanganyiko wa vitufe unaokoseka kwa urahisi unaowasha na kuzima kufuli ya kitufe cha Windows ya firmware (iliyokusudiwa kwa michezo ili usitoke kwenye mchezo kwa bahati mbaya). Hakuna chochote kwenye skrini kinachokuambia imetokea. Kufuli ikiwa imewashwa, Super haitoi chochote kabisa, kwa hiyo kila kitufe cha mkato cha Omarchy kinachotumia Super huacha tu kufanya kazi, na inaonekana kama Hyprland imeharibika.

Bonyeza `Fn + Super` mara moja kabla ya kuchimba katika `~/.config/hypr/`, na kama hiyo hairudishi Super, ibonyeze tena ili usiache kufuli ikiwa imewashwa. Hii sio Fn-lock, ambayo hubadilisha tu kile safu ya vitufe vya F inafanya.

### Baadhi ya programu ni kubwa sana au ndogo sana kwenye onyesho langu

Programu za GTK na X11 hushiriki kipimo kimoja katika maonyesho yote. Skrini kadhaa zikiwa zimeunganishwa, programu zinaweza kuonekana ndogo kwenye ile yenye msongamano mkubwa zaidi. Kama programu ni kubwa kupita kiasi, angalia kiwekeo cha `GDK_SCALE` katika `~/.config/hypr/monitors.lua`. Chagua kipimo cha onyesho lako katika paneli ya onyesho (`Super + Ctrl + D`) na uanzishe upya programu zilizoathirika. Angalia [maonyesho](34-monitors.md#when-some-apps-come-out-oversized).

Kwa Spotify, unaweza kutumia `Ctrl + Minus` kupunguza UI (na `Ctrl + Plus` kuifanya iwe kubwa zaidi).

## Vifaa

### Je, vifaa vyangu vyote vinafanya kazi?

Endesha `omarchy rollcall` kwenye terminal. Inaangalia vitu ambavyo huwa vinakosekana kwenye vifaa vipya au visivyo vya kawaida, na inasema pass, fail, au skip kwa kila kimoja, pamoja na sababu:

| Ukaguzi | Hupita wakati |
| --- | --- |
| `wifi` | Adapta ya Wi-Fi ina kiendeshi na NetworkManager inaweza kuitumia |
| `bluetooth` | Kidhibiti cha Bluetooth kina kiendeshi na kimewashwa |
| `audio-output` | Spika au vipokea sauti vya masikioni hufikia mfumo wa sauti |
| `audio-input` | Kikorofi kilichojengwa ndani pia hufanya hivyo (laptop) |
| `panel` | Skrini iliyojengwa ndani imeunganishwa (laptop) |
| `backlight` | Mwangaza wa skrini iliyojengwa ndani unaweza kuwekwa (laptop) |
| `touchpad` | Touchpad iliyojengwa ndani hugunduliwa (laptop) |
| `graphics` | Eneo-kazi huchorwa na GPU, sio CPU |
| `battery` | Chaji na afya ya betri vinaweza kusomwa |
| `services` | Hakuna huduma ya mfumo iliyoshindwa |

Vifaa ambavyo mashine yako haina hurukwa, na vivyo hivyo redio uliyoizima wewe mwenyewe. Vifaa vilivyopo bila kiendeshi kinachofanya kazi ni kushindwa.

Taja ukaguzi ili kuendesha baadhi tu, kama `omarchy rollcall wifi bluetooth`. Haibadilishi chochote na haihitaji nenosiri.

Ripoti huacha chochote cha kibinafsi, kama majina ya mtandao, nambari za serial, na jina lako la mtumiaji, kwa hiyo unaweza kuibandika moja kwa moja kwenye [GitHub issue](https://github.com/omacom/omarchy/issues) au #omarchy-help kwenye Discord.

### Wi-Fi, Bluetooth, sauti, au trackpad imeacha tu kufanya kazi

Kabla ya kuwasha upya, jaribu kuwasha upya sehemu yenye tatizo peke yake. _Update > Hardware_ katika menyu ya Omarchy (`Super + Space`) ina Wi-Fi, Bluetooth, Audio, na Trackpad, na kupakia upya mojawapo ya hizo huondoa tatizo katika hali nyingi za "ilikuwa inafanya kazi dakika tano zilizopita": kipokea sauti cha Bluetooth ambacho hakitaki kuunganishwa tena, trackpad iliyokufa baada ya kusimamisha, sauti iliyopotea ulipochomoa monitor.

### Spika zangu za nje hazichezi

Pengine kwa sababu hazijawekwa kama towe kuu. Bonyeza ikoni ya spika upande wa kulia wa upau wa juu, na itafungua paneli ya sauti ambapo unaweza kuchagua kifaa cha towe (na kuchanganya sauti za kila programu pia).

### Spika za laptop yangu zinasikika vibaya

Kwenye baadhi ya laptop, Omarchy hutumia kiotomatiki urekebishaji wa spika unaosahihisha mwitikio wa masafa wa spika zilizojengwa ndani. `omarchy audio tuning status` inakuambia kama mojawapo inafanya kazi kwenye mashine yako, na `omarchy audio tuning off` inaizima kama unapendelea kusikia spika bila urekebishaji.

### Kusimamisha au hibernation haifanyi kazi kwa uhakika

Sio vifaa vyote hulala vizuri. Unaweza kuficha kusimamisha kwa `omarchy toggle suspend` na kuondoa hibernation kwa `omarchy hibernation remove`. Angalia [nguvu, usingizi na hibernation](37-system-sleep.md).

### Kamera kwenye Intel Mac yangu haionekani

Firmware yake hupakuliwa mara tu Mac inapokuwa mtandaoni. Angalia [kamera ya FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Programu

### Vidukizo vya idhini vya 1Password kwa wakala wa SSH au CLI havionekani

Kuna sababu mbili zinazowezekana:

1. Uharakishaji wa vifaa umezimwa. Ili kidukizo tajiri cha idhini kionekane, _Settings > Advanced > Use Hardware Acceleration_ lazima kiwashwe katika 1Password. Hii inahitaji kuwasha upya ili kuanza kufanya kazi.
2. Hujaanzisha 1Password tangu ulipowasha. Ianzishe, na vidukizo vitaonekana.

![Mipangilio ya Advanced ya 1Password ikiwa Use Hardware Acceleration imechaguliwa](images/troubleshooting-1password.webp)
