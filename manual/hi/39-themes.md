# थीम्स

एक थीम पूरे सिस्टम के रंग और बैकग्राउंड एक साथ सेट करती है। Omarchy के साथ तीस खूबसूरत थीम्स आती हैं। आप इन्हें Omarchy मेनू (`Super + Space`) में _Appearance > Theme > Choose_ के ज़रिए चुन सकते हैं या `Super + Ctrl + T` का इस्तेमाल करके सीधे थीम सेलेक्टर पर जा सकते हैं।

प्रत्येक थीम डेस्कटॉप, टर्मिनल, Neovim, Activity Monitor (btop), आपके ब्राउज़र (Chrome, Chromium, Edge या Brave), और पूरे Omarchy शेल को स्टाइल करती है: टॉप बार, मेनू, नोटिफ़िकेशन, वॉल्यूम और ब्राइटनेस पॉपअप, और लॉक स्क्रीन। Obsidian के लिए, आपको ऐप के अंदर _Appearance > Themes_ के ज़रिए मैन्युअल रूप से Omarchy थीम चुननी होगी।

थीम्स के पास बैकग्राउंड इमेज का एक सेट होता है जिन्हें आप `Super + Ctrl + W` का इस्तेमाल करके चुन सकते हैं। अपनी खुद की इमेज जोड़ने के लिए [बैकग्राउंड](40-backgrounds.md) देखें।

_Vintage Machines_ अंत के पास अपना खुद का एक कार्ड है। इसे खोलने के लिए `Enter` दबाएँ और _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ और _Omarchy XP_ में से चुनें, जो पूरे डेस्कटॉप को एक दूसरे कंप्यूटर में बदल देते हैं, अपने खुद के आइकन, पॉइंटर, टाइटलबार, बार, स्क्रीनसेवर और लॉक स्क्रीन के साथ। `Escape` से वापस जाते हैं।

आखिरी कार्ड, _More themes_, [themes.omarchy.org](https://themes.omarchy.org) पर समुदाय द्वारा बनाई गई थीम्स खोलता है। खोजने के लिए टाइप करें, और `Enter` दबाकर चुनी गई थीम को इंस्टॉल करें और उस पर स्विच करें। _Appearance > Theme > Update_ से उनके नवीनतम संस्करण मिलते हैं। आप [अपनी खुद की थीम भी बना सकते हैं](43-making-your-own-theme.md)।

### माउस कर्सर

_Appearance > Cursors > Choose_ खोलकर अपने मौजूदा रंगों में सेट का प्रीव्यू देखें। **Kite**, जो डिफ़ॉल्ट है, में एक मुड़ा हुआ पॉइंटर और एक घूमता हुआ रिंग है। **Arcade** में सीढ़ीदार किनारे और एक पिक्सेल रेतघड़ी Arcade आइकन के साथ आते हैं। **Monolith** संयत वाला है: एक पूंछ-रहित वेज, सीधे किनारे और पूरे में सख्त कोने, और इंतज़ार के लिए ब्लॉकों का एक रिंग। थीम बदलने पर तीनों आपके रंगों का पालन करते हैं। मानक कर्सर पर वापस जाने के लिए **Adwaita** चुनें।

कर्सर थीम्स जो आप खुद इंस्टॉल करते हैं, किसी पैकेज से या `~/.local/share/icons` में, उसी पिकर में अपने खुद के प्रीव्यू के साथ दिखाई देती हैं। वे अपने खुद के रंग रखती हैं।

आप `omarchy cursors list`, `omarchy cursors current` और `omarchy cursors set Kite` भी चला सकते हैं। _Appearance > Cursors > Install_ के तहत किसी Git रिपॉज़िटरी से एक सेट इंस्टॉल करें या `omarchy cursors install <git-url>` के साथ करें। किसी एक को हटाने के लिए, _Appearance > Cursors > Remove_ या `omarchy cursors remove <name>` का इस्तेमाल करें। सक्रिय सेट को हटाने से Kite वापस आ जाता है।

डेस्कटॉप पॉइंटर तुरंत बदल जाता है। अगर कोई विंडो अभी भी पिछला पॉइंटर दिखाती है, तो ऐप को बंद करके लॉन्चर से फिर से खोलें। Qt, Electron, XWayland और Flatpak ऐप्स स्टार्टअप पर लोड किया गया कर्सर रख सकते हैं। पहले से खुला हुआ कोई टर्मिनल पिछली पसंद को अपने चिल्ड्रन को दे सकता है।

### ऐप आइकन

ऐप लॉन्चर और डॉक में आइकन आपकी थीम के रंगों में बनाए जाते हैं, इसलिए वे इसके साथ बदलते हैं। वे एक आइकन सेट से आते हैं, जिसे आप _Appearance > Icons > Choose_ के तहत थीम से अलग चुनते हैं, प्रत्येक सेट के प्रीव्यू से, उसी तरह जैसे आप कोई थीम चुनते हैं:

- _Papercraft_ डिफ़ॉल्ट है: जो कुछ भी इंस्टॉल होकर आता है, सब एक ही स्टाइल में बनाया गया है। अपने लोगो से पहचाने जाने वाले ऐप्स, जैसे Chrome, HEY, या YouTube, अपना आकार रखते हैं और थीम के रंग ले लेते हैं।
- _Arcade_ उन्हीं ऐप्स को 8-बिट पिक्सेल आर्ट के रूप में बनाता है, जैसे कोई पुराना गेम कंसोल बनाता।
- _Cutout_ उन्हें कागज़ के किनारे के साथ बोल्ड हाथ से कटे हुए प्रिंट के रूप में बनाता है। यह वही सेट है जिसके साथ _Bound_ आता है।
- _Original_ प्रत्येक ऐप को उस आइकन के साथ दिखाता है जो उसके निर्माता ने उसे दिया था।

#### आइकन सेट इंस्टॉल करना और बनाना

आप _Appearance > Icons > Install_ (या `omarchy icons install <git url>`) के साथ किसी और के बनाए आइकन सेट को इंस्टॉल कर सकते हैं, और _Appearance > Icons > Remove_ के तहत उसे फिर से हटा सकते हैं। _Appearance > Icons > Update_ आपके इंस्टॉल किए गए सेटों के नवीनतम संस्करण लाता है।

अपना खुद का बनाने के लिए, अपने आइकन `~/.config/omarchy/icons/<name>/` में रखें, प्रत्येक ऐप के लिए एक फ़ाइल, जिसका नाम ऐप की `.desktop` फ़ाइल (उसकी लॉन्चर एंट्री) की `Icon=` लाइन के नाम पर रखा गया हो:

- `.svg` पर समाप्त होने वाली फ़ाइल जैसी है वैसी ही दिखाई जाती है।
- `.svg.tpl` पर समाप्त होने वाली फ़ाइल थीम के रंगों में बनाई जाती है: जहाँ कोई रंग जाता है वहाँ `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` या `{{ icon_orange }}` लिखें।
- पिकर में अपना सेट दिखाने के लिए एक `preview.png` जोड़ें। इसके बिना, Omarchy आपके आइकन से एक प्रीव्यू बनाता है।

`/usr/share/omarchy/icons/papercraft/` में डिफ़ॉल्ट सेट शुरुआत करने के लिए एक अच्छी जगह है। डिफ़ॉल्ट सेट के किसी एक आइकन को बदलने के लिए, अपना संस्करण `~/.config/omarchy/icons/papercraft/` में रखें।

### बूट और लॉगिन

कंप्यूटर शुरू होने पर आपकी ड्राइव का पासवर्ड माँगने वाली स्क्रीन, और लॉगिन स्क्रीन, भी थीम का पालन करती हैं। हर बार जब आप थीम बदलते हैं, वे उसका बैकग्राउंड, टेक्स्ट, एक्सेंट, और लाल रंग ले लेती हैं, और अगर थीम के पास अपनी तस्वीर है तो Omarchy लोगो की जगह उसकी अपनी तस्वीर ले लेती हैं, इसलिए चुनने के लिए कोई अलग अनलॉक डिज़ाइन नहीं है। एक थीम के पास शटडाउन स्क्रीन के लिए भी एक तस्वीर हो सकती है। Apple Silicon Macs पर, ड्राइव पासवर्ड स्क्रीन थीम चाहे जो भी हो Omarchy का डिफ़ॉल्ट रूप ही रखती है।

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

 ![giants](../themes/giants/preview.png)
_Giants_
