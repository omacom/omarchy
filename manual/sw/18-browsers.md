# Vivinjari

Omarchy huja na [Google Chrome](https://www.google.com/chrome/) kama kivinjari chaguo-msingi. `Super + Shift + Return` (au `Super + Shift + B`) hukifungua, na `Super + Shift + Alt + B` hufungua dirisha la faragha. Kimepewa mandhari yanayolingana na mfumo wako wote, na ndicho ambacho kila [programu ya wavuti](19-web-apps.md) huendeshwa ndani yake.

![Google Chrome katika mandhari ya Omarchy ikionyesha omarchy.org](images/browsers-chrome.webp)

Chrome hufunguka moja kwa moja kwenye dirisha la kivinjari: hakuna skrini ya kukaribisha au kidokezo cha kuingia, takwimu za matumizi na ripoti za kuanguka hazitumwi kwa Google, na vidokezo vya faragha ya matangazo vimezimwa. Bado unaweza kuingia katika akaunti yako ya Google kutoka kwenye kitufe cha wasifu wakati wowote unapotaka usawazishaji.

Ikiwa Chrome si ladha yako, hujabanwa nacho. Chini ya _Install > Browser_ katika menyu ya Omarchy utapata [Chromium](https://www.chromium.org/) (toleo la wazi la kawaida ambalo Chrome imetengenezwa kutoka kwake), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/), na [Ladybird](https://ladybird.org/) (Edge kwenye mashine za x86 pekee). Chagua kimoja na Omarchy hukisakinisha, hukiweka na chaguo-msingi zinazofaa, na hukiwekea mandhari yako ya sasa.

## Kufanya kimoja kiwe chaguo-msingi

Kusakinisha kivinjari hakukifanyi kiwe chaguo-msingi. Ili kubadilisha, nenda kwenye _Setup > Defaults > Browser_ na uchague kimoja. Chaguo-msingi cha sasa kimewekwa alama ya tiki, na kuchagua kivinjari ambacho bado huna hukisakinisha kwanza.

Kutoka kwenye terminal ni:

```bash
omarchy default browser firefox
```

Kiendeshe bila hoja yoyote na kitakuambia chaguo-msingi cha sasa. Hii huweka chaguo-msingi kwa mfumo mzima, kwa hivyo si mikato ya Omarchy pekee inayofuata. Kitu chochote kinachofungua kiungo, kuanzia programu ya gumzo hadi amri ya terminal, huenda kwenye kivinjari ulichochagua.

## Copy URL na Download Video

Vivinjari vya familia ya Chromium (Chromium yenyewe, Chrome, Edge, Brave, na Brave Origin) huja na viendelezi vitatu vya Omarchy: viwili vinavyofikia nje ya kivinjari na kuingia kwenye mfumo wako wote, na kimoja kinachopanga WhatsApp.

**Copy URL** huweka anwani ya kichupo cha sasa kwenye ubao wa kunakili wako kwa `Alt + Shift + L`. Hiyo ni haraka kuliko kubofya kwenye upau wa anwani na kunakili, na kwa sababu hupitia ubao wa kunakili wa mfumo badala ya wa kivinjari, unapata arifa ya Omarchy inayothibitisha na URL inapatikana mara moja katika [historia ya ubao wa kunakili](11-unified-clipboard-history.md) na kila programu nyingine. Kuna kitufe cha upau wa zana pia, ikiwa unapendelea kubofya.

**Download Video** hunyakua video inayochezwa kwenye ukurasa unaoutazama kwa `Alt + Shift + D`. Hutoa URL kwa [yt-dlp](https://github.com/yt-dlp/yt-dlp), kwa hivyo hufanya kazi kwenye mengi zaidi ya YouTube, na upakuaji huishia katika `~/Videos`. Maendeleo huonekana katika onyesho lile lile la skrini ambalo sauti na mwangaza hutumia, likisasishwa mahali pake badala ya kurundika arifa. Weka `OMARCHY_YTDLP_DIR` ikiwa ungependa faili ziende mahali pengine. Tazama [FAQ](51-faq.md) kwa mahali pa kuweka vigezo vya mazingira.

Viendelezi vyote viwili huzungumza na Omarchy kupitia kisadizi kidogo kinachosakinishwa kwa ajili yako pamoja na kivinjari. Hiyo ndiyo sehemu inayoruhusu video ya ukurasa wa wavuti kuishia katika saraka yako ya nyumbani na URL kuishia katika historia yako ya ubao wa kunakili, jambo ambalo kiendelezi cha kawaida hakiwezi kufanya chenyewe.

**WhatsApp Slim** hufanya WhatsApp Web ifuate mandhari ya mfumo wako na hukunja orodha yake ya gumzo wakati dirisha ni jembamba.

Hivi ni vya familia ya Chromium pekee. Firefox na Zen havipati.

## Firefox na Zen

Firefox na Zen ni familia tofauti, kwa hivyo hupata utunzaji tofauti: Omarchy huziweka na chaguo-msingi zinazofaa na huziweka katika hali asilia ya Wayland (Wayland ni mfumo wa onyesho ambao Omarchy huendeshwa juu yake), ambayo unaitaka kwa ukuzaji wa sehemu na usogeaji laini wa trackpad.

Hazipati viendelezi vya Chromium vilivyo hapo juu, na hazipewi mandhari na Omarchy, kwa hivyo sehemu hizo za matumizi ni zako kuziweka.

## Ladybird

Ladybird ni kivinjari kilichoandikwa kutoka mwanzo, chenye injini yake badala ya ya Chromium au Firefox. Bado kiko katika alpha, kwa hivyo tarajia tovuti ambazo bado hazifanyi kazi, na Omarchy hukisakinisha kama kilivyo: hakuna viendelezi, hakuna mandhari, hakuna sera. Hakina dirisha la faragha pia, kwa hivyo `Super + Shift + Alt + B` hukifungua kwa wasifu wa muda ambao hufutwa unapokifunga. [Programu za wavuti](19-web-apps.md) huendelea kufanya kazi katika Chrome au Chromium.

## Kukiondoa tena

Kivinjari chochote kati ya hivi, Chrome ikiwemo, kinaweza kuondolewa tena chini ya _Remove > Browser_. Kisha viungo huenda kwa Chrome au Chromium ikiwa kingine bado kimesakinishwa.
