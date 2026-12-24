# थीम

एक थीम एक साथ पूरे सिस्टम के रंग और बैकग्राउंड सेट करती है। Omarchy तेईस खूबसूरत थीम के साथ आता है। आप इन्हें Omarchy मेनू (`Super + Space`) में _Appearance > Theme_ के ज़रिए चुन सकते हैं या `Super + Ctrl + T` का इस्तेमाल करके सीधे थीम सेलेक्टर पर जा सकते हैं।

प्रत्येक थीम डेस्कटॉप, टर्मिनल, Neovim, Activity Monitor (btop), आपके ब्राउज़र (Chrome, Chromium, Edge या Brave), और पूरे Omarchy शेल को स्टाइल करती है: टॉप बार, मेनू, नोटिफ़िकेशन, वॉल्यूम और ब्राइटनेस पॉपअप, और लॉक स्क्रीन। Obsidian के लिए, आपको ऐप के अंदर _Appearance > Themes_ के ज़रिए Omarchy थीम को मैन्युअल रूप से चुनना होगा।

थीम में बैकग्राउंड इमेज का एक सेट होता है जिन्हें आप `Super + Ctrl + W` का इस्तेमाल करके चुन सकते हैं। अपनी खुद की इमेज जोड़ने के लिए [बैकग्राउंड](40-backgrounds.md) देखें।

आप [अतिरिक्त थीम पेज](https://omarchy.org/themes/) पर और भी थीम पा सकते हैं या [अपनी खुद की थीम भी बना सकते हैं](43-making-your-own-theme.md)।

### माउस कर्सर

अपने मौजूदा रंगों में सेट का प्रीव्यू देखने के लिए _Appearance > Cursors_ खोलें। **Kite**, जो डिफ़ॉल्ट है, में एक मुड़ा हुआ पॉइंटर और एक घूमता हुआ रिंग है। **Arcade** में Arcade आइकन के साथ स्टेप्ड किनारे और एक पिक्सेल ऑवरग्लास है। थीम बदलने पर दोनों आपके रंगों के हिसाब से बदल जाते हैं। स्टैंडर्ड कर्सर पर वापस जाने के लिए **Adwaita** चुनें।

जो कर्सर थीम आप खुद इंस्टॉल करते हैं, किसी पैकेज से या `~/.local/share/icons` में, वे उसी पिकर में अपने खुद के प्रीव्यू के साथ दिखाई देती हैं। वे अपने खुद के रंग रखती हैं।

आप `omarchy cursors list`, `omarchy cursors current` और `omarchy cursors set Kite` भी चला सकते हैं। किसी Git रिपॉज़िटरी से कोई सेट _Install > Style > Cursors_ के तहत या `omarchy cursors install <git-url>` के साथ इंस्टॉल करें। किसी सेट को हटाने के लिए _Remove > Cursors_ या `omarchy cursors remove <name>` का इस्तेमाल करें। सक्रिय सेट को हटाने पर Kite वापस आ जाता है।

डेस्कटॉप पॉइंटर तुरंत बदल जाता है। अगर कोई विंडो अभी भी पिछला पॉइंटर दिखा रही है, तो ऐप को बंद करके लॉन्चर से दोबारा खोलें। Qt, Electron, XWayland और Flatpak ऐप स्टार्टअप पर लोड किया गया कर्सर रख सकते हैं। पहले से खुला हुआ कोई टर्मिनल पिछली पसंद को अपने चिल्ड्रन को दे सकता है।

### ऐप आइकन

ऐप लॉन्चर और डॉक में आइकन आपकी थीम के रंगों में बनाए जाते हैं, इसलिए वे थीम के साथ बदल जाते हैं। वे एक आइकन सेट से आते हैं, जिसे आप थीम से अलग _Appearance > Icons_ के तहत चुनते हैं, प्रत्येक सेट के प्रीव्यू से, ठीक उसी तरह जैसे आप कोई थीम चुनते हैं:

- _Papercraft_ डिफ़ॉल्ट है: जो कुछ भी इंस्टॉल होकर आता है, वह सब एक ही स्टाइल में बनाया गया है। अपने लोगो से पहचाने जाने वाले ऐप, जैसे Chrome, HEY, या YouTube, अपना आकार बनाए रखते हैं और थीम के रंग ले लेते हैं।
- _Arcade_ उन्हीं ऐप को 8-बिट पिक्सेल आर्ट के रूप में बनाता है, जैसे कोई पुराना गेम कंसोल बनाता।
- _Original_ हर ऐप को उसके निर्माता द्वारा दिया गया आइकन दिखाता है।

#### आइकन सेट इंस्टॉल करना और बनाना

आप किसी और के बनाए हुए आइकन सेट को _Install > Style > Icons_ (या `omarchy icons install <git url>`) के साथ इंस्टॉल कर सकते हैं, और उसे _Remove > Icons_ के तहत दोबारा हटा सकते हैं। _Update > Extra Icons_ आपके इंस्टॉल किए गए सेट का नवीनतम संस्करण लाता है।

अपना खुद का सेट बनाने के लिए, अपने आइकन `~/.config/omarchy/icons/<name>/` में रखें, हर ऐप के लिए एक फ़ाइल, जिसका नाम ऐप की `.desktop` फ़ाइल (उसकी लॉन्चर एंट्री) की `Icon=` लाइन के नाम पर रखा गया हो:

- `.svg` पर खत्म होने वाली फ़ाइल जैसी है वैसी ही दिखाई जाती है।
- `.svg.tpl` पर खत्म होने वाली फ़ाइल थीम के रंगों में बनाई जाती है: जहाँ कोई रंग जाना हो वहाँ `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` या `{{ icon_orange }}` लिखें।
- अपने सेट को पिकर में दिखाने के लिए एक `preview.png` जोड़ें। इसके बिना, Omarchy आपके आइकन से एक प्रीव्यू बना देता है।

`/usr/share/omarchy/icons/papercraft/` में मौजूद डिफ़ॉल्ट सेट शुरुआत करने के लिए एक अच्छी जगह है। डिफ़ॉल्ट सेट के किसी एक आइकन को बदलने के लिए, अपना संस्करण `~/.config/omarchy/icons/papercraft/` में रखें।

### बूट और लॉगिन

कंप्यूटर शुरू होने पर आपकी ड्राइव का पासवर्ड माँगने वाली स्क्रीन, और लॉगिन स्क्रीन, भी थीम के हिसाब से चलती हैं। हर बार जब आप थीम बदलते हैं, वे उसका बैकग्राउंड, टेक्स्ट, एक्सेंट और लाल रंग अपना लेती हैं, इसलिए चुनने के लिए कोई अलग अनलॉक डिज़ाइन नहीं है। Apple Silicon Macs पर, ड्राइव पासवर्ड स्क्रीन थीम चाहे जो हो Omarchy का डिफ़ॉल्ट लुक ही रखती है।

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
