# थीम

थीम पूरे सिस्टम के रंग और बैकग्राउंड एक साथ तय करती है। Omarchy के साथ तीस खूबसूरत थीम आती हैं। आप Omarchy मेनू (`Super + Space`) में _Appearance > Theme > Choose_ के ज़रिए इनमें से चुन सकते हैं या `Super + Ctrl + T` का उपयोग करके सीधे थीम चयनकर्ता पर जा सकते हैं।

हर थीम डेस्कटॉप, टर्मिनल, Neovim, Activity Monitor (btop), आपके ब्राउज़र (Chrome, Chromium, Edge या Brave), और पूरे Omarchy शेल को स्टाइल करती है: टॉप बार, मेनू, नोटिफ़िकेशन, वॉल्यूम और ब्राइटनेस पॉपअप, और लॉक स्क्रीन। Obsidian के लिए, आपको ऐप के अंदर _Appearance > Themes_ के ज़रिए Omarchy थीम को मैन्युअल रूप से चुनना होगा।

थीम में बैकग्राउंड इमेज का एक सेट होता है, जिनमें से आप `Super + Ctrl + W` का उपयोग करके चुन सकते हैं। अपनी इमेज जोड़ने के लिए [बैकग्राउंड](40-backgrounds.md) देखें।

_Vintage Machines_ अंत के पास अपना अलग कार्ड है। इसे खोलने के लिए `Enter` दबाएँ और _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ और _Omac OS X_ में से चुनें, जो पूरे डेस्कटॉप को अपने आइकन, पॉइंटर, टाइटलबार, बार, स्क्रीनसेवर और लॉक स्क्रीन के साथ दूसरे कंप्यूटर में बदल देते हैं। `Escape` वापस ले जाता है।

आखिरी कार्ड, _More themes_, [themes.omarchy.org](https://themes.omarchy.org) पर समुदाय द्वारा बनाई गई थीम खोलता है। खोजने के लिए टाइप करें, और जिसे आपने चुना है उसे इंस्टॉल करने और उस पर स्विच करने के लिए `Enter` दबाएँ। _Appearance > Theme > Update_ उनके नवीनतम संस्करण प्राप्त करता है। आप [अपनी थीम भी बना सकते हैं](43-making-your-own-theme.md)।

### माउस कर्सर

अपने वर्तमान रंगों में सेट का पूर्वावलोकन करने के लिए _Appearance > Cursors > Choose_ खोलें। **Kite**, जो डिफ़ॉल्ट है, में मुड़ा हुआ पॉइंटर और घूमता हुआ रिंग है। **Arcade** Arcade आइकन के साथ सीढ़ीदार किनारों और पिक्सेल आवरग्लास को जोड़ता है। **Monolith** सादा वाला है: पूंछ रहित वेज, सीधे किनारे और हर जगह कठोर कोने, और प्रतीक्षा के लिए ब्लॉक का एक रिंग। जब आप थीम बदलते हैं तो तीनों आपके रंगों का अनुसरण करते हैं। मानक कर्सर पर वापस आने के लिए **Adwaita** चुनें।

आप खुद जिन कर्सर थीम को इंस्टॉल करते हैं, किसी पैकेज से या `~/.local/share/icons` में, वे उसी पिकर में अपने पूर्वावलोकन के साथ दिखाई देते हैं। वे अपने रंग बनाए रखते हैं।

आप `omarchy cursors list`, `omarchy cursors current` और `omarchy cursors set Kite` भी चला सकते हैं। _Appearance > Cursors > Install_ के तहत या `omarchy cursors install <git-url>` के साथ किसी Git रिपॉज़िटरी से एक सेट इंस्टॉल करें। किसी एक को हटाने के लिए, _Appearance > Cursors > Remove_ या `omarchy cursors remove <name>` का उपयोग करें। सक्रिय सेट को हटाने से Kite वापस आ जाता है।

डेस्कटॉप पॉइंटर तुरंत बदल जाता है। यदि कोई विंडो अभी भी पिछला पॉइंटर दिखाती है, तो ऐप को छोड़ें और लॉन्चर से फिर से खोलें। Qt, Electron, XWayland और Flatpak ऐप स्टार्टअप पर लोड किए गए कर्सर को बनाए रख सकते हैं। पहले से खुला हुआ टर्मिनल पिछली पसंद को अपने चिल्ड्रन को दे सकता है।

### ऐप आइकन

ऐप लॉन्चर और डॉक में आइकन आपकी थीम के रंगों में बनाए जाते हैं, इसलिए वे उसके साथ बदलते हैं। वे एक आइकन सेट से आते हैं, जिसे आप थीम से अलग _Appearance > Icons > Choose_ के तहत, हर सेट के पूर्वावलोकन से, उसी तरह चुनते हैं जैसे आप थीम चुनते हैं:

- _Papercraft_ डिफ़ॉल्ट है: जो कुछ भी इंस्टॉल होकर आता है, वह एक ही स्टाइल में बनाया गया है। Chrome, HEY, या YouTube जैसे अपने लोगो से पहचाने जाने वाले ऐप अपना आकार बनाए रखते हैं और थीम के रंग ले लेते हैं।
- _Arcade_ उन्हीं ऐप को 8-बिट पिक्सेल आर्ट के रूप में बनाता है, जैसे कोई पुराना गेम कंसोल बनाता।
- _Cutout_ उन्हें कागज़ के किनारे के साथ बोल्ड हाथ से कटे प्रिंट के रूप में बनाता है। यह वही सेट है जिसके साथ _Bound_ आता है।
- _Original_ हर ऐप को वह आइकन दिखाता है जो उसके निर्माता ने उसे दिया था।

#### आइकन सेट इंस्टॉल करना और बनाना

आप _Appearance > Icons > Install_ (या `omarchy icons install <git url>`) के साथ किसी और के बनाए आइकन सेट को इंस्टॉल कर सकते हैं, और _Appearance > Icons > Remove_ के तहत उसे फिर से हटा सकते हैं। _Appearance > Icons > Update_ आपके द्वारा इंस्टॉल किए गए सेट का नवीनतम संस्करण लाता है।

अपना खुद का बनाने के लिए, अपने आइकन `~/.config/omarchy/icons/<name>/` में रखें, हर ऐप के लिए एक फ़ाइल, जिसका नाम ऐप की `.desktop` फ़ाइल (उसके लॉन्चर एंट्री) की `Icon=` लाइन के नाम पर रखा गया हो:

- `.svg` पर समाप्त होने वाली फ़ाइल जैसी है वैसी दिखाई जाती है।
- `.svg.tpl` पर समाप्त होने वाली फ़ाइल थीम के रंगों में बनाई जाती है: जहाँ रंग जाता है वहाँ `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` या `{{ icon_orange }}` लिखें।
- पिकर में अपना सेट दिखाने के लिए `preview.png` जोड़ें। इसके बिना, Omarchy आपके आइकन से एक पूर्वावलोकन बनाता है।

`/usr/share/omarchy/icons/papercraft/` में डिफ़ॉल्ट सेट शुरू करने के लिए अच्छी जगह है। डिफ़ॉल्ट सेट के एक आइकन को बदलने के लिए, अपना संस्करण `~/.config/omarchy/icons/papercraft/` में रखें।

### बूट और लॉगिन

कंप्यूटर शुरू होने पर जो स्क्रीन आपके ड्राइव पासवर्ड के लिए पूछती है, और लॉगिन स्क्रीन, वे भी थीम का अनुसरण करती हैं। हर बार जब आप थीम बदलते हैं, तो वे उसका बैकग्राउंड, टेक्स्ट, एक्सेंट, और लाल रंग, और यदि उसके पास Omarchy लोगो के स्थान पर अपनी तस्वीर है तो वह, अपना लेते हैं, इसलिए चुनने के लिए कोई अलग अनलॉक डिज़ाइन नहीं है। थीम में शटडाउन स्क्रीन के लिए भी तस्वीर हो सकती है। Apple Silicon Mac पर, ड्राइव पासवर्ड स्क्रीन थीम चाहे जो हो Omarchy का डिफ़ॉल्ट रूप बनाए रखती है।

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
