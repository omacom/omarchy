# Picha za mfumo

Tunatengeneza picha kiotomatiki kila Omarchy inaposasishwa, lakini ukitaka kutengeneza yako mwenyewe, unaweza kutumia `omarchy-snapshot create`.

Jinsi unavyowasha na kurejesha picha inategemea kipakiaji cha kuwasha ambacho mashine yako huanza nacho. Usakinishaji mpya wa UEFI hutumia systemd-boot; usakinishaji wa zamani, mashine za BIOS, na Intel Macs hutumia Limine. `omarchy-boot-backend` inakuambia ulicho nacho. Usakinishaji wa zamani huhamia systemd-boot unapoendesha _Setup > Security > Secure Boot_ (tazama [Secure Boot](48-security.md#secure-boot)). Uhamiaji huo hauwezi kutenduliwa na hufuta picha zilizochukuliwa kabla yake, kwa hivyo hakikisha kwanza kuwa huhitaji yoyote kati yake.

## Ukiwa na systemd-boot

Chagua _System > Snapshots_ kwenye menyu ya Omarchy na uchague picha unayotaka kuwasha nayo. Mashine huwashwa upya ndani yake mara moja. Au shikilia Space mashine inapoanza ili kuona menyu ya kuwasha, ambapo kila picha imeorodheshwa kuanzia mpya zaidi ikiwa na toleo lake la Omarchy na tarehe.

Picha huwashwa ikiwa na safu ya muda juu yake, kwa hivyo unaweza kuitumia kama kawaida, lakini chochote unachobadilisha hutoweka kwenye kuwashwa upya kunakofuata. Ili kuidumisha, ifanye kuwa mfumo wako: bofya arifa inayoonekana unapoingia, chagua _System > Snapshots > Restore This Snapshot_, au endesha `omarchy-snapshot restore`. Urejeshaji hufanyika mashine inapowashwa upya. Mfumo kama ulivyokuwa awali hubaki kwenye menyu ya kuwasha kama _Before restore_, na `omarchy-snapshot restore backup` huurejesha.

Kutoka kwenye terminali:

- `omarchy-snapshot list` huorodhesha picha unazoweza kuwasha nazo;
- `omarchy-snapshot boot 12` huwasha upya ndani ya picha 12 mara moja;
- `omarchy-snapshot restore 12` huifanya picha 12 kuwa mfumo kwenye kuwashwa upya kunakofuata, na `omarchy-snapshot restore --cancel` hubadilisha uamuzi wako kabla ya kuwashwa upya huko.

## Ukiwa na Limine

Ili kuwasha na kurejesha picha, unaichagua kutoka kwenye kipakiaji cha kuwasha cha Limine. Menyu ya kuwasha hubaki imefichwa kwa chaguo-msingi, kwa hivyo bonyeza kitufe chochote Limine inapoanza tu ili kuionyesha.

Kutoka kwenye skrini hiyo, chagua picha unayotaka kuwasha nayo kulingana na tarehe na toleo. Toleo la Omarchy wakati picha ilipochukuliwa linaweza kuonekana kwenye kona ya chini kushoto.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Unapofika ndani, arifa itatokea ikikujulisha kuwa uko ndani ya picha inayoweza kuwashwa na ukiibofya, itaanzisha mchakato wa urejeshaji. Vinginevyo, unaweza kutumia `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Urejeshaji hushughulikia nini

Urejeshaji hurejesha mfumo wako wa faili wa mzizi, lakini si `/home` yako. Kwa hivyo hufaa kwa kutendua sasisho la mfumo lililoharibika, lakini si kwa kurejesha faili za kibinafsi zilizopotea.

Hii pia inamaanisha kuwa saraka yako ya `~/.config` hubaki kama ilivyo. Kwa hivyo ukirejea kwenye toleo la awali la maktaba au programu inayohifadhi faili za usanidi katika umbizo jipya, itabidi ushughulikie hilo mwenyewe.

Vivyo hivyo kwa rekodi ya Omarchy yenyewe ya uhamiaji uliokwishaendeshwa: huishi kwenye saraka yako ya nyumbani, kwa hivyo hubaki baada ya urejeshaji. Uhamiaji ulioendeshwa baada ya picha kuchukuliwa hubaki umealamishwa kuwa umekamilika, ingawa mabadiliko uliyofanya kwenye mfumo wa faili wa mzizi yametenduliwa, na `omarchy update` inayofuata haitauendesha tena. Kwa hivyo ukisasisha tena baada ya urejeshaji na kitu ambacho sasisho la awali lilikuwa limekiweka bado hakipo, hiyo ndiyo sababu inayowezekana.
