# थीम

एक थीम एक साथ पूरे सिस्टम के रंग और बैकग्राउंड तय करती है। Omarchy के साथ तेईस खूबसूरत थीम आती हैं। आप इन्हें Omarchy मेनू (`Super + Space`) में _दिखावट > थीम > चुनें_ से चुन सकते हैं या `Super + Ctrl + T` से सीधे थीम चुनने वाले पर जा सकते हैं।

हर थीम डेस्कटॉप, टर्मिनल, Neovim, Activity Monitor (btop), आपके ब्राउज़र (Chrome, Chromium, Edge या Brave) और पूरे Omarchy शेल को स्टाइल करती है: टॉप बार, मेनू, नोटिफ़िकेशन, वॉल्यूम और ब्राइटनेस पॉपअप, और लॉक स्क्रीन। Obsidian के लिए, आपको ऐप के अंदर _दिखावट > थीम_ से Omarchy थीम को हाथ से चुनना होगा।

हर थीम के साथ बैकग्राउंड तस्वीरों का एक सेट होता है, जिनमें से आप `Super + Ctrl + W` से चुन सकते हैं। अपनी तस्वीरें जोड़ने के लिए [बैकग्राउंड](40-backgrounds.md) देखें।

आखिरी कार्ड, _और थीम_, [themes.omarchy.org](https://themes.omarchy.org) पर समुदाय द्वारा बनाई गई थीम खोलता है। खोजने के लिए टाइप करें, और जिसे आपने चुना है उसे इंस्टॉल करके उस पर स्विच करने के लिए `Enter` दबाएँ। _दिखावट > थीम > अपडेट_ से उनके सबसे नए संस्करण मिलते हैं। आप [अपनी खुद की थीम भी बना सकते हैं](43-making-your-own-theme.md)।

### माउस कर्सर

अपने मौजूदा रंगों में सेट का पूर्वावलोकन करने के लिए _दिखावट > कर्सर > चुनें_ खोलें। **Kite**, जो डिफ़ॉल्ट है, में एक मुड़ा हुआ पॉइंटर और एक घूमता हुआ छल्ला है। **Arcade** में सीढ़ीदार किनारे और एक पिक्सेल रेतघड़ी Arcade आइकन के साथ जोड़ी बनाते हैं। **Monolith** संयत वाला है: बिना पूंछ वाला एक पच्चर, हर जगह सीधे किनारे और सख्त कोने, और इंतज़ार के लिए ब्लॉक का एक छल्ला। जब आप थीम बदलते हैं तो तीनों आपके रंगों का पालन करते हैं। मानक कर्सर पर लौटने के लिए **Adwaita** चुनें।

जो कर्सर थीम आप खुद इंस्टॉल करते हैं, किसी पैकेज से या `~/.local/share/icons` में, वे उसी पिकर में अपने खुद के पूर्वावलोकन के साथ दिखती हैं। वे अपने खुद के रंग रखती हैं।

आप `omarchy cursors list`, `omarchy cursors current` और `omarchy cursors set Kite` भी चला सकते हैं। किसी Git रिपॉज़िटरी से एक सेट _दिखावट > कर्सर > इंस्टॉल करें_ के तहत या `omarchy cursors install <git-url>` से इंस्टॉल करें। किसी एक को हटाने के लिए, _दिखावट > कर्सर > हटाएँ_ या `omarchy cursors remove <name>` का उपयोग करें। सक्रिय सेट को हटाने से Kite वापस आ जाता है।

डेस्कटॉप पॉइंटर तुरंत बदल जाता है। यदि कोई विंडो अभी भी पिछला पॉइंटर दिखाती है, तो ऐप को बंद करें और लॉन्चर से फिर से खोलें। Qt, Electron, XWayland और Flatpak ऐप उस कर्सर को रख सकते हैं जो उन्होंने स्टार्टअप पर लोड किया था। जो टर्मिनल आपने पहले से खोल रखा था, वह पिछली पसंद को अपने चिल्ड्रन को दे सकता है।

### ऐप आइकन

ऐप लॉन्चर और डॉक के आइकन आपकी थीम के रंगों में बनाए जाते हैं, इसलिए वे उसके साथ-साथ बदलते हैं। वे एक आइकन सेट से आते हैं, जिसे आप थीम से अलग _दिखावट > आइकन > चुनें_ के तहत, हर सेट के पूर्वावलोकन से, उसी तरह चुनते हैं जैसे आप कोई थीम चुनते हैं:

- _Papercraft_ डिफ़ॉल्ट है: जो कुछ भी इंस्टॉल होकर आता है, सब एक ही स्टाइल में बनाया गया। अपने लोगो से पहचाने जाने वाले ऐप, जैसे Chrome, HEY, या YouTube, अपनी आकृति रखते हैं और थीम के रंग ले लेते हैं।
- _Arcade_ उन्हीं ऐप को 8-bit पिक्सेल आर्ट के रूप में बनाता है, जैसे कोई पुराना गेम कंसोल बनाता।
- _Original_ हर ऐप को उस आइकन के साथ दिखाता है जो उसके निर्माता ने उसे दिया था।

#### आइकन सेट इंस्टॉल करना और बनाना

आप किसी और के बनाए हुए आइकन सेट को _दिखावट > आइकन > इंस्टॉल करें_ (या `omarchy icons install <git url>`) से इंस्टॉल कर सकते हैं, और उसे _दिखावट > आइकन > हटाएँ_ के तहत फिर से हटा सकते हैं। _दिखावट > आइकन > अपडेट_ आपके इंस्टॉल किए हुए सेट के नवीनतम संस्करण लाता है।

अपना खुद का बनाने के लिए, अपने आइकन `~/.config/omarchy/icons/<name>/` में रखें, हर ऐप के लिए एक फ़ाइल, जिसका नाम ऐप की `.desktop` फ़ाइल (उसकी लॉन्चर एंट्री) की `Icon=` लाइन के नाम पर रखा गया हो:

- `.svg` पर खत्म होने वाली फ़ाइल जैसी है वैसी ही दिखाई जाती है।
- `.svg.tpl` पर खत्म होने वाली फ़ाइल थीम के रंगों में बनाई जाती है: जहाँ कोई रंग आता है वहाँ `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` या `{{ icon_orange }}` लिखें।
- अपने सेट को पिकर में दिखाने के लिए एक `preview.png` जोड़ें। इसके बिना, Omarchy आपके आइकन से एक पूर्वावलोकन बनाता है।

`/usr/share/omarchy/icons/papercraft/` में मौजूद डिफ़ॉल्ट सेट शुरुआत करने के लिए एक अच्छी जगह है। डिफ़ॉल्ट सेट के किसी एक आइकन को बदलने के लिए, अपना संस्करण `~/.config/omarchy/icons/papercraft/` में रखें।

### बूट और लॉगिन

जब कंप्यूटर शुरू होता है तो आपकी ड्राइव का पासवर्ड मांगने वाली स्क्रीन, और लॉगिन स्क्रीन, भी थीम का पालन करती हैं। हर बार जब आप थीम बदलते हैं, वे उसका बैकग्राउंड, टेक्स्ट, एक्सेंट और लाल रंग ले लेती हैं, और यदि उसके पास अपनी तस्वीर है तो Omarchy लोगो की जगह उसकी अपनी तस्वीर ले लेती हैं, इसलिए चुनने के लिए कोई अलग अनलॉक डिज़ाइन नहीं है। किसी थीम में शटडाउन स्क्रीन के लिए भी एक तस्वीर हो सकती है। Apple Silicon Mac पर, ड्राइव पासवर्ड स्क्रीन थीम चाहे जो भी हो, Omarchy का डिफ़ॉल्ट रूप ही रखती है।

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
