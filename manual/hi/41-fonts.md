# फ़ॉन्ट

Omarchy हर चीज़ के लिए एक ही monospace फ़ॉन्ट इस्तेमाल करता है: terminal, ऊपर वाली bar, और हर वह चीज़ जो एक monospace फ़ॉन्ट माँगती है। शुरुआत में यह JetBrainsMono Nerd Font होता है, सिवाय Simplified Chinese में किए गए install के, जो Maple Mono CN के साथ शुरू होता है (नीचे देखें)।

![Neovim में JetBrainsMono Nerd Font में Ruby code दिख रहा है](images/fonts-jetbrainsmono.webp)

इसे Omarchy menu (`Super + Space`) में _Appearance > Font_ के तहत बदलें।

सूची में दूसरे लोकप्रिय programming फ़ॉन्ट भी हैं: Cascadia Mono (CaskaydiaMono के रूप में), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (BitstromWera के रूप में), Iosevka, और Maple Mono CN। कोई ऐसा चुनें जो आपके पास अभी न हो, और Omarchy उस पर switch करने से पहले उसे download कर लेता है। ये अपने Nerd Font संस्करणों में आते हैं, जो वे icon glyph जोड़ते हैं जिन पर ऊपर वाली bar और terminal निर्भर करते हैं।

## Chinese, Japanese, और Korean

Chinese, Japanese, और Korean कई अक्षर साझा करते हैं लेकिन उनमें से कुछ को अलग तरह से बनाते हैं, इसलिए वही अक्षर एक पाठक को सही और दूसरे को पराया लग सकता है। _Setup > Region > Language_ के तहत इनमें से किसी एक भाषा को, या उसकी input method को, चुनने से आपके लिए मेल खाते रूप तय हो जाते हैं।

इन्हें खुद चुनने के लिए, terminal में इनमें से किसी एक के साथ `omarchy font cjk` चलाएँ:

| Argument | Forms |
| --- | --- |
| `jp` | Japanese |
| `kr` | Korean |
| `sc` | Simplified Chinese |
| `tc` | Traditional Chinese (Taiwan) |
| `hk` | Traditional Chinese (Hong Kong) |
| `default` | सिस्टम की पसंद, जो Japanese रूप हैं |

आप जो भी तय करें, दो चीज़ें अपने-अपने रूप बनाए रखती हैं: वह text जिसे कोई web page या document अपनी भाषा के साथ चिह्नित करता है, और पूरा desktop जब तक उसकी भाषा इन तीनों में से एक है।

ऐसे terminal के लिए जो Chinese दिखाता है, Maple Mono CN इस्तेमाल करें। यह Han अक्षरों को खुद बनाता है, हर अक्षर ठीक दो cells चौड़ा होता है, उसी शैली में जैसी उसके Latin अक्षरों और icons की है। Simplified Chinese में install किया गया Omarchy इसी के साथ शुरू होता है, और बाद में भाषा बदलने से फ़ॉन्ट नहीं बदलता।

Maple Mono CN हमेशा Han अक्षरों को mainland China के रूपों में बनाता है। इसलिए जहाँ भी यह आपका monospace फ़ॉन्ट है, monospace Han text उसी के तरीके से दिखता है, और न तो ऊपर वाली forms setting न ही किसी page का अपना language tag उसे बदलता है। वे केवल दूसरे फ़ॉन्ट तक पहुँचते हैं।
