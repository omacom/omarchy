# फ़ॉन्ट

Omarchy हर काम के लिए एक ही monospace फ़ॉन्ट इस्तेमाल करता है: terminal, top bar, और हर वह जगह जो monospace माँगती है। पहले से यह JetBrainsMono Nerd Font होता है, सिवाय Simplified Chinese में किए गए install के, जो Maple Mono CN से शुरू होता है (नीचे देखें)।

![Neovim में JetBrainsMono Nerd Font में Ruby code दिखता हुआ](images/fonts-jetbrainsmono.webp)

इसे Omarchy menu (`Super + Space`) में _दिखावट > फ़ॉन्ट_ के तहत बदलें।

_दिखावट > फ़ॉन्ट > इंस्टॉल_ से दूसरे लोकप्रिय programming फ़ॉन्ट इंस्टॉल करें: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka और Maple Mono CN, सभी बस एक click की दूरी पर हैं। ये अपने Nerd Font संस्करणों में आते हैं, जो वे icon glyph जोड़ते हैं जिन पर top bar और terminal निर्भर करते हैं। इनमें से किसी एक को इंस्टॉल करने से पूरा system भी उसी पर बदल जाता है, और आप _दिखावट > फ़ॉन्ट_ के तहत कभी भी वापस बदल सकते हैं।

## चीनी, जापानी और कोरियाई

चीनी, जापानी और कोरियाई कई अक्षर साझा करती हैं, लेकिन उनमें से कुछ को अलग तरह से बनाती हैं, इसलिए वही अक्षर एक पाठक को सही और दूसरे को पराया लग सकता है। _सेटअप > क्षेत्र > भाषा_ के तहत इनमें से किसी एक भाषा को, या उसकी input method को चुनने से आपके लिए मेल खाते रूप तय हो जाते हैं।

इन्हें खुद चुनने के लिए, terminal में इनमें से किसी एक के साथ `omarchy font cjk` चलाएँ:

| आर्गुमेंट | रूप |
| --- | --- |
| `jp` | जापानी |
| `kr` | कोरियाई |
| `sc` | Simplified Chinese |
| `tc` | Traditional Chinese (Taiwan) |
| `hk` | Traditional Chinese (Hong Kong) |
| `default` | system की पसंद, जो जापानी रूप है |

आप कुछ भी तय करें, दो चीज़ें अपने ही रूप बनाए रखती हैं: वह text जिसे कोई web page या document अपनी भाषा से चिह्नित करता है, और पूरा desktop जब तक उसकी भाषा इन तीनों में से कोई एक है।

ऐसे terminal के लिए जो चीनी दिखाता है, Maple Mono CN इस्तेमाल करें। यह Han अक्षरों को खुद बनाता है, हर अक्षर ठीक दो cells चौड़ा, अपने Latin अक्षरों और icons जैसी ही शैली में। Simplified Chinese में इंस्टॉल किया गया Omarchy इसी से शुरू होता है, और बाद में भाषा बदलने से फ़ॉन्ट नहीं बदलता।

Maple Mono CN Han अक्षरों को हमेशा mainland China के रूपों में बनाता है। इसलिए जहाँ भी यह आपका monospace फ़ॉन्ट है, monospace Han text उसी के तरीके से दिखता है, और ऊपर दी गई रूपों वाली setting या किसी page का अपना language tag, दोनों में से कोई भी उसे नहीं बदलता। वे केवल दूसरे फ़ॉन्ट तक पहुँचते हैं।
