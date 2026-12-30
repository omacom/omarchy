# थीमें

एक थीम एक साथ पूरे सिस्टम के रंग और बैकग्राउंड तय करती है। Omarchy तीस खूबसूरत थीमों के साथ आता है। आप Omarchy मेनू (`Super + Space`) में _दिखावट > थीम > चुनें_ के ज़रिए उनके बीच चुन सकते हैं या `Super + Ctrl + T` का उपयोग करके सीधे थीम चुनने वाले पर जा सकते हैं।

हर थीम डेस्कटॉप, टर्मिनल, Neovim, Activity Monitor (btop), आपके ब्राउज़र (Chrome, Chromium, Edge या Brave), और पूरे Omarchy शेल को स्टाइल करती है: टॉप बार, मेनू, नोटिफ़िकेशन, वॉल्यूम और ब्राइटनेस पॉपअप, और लॉक स्क्रीन। Obsidian के लिए, आपको ऐप के अंदर _दिखावट > थीमें_ के ज़रिए Omarchy थीम मैन्युअल रूप से चुननी होगी।

थीमों के पास बैकग्राउंड तस्वीरों का एक सेट होता है जिन्हें आप `Super + Ctrl + W` का उपयोग करके चुन सकते हैं। अपनी ख़ुद की तस्वीरें जोड़ने के लिए [बैकग्राउंड](40-backgrounds.md) देखें।

_Vintage Machines_ अंत के पास अपना अलग कार्ड है। इसे खोलने के लिए `Enter` दबाएँ और _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ और _Omac OS X_ में से चुनें, जो पूरे डेस्कटॉप को दूसरे कंप्यूटर में बदल देते हैं, उनके अपने आइकन, पॉइंटर, टाइटलबार, बार, स्क्रीनसेवर और लॉक स्क्रीन के साथ। `Escape` वापस ले जाता है।

अंतिम कार्ड, _अधिक थीमें_, [themes.omarchy.org](https://themes.omarchy.org) पर समुदाय द्वारा बनाई गई थीमें खोलता है। खोजने के लिए टाइप करें, और जिसे आपने चुना है उसे इंस्टॉल करने और उस पर स्विच करने के लिए `Enter` दबाएँ। _दिखावट > थीम > अपडेट_ उनके नवीनतम संस्करण लाता है। आप [अपनी ख़ुद की थीम भी बना सकते हैं](43-making-your-own-theme.md)।

### माउस कर्सर

अपने मौजूदा रंगों में सेटों का पूर्वावलोकन करने के लिए _दिखावट > कर्सर > चुनें_ खोलें। **Kite**, डिफ़ॉल्ट, में मुड़ा हुआ पॉइंटर और घूमता हुआ छल्ला है। **Arcade** Arcade आइकनों के साथ सीढ़ीदार किनारों और पिक्सेल रेतघड़ी को जोड़ता है। **Monolith** गंभीर वाला है: पूँछरहित कील, सीधे किनारे और हर ओर सख़्त कोने, और इंतज़ार के लिए ब्लॉकों का छल्ला। थीम बदलने पर तीनों आपके रंगों का अनुसरण करते हैं। मानक कर्सर पर लौटने के लिए **Adwaita** चुनें।

कर्सर थीमें जिन्हें आप ख़ुद इंस्टॉल करते हैं, किसी पैकेज से या `~/.local/share/icons` में, उसी पिकर में अपने पूर्वावलोकन के साथ दिखती हैं। वे अपने रंग रखती हैं।

आप `omarchy cursors list`, `omarchy cursors current` और `omarchy cursors set Kite` भी चला सकते हैं। _दिखावट > कर्सर > इंस्टॉल_ के तहत Git रिपॉज़िटरी से या `omarchy cursors install <git-url>` के साथ एक सेट इंस्टॉल करें। किसी एक को हटाने के लिए, _दिखावट > कर्सर > हटाएँ_ या `omarchy cursors remove <name>` का उपयोग करें। सक्रिय सेट को हटाने से Kite वापस आ जाता है।

डेस्कटॉप पॉइंटर तुरंत बदल जाता है। यदि कोई विंडो अभी भी पिछला पॉइंटर दिखाती है, तो लॉन्चर से ऐप को बंद करके फिर से खोलें। Qt, Electron, XWayland और Flatpak ऐप स्टार्टअप पर लोड किया गया कर्सर रख सकते हैं। पहले से खुला टर्मिनल पिछली पसंद को अपनी चाइल्ड प्रक्रियाओं को आगे दे सकता है।

### ऐप आइकन

ऐप लॉन्चर और डॉक में आइकन आपके थीम के रंगों में बनाए जाते हैं, इसलिए वे उसके साथ बदलते हैं। वे एक आइकन सेट से आते हैं, जिसे आप _दिखावट > आइकन > चुनें_ के तहत थीम से अलग चुनते हैं, हर सेट के पूर्वावलोकनों से, उसी तरह जैसे आप थीम चुनते हैं:

- _Papercraft_ डिफ़ॉल्ट है: जो कुछ भी इंस्टॉल आता है, सब एक ही शैली में बनाया गया। अपने लोगो से पहचाने जाने वाले ऐप, जैसे Chrome, HEY, या YouTube, अपना आकार रखते हैं और थीम के रंग ले लेते हैं।
- _Arcade_ उन्हीं ऐपों को 8-bit पिक्सेल आर्ट के रूप में बनाता है, जैसे कोई पुराना गेम कंसोल बनाता।
- _Original_ हर ऐप को उस आइकन के साथ दिखाता है जो उसके निर्माता ने उसे दिया था।

#### आइकन सेट इंस्टॉल करना और बनाना

आप _दिखावट > आइकन > इंस्टॉल_ (या `omarchy icons install <git url>`) के साथ किसी और के बनाए आइकन सेट को इंस्टॉल कर सकते हैं, और उसे _दिखावट > आइकन > हटाएँ_ के तहत फिर से हटा सकते हैं। _दिखावट > आइकन > अपडेट_ आपके इंस्टॉल किए गए सेटों का नवीनतम संस्करण लाता है।

अपना ख़ुद का बनाने के लिए, अपने आइकन `~/.config/omarchy/icons/<name>/` में रखें, प्रति ऐप एक फ़ाइल, ऐप की `.desktop` फ़ाइल (उसकी लॉन्चर प्रविष्टि) की `Icon=` पंक्ति के नाम पर:

- `.svg` पर समाप्त होने वाली फ़ाइल जैसी है वैसी दिखाई जाती है।
- `.svg.tpl` पर समाप्त होने वाली फ़ाइल थीम के रंगों में बनाई जाती है: जहाँ रंग आता है वहाँ `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` या `{{ icon_orange }}` लिखें।
- अपने सेट को पिकर में दिखाने के लिए एक `preview.png` जोड़ें। उसके बिना, Omarchy आपके आइकनों से एक पूर्वावलोकन बनाता है।

`/usr/share/omarchy/icons/papercraft/` में डिफ़ॉल्ट सेट शुरू करने के लिए अच्छी जगह है। डिफ़ॉल्ट सेट के एक आइकन को बदलने के लिए, अपना संस्करण `~/.config/omarchy/icons/papercraft/` में रखें।

### बूट और लॉगिन

कंप्यूटर शुरू होने पर आपकी ड्राइव पासवर्ड माँगने वाली स्क्रीन, और लॉगिन स्क्रीन, भी थीम का अनुसरण करती हैं। हर बार जब आप थीम बदलते हैं, वे उसका बैकग्राउंड, टेक्स्ट, एक्सेंट, और लाल रंग ले लेती हैं, और यदि उसके पास है तो Omarchy लोगो के स्थान पर उसकी अपनी तस्वीर, इसलिए चुनने के लिए कोई अलग अनलॉक डिज़ाइन नहीं है। किसी थीम के पास शटडाउन स्क्रीन के लिए भी तस्वीर हो सकती है। Apple Silicon Macs पर, ड्राइव पासवर्ड स्क्रीन थीम चाहे जो हो Omarchy का डिफ़ॉल्ट रूप रखती है।

![तीन थीमों में ड्राइव पासवर्ड स्क्रीन, हर एक में उस थीम के रंगों में Omarchy लोगो और पासवर्ड फ़ील्ड](images/themes-login.webp)

### थीमें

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

 ![giants](../themes/giants/preview.png)
_Giants_
