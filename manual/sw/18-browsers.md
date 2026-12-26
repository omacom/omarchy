# Vivinjari

Omarchy huja na [Google Chrome](https://www.google.com/chrome/) kama kivinjari chaguo-msingi. `Super + Shift + Return` (au `Super + Shift + B`) hukifungua, na `Super + Shift + Alt + B` hufungua dirisha la faragha. Kimepambwa ili kilingane na mfumo wako wote, na ndicho ambacho kila [programu ya wavuti](19-web-apps.md) hutumia.

![Google Chrome katika mandhari ya Omarchy ikionyesha omarchy.org](images/browsers-chrome.webp)

Chrome hufunguka moja kwa moja kwenye dirisha la kivinjari: hakuna skrini ya kukaribisha wala kidokezo cha kuingia, takwimu za matumizi na ripoti za kuanguka hazitumwi kwa Google, na vidokezo vya faragha ya matangazo vimezimwa. Bado unaweza kuingia kwenye akaunti yako ya Google kutoka kwenye kitufe cha wasifu wakati wowote unapotaka usawazishaji.

Ikiwa Chrome si ladha yako, hujabanwa nacho. Chini ya _Sakinisha > Kivinjari_ katika menyu ya Omarchy utapata [Chromium](https://www.chromium.org/) (toleo tupu la programu huria ambalo Chrome imetengenezwa kutokana nalo), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/), na [Ladybird](https://ladybird.org/) (Edge kwenye mashine za x86 pekee). Chagua kimoja na Omarchy hukisakinisha, hukiweka na chaguo-msingi zinazofaa, na kukipaka mandhari yako ya sasa.

## Kufanya kimoja kiwe chaguo-msingi

Kusakinisha kivinjari hakikipandishi cheo. Ili kubadilisha, nenda kwenye _Sanidi > Chaguo-msingi > Kivinjari_ na uchague kimoja. Chaguo-msingi cha sasa kimewekewa alama ya tiki, na kuchagua kivinjari ambacho bado huna hukisakinisha kwanza.

Kutoka kwenye terminal ni:

```bash
omarchy default browser firefox
```

Kiendeshe bila hoja yoyote na kitakuambia chaguo-msingi cha sasa. Hii huweka chaguo-msingi kwa mfumo mzima, kwa hivyo si mikato ya Omarchy pekee inayofuata. Kitu chochote kinachofungua kiungo, kuanzia programu ya gumzo hadi amri ya terminal, huenda kwenye kivinjari ulichochagua.

## Kunakili URL na Kupakua Video

Vivinjari vya familia ya Chromium (Chromium chenyewe, Chrome, Edge, Brave, na Brave Origin) huja na viendelezi vitatu vya Omarchy: viwili vinavyofikia nje ya kivinjari na kuingia kwenye mfumo wako mwingine, na kimoja kinachorekebisha WhatsApp.

**Copy URL** huweka anwani ya kichupo cha sasa kwenye ubao wako wa kunakili kwa `Alt + Shift + L`. Hiyo ni haraka kuliko kubofya kwenye upau wa anwani na kunakili, na kwa sababu hupitia ubao wa kunakili wa mfumo badala ya wa kivinjari, unapata arifa ya Omarchy inayothibitisha na URL inapatikana mara moja katika [historia ya ubao wa kunakili](11-unified-clipboard-history.md) na kila programu nyingine. Pia kuna kitufe cha upau wa zana, ikiwa unapendelea kubofya.

**Download Video** hunyakua video inayocheza kwenye ukurasa unaouangalia kwa `Alt + Shift + D`. Huiweka URL kwa [yt-dlp](https://github.com/yt-dlp/yt-dlp), kwa hivyo hufanya kazi kwenye mengi zaidi ya YouTube, na upakuaji huishia katika `~/Videos`. Arifa hufuata upakuaji ikiwa na jina lake na ukubwa wake, na hucheza video unapoibofya mwishoni. Ikiwa upakuaji utashindwa, husema kwa nini na hutoa nafasi ya kujaribu tena. Weka `OMARCHY_YTDLP_DIR` ikiwa ungependa faili ziende mahali pengine. Tazama [FAQ](51-faq.md) kwa mahali pa kuweka vigezo vya mazingira.

Viendelezi vyote viwili huzungumza na Omarchy kupitia kisadizi kidogo kinachosakinishwa kwa ajili yako pamoja na kivinjari. Hicho ndicho kipande kinachoruhusu video ya ukurasa wa wavuti kuishia katika saraka yako ya nyumbani na URL kuishia katika historia yako ya ubao wa kunakili, jambo ambalo kiendelezi cha kawaida hakiwezi kufanya peke yake.

**WhatsApp Slim** huifanya WhatsApp Web ifuate mandhari ya mfumo wako na hukunja orodha yake ya gumzo wakati dirisha ni jembamba.

Hivi ni vya familia ya Chromium pekee. Firefox na Zen havivipati.

## Firefox na Zen

Firefox na Zen ni familia tofauti, kwa hivyo hutendewa tofauti: Omarchy huziweka na chaguo-msingi zinazofaa na huzibadilisha ziwe katika hali asilia ya Wayland (Wayland ni mfumo wa kuonyesha ambao Omarchy hutumia), ambao unauhitaji kwa upanuzi wa sehemu na usogeaji laini wa padi ya kugusa.

Hazipati viendelezi vya Chromium vilivyo hapo juu, na hazipambwi na Omarchy, kwa hivyo sehemu hizo za uzoefu ni zako kuziweka.

## Ladybird

Ladybird ni kivinjari kilichoandikwa kuanzia mwanzo, kikiwa na injini yake badala ya ya Chromium au ya Firefox. Bado kiko katika alpha, kwa hivyo tarajia tovuti ambazo bado hazifanyi kazi, na Omarchy hukisakinisha jinsi kinavyokuja: hakuna viendelezi, hakuna mandhari, hakuna sera. Hakina dirisha la faragha pia, kwa hivyo `Super + Shift + Alt + B` hukifungua na wasifu wa muda ambao hufutwa unapokifunga. [Programu za wavuti](19-web-apps.md) huendelea kufanya kazi katika Chrome au Chromium.

## Kukiondoa tena

Kivinjari chochote kati ya hivi, Chrome ikiwemo, kinaweza kuondolewa tena chini ya _Ondoa > Kivinjari_. Viungo basi huenda kwa Chrome au Chromium ikiwa kingine bado kimesakinishwa.
