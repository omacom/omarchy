# शुरुआत करना

Omarchy को ISO का उपयोग करके इंस्टॉल किया जाता है। आप full-disk install चुन सकते हैं, जो पूरी ड्राइव पर कब्ज़ा कर लेता है, या free-space install चुन सकते हैं, जो Omarchy को ड्राइव पर मौजूद अनअलोकेटेड स्थान में रखता है — आप इसी तरह Windows या किसी अन्य OS के साथ-साथ dual boot करते हैं (देखें [dual-boot install](50-dual-boot-install.md) — ध्यान रहे कि आपको पहले Windows में BitLocker बंद करना होगा)। किसी भी तरह, इंस्टॉलेशन बाय डिफ़ॉल्ट full encryption के साथ होता है, और full-disk विकल्प चुनी गई ड्राइव को मिटा देगा, इसलिए किसी मौजूदा ड्राइव का उपयोग करने से पहले backup ज़रूर ले लें!

Apple Silicon Mac पर, आप ISO या USB stick के बिना, इसके बजाय macOS से इंस्टॉल करते हैं। देखें [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon)।

पहले [Omarchy ISO डाउनलोड करें](https://omarchy.org/), उसे USB stick पर रखें (Windows पर [Rufus](https://rufus.ie/), Mac पर [balenaEtcher](https://etcher.balena.io/), या Linux पर [caligula](https://github.com/ifd3f/caligula) का उपयोग करें), और stick से boot करें।

_आपको BIOS में Secure Boot और/या TPM बंद करना होगा। Omarchy इंस्टॉल कर पाने के लिए आपको इन्हें बंद करना होगा। ये Microsoft की सुरक्षा योजनाएँ हैं, जो Windows और Microsoft से जुड़े Linux distributions के लिए बनी हैं।_

फिर configuration के सवालों के जवाब दें, और उन्हें इस तरह confirm करें:

 ![install-config](images/install-config.webp)

फिर अपनी इंस्टॉलेशन के लिए एक ड्राइव चुनें, और आराम से बैठकर इंस्टॉलेशन का शो देखें। यह सबसे तेज़ आधुनिक मशीनों पर एक मिनट से भी कम समय में पूरा हो सकता है, लेकिन किसी पुराने कंप्यूटर पर भी इसे 5 मिनट से ज़्यादा नहीं लगना चाहिए।

 ![install-done](images/install-done.webp)

अब आप Omarchy के लिए तैयार हैं!

### वायर्ड या 2.4ghz कीबोर्ड का उपयोग करें!

Full-disk encryption आपको startup पर Bluetooth कीबोर्ड से पासवर्ड डालने नहीं देगा। ठीक वैसे ही जैसे आप PC पर BIOS में जाने के लिए Bluetooth कीबोर्ड का उपयोग नहीं कर सकते। आपको ऐसा कीबोर्ड चाहिए होगा जो या तो 2.4ghz dongle का उपयोग करे या cable का (जो latency के हिसाब से भी कहीं बेहतर है!)। मुझे व्यक्तिगत रूप से [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) बहुत पसंद है!

### किसी अन्य मालिक के लिए इंस्टॉल करना

अगर आप किसी और के लिए मशीन सेट अप कर रहे हैं — परिवार के किसी सदस्य, किसी नए कर्मचारी, किसी खरीदार के लिए — तो आपको उनकी ओर से निजी सवालों के जवाब नहीं देने चाहिए। इंस्टॉलर की बिल्कुल पहली स्क्रीन (keyboard selection) पर `Ctrl + C` दबाएँ, और Omarchy इसके बजाय मशीन को किसी अन्य मालिक के लिए तैयार करने का प्रस्ताव देगा। सिस्टम तुरंत इंस्टॉल हो जाता है, लेकिन सारा निजी सेटअप — keyboard layout, username, password — तब तक टाल दिया जाता है जब तक मशीन पहली बार boot न हो। ड्राइव फिर भी encrypted रहती है, और नए मालिक द्वारा उस पहले boot पर चुना गया पासवर्ड ही encryption पासवर्ड भी बन जाता है। (जिस मशीन का आप पहले से उपयोग कर रहे हैं, उसे बिना reinstall किए भी सौंपा जा सकता है — देखें [कंप्यूटर को रीसेट करना](48-security.md)।)

### Unattended installs

ISO पूरी तरह अपने आप भी इंस्टॉल हो सकता है — न keyboard, न wizard — जब उसे उसकी configuration दूसरी ड्राइव पर सौंप दी जाए। Omarchy को VMs और fleet मशीनों के लिए base image की तरह इस्तेमाल करने का यही तरीका है। देखें [unattended installs](51-unattended-installs.md)।

### Encryption

Omarchy हमेशा encryption के साथ इंस्टॉल होता है। किसी भी ऐसे कंप्यूटर के लिए, जिसके खो जाने या चोरी हो जाने की संभावना हो, यह सुरक्षित और ज़िम्मेदाराना विकल्प है। आप नहीं चाहेंगे कि आपके hardware तक पहुँच रखने वाला कोई भी व्यक्ति आपका data हासिल कर सके!

ऐसी मशीन के लिए जिसे disk पासवर्ड टाइप करने के लिए किसी के मौजूद हुए बिना boot होना पड़े, जैसे कोई remote मशीन या कोई ऐसी मशीन जो आपने किसी agent को सौंप दी हो, इसके बजाय [Passwordless login](48-security.md#passwordless-login) चालू करें।

### Language

Omarchy 50 भाषाएँ बोलता है — omarchy.org वाला ही सेट — और English डिफ़ॉल्ट है। बदलने के लिए, Omarchy मेनू खोलें और _Setup > Region > Language_ पर जाएँ, या terminal में `omarchy language <code>` चलाएँ (`omarchy language list` codes दिखाता है)। मेनू, desktop, और Omarchy की अपनी notifications तुरंत भाषा बदल देती हैं, और उसके बाद आप जो भी application खोलते हैं वह भी उसी का पालन करता है। जो apps पहले से खुले थे, वे उन्हें restart करने पर बदल जाते हैं।

भाषा वही रखने लेकिन तारीखें, समय, संख्याएँ, पैसे, इकाइयाँ और कागज़ के आकार किसी अन्य region के तरीके से लिखने के लिए (मान लीजिए, European तारीखों और 24-hour clock के साथ English), _Setup > Region > Formats_ के अंतर्गत कोई region चुनें, जहाँ हर विकल्प एक नमूना दिखाता है, या `omarchy region formats <code>` चलाएँ (`omarchy region formats list` codes दिखाता है)। _Same as language_ भाषा के अपने formats पर वापस ले जाता है। भाषा बदलने की ही तरह, यह उसके बाद आपके द्वारा खोले जाने वाले apps तक पहुँचता है।

Omarchy दो editions में आता है। China edition में Omarchy के China mirrors हैं, और mainland China में काम करने वाले apps blocked apps की जगह पर हैं, उनके hotkeys के साथ; global edition बाकी सब कुछ है। इंस्टॉलर mainland China timezone से China edition चुनता है। बदलने के लिए, _Setup > Region > Edition_ के अंतर्गत _China_ या _Global_ चुनें, या `omarchy region set cn` या `omarchy region set global` चलाएँ। यह edition के apps और hotkeys जोड़ देता है और सिस्टम को उसके mirrors से तुरंत update कर देता है; npm, pip और Go जैसे developer tools आपके अगले restart के बाद अनुसरण करते हैं।

### अगर आप अटक जाएँ तो सहायता

अगर आप अटक जाएँ, तो आपको आमतौर पर [समुदाय Discord](https://omarchy.org/discord) पर _#omarchy-help_ channel में मदद करने के लिए तैयार कोई न कोई मिल जाएगा।
