# फ़ॉन्ट

Omarchy हर चीज़ के लिए एक ही monospace फ़ॉन्ट का उपयोग करता है: terminal, top bar, और वह हर अन्य चीज़ जो एक monospace फ़ॉन्ट माँगती है। डिफ़ॉल्ट रूप से यह JetBrainsMono Nerd Font है, सिवाय Simplified Chinese में किए गए install के, जो Maple Mono CN के साथ शुरू होता है (नीचे देखें)।

![JetBrainsMono Nerd Font में Ruby कोड दिखाता Neovim](images/fonts-jetbrainsmono.webp)

इसे Omarchy menu (`Super + Space`) में _Appearance > Font_ के अंतर्गत बदलें।

_Install > Style > Font_ के माध्यम से अन्य लोकप्रिय प्रोग्रामिंग फ़ॉन्ट install करें: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka, और Maple Mono CN सभी बस एक click दूर हैं। ये अपने Nerd Font संस्करणों में आते हैं, जो वे icon glyphs जोड़ते हैं जिन पर top bar और terminal निर्भर करते हैं। किसी एक को install करने से पूरा system भी उसी पर switch हो जाता है, और आप _Appearance > Font_ के अंतर्गत किसी भी समय वापस switch कर सकते हैं।

## चीनी, जापानी और कोरियाई

चीनी, जापानी और कोरियाई में कई अक्षर साझा होते हैं, लेकिन उनमें से कुछ को वे अलग-अलग तरीके से बनाते हैं, इसलिए वही अक्षर एक पाठक को सही और दूसरे को विदेशी लग सकता है। _Setup > Region > Language_ के अंतर्गत इनमें से किसी एक भाषा को, या उसकी input method को, चुनने से आपके लिए मेल खाने वाले रूप सेट हो जाते हैं।

इन्हें स्वयं चुनने के लिए, terminal में इनमें से किसी एक के साथ `omarchy font cjk` चलाएँ:

| तर्क | रूप |
| --- | --- |
| `jp` | जापानी |
| `kr` | कोरियाई |
| `sc` | सरलीकृत चीनी |
| `tc` | पारंपरिक चीनी (Taiwan) |
| `hk` | पारंपरिक चीनी (Hong Kong) |
| `default` | system की पसंद, जो जापानी रूप है |

आप जो भी सेट करें, दो चीज़ें अपने-अपने रूप बनाए रखती हैं: वह text जिसे कोई web page या document अपनी ही भाषा के साथ चिह्नित करता है, और पूरा desktop, जब उसकी भाषा इन तीनों में से कोई एक हो।

ऐसे terminal के लिए जो चीनी दिखाता है, Maple Mono CN का उपयोग करें। यह Han अक्षरों को स्वयं बनाता है, प्रत्येक ठीक दो cell चौड़ा, अपने Latin अक्षरों और icons की ही शैली में। Simplified Chinese में install किया गया Omarchy इसी के साथ शुरू होता है, और बाद में भाषा बदलने से फ़ॉन्ट नहीं बदलता।

Maple Mono CN Han अक्षरों को हमेशा mainland China के रूपों में बनाता है। इसलिए जहाँ भी यह आपका monospace फ़ॉन्ट है, वहाँ monospace Han text उसी के तरीके से दिखता है, और न तो ऊपर दी गई रूपों वाली setting और न ही किसी page का अपना language tag इसमें बदलाव करता है। वे केवल अन्य फ़ॉन्टों तक ही पहुँचते हैं।
