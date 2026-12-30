# थीम्स

एक थीम पूरे सिस्टम के रंग और बैकग्राउंड एक साथ सेट करती है। Omarchy के साथ उनतीस खूबसूरत थीम्स आती हैं। आप Omarchy मेनू (`Super + Space`) में _Appearance > Theme > Choose_ के ज़रिए उनमें से चुन सकते हैं या `Super + Ctrl + T` का उपयोग करके सीधे थीम सेलेक्टर पर जा सकते हैं।

प्रत्येक थीम डेस्कटॉप, टर्मिनल, Neovim, Activity Monitor (btop), आपके ब्राउज़र (Chrome, Chromium, Edge या Brave), और पूरे Omarchy शेल को स्टाइल करती है: टॉप बार, मेनू, नोटिफिकेशन्स, वॉल्यूम और ब्राइटनेस पॉपअप्स, और लॉक स्क्रीन। Obsidian के लिए, आपको ऐप के अंदर _Appearance > Themes_ के ज़रिए Omarchy थीम को मैन्युअल रूप से चुनना होगा।

थीम्स के पास बैकग्राउंड इमेजेज़ का एक सेट होता है जिन्हें आप `Super + Ctrl + W` का उपयोग करके चुन सकते हैं। अपनी खुद की इमेजेज़ जोड़ने के लिए [बैकग्राउंड](40-backgrounds.md) देखें।

_Vintage Machines_ अंत के पास अपना खुद का एक कार्ड है। `Enter` दबाकर इसे खोलें और _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ और _Omac OS X_ में से चुनें, जो पूरे डेस्कटॉप को एक दूसरे कंप्यूटर में बदल देते हैं, उनके अपने आइकन्स, पॉइंटर्स, टाइटलबार्स, बार, स्क्रीनसेवर और लॉक स्क्रीन के साथ। `Escape` वापस ले जाता है।

आखिरी कार्ड, _More themes_, [themes.omarchy.org](https://themes.omarchy.org) पर कम्युनिटी द्वारा बनाई गई थीम्स खोलता है। खोजने के लिए टाइप करें, और जिस थीम को आपने चुना है उसे इंस्टॉल करने और उस पर स्विच करने के लिए `Enter` दबाएं। _Appearance > Theme > Update_ उनके नवीनतम संस्करण प्राप्त करता है। आप [अपनी खुद की थीम भी बना सकते हैं](43-making-your-own-theme.md)।

### माउस कर्सर

अपने वर्तमान रंगों में सेट्स का प्रीव्यू देखने के लिए _Appearance > Cursors > Choose_ खोलें। **Kite**, डिफ़ॉल्ट, में एक मुड़ा हुआ पॉइंटर और एक घूमता हुआ रिंग है। **Arcade** में सीढ़ीदार किनारे और एक पिक्सेल ऑवरग्लास Arcade आइकन्स के साथ जोड़े गए हैं। **Monolith** संयत वाला है: बिना पूंछ वाला एक वेज, हर जगह सीधे किनारे और सख्त कोने, और इंतज़ार के लिए ब्लॉक्स का एक रिंग। तीनों आपके रंगों का अनुसरण करते हैं जब आप थीम्स बदलते हैं। मानक कर्सर पर वापस लौटने के लिए **Adwaita** चुनें।

आप खुद इंस्टॉल किए गए कर्सर थीम्स, किसी पैकेज से या `~/.local/share/icons` में, उसी पिकर में अपने खुद के प्रीव्यू के साथ दिखाई देते हैं। वे अपने खुद के रंग रखते हैं।

आप `omarchy cursors list`, `omarchy cursors current` और `omarchy cursors set Kite` भी चला सकते हैं। किसी Git रिपॉज़िटरी से एक सेट _Appearance > Cursors > Install_ के अंतर्गत या `omarchy cursors install <git-url>` के साथ इंस्टॉल करें। एक को हटाने के लिए, _Appearance > Cursors > Remove_ या `omarchy cursors remove <name>` का उपयोग करें। सक्रिय सेट को हटाने पर Kite वापस आ जाता है।

डेस्कटॉप पॉइंटर तुरंत बदल जाता है। यदि कोई विंडो अभी भी पिछला पॉइंटर दिखाती है, तो लॉन्चर से ऐप को बंद करके फिर से खोलें। Qt, Electron, XWayland और Flatpak ऐप्स स्टार्टअप पर लोड किए गए कर्सर को बनाए रख सकते हैं। पहले से खुला हुआ एक टर्मिनल पिछली पसंद को अपने चिल्ड्रन को दे सकता है।

### ऐप आइकन्स

ऐप लॉन्चर और डॉक में आइकन्स आपकी थीम के रंगों में बनाए जाते हैं, इसलिए वे उसके साथ बदल जाते हैं। वे एक आइकन सेट से आते हैं, जिसे आप थीम से अलग _Appearance > Icons > Choose_ के अंतर्गत चुनते हैं, प्रत्येक सेट के प्रीव्यू से, उसी तरह जैसे आप एक थीम चुनते हैं:

- _Papercraft_ डिफ़ॉल्ट है: जो कुछ भी इंस्टॉल होकर आता है, एक ही स्टाइल में बनाया गया। Chrome, HEY, या YouTube जैसे अपने लोगो से पहचाने जाने वाले ऐप्स अपना आकार बनाए रखते हैं और थीम के रंग ले लेते हैं।
- _Arcade_ उन्हीं ऐप्स को 8-bit पिक्सेल आर्ट के रूप में बनाता है, जैसे कोई पुराना गेम कंसोल बनाता।
- _Original_ हर ऐप को उसके निर्माता द्वारा दिए गए आइकन के साथ दिखाता है।

#### आइकन सेट्स इंस्टॉल करना और बनाना

आप किसी और द्वारा बनाया गया आइकन सेट _Appearance > Icons > Install_ (या `omarchy icons install <git url>`) के साथ इंस्टॉल कर सकते हैं, और उसे _Appearance > Icons > Remove_ के अंतर्गत फिर से हटा सकते हैं। _Appearance > Icons > Update_ आपके द्वारा इंस्टॉल किए गए सेट्स का नवीनतम संस्करण लाता है।

अपना खुद का बनाने के लिए, अपने आइकन्स को `~/.config/omarchy/icons/<name>/` में रखें, प्रति ऐप एक फ़ाइल, ऐप की `.desktop` फ़ाइल (उसकी लॉन्चर एंट्री) की `Icon=` लाइन के नाम पर:

- `.svg` पर समाप्त होने वाली फ़ाइल जैसी है वैसी ही दिखाई जाती है।
- `.svg.tpl` पर समाप्त होने वाली फ़ाइल थीम के रंगों में बनाई जाती है: जहाँ कोई रंग जाता है वहाँ `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` या `{{ icon_orange }}` लिखें।
- पिकर में अपना सेट दिखाने के लिए एक `preview.png` जोड़ें। इसके बिना, Omarchy आपके आइकन्स से एक प्रीव्यू बनाता है।

`/usr/share/omarchy/icons/papercraft/` में डिफ़ॉल्ट सेट शुरू करने के लिए एक अच्छी जगह है। डिफ़ॉल्ट सेट के किसी एक आइकन को बदलने के लिए, अपना संस्करण `~/.config/omarchy/icons/papercraft/` में रखें।

### बूट और लॉगिन

कंप्यूटर शुरू होने पर आपकी ड्राइव का पासवर्ड माँगने वाली स्क्रीन, और लॉगिन स्क्रीन, भी थीम का अनुसरण करती हैं। हर बार जब आप थीम्स बदलते हैं, वे उसका बैकग्राउंड, टेक्स्ट, एक्सेंट, और लाल रंग ले लेती हैं, और यदि उसके पास अपनी तस्वीर है तो Omarchy लोगो की जगह उसकी अपनी तस्वीर, इसलिए चुनने के लिए कोई अलग अनलॉक डिज़ाइन नहीं है। एक थीम के पास शटडाउन स्क्रीन के लिए भी एक तस्वीर हो सकती है। Apple Silicon Macs पर, ड्राइव पासवर्ड स्क्रीन थीम चाहे जो भी हो Omarchy का डिफ़ॉल्ट रूप ही बनाए रखती है।

![तीन थीम्स में ड्राइव पासवर्ड स्क्रीन, प्रत्येक में उस थीम के रंगों में Omarchy लोगो और पासवर्ड फ़ील्ड](images/themes-login.webp)

### थीम्स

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

 ![bound](../themes/bound/preview.png)
_Bound_
