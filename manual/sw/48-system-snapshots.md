# Picha za Mfumo

Picha ni nakala iliyohifadhiwa ya mfumo wako ambayo unaweza kuwasha tena ndani yake wakati kitu kinaharibika. Omarchy huchukua moja kiotomatiki kabla ya kila sasisho, kwa hivyo sasisho baya haliko mbali zaidi ya kuwasha upya mara moja kubatilishwa. Unaweza kuchukua yako mwenyewe wakati wowote kwa `omarchy snapshot create`.

Picha inahusu mfumo, si faili zako mwenyewe. Inarudisha mfumo wa faili wa mizizi, ambao ndipo mfumo wa uendeshaji na vifurushi vyake huishi, lakini si `/home`. Kwa hivyo ni suluhisho la sasisho la mfumo lililoharibika, na si njia ya kurejesha faili za kibinafsi zilizopotea. Kwa hizo unahitaji hifadhi nakala yako mwenyewe: tazama [picha si hifadhi nakala](#snapshots-are-not-backups).

## Una kipakiaji cha kuwasha kipi?

Kipakiaji cha kuwasha ni programu ndogo inayoanzisha Omarchy wakati mashine inapowashwa, na pia ndipo picha huorodheshwa wakati wa kuwasha. Omarchy hutumia kimojawapo kati ya viwili, na hatua hutofautiana. Endesha `omarchy boot backend` ili kuona ulicho nacho:

| Inachapisha | Una | Inapatikana kwenye |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Usakinishaji mpya wa UEFI |
| `limine` | Limine | Usakinishaji wa zamani, mashine za BIOS, na Intel Macs |

## Ukiwa na systemd-boot

1. **Washa picha.** Chagua _System > Snapshots_ katika menyu ya Omarchy (`Super + Space`) na uchague picha unayotaka kuwasha ndani yake. Mashine huwasha upya ndani yake mara moja. Ikiwa mfumo hautaanza vya kutosha kufanya hivyo, shikilia `Space` wakati mashine inapoanza ili kuona menyu ya kuwasha, ambapo kila picha imeorodheshwa kuanzia mpya zaidi ikiwa na toleo lake la Omarchy na tarehe.
2. **Ijaribu.** Picha huwashwa ikiwa na safu ya muda juu yake, kwa hivyo unaweza kuitumia kama kawaida, lakini chochote utakachobadilisha kitapotea wakati wa kuwasha upya unaofuata.
3. **Ifanye kuwa mfumo wako.** Bofya arifa inayoonekana unapoingia, chagua _System > Snapshots > Restore This Snapshot_, au endesha `omarchy snapshot restore`. Urejeshaji hutokea wakati mashine inapowasha upya.

Mfumo kama ulivyokuwa kabla ya urejeshaji hubaki katika menyu ya kuwasha kama _Before restore_, na `omarchy snapshot restore backup` huirudisha.

Kutoka kwenye terminali:

| Amri | Inafanya nini |
| --- | --- |
| `omarchy snapshot list` | Huorodhesha picha unazoweza kuwasha |
| `omarchy snapshot boot 12` | Huwasha upya ndani ya picha 12 mara moja |
| `omarchy snapshot restore 12` | Huifanya picha 12 kuwa mfumo wakati wa kuwasha upya unaofuata |
| `omarchy snapshot restore --cancel` | Hubadilisha uamuzi wako kabla ya kuwasha upya huko |

## Ukiwa na Limine

1. **Fungua menyu ya kuwasha.** Hubaki imefichwa kwa chaguo-msingi, kwa hivyo bonyeza kitufe chochote mara tu Limine inapoanza ili kuileta.
2. **Washa picha.** Chagua picha unayotaka kuwasha ndani yake kulingana na tarehe na toleo. Toleo la Omarchy wakati wa picha linaonyeshwa kwenye kona ya chini kushoto.

![Menyu ya kuwasha ya Limine ikiwa na orodha ya picha zenye tarehe chini ya Omarchy](images/snapshots-bootloader.webp)

3. **Ifanye kuwa mfumo wako.** Ukishaingia, arifa huibuka ikikuambia kuwa uko katika picha inayoweza kuwashwa. Ibofye ili kuanza urejeshaji, au endesha `omarchy snapshot restore`.

![Arifa inayokuambia kuwa uko katika picha na unapaswa kuirejesha kabla ya kuwasha upya](images/snapshots-restore.webp)

Usakinishaji wa Limine huhamia systemd-boot unapoendesha _Setup > Security > Secure Boot_ (tazama [Secure Boot](49-security.md#secure-boot)). Hamisho hilo haliwezi kubatilishwa na hufuta picha zilizochukuliwa kabla yake, kwa hivyo hakikisha huhitaji yoyote kati yazo kwanza.

## Kile ambacho urejeshaji haugusi

Kwa sababu `/home` hairudishwi nyuma, mambo mawili yanaweza kukushangaza baada ya urejeshaji:

- **Saraka yako ya `~/.config` hubaki kama ilivyo.** Ikiwa unarudi kwenye toleo la awali la maktaba au programu inayohifadhi faili zake za usanidi katika umbizo jipya zaidi, itabidi ulisuluhishe mwenyewe.
- **Rekodi ya Omarchy ya uhamishaji gani umeendeshwa pia hubaki.** Huishi katika saraka yako ya nyumbani, kwa hivyo uhamishaji ulioendeshwa baada ya picha kuchukuliwa hubaki umewekwa alama kuwa umekamilika, ingawa mabadiliko waliyofanya kwenye mfumo wa faili wa mizizi yamerudishwa nyuma, na `omarchy update` inayofuata haitayaendesha tena. Kwa hivyo ukisasisha tena baada ya urejeshaji na kitu ambacho sasisho la awali lilikuwa limekiweka bado hakipo, hiyo ndiyo sababu inayowezekana zaidi.

## Picha si hifadhi nakala

Picha hulinda mfumo, si kazi yako. Hazijumuishi saraka yako ya nyumbani, na huishi kwenye diski kuu ile ile kama kila kitu kingine, kwa hivyo haziwezi kurudisha faili uliyofuta, na hupotea ikiwa diski kuu itakufa au laptop itaibiwa. Omarchy haikuhifadhii nakala za faili zako. Lazima uchague njia na uiweke.

Mambo yenye thamani ya kutunza yote yako katika saraka yako ya nyumbani: nyaraka zako, picha, na miradi, mipangilio yako katika `~/.config`, na funguo zako katika `~/.ssh`. Njia tatu rahisi za kutunza nakala ya pili:

- **Sawazisha kwenye wingu.** Sakinisha Dropbox kwa _Install > Service > Dropbox_ na utunze nyaraka zako katika folda yake. Tazama [programu na huduma za kibiashara](22-commercial-apps-services.md).
- **Nakili kwenye diski ya nje.** Ichomeke na uangalie inaonekana wapi katika Files. Ikiwa inapakia kwenye `/run/media/$USER/Backup`, endesha `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Uendeshaji wa baadaye hunakili faili zilizobadilika na hutunza faili ulizofuta kutoka kwenye laptop. Tumia diski iliyosimbwa kwa njia fiche ikiwa unanakili faili nyeti kama vile funguo za SSH.
- **Nakili kwenye mashine nyingine.** `rsync` ile ile hufanya kazi kupitia SSH: `rsync -a ~/Work/ nas:Work/`. Kwa folda unayotaka iakisiwe mfululizo unapofanya kazi, tazama `rsw` katika [vitendakazi vya shell](28-shell-functions.md).

Msimbo uko salama zaidi ukisukumwa kwenye git remote ya mbali. Kwa faili zipi za mipangilio ni zako za kutunza, tazama [dotfiles](44-dotfiles.md).

Chochote utakachochagua, hifadhi nakala inayokaa kwenye begi moja na laptop inashughulikia nusu tu ya kile kinachoweza kwenda vibaya.
