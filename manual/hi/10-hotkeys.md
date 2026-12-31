# हॉटकी

यह हर उस हॉटकी का संदर्भ है जो Omarchy सेट अप करता है। आपको इसे रटने की ज़रूरत नहीं है: `Super + K` स्क्रीन पर सभी मुख्य हॉटकी दिखाता है (`Super + Alt + K` Tmux वाली के लिए और `Super + Ctrl + K` Herdr वाली के लिए)। अगर आप अभी शुरुआत कर रहे हैं, तो पहले [विंडो और workspace](08-navigation.md) पढ़ें।

Super PC कीबोर्ड पर Windows कुंजी है और Mac पर Command है।

## हॉटकी कैसे व्यवस्थित हैं

हर हॉटकी एक तल पर होती है, जो उसके modifiers से तय होता है, और हर तल का एक ही काम होता है। यही हॉटकी को आपस में घुलने-मिलने से रोकता है, और इसका मतलब है कि आप आमतौर पर अंदाज़ा लगा सकते हैं कि कोई चीज़ कहाँ मिलेगी।

| तल | वहाँ क्या रहता है | उदाहरण |
| --- | --- | --- |
| `Super + key` | सिस्टम: विंडो, workspace, लेआउट, और मुख्य मेनू | `Super + Space` Omarchy मेनू, `Super + W` विंडो बंद करें, `Super + F` फ़ुल स्क्रीन |
| `Super + Shift + key` | ऐप्स | `Super + Shift + B` ब्राउज़र, `Super + Shift + E` ईमेल, `Super + Shift + N` एडिटर |
| `Super + Ctrl + key` | पैनल और सिस्टम मेनू | `Super + Ctrl + A` ऑडियो, `Super + Ctrl + N` नेटवर्क, `Super + Ctrl + C` कैप्चर मेनू |
| `Super + Ctrl + Alt + key` | त्वरित कार्रवाइयाँ और सूचनाएँ | `Super + Ctrl + Alt + T` समय दिखाएँ, `Super + Ctrl + Alt + B` बैटरी, `Super + Ctrl + Alt + C` स्क्रीनशॉट |

किसी हॉटकी में `Alt` जोड़ने से आपको उसी चीज़ का एक variant मिलता है, कभी कोई असंबंधित चीज़ नहीं:

- `Super + Shift + B` ब्राउज़र खोलता है; `Super + Shift + Alt + B` एक निजी विंडो खोलता है
- `Super + Shift + E` ईमेल खोलता है; `Super + Shift + Alt + E` एक नया ईमेल शुरू करता है
- `Super + F` फ़ुल स्क्रीन करता है; `Super + Alt + F` फ़ुल चौड़ाई करता है
- `Super + Ctrl + C` कैप्चर मेनू खोलता है; `Super + Ctrl + Alt + C` मेनू छोड़कर स्क्रीनशॉट लेता है

हॉटकी जोड़ते समय:

1. वह क्या करती है, उससे तल चुनें, फिर कुंजी चुनें।
2. जगह बनाने के लिए मौजूदा हॉटकी को न हटाएँ। सही तल पर कोई खाली कुंजी खोजें।
3. `Alt` का इस्तेमाल केवल उसके बिना वाली हॉटकी के variant के लिए ही करें।

कुछ हॉटकी इन नियमों को तोड़ती हैं क्योंकि वे सुविधाजनक हैं। तीर या `Tab` के साथ `Shift` ऐप खोलने के बजाय ले जाता है या उलट देता है, और `Print`, मीडिया कुंजियाँ, `Alt + Tab`, और `Ctrl + Alt + Del` वैसे ही काम करते हैं जैसे वे हर जगह करते हैं। वे अपवाद हैं, नकल करने के पैटर्न नहीं।

अगर कोई डिफ़ॉल्ट आपको ठीक न लगे (मान लीजिए आप Windows की तरह स्क्रीनशॉट के लिए `Super + Shift + S` चाहते हैं), तो उसे Omarchy मेनू में _Setup > Keyboard > Keybindings_ के तहत फिर से बाँधें।

## नेविगेशन

इनके बारे में विस्तार से जानने के लिए [विंडो और workspace](08-navigation.md) देखें।

### मेनू और सहायता

| हॉटकी | कार्य |
| --- | --- |
| `Super + Space` | Omarchy मेनू (ऐप्स और बाकी सब कुछ) |
| `Super + Alt + Space` | ऐप्स ग्रिड |
| `Super + D` | Omi से बात करना शुरू या बंद करें (समाप्त करने के लिए "stop" कहें) |
| `Super + Escape` | सिस्टम मेनू (suspend, restart, आदि) |
| `Super + Ctrl + L` | कंप्यूटर लॉक करें |
| `Super + K` | सभी हॉटकी दिखाएँ |
| `Super + Alt + K` | tmux हॉटकी दिखाएँ |
| `Super + Ctrl + K` | herdr हॉटकी दिखाएँ |
| `Super + I` | इनपुट भाषा बदलें (एक से अधिक लेआउट या इनपुट विधि होने पर) |
| `Super + Shift + I` | इनपुट भाषा वापस बदलें |

### विंडो और फ़ोकस

| हॉटकी | कार्य |
| --- | --- |
| `Super + W` or `Super + Q` | विंडो बंद करें |
| `Ctrl + Alt + Del` | सभी विंडो बंद करें |
| `Super + M` | विंडो को dock में minimize करें |
| `Super + T` | विंडो को tiling/floating के बीच टॉगल करें |
| `Super + J` | विंडो की स्थिति टॉगल करें (क्षैतिज/ऊर्ध्वाधर) |
| `Super + O` | विंडो को sticky'n'floating में पॉप करना टॉगल करें |
| `Super + F` | फ़ुल स्क्रीन करें |
| `Super + Alt + F` | फ़ुल चौड़ाई करें |
| `Super + Ctrl + F` | विंडो के अंदर फ़ुल स्क्रीन करें |
| `Super + Arrow` | तीर की दिशा वाली विंडो पर फ़ोकस ले जाएँ, स्क्रीन के किनारे पर उस ओर के मॉनिटर पर जाएँ |
| `Super + Shift + Arrow` | विंडो को तीर की दिशा वाली दूसरी विंडो से बदलें, उस ओर के मॉनिटर पर मौजूद विंडो समेत |
| `Super + Left Mouse` | विंडो को खींचकर ले जाएँ |
| `Super + Right Mouse` | विंडो का आकार बदलें |
| `Alt + Tab` | सक्रिय workspace पर विंडो में आगे की ओर चक्र लगाएँ |
| `Alt + Shift + Tab` | सक्रिय workspace पर विंडो में पीछे की ओर चक्र लगाएँ |

### लेआउट

| हॉटकी | कार्य |
| --- | --- |
| `Super + L` | dwindle, floating, और scrolling लेआउट में चक्र लगाएँ |
| `Super + Alt + L` | लेआउट में उलटी दिशा में चक्र लगाएँ |

### Workspace

| हॉटकी | कार्य |
| --- | --- |
| `Super + 1…9/0` | फ़ोकस किए गए मॉनिटर पर विशिष्ट workspace पर जाएँ (0 का मतलब 10 है) |
| `Super + Tab` | फ़ोकस किए गए मॉनिटर पर अगले workspace पर जाएँ |
| `Super + Shift + Tab` | फ़ोकस किए गए मॉनिटर पर पिछले workspace पर जाएँ |
| `Super + Ctrl + Tab` | फ़ोकस किए गए मॉनिटर पर पूर्व workspace पर जाएँ |
| `Super + Shift + 1…9/0` | विंडो को फ़ोकस किए गए मॉनिटर पर workspace में ले जाएँ |
| `Super + Shift + Alt + 1…9/0` | विंडो को फ़ोकस किए गए मॉनिटर पर workspace में ले जाएँ, बिना पीछे गए |
| `Super + Scroll Wheel` | फ़ोकस किए गए मॉनिटर पर workspace में स्क्रॉल करें |
| `Super + S` | फ़ुल scratchpad टॉगल करें |
| `Super + Alt + S` | विंडो को फ़ुल scratchpad में ले जाएँ |
| `Super + U` | agent workspace दिखाएँ या छिपाएँ, जहाँ agent आपके रास्ते से दूर काम करते हैं |
| `Super + the key above Tab` (grave on US layouts) | Quake console टॉगल करें |
| `Super + Shift + the key above Tab` (grave on US layouts) | विंडो को Quake console में ले जाएँ |

Touchpad पर, तीन- और चार-उँगलियों के swipe workspace बदलते हैं, विंडो ले जाते हैं, और मेनू और Quake console खोलते हैं; gestures के लिए [कीबोर्ड, माउस, और trackpad](35-keyboard-mouse-trackpad.md) देखें।

### मॉनिटर और ज़ूम

| हॉटकी | कार्य |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | विंडो को उस दिशा के मॉनिटर पर ले जाएँ |
| `Super + Shift + Alt + Arrows` | workspace को उस दिशा के मॉनिटर पर ले जाएँ |
| `Ctrl + Alt + Tab`| मॉनिटर में फ़ोकस आगे की ओर चक्र लगाएँ |
| `Ctrl + Alt + Shift + Tab`| मॉनिटर में फ़ोकस पीछे की ओर चक्र लगाएँ |
| `Super + /` | मॉनिटर scaling विकल्पों में आगे बढ़ें |
| `Super + Alt + /` | मॉनिटर scaling विकल्पों में पीछे बढ़ें |
| `Super + Ctrl + Z` | स्क्रीन पर ज़ूम इन करें (अधिक ज़ूम के लिए दोहराएँ) |
| `Super + Ctrl + Alt + Z` | स्क्रीन से पूरी तरह ज़ूम आउट करें |

### विंडो का आकार बदलना

| हॉटकी | कार्य |
| --- | --- |
| `Super + Minus` | विंडो को बाईं ओर फैलाएँ |
| `Super + Equal` | विंडो को बाईं ओर सिकोड़ें |
| `Super + Shift + Minus` | विंडो को ऊपर की ओर सिकोड़ें |
| `Super + Shift + Equal` | विंडो को नीचे की ओर फैलाएँ |
| `Super + Alt + Minus/Equal` | छोटे चरणों में वही आकार बदलना |
| `Super + Ctrl + Minus/Equal` | बड़े चरणों में वही आकार बदलना |
| `Super + Alt + Home` | विंडो की चौड़ाई सहेजें |
| `Super + Home` | सहेजी गई विंडो चौड़ाई बहाल करें |

आकार बदलने में 0 के दाईं ओर की दो कुंजियाँ इस्तेमाल होती हैं, चाहे आपका कीबोर्ड उन पर कुछ भी छापे: US कीबोर्ड पर `-` और `=`, Danish और Swedish पर `+` और `´`, Norwegian पर `+` और `\`, German पर `ß` और `´`, Spanish पर `'` और `¡`, और Japanese (JIS) पर `-` और `^`। `Super + K` उन्हें वैसे ही सूचीबद्ध करता है जैसे आपका कीबोर्ड उन्हें छापता है। JIS पर, `Super + ^` ही `Super + Equal` है, जबकि `Super + Shift + -` (जो `=` टाइप करता है) ही `Super + Shift + Minus` है। मॉनिटर scaling और password manager `/` का इस्तेमाल करते हैं; उन लेआउट पर जो `/` केवल Shift के साथ टाइप करते हैं, जैसा कि अधिकांश European लेआउट करते हैं, वे इसके बजाय right Shift के बाईं ओर वाली कुंजी का इस्तेमाल करते हैं (Danish और German पर `-`)।

### विंडो समूह

| हॉटकी | कार्य |
| --- | --- |
| `Super + G` | विंडो grouping टॉगल करें |
| `Super + Alt + G` | विंडो को grouping से बाहर ले जाएँ |
| `Super + Alt + Tab` | grouping में विंडो के बीच चक्र लगाएँ |
| `Super + Alt + Shift + Tab` | grouping में विंडो के बीच पीछे की ओर चक्र लगाएँ |
| `Super + Alt + Scroll Wheel` | grouping में विंडो के बीच चक्र लगाएँ |
| `Super + Alt + 1/2/3/4/5` | grouping में विशिष्ट विंडो पर जाएँ |
| `Super + Alt + Arrow` | विंडो को तीर की दिशा में grouping में ले जाएँ, उस ओर के मॉनिटर पर मौजूद विंडो समेत |
| `Super + Ctrl + Left/Right` | tiling समूह के अंदर विंडो के बीच जाएँ |

## सिस्टम नियंत्रण

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | ऑडियो पैनल    |
| `Super + Ctrl + B`           | Bluetooth पैनल    |
| `Super + Ctrl + N`           | Wifi/नेटवर्क पैनल    |
| `Super + Ctrl + D`           | डिस्प्ले पैनल    |
| `Super + Ctrl + P`           | पावर पैनल    |
| `Super + Ctrl + X`           | Agents पैनल    |
| `Super + Ctrl + Alt + D`           | कैलेंडर पैनल    |
| `Super + Ctrl + Alt + E`           | विश्व घड़ी पैनल    |
| `Super + Ctrl + 1-9`           | स्थिति के अनुसार bar पैनल टॉगल करें    |
| `Super + Ctrl + S` | शेयर मेनू (LocalSend के माध्यम से) |
| `Super + Ctrl + C` | कैप्चर मेनू (screenshot, recording, color picker) |
| `Super + Ctrl + O` | मेनू टॉगल करें |
| `Super + Ctrl + H` | हार्डवेयर मेनू |
| `Super + Ctrl + E` | Emoji picker |
| `Super + Ctrl + .` | मीडिया transcode करें |
| `Super + Shift + Ctrl + A` | अपना डिफ़ॉल्ट agent शुरू करें |
| `Power` key | सिस्टम मेनू |
| `Copilot` key | Omi से बात करना शुरू या बंद करें |

## समायोजन

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | अधिकतम स्क्रीन चमक |
| `Shift + Brightness Down` | न्यूनतम स्क्रीन चमक |
| `Alt + Brightness Up/Down` | सटीक 1% चमक परिवर्तन |
| `Alt + Volume Up/Down` | सटीक 1% वॉल्यूम परिवर्तन |
| `Keyboard Brightness Up/Down` | कीबोर्ड backlight अधिक चमकदार/मंद |
| `Keyboard Backlight` | कीबोर्ड backlight स्तरों में चक्र लगाएँ |
| `Ctrl + Brightness Up/Down` | कीबोर्ड backlight अधिक चमकदार/मंद, उन कीबोर्ड पर जिनकी अपनी कुंजियाँ नहीं हैं |
| `Mic Mute` | माइक्रोफ़ोन म्यूट करें |
| `Shift + Mute` | ऑडियो आउटपुट बदलें |
| `Touchpad Toggle` | touchpad चालू या बंद करें |
| `Display` key | workspace लेआउट में चक्र लगाएँ |
| `Alt + Play` | अगला track |
| `Alt + Shift + Play` | पिछला track |

## ऐप लॉन्च करना

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Return`           | टर्मिनल    |
| `Super + Alt + Return` | Tmux टर्मिनल |
| `Super + Ctrl + Return` | Herdr (agent मैनेजर) |
| `Super + Shift + Return` or `Super + Shift + B`  | ब्राउज़र    |
| `Super + Shift + Alt + B`           | ब्राउज़र (private/incognito)    |
| `Super + Shift + F`           | फ़ाइल मैनेजर    |
| `Super + Shift + Alt + F`           | terminal के cwd में फ़ाइल मैनेजर    |
| `Super + Shift + M`           | Music (Spotify)    |
| `Super + Shift + Alt + M`           | Music (cliamp)    |
| `Super + Shift + /`           | पासवर्ड मैनेजर (1password)    |
| `Super + Shift + Q` or `Calculator` key  | कैलकुलेटर (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, इंस्टॉल होने के बाद)    |
| `Super + Shift + T`           | Activity (btop)    |
| `Super + Shift + N`           | एडिटर (Plain, या आपका चुना हुआ डिफ़ॉल्ट)  |
| `Super + Shift + C`           | कैलेंडर ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | ईमेल ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | नया ईमेल ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Messenger (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Messenger (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Messenger (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | लेखन (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (नई पोस्ट) |
| `Super + Shift + Y`           | YouTube |

_Setup > Keyboard > Keybindings_ के तहत हॉटकी बदलें या जोड़ें।

China संस्करण पर, जो सेवाएँ mainland China में काम नहीं करतीं, उनकी हॉटकी उनके स्थानीय विकल्पों पर जाती हैं: `Super + Shift + A` DeepSeek खोलता है, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap, और `Super + Shift + X` Weibo। वहाँ Spotify, Signal, HEY, WhatsApp, Google Messages, और Google Photos की हॉटकी अनबाउंड छोड़ दी गई हैं।

## यूनिवर्सल clipboard

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + A`           | उन ऐप्स में सब चुनें जो `Ctrl + A` का समर्थन करते हैं    |
| `Super + C`           | कॉपी करें    |
| `Super + X`           | कट करें (terminal में नहीं)    |
| `Super + V`           | पेस्ट करें    |
| `Super + Ctrl + V`           | Clipboard मैनेजर    |

ये हर जगह काम करते हैं, terminal समेत। [clipboard](11-unified-clipboard-history.md) देखें।

## कैप्चर

| Hotkey              | Function                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | स्क्रीनशॉट                      |
| `Super + Ctrl + Alt + C`            | स्क्रीनशॉट (वही shot, उन कीबोर्ड के लिए जिनमें कोई Print Screen कुंजी नहीं है) |
| `Super + Ctrl + C` | कैप्चर मेनू |
| `Alt + Print Screen`            | स्क्रीनरिकॉर्ड                     |
| `Super + Shift + Ctrl + Alt + C` | बिना ऑडियो के स्क्रीनरिकॉर्ड, मेनू छोड़कर (रोकने के लिए फिर दबाएँ) |
| `Super + Print Screen` | Color picker |
| `Super + Ctrl + Print Screen` | clipboard में टेक्स्ट निष्कर्षण |
| `Super + Alt + [` | रिकॉर्डिंग करते समय webcam overlay छोटा करें |
| `Super + Alt + ]` | रिकॉर्डिंग करते समय webcam overlay बड़ा करें |
| `Alt + Shift + L` | webapp या ब्राउज़र से वर्तमान URL कॉपी करें |
| `Alt + Shift + D` | वर्तमान पेज पर मौजूद वीडियो को `~/Videos` में डाउनलोड करें |
| `Alt + Space` | dictation शुरू/बंद करें (_Setup > Dictation > Engine_ आवश्यक है) |
| `Right Alt` | dictate करने के लिए दबाए रखें (_Setup > Dictation > Engine_ आवश्यक है) |

स्क्रीनरिकॉर्डिंग के साथ, हॉटकी पहले पूछती है कि आप कौन सा ऑडियो चाहते हैं, फिर रिकॉर्डिंग शुरू करती है। रोकने के लिए इसे फिर दबाएँ। विवरण के लिए [स्क्रीनशॉट और रिकॉर्डिंग](14-screenshots-recording.md) देखें।

सभी कैप्चर विकल्प Omarchy मेनू (`Super + Space`) में _Trigger > Capture_ के तहत भी उपलब्ध हैं।

## सूचनाएँ

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + ,` | नवीनतम सूचना पर कार्रवाई करें: उसे खोलें या उसका एकमात्र बटन दबाएँ, उसके विकल्पों में से चुनें, या जब कोई विकल्प न हो तो उसे खारिज करें  |
| `Super + Shift + ,` | सभी सूचनाएँ खारिज करें |
| `Super + Ctrl + ,` | कीबोर्ड से सूचनाओं को नियंत्रित करें  |
| `Super + Alt + ,` | नवीनतम सूचना खारिज करें  |
| `Super + Shift + Alt + ,` | सूचना इतिहास खोलें  |
| `Super + Ctrl + Alt + ,` | सूचनाएँ मौन करना टॉगल करें  |

## स्टाइल

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | नई theme चुनें ( `Super + Ctrl + Shift + Space` भी) |
| `Super + Ctrl + W` | theme पृष्ठभूमि चुनें ( `Super + Ctrl + Space` भी) |
| `Super + Backspace` | विंडो पर पारदर्शिता टॉगल करें |
| `Super + Ctrl + Backspace` | एकल विंडो के वर्गाकार अनुपात को टॉगल करें |

Omarchy मेनू में _Appearance > Background > Install_ से अपनी पृष्ठभूमि छवियाँ जोड़ें।

सभी स्टाइल विकल्प Omarchy मेनू (`Super + Space`) में _Appearance_ के तहत भी उपलब्ध हैं।

## टॉगल

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | idle पर लॉक करना टॉगल करें |
| `Super + Ctrl + Delete` | laptop डिस्प्ले चालू/बंद टॉगल करें |
| `Super + Ctrl + Alt + Delete` | laptop डिस्प्ले mirroring टॉगल करें |
| `Super + Shift + Space` | शीर्ष bar टॉगल करें  |
| `Shift + Play` | अगले मीडिया स्रोत पर जाएँ |
| `Super + Shift + Backspace` | विंडो gaps टॉगल करें |
| `Super + Ctrl + Alt + F` | फ़ुल स्क्रीन डेस्कटॉप टॉगल करें (शीर्ष bar + विंडो gaps) |

## रिमाइंडर

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | रिमाइंडर सेट करें  |
| `Super + Ctrl + Alt + R` | सभी रिमाइंडर देखें  |
| `Super + Ctrl + Shift + R` | सभी रिमाइंडर साफ़ करें  |

## नोटिस

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | समय को सूचना के रूप में दिखाएँ  |
| `Super + Ctrl + Alt + B` | बैटरी को सूचना के रूप में दिखाएँ  |
| `Super + Ctrl + Alt + W` | मौसम को सूचना के रूप में टॉगल करें  |

## Tmux

अधिकांश Tmux हॉटकी prefix कुंजी से शुरू होती हैं: उसे दबाएँ, छोड़ें, फिर अगली कुंजी दबाएँ। prefix `Ctrl + Space` है (`Ctrl + B` भी काम करता है)। आप इन हॉटकी को `~/.config/tmux/tmux.conf` में बदल सकते हैं। Tmux क्या है, इसके लिए [terminal](25-terminal.md#tmux) देखें।

### Pane

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + v` | बगल में pane विभाजित करें (ऊर्ध्वाधर) |
| `Prefix + h` | नीचे pane विभाजित करें (क्षैतिज) |
| `Prefix + x` | pane समाप्त करें |
| `Prefix + z` | pane ज़ूम टॉगल करें (फ़ुलस्क्रीन) |
| `Alt + Return` | नीचे pane विभाजित करें (बिना prefix के) |
| `Alt + Shift + Return` | बगल में pane विभाजित करें (बिना prefix के) |
| `Alt + Escape` | pane समाप्त करें (बिना prefix के) |
| `Ctrl + Alt + Arrows` | pane के बीच जाएँ |
| `Ctrl + Alt + Shift + Arrows` | pane का आकार बदलें |

### विंडो

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + c` | नई विंडो |
| `Prefix + k` | विंडो समाप्त करें |
| `Prefix + r` | विंडो का नाम बदलें |
| `Alt + 1-9` | विशिष्ट विंडो पर जाएँ |
| `Alt + Arrow Left/Right` | विंडो के बीच जाएँ |
| `Alt + Shift + Arrow Left/Right` | विंडो को बाएँ/दाएँ ले जाएँ |

### सत्र

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + C` | नया सत्र |
| `Prefix + K` | सत्र समाप्त करें |
| `Prefix + R` | सत्र का नाम बदलें |
| `Prefix + N` | अगला सत्र |
| `Prefix + P` | पिछला सत्र |
| `Alt + Arrow Up/Down` | सत्रों के बीच जाएँ |
| `Prefix + s` | सत्र सूचीबद्ध करें |
| `Prefix + d` | सत्र से अलग हों |

### कॉपी मोड (vi-शैली)

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + [` | कॉपी मोड में प्रवेश करें |
| `v` | चयन शुरू करें (कॉपी मोड में) |
| `y` | चयन कॉपी करें (कॉपी मोड में) |

### सामान्य

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + q` | config फिर से लोड करें |
| `Prefix + ?` | Tmux हॉटकी दिखाएँ |
| `Prefix + :` | कमांड prompt |

### Tmux लेआउट फ़ंक्शन

ये फ़ंक्शन Tmux सत्र के अंदर चलाने होंगे। हर एक कैसा दिखता है, इसके लिए [Tmux लेआउट फ़ंक्शन](25-terminal.md#tmux-layout-functions) देखें।

| Command | Function |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | एडिटर, AI, और terminal के साथ dev लेआउट बनाएँ |
| `tdlm <ai> [<second_ai>]` | प्रति subdirectory dev लेआउट बनाएँ |
| `tds` | एडिटर, diff watcher, terminal, और opencode के साथ dev square बनाएँ |
| `tsl <count> <command>` | multi-pane swarm लेआउट बनाएँ |

## Ghostty Terminal

Ghostty उन [टर्मिनल](25-terminal.md) में से एक है जिन्हें आप Omarchy मेनू में _Install > Terminal_ का इस्तेमाल करके इंस्टॉल कर सकते हैं।

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | नीचे नया split |
| `Ctrl + Shift + O` | बगल में नया split |
| `Ctrl + Alt + Arrows` | split के बीच जाएँ |
| `Super + Ctrl + Shift + Arrows` | split का आकार 10 लाइनों से बदलें |
| `Super + Ctrl + Shift + Alt + Arrows` | split का आकार 100 लाइनों से बदलें |
| `Ctrl + Shift + T` | नया tab  |
| `Ctrl + Shift + Arrows` | tab के बीच जाएँ |
| `Alt + Numbers` | विशिष्ट tab पर जाएँ |
| `Shift + Pg Up/Down` | इतिहास स्क्रॉल करें |
| `Ctrl + Left mouse` | लिंक ब्राउज़र में खोलें |

## फ़ाइल मैनेजर

| Hotkey              | Function                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | path पर जाएँ                     |
| `Space`               | फ़ाइल का पूर्वावलोकन करें (तीर से नेविगेट करें) |
| `Alt + Up`       | parent फ़ोल्डर में ऊपर जाएँ        |

## Neovim (w/ lazyvim)

### नेविगेशन

| Hotkey                   | Function                        |
| ------------------------ | ------------------------------- |
| `Space`                    | कमांड विकल्प दिखाएँ            |
| `Space Space`              | fuzzy खोज के माध्यम से फ़ाइल खोलें      |
| `Space E`                  | sidebar टॉगल करें                  |
| `Space G G`                | git नियंत्रण दिखाएँ               |
| `Space S G`                | फ़ाइल सामग्री खोजें             |
| `Ctrl + W W`               | sidebar और एडिटर के बीच जाएँ |
| `Ctrl + Left/right arrow`  | sidebar का आकार बदलें          |
| `Shift + H`                      | बाईं फ़ाइल tab पर जाएँ             |
| `Shift + L`                      | दाईं फ़ाइल tab पर जाएँ            |
| `Space B D`                | फ़ाइल tab बंद करें                  |

### sidebar में रहते हुए

| Hotkey                   | Function                        |
| ------------------------ | ------------------------------- |
| `A`                        | parent dir में नई फ़ाइल जोड़ें      |
| `Shift + A`                | parent dir में नई subdir जोड़ें    |
| `D`                        | हाइलाइट की गई फ़ाइल/dir हटाएँ     |
| `M`                        | हाइलाइट की गई फ़ाइल/dir ले जाएँ       |
| `R`                        | हाइलाइट की गई फ़ाइल/dir का नाम बदलें     |
| `?`                        | सभी कमांड के लिए सहायता दिखाएँ      |

[LazyVim द्वारा कॉन्फ़िगर की गई सभी Neovim हॉटकी देखें](https://www.lazyvim.org/keymaps)।

## त्वरित Emoji

आप `Super + Ctrl + E` का इस्तेमाल करके पूरा emoji picker दिखा सकते हैं जो आपकी पसंद को सीधे उस ऐप में टाइप कर देता है जिसमें आप हैं, या आप इन त्वरित पहुँच विकल्पों का इस्तेमाल कर सकते हैं। `Shift + CapsLock` दबाएँ, छोड़ें, फिर उसके बाद की दो कुंजियाँ टाइप करें।

| Hotkey       | EM | Clue       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | मुस्कान      |
| `Shift + CapsLock M C` | 😂 | रोना        |
| `Shift + CapsLock M L` | 😍 | प्यार       |
| `Shift + CapsLock M V` | ✌️ | विजय    |
| `Shift + CapsLock M H` | ❤️ | दिल      |
| `Shift + CapsLock M Y` | 👍 | हाँ        |
| `Shift + CapsLock M N` | 👎 | नहीं         |
| `Shift + CapsLock M F` | 🖕 | अपशब्द       |
| `Shift + CapsLock M W` | 🤞 | इच्छा       |
| `Shift + CapsLock M R` | 🤘 | रॉक       |
| `Shift + CapsLock M K` | 😘 | चुंबन       |
| `Shift + CapsLock M E` | 🙄 | आँखें घुमाना    |
| `Shift + CapsLock M I` | 😉 | आँख मारना       |
| `Shift + CapsLock M P` | 🙏 | प्रार्थना |
| `Shift + CapsLock M D` | 🤤 | लार टपकाना      |
| `Shift + CapsLock M M` | 💰 | पैसा      |
| `Shift + CapsLock M X` | 🎉 | जश्न |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | टोस्ट      |
| `Shift + CapsLock M O` |👌 | ठीक |
| `Shift + CapsLock M G` |👋 | अभिवादन |
| `Shift + CapsLock M A` |💪 | बाँह |
| `Shift + CapsLock M B` |🤯 | उड़ाना |

## त्वरित पूर्णताएँ

| Hotkey       | Completion       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | आपका नाम (setup पर दर्ज किया गया)  |
| `Shift + CapsLock Space E` | आपका ईमेल (setup पर दर्ज किया गया)  |

आप `~/.XCompose` को संपादित करके अपने और जोड़ सकते हैं, फिर परिवर्तनों को लागू कराने के लिए terminal में `omarchy restart xcompose` चलाएँ।
