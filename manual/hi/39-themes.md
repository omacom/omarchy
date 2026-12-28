# थीम

एक थीम एक बार में पूरे सिस्टम के रंग और पृष्ठभूमि सेट करती है। Omarchy तेईस खूबसूरत थीम के साथ आता है। आप Omarchy मेनू (`Super + Space`) में _Appearance > Theme > Choose_ के ज़रिए इनमें से चुन सकते हैं, या `Super + Ctrl + T` का उपयोग करके सीधे थीम सेलेक्टर पर जा सकते हैं।

हर थीम डेस्कटॉप, टर्मिनल, Neovim, Activity Monitor (btop), आपके ब्राउज़र (Chrome, Chromium, Edge या Brave), और पूरे Omarchy शेल को स्टाइल करती है: टॉप बार, मेनू, नोटिफ़िकेशन, वॉल्यूम और ब्राइटनेस पॉपअप, और लॉक स्क्रीन। Obsidian के लिए, आपको ऐप के अंदर _Appearance > Themes_ के ज़रिए Omarchy थीम को मैन्युअल रूप से चुनना होगा।

थीम में पृष्ठभूमि इमेज का एक सेट होता है, जिनमें से आप `Super + Ctrl + W` का उपयोग करके चुन सकते हैं। अपनी खुद की इमेज जोड़ने के लिए [पृष्ठभूमि](40-backgrounds.md) देखें।

आप [अतिरिक्त थीम पेज](https://omarchy.org/themes/) पर और भी थीम पा सकते हैं, या [अपनी खुद की थीम बना](43-making-your-own-theme.md) भी सकते हैं।

### माउस कर्सर

अपने वर्तमान रंगों में सेट का प्रीव्यू देखने के लिए _Appearance > Cursors > Choose_ खोलें। **Kite**, जो डिफ़ॉल्ट है, में एक मुड़ा हुआ पॉइंटर और एक घूमता हुआ रिंग है। **Arcade** में सीढ़ीनुमा किनारे और एक पिक्सेल आवरग्लास Arcade आइकन के साथ जोड़े गए हैं। **Monolith** गंभीर वाला है: बिना पूंछ वाला वेज, हर जगह सीधे किनारे और कठोर कोने, और प्रतीक्षा के लिए ब्लॉक का एक रिंग। जब आप थीम बदलते हैं, तो तीनों आपके रंगों का अनुसरण करते हैं। मानक कर्सर पर वापस आने के लिए **Adwaita** चुनें।

आप खुद जो कर्सर थीम इंस्टॉल करते हैं, किसी पैकेज से या `~/.local/share/icons` में, वे उसी पिकर में अपने खुद के प्रीव्यू के साथ दिखाई देती हैं। वे अपने खुद के रंग बनाए रखती हैं।

आप `omarchy cursors list`, `omarchy cursors current` और `omarchy cursors set Kite` भी चला सकते हैं। किसी Git रिपॉज़िटरी से कोई सेट _Appearance > Cursors > Install_ के तहत या `omarchy cursors install <git-url>` के साथ इंस्टॉल करें। किसी सेट को हटाने के लिए, _Appearance > Cursors > Remove_ या `omarchy cursors remove <name>` का उपयोग करें। सक्रिय सेट को हटाने से Kite वापस आ जाता है।

डेस्कटॉप पॉइंटर तुरंत बदल जाता है। अगर किसी विंडो में अभी भी पिछला पॉइंटर दिख रहा है, तो ऐप को बंद करें और लॉन्चर से फिर से खोलें। Qt, Electron, XWayland और Flatpak ऐप स्टार्टअप पर लोड किया गया कर्सर बनाए रख सकते हैं। पहले से खुला हुआ कोई टर्मिनल पिछली पसंद को अपने चाइल्ड प्रोसेस तक आगे बढ़ा सकता है।

### ऐप आइकन

ऐप लॉन्चर और डॉक में आइकन आपकी थीम के रंगों में बनाए जाते हैं, इसलिए वे थीम के साथ बदलते हैं। वे एक आइकन सेट से आते हैं, जिसे आप थीम से अलग _Appearance > Icons > Choose_ के तहत, हर सेट के प्रीव्यू से, उसी तरह चुनते हैं जैसे आप कोई थीम चुनते हैं:

- _Papercraft_ डिफ़ॉल्ट है: इंस्टॉल की गई हर चीज़, एक ही स्टाइल में बनाई गई। अपने लोगो से पहचाने जाने वाले ऐप, जैसे Chrome, HEY, या YouTube, अपना आकार बनाए रखते हैं और थीम के रंग ले लेते हैं।
- _Arcade_ उन्हीं ऐप को 8-बिट पिक्सेल आर्ट के रूप में बनाता है, जैसे कोई पुराना गेम कंसोल बनाता।
- _Original_ हर ऐप को उसके निर्माता द्वारा दिए गए आइकन के साथ दिखाता है।

#### आइकन सेट इंस्टॉल करना और बनाना

आप किसी और के बनाए हुए आइकन सेट को _Appearance > Icons > Install_ (या `omarchy icons install <git url>`) के साथ इंस्टॉल कर सकते हैं, और उसे _Appearance > Icons > Remove_ के तहत फिर से हटा सकते हैं। _Appearance > Icons > Update_ आपके इंस्टॉल किए गए सेट का नवीनतम संस्करण लाता है।

अपना खुद का सेट बनाने के लिए, अपने आइकन `~/.config/omarchy/icons/<name>/` में रखें, हर ऐप के लिए एक फ़ाइल, जिसका नाम ऐप की `.desktop` फ़ाइल (उसकी लॉन्चर एंट्री) की `Icon=` लाइन के नाम पर रखा गया हो:

- `.svg` पर समाप्त होने वाली फ़ाइल जैसी है वैसी ही दिखाई जाती है।
- `.svg.tpl` पर समाप्त होने वाली फ़ाइल थीम के रंगों में बनाई जाती है: जहाँ कोई रंग आता है वहाँ `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` या `{{ icon_orange }}` लिखें।
- पिकर में अपना सेट दिखाने के लिए एक `preview.png` जोड़ें। इसके बिना, Omarchy आपके आइकन से एक प्रीव्यू बनाता है।

`/usr/share/omarchy/icons/papercraft/` में डिफ़ॉल्ट सेट शुरुआत करने के लिए एक अच्छी जगह है। डिफ़ॉल्ट सेट के किसी एक आइकन को बदलने के लिए, अपना संस्करण `~/.config/omarchy/icons/papercraft/` में रखें।

### बूट और लॉगिन

कंप्यूटर शुरू होने पर आपकी ड्राइव का पासवर्ड माँगने वाली स्क्रीन, और लॉगिन स्क्रीन, भी थीम का अनुसरण करती हैं। हर बार जब आप थीम बदलते हैं, तो वे उसकी पृष्ठभूमि, टेक्स्ट, एक्सेंट, और लाल रंग ले लेती हैं, और अगर थीम के पास अपनी तस्वीर है तो Omarchy लोगो की जगह उसकी अपनी तस्वीर ले लेती हैं, इसलिए चुनने के लिए कोई अलग अनलॉक डिज़ाइन नहीं है। किसी थीम में शटडाउन स्क्रीन के लिए भी एक तस्वीर हो सकती है। Apple Silicon Mac पर, ड्राइव पासवर्ड स्क्रीन थीम चाहे जो भी हो, Omarchy का डिफ़ॉल्ट रूप ही बनाए रखती है।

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
