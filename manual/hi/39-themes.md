# थीम

एक थीम एक ही बार में पूरे सिस्टम के रंग और बैकग्राउंड तय कर देती है। Omarchy के साथ तेईस खूबसूरत थीम आती हैं। आप Omarchy मेनू (`Super + Space`) में _Appearance > Theme_ के ज़रिए इनमें से चुन सकते हैं या `Super + Ctrl + T` का इस्तेमाल करके सीधे थीम सेलेक्टर पर जा सकते हैं।

हर थीम डेस्कटॉप, टर्मिनल, Neovim, Activity Monitor (btop), आपके ब्राउज़र (Chrome, Chromium, Edge या Brave) और पूरे Omarchy शेल को स्टाइल करती है: टॉप बार, मेनू, नोटिफ़िकेशन, वॉल्यूम और ब्राइटनेस पॉपअप, और लॉक स्क्रीन। Obsidian के लिए, आपको ऐप के अंदर _Appearance > Themes_ के ज़रिए Omarchy थीम मैन्युअल रूप से चुननी होगी।

थीम के साथ बैकग्राउंड इमेज का एक सेट होता है जिनमें से आप `Super + Ctrl + W` का इस्तेमाल करके चुन सकते हैं। अपनी ख़ुद की इमेज जोड़ने के लिए [बैकग्राउंड](40-backgrounds.md) देखें।

आप [अतिरिक्त थीम पेज](https://omarchy.org/themes/) पर और भी थीम पा सकते हैं या फिर [अपनी ख़ुद की थीम भी बना सकते हैं](43-making-your-own-theme.md)।

### ऐप आइकन

ऐप लॉन्चर और डॉक में आइकन आपकी थीम के रंगों में बनाए जाते हैं, इसलिए वे उसी के साथ बदल जाते हैं। वे एक आइकन सेट से आते हैं, जिसे आप थीम से अलग _Appearance > Icons_ के तहत हर सेट के प्रीव्यू से चुनते हैं, ठीक उसी तरह जैसे आप कोई थीम चुनते हैं:

- _Papercraft_ डिफ़ॉल्ट है: जो कुछ भी इंस्टॉल होकर आता है, सब एक ही स्टाइल में बनाया गया। Chrome, HEY या YouTube जैसे ऐप, जो अपने लोगो से पहचाने जाते हैं, अपना आकार बनाए रखते हैं और थीम के रंग अपना लेते हैं।
- _Arcade_ उन्हीं ऐप को 8-बिट पिक्सल आर्ट के रूप में बनाता है, जैसे कोई पुराना गेम कंसोल बनाता।
- _Original_ हर ऐप को उस आइकन के साथ दिखाता है जो उसके निर्माता ने उसे दिया था।

#### आइकन सेट इंस्टॉल करना और बनाना

आप किसी और के बनाए हुए आइकन सेट को _Install > Style > Icons_ (या `omarchy icons install <git url>`) से इंस्टॉल कर सकते हैं, और उसे _Remove > Icons_ के तहत फिर से हटा सकते हैं। _Update > Extra Icons_ आपके इंस्टॉल किए हुए सेट का नवीनतम वर्शन ले आता है।

अपना ख़ुद का सेट बनाने के लिए, अपने आइकन `~/.config/omarchy/icons/<name>/` में रखें, हर ऐप के लिए एक फ़ाइल, जिसका नाम ऐप की `.desktop` फ़ाइल (उसकी लॉन्चर एंट्री) की `Icon=` लाइन के आधार पर रखा गया हो:

- `.svg` पर ख़त्म होने वाली फ़ाइल जैसी है, वैसी ही दिखाई जाती है।
- `.svg.tpl` पर ख़त्म होने वाली फ़ाइल थीम के रंगों में बनाई जाती है: जहाँ कोई रंग आए, वहाँ `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` या `{{ icon_orange }}` लिखें।
- अपने सेट को पिकर में दिखाने के लिए एक `preview.png` जोड़ें। इसके बिना, Omarchy आपके आइकन से ही एक प्रीव्यू बना देता है।

`/usr/share/omarchy/icons/papercraft/` में मौजूद डिफ़ॉल्ट सेट शुरुआत करने के लिए एक अच्छी जगह है। डिफ़ॉल्ट सेट के किसी एक आइकन को बदलने के लिए, अपना वर्शन `~/.config/omarchy/icons/papercraft/` में रखें।

### बूट और लॉगिन

कंप्यूटर शुरू होने पर आपकी ड्राइव का पासवर्ड माँगने वाली स्क्रीन और लॉगिन स्क्रीन भी थीम का पालन करती हैं। हर बार जब आप थीम बदलते हैं, वे उसका बैकग्राउंड, टेक्स्ट, एक्सेंट और लाल रंग अपना लेती हैं, इसलिए चुनने के लिए कोई अलग अनलॉक डिज़ाइन नहीं है। Apple Silicon Mac पर, ड्राइव पासवर्ड स्क्रीन थीम चाहे कोई भी हो, Omarchy का डिफ़ॉल्ट रूप ही बनाए रखती है।

![तीन थीम में ड्राइव पासवर्ड स्क्रीन, हर एक में उस थीम के रंगों में Omarchy लोगो और पासवर्ड फ़ील्ड](images/themes-login.webp)

### थीम

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
