# थीम

एक थीम एक साथ पूरे सिस्टम के रंग और बैकग्राउंड सेट करती है। Omarchy तेईस खूबसूरत थीम के साथ आता है। आप Omarchy मेनू (`Super + Space`) में _Appearance > Theme_ के ज़रिए उनमें से चुन सकते हैं या `Super + Ctrl + T` का उपयोग करके सीधे थीम सेलेक्टर पर जा सकते हैं।

प्रत्येक थीम डेस्कटॉप, टर्मिनल, Neovim, Activity Monitor (btop), आपके ब्राउज़र (Chrome, Chromium, Edge या Brave), और पूरे Omarchy शेल को स्टाइल करती है: टॉप बार, मेनू, नोटिफ़िकेशन, वॉल्यूम और ब्राइटनेस पॉपअप, और लॉक स्क्रीन। Obsidian के लिए, आपको ऐप के अंदर _Appearance > Themes_ के ज़रिए Omarchy थीम को मैन्युअल रूप से चुनना होगा।

थीम के पास बैकग्राउंड इमेज का एक सेट होता है जिन्हें आप `Super + Ctrl + W` का उपयोग करके चुन सकते हैं। अपनी खुद की इमेज जोड़ने के लिए [बैकग्राउंड](40-backgrounds.md) देखें।

आप [अतिरिक्त थीम पेज](https://omarchy.org/themes/) पर और भी ज़्यादा थीम पा सकते हैं या [अपनी खुद की थीम भी बना सकते हैं](43-making-your-own-theme.md)।

### माउस कर्सर

अपने वर्तमान रंगों में सेट का प्रीव्यू देखने के लिए _Appearance > Cursors_ खोलें। **Kite** में एक मुड़ा हुआ पॉइंटर और एक घूमता हुआ रिंग है। **Arcade** स्टेप्ड किनारों और एक पिक्सेल ऑवरग्लास को Arcade आइकन के साथ जोड़ता है। जब आप थीम बदलते हैं तो दोनों आपके रंगों का अनुसरण करते हैं। मानक कर्सर पर वापस लौटने के लिए **Adwaita** चुनें।

जो कर्सर थीम आप खुद इंस्टॉल करते हैं, किसी पैकेज से या `~/.local/share/icons` में, वे उसी पिकर में अपने खुद के प्रीव्यू के साथ दिखाई देते हैं। वे अपने खुद के रंग बनाए रखते हैं।

आप `omarchy cursors list`, `omarchy cursors current` और `omarchy cursors set Kite` भी चला सकते हैं। _Install > Style > Cursors_ के तहत या `omarchy cursors install <git-url>` के साथ किसी Git रिपॉज़िटरी से एक सेट इंस्टॉल करें। किसी एक को हटाने के लिए, _Remove > Cursors_ या `omarchy cursors remove <name>` का उपयोग करें। सक्रिय सेट को हटाने से Adwaita वापस आ जाता है।

डेस्कटॉप पॉइंटर तुरंत बदल जाता है। अगर कोई विंडो अभी भी पिछला पॉइंटर दिखाती है, तो ऐप को बंद करके लॉन्चर से फिर से खोलें। Qt, Electron, XWayland और Flatpak ऐप स्टार्टअप पर लोड किए गए कर्सर को बनाए रख सकते हैं। पहले से खुला हुआ कोई टर्मिनल पिछली पसंद को अपने चिल्ड्रन तक पहुँचा सकता है।

### ऐप आइकन

ऐप लॉन्चर और डॉक में आइकन आपकी थीम के रंगों में बनाए जाते हैं, इसलिए वे उसके साथ-साथ बदल जाते हैं। वे एक आइकन सेट से आते हैं, जिसे आप थीम से अलग _Appearance > Icons_ के तहत, प्रत्येक सेट के प्रीव्यू से चुनते हैं, बिल्कुल वैसे ही जैसे आप कोई थीम चुनते हैं:

- _Papercraft_ डिफ़ॉल्ट है: जो कुछ भी इंस्टॉल होकर आता है, वह सब एक ही स्टाइल में बनाया गया है। अपने लोगो से पहचाने जाने वाले ऐप, जैसे Chrome, HEY, या YouTube, अपना आकार बनाए रखते हैं और थीम के रंग अपना लेते हैं।
- _Arcade_ उन्हीं ऐप को 8-bit पिक्सेल आर्ट के रूप में बनाता है, जैसे कोई पुराना गेम कंसोल बनाता।
- _Original_ प्रत्येक ऐप को उस आइकन के साथ दिखाता है जो उसके निर्माता ने उसे दिया था।

#### आइकन सेट इंस्टॉल करना और बनाना

आप _Install > Style > Icons_ (या `omarchy icons install <git url>`) के साथ किसी और के बनाए हुए आइकन सेट को इंस्टॉल कर सकते हैं, और _Remove > Icons_ के तहत उसे फिर से हटा सकते हैं। _Update > Extra Icons_ आपके द्वारा इंस्टॉल किए गए सेट के नवीनतम संस्करण को लाता है।

अपना खुद का सेट बनाने के लिए, अपने आइकन `~/.config/omarchy/icons/<name>/` में रखें, प्रत्येक ऐप के लिए एक फ़ाइल, जिसका नाम ऐप की `.desktop` फ़ाइल (उसकी लॉन्चर एंट्री) की `Icon=` लाइन के नाम पर रखा गया हो:

- `.svg` पर समाप्त होने वाली फ़ाइल जैसी है वैसी ही दिखाई जाती है।
- `.svg.tpl` पर समाप्त होने वाली फ़ाइल थीम के रंगों में बनाई जाती है: जहाँ कोई रंग जाता है वहाँ `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` या `{{ icon_orange }}` लिखें।
- अपने सेट को पिकर में दिखाने के लिए एक `preview.png` जोड़ें। इसके बिना, Omarchy आपके आइकन से एक प्रीव्यू बनाता है।

`/usr/share/omarchy/icons/papercraft/` में मौजूद डिफ़ॉल्ट सेट शुरू करने के लिए एक अच्छी जगह है। डिफ़ॉल्ट सेट के किसी एक आइकन को बदलने के लिए, अपना संस्करण `~/.config/omarchy/icons/papercraft/` में रखें।

### बूट और लॉगिन

जो स्क्रीन कंप्यूटर शुरू होने पर आपकी ड्राइव का पासवर्ड माँगती है, और लॉगिन स्क्रीन, वे भी थीम का अनुसरण करती हैं। हर बार जब आप थीम बदलते हैं, वे उसका बैकग्राउंड, टेक्स्ट, एक्सेंट और लाल रंग अपना लेती हैं, इसलिए चुनने के लिए कोई अलग अनलॉक डिज़ाइन नहीं है। Apple Silicon Macs पर, ड्राइव पासवर्ड स्क्रीन थीम चाहे जो भी हो Omarchy के डिफ़ॉल्ट रूप को बनाए रखती है।

![तीन थीम में ड्राइव पासवर्ड स्क्रीन, प्रत्येक में उस थीम के रंगों में Omarchy लोगो और पासवर्ड फ़ील्ड](images/themes-login.webp)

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
