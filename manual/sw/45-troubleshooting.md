# Utatuzi wa Matatizo

### Niliharibu mfumo wangu kwa sasisho!

Kwanza jaribu [kurudisha mfumo wako](47-system-snapshots.md) kwenye toleo la kabla ya sasisho lako la hivi karibuni. Ikiwa hilo halifanyi kazi, tumia `omarchy-debug` kushiriki tatizo lako kwenye #omarchy-help katika Discord. Na ikiwa yote hayo yatashindikana, unaweza kusakinisha upya usanidi na vifurushi chaguomsingi ukitumia `omarchy-reinstall`.

### Kwa nini baadhi ya programu ni kubwa sana kwenye skrini yangu?

Omarchy hudhani una skrini ya ubora wa juu ya 2x kwa programu za GTK na X11, kwa hivyo huweka `GDK_SCALE` kuwa 2 hadi uchague kipimo kwenye paneli ya skrini (`Super + Ctrl + D`). Ikiwa uko kwenye skrini ya 1x na programu za GTK au X11 zinatokea kubwa kupita kiasi, chagua 1x kwa ajili yake kwenye paneli ya skrini, au ongeza `hl.env("GDK_SCALE", "1")` kwenye `~/.config/hypr/monitors.lua` (kisha anzisha upya programu yoyote iliyo kubwa kupita kiasi). Tazama [mwongozo kuhusu skrini](33-monitors.md).

Kwa Spotify, unaweza kutumia `Ctrl + Minus` kupunguza ukubwa wa kiolesura (na `Ctrl + Plus` kukifanya kikubwa zaidi).

### Kwa nini vifungo vyangu vyote vya kitufe cha Super vimeacha kufanya kazi?

Kwenye baadhi ya laptopu za ASUS ROG na TUF, `Fn + Super` ni mchanganyiko rahisi kupitwa ambao huwasha na kuzima kufuli ya kitufe cha Windows ya firmware (iliyokusudiwa kwa michezo ili usitoke kwenye mchezo kwa bahati mbaya). Hakuna kinachoonekana kwenye skrini kukujulisha kuwa hilo limetokea. Kufuli ikiwa imewashwa, Super haitoi chochote kabisa — kwa hivyo kila kifungo cha Omarchy kinachotumia Super huacha tu kufanya kazi, na huonekana kama Hyprland imeharibika.

Bonyeza `Fn + Super` mara moja kabla ya kuchimba ndani ya `~/.config/hypr/`, na ikiwa hiyo hairudishi Super, ibonyeze tena ili usiache kufuli ikiwa imewashwa. Hii si Fn-lock, ambayo hubadilisha tu kile safu ya vitufe vya F inafanya.

### Wi-Fi, Bluetooth, sauti, au trackpad yangu imeacha tu kufanya kazi

Kabla ya kuwasha upya, jaribu kuwasha upya mfumo mdogo unaosumbua peke yake. _Update > Hardware_ kwenye menyu ya Omarchy ina Wi-Fi, Bluetooth, Audio, na Trackpad, na kupakia upya mojawapo kati ya hizo hutatua sehemu kubwa ya hali za "ilikuwa inafanya kazi dakika tano zilizopita" — headset ya Bluetooth ambayo haitaki kuunganishwa tena, trackpad iliyokufa baada ya kusimamishwa, sauti iliyopotea ulipochomoa monitor.

### Kwa nini spika zangu za nje hazichezi?

Pengine ni kwa sababu hazijawekwa kama kifaa kikuu cha kutoa sauti. Bofya ikoni ya spika iliyo upande wa kulia wa upau, na itafungua dirisha ibukizi la sauti ambapo unaweza kuchagua kifaa cha kutoa sauti (na kuchanganya sauti za kila programu pia).

### Spika za laptopu yangu zinasikika si sawa

Kwenye baadhi ya laptopu, Omarchy hutumia kiotomatiki urekebishaji wa spika ambao hurekebisha mwitikio wa masafa wa spika zilizojengwa ndani. `omarchy audio tuning status` hukuambia ikiwa mojawapo inatumika kwenye mashine yako, na `omarchy audio tuning off` huizima ikiwa ungependa kusikia spika kama zilivyo.

### Kwa nini siwezi kuingia au kutumia sudo kwa nenosiri langu?

Pengine uliliandika vibaya mara kumi na ukafungiwa nje. Kufungiwa huko huondoka peke yake baada ya dakika mbili. Ikiwa huwezi kusubiri, na hili linatokea kwenye skrini ya kufuli, unaweza kubonyeza `CTRL + ALT + F2` kuanzisha TTY mpya ambapo unaweza kuingia kama root, kisha endesha `faillock --reset --user [your-username]`. Hilo litaweka upya kufungiwa, na utakuwa tayari kuendelea.

### Nenosiri langu linakubaliwa, lakini narudi kwenye skrini ya kuingia

Faili ya mazingira ya kipindi iliyoharibika inaweza kuzuia desktop kuanza hata wakati nenosiri lako ni sahihi. Hili linafaa hasa kuangaliwa baada ya kuhariri `~/.config/uwsm/env.d/`.

Bonyeza `Ctrl + Alt + F2`, ingia kwa jina lako la kawaida la mtumiaji na nenosiri, na kagua journal ya mtumiaji ya kuwasha kwa sasa:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Tafuta hitilafu inayotaja mojawapo ya faili zako za mazingira, kama vile `bad substitution`, mara tu kabla ya ujumbe kuwa alama ya matokeo ya env haikupatikana. Hamisha faili hiyo nje ya `env.d` kabla ya kujaribu kuingia tena. Kwa mfano, ikiwa hitilafu inataja `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM huruka faili yenye hitilafu ya sintaksia, lakini hitilafu mbaya inayoonekana tu wakati faili inaendeshwa, kama `bad substitution`, bado inaweza kuzuia desktop kuanza. Kurudisha mfumo kwa snapshot ya mfumo hakurekebishi faili hizi, kwa sababu `/home` hairudishwi.

Mara unapoweza kuingia, rekebisha nakala iliyohifadhiwa kabla ya kuirudisha. `sh -n` hunasa hitilafu za sintaksia bila kuendesha faili, lakini haiwezi kunasa kila hitilafu inayotokea inaposomwa kama chanzo. Weka terminal inayofanya kazi wazi unapojaribu mabadiliko.

### Kwa nini vidokezo vyangu vya uidhinishaji vya 1Password kwa 1Password SSH Agent / CLI havionekani?

Hili linaweza kutokea kwa sababu 2:

Ili kidokezo tajiri cha idhini kionekane, Settings > Advanced > Use Hardware Acceleration lazima iwe imewashwa. _Kumbuka: Hili linahitaji kuwasha upya ili kuanza kufanya kazi._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Au ikiwa hujafungua 1Password tangu ulipowasha kompyuta, kidokezo hakitaonekana.
