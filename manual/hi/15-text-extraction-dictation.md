# Text Extraction और Dictation

टाइप किए बिना टेक्स्ट पाने के दो तरीके: स्क्रीन पर दिख रही किसी भी चीज़ से उसे निकाल लें, या बोलकर लिखवाएँ।

### Text Extraction

Text extraction के लिए स्क्रीन पर कोई हिस्सा चुनने के लिए `Super + Ctrl + Print Screen` दबाएँ। Tesseract, एक ओपन सोर्स OCR (टेक्स्ट पहचान) इंजन, फिर उस चुने हुए हिस्से को तेज़ी से टेक्स्ट में बदलकर clipboard पर रख देगा। फिर आपको बस पेस्ट करने के लिए `Super + V` दबाना है। यह Omarchy मेनू में _Trigger > Capture_ के तहत भी है, बाकी [कैप्चर टूल्स](14-screenshots-recording.md) के साथ।

यह इमेज के फ़ुटर से पते या वेबसाइट की हेडलाइन में छिपे फ़ोन नंबर निकालने के लिए बहुत मददगार है।

![एक सूचना जो पुष्टि करती है कि चुने हुए हिस्से का टेक्स्ट clipboard पर कॉपी हो गया है](images/text-extraction.webp)

### Dictation

`Right Alt` दबाकर रखें और बोलें, तो बोला गया टेक्स्ट फ़ोकस किए हुए इनपुट क्षेत्र में दिखाई देगा। या dictation शुरू करने के लिए `Alt + Space` दबाएँ और रोकने के लिए फिर दबाएँ।

चार dictation backend (ट्रांसक्राइब करने वाले प्रोग्राम) समर्थित हैं, और हर एक के साथ एक ही hotkey काम करते हैं। Omarchy मेनू में _Setup > Defaults > Dictation_ के ज़रिए एक चुनें। backend चुनने पर वह ज़रूरत पड़ने पर इंस्टॉल हो जाता है और dictation के लिए डिफ़ॉल्ट बन जाता है।

| Backend | यह कैसे काम करता है | Settings |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | हर दूसरी भाषा में नए इंस्टॉल पर डिफ़ॉल्ट, ऑफ़लाइन मॉडल डाउनलोड किए बिना cloud processing का इस्तेमाल करता है | इसकी अपनी settings विंडो, जहाँ आप cloud या local processing चुनते हैं। इसे `omarchy update` द्वारा अपडेट रखा जाता है |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Arabic, Chinese, Dutch, English, French, German, Greek, Italian, Japanese, Korean, Polish, Portuguese, Spanish और Vietnamese में नए इंस्टॉल पर डिफ़ॉल्ट, और यह अपने आप सुनकर पहचान लेता है कि आप इनमें से कौन-सी भाषा बोल रहे हैं। पूरी तरह आपकी मशीन पर चलता है, बिना किसी अकाउंट या बैकग्राउंड सर्विस के। 430MB का डाउनलोड, साथ ही Intel Panther Lake पर लगभग 440MB अतिरिक्त, जहाँ यह NPU पर चलता है। "um" और ग़लत शुरुआत को भी हटा देता है | सेट अप करने के लिए कुछ नहीं है। यह आपके बोलते समय टाइप करता है, या `omarchy dictation live off` से रोकने पर एक साथ पूरा टाइप करता है। जब यह सुन रहा होता है, तो म्यूज़िक और वीडियो रुक जाते हैं, टॉप बार में एक माइक्रोफ़ोन आइकन दिखता है और विंडो के निचले हिस्से में आपकी आवाज़ के साथ एक चमक चलती है |
| [Voxtype](https://voxtype.io/) | आपकी मशीन पर चलता है। एक बेस English मॉडल लोड करता है जो 150MB जगह लेता है | मॉडल को `voxtype setup model` से बदलें, और अन्य settings `~/.config/voxtype/config.toml` में बदलें |
| [Hex](https://anoma.ly/hex/) | आपकी मशीन पर चलता है। सेटअप के दौरान अपना speech मॉडल डाउनलोड करता है और `hex.service` user service के रूप में चलता है | मॉडल और अन्य settings बदलने के लिए इसकी विंडो टॉप बार में ट्रे आइकन से खोलें या `hex` चलाएँ |

कौन-सा चुना गया है, यह देखने के लिए `omarchy default dictation` चलाएँ।

कुंजियों के बारे में जानने लायक कुछ बातें:

- `Right Alt` किसी अन्य modifier के साथ इस्तेमाल किए जाने पर भी dictation शुरू करता है, इसलिए जिन hotkey के लिए Alt चाहिए, उनके लिए `Left Alt` का इस्तेमाल करें।
- उन keyboard layout पर जहाँ `Right Alt` ही AltGr है, जिनमें वह layout भी शामिल है जिस पर आप स्विच करते हैं, dictate करने के लिए उसे कुछ पल अकेला दबाकर रखें। AltGr को किसी अन्य कुंजी के साथ दबाने पर वह अब भी उसका कैरेक्टर टाइप करता है।
- Superwhisper चुनने पर इसकी अपनी hold hotkey अक्षम हो जाती है और इसका अपना toggle `Ctrl + Alt + Space` पर सेट हो जाता है, जिससे यह Omarchy की recording कुंजियों से अलग रहता है। Superwhisper को अपनी कम से कम एक recording hotkey चाहिए होती है, और इसकी cancellation hotkey उपलब्ध रहती है। `~/.config/hypr/` में किसी Superwhisper कॉन्फ़िगरेशन की ज़रूरत नहीं है।
- अगर आपने `Alt + Space` के डिफ़ॉल्ट बनने से पहले dictation सेट अप किया था, तो आपके पास अब भी push-to-talk के लिए `F9` या dictation को toggle करने के लिए `Super + Ctrl + X` हो सकता है। agents पैनल भी `Super + Ctrl + X` का इस्तेमाल करता है। उन कुंजियों को ऐप्स और पैनल के लिए खाली करने के लिए, _Setup > Keyboard > Keybindings_ के तहत मौजूद कोई भी पुरानी dictation binding हटा दें।

अपने खुद के hotkey और स्क्रिप्ट के लिए, `omarchy dictation start`, `omarchy dictation stop`, और `omarchy dictation toggle` का इस्तेमाल करें। चुना गया backend recording और transcription संभालता है।

### एक और backend जोड़ना

अतिरिक्त backend Omarchy को बदले बिना जुड़ सकते हैं:

- `PATH` पर `omarchy-dictation-<backend>` नाम का एक executable उपलब्ध कराएँ जो `start`, `stop`, और `toggle` स्वीकार करता हो और तुरंत लौटता हो, और विफलता पर nonzero status देता हो। `stop` तब भी सफल होना चाहिए जब provider निष्क्रिय या अनुपलब्ध हो।
- सेटअप के लिए `omarchy-install-dictation-<backend>` उपलब्ध कराएँ; `omarchy default dictation <backend>` इसे लॉन्च करता है। यह provider को कॉन्फ़िगर करता है और सफल सेटअप के बाद `omarchy-dictation-use <backend>` को कॉल करता है, जो पिछले backend को रोकता है और चयन को सहेजता है।
- Backend के नामों में छोटे अक्षर, अंक, और hyphen का इस्तेमाल होता है।
- उस selector को कॉल करने के लिए Omarchy मेनू एक्सटेंशन के ज़रिए एक Defaults मेनू प्रविष्टि जोड़ें।
- वैकल्पिक desktop integration `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua` में रह सकता है।
