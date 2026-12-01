# शुरुआत करना

Omarchy को ISO का उपयोग करके इंस्टॉल किया जाता है। आप full-disk install, जो पूरी drive पर कब्ज़ा कर लेता है, या free-space install, जो Omarchy को drive पर आवंटित न की गई जगह में डालता है, में से चुन सकते हैं — Windows या किसी अन्य OS के साथ-साथ dual boot करने का यही तरीका है (देखें [dual-boot इंस्टॉल](50-dual-boot-install.md) — ध्यान दें कि आपको पहले Windows में BitLocker बंद करना होगा)। किसी भी तरह, इंस्टॉलेशन डिफ़ॉल्ट रूप से full encryption के साथ होता है, और full-disk विकल्प चुनी गई drive को पूरी तरह मिटा देगा, इसलिए किसी मौजूदा drive का उपयोग करने से पहले backup लेना सुनिश्चित करें!

Apple Silicon Mac पर, आप इसके बजाय macOS से इंस्टॉल करते हैं, बिना ISO या USB stick के। देखें [Apple Silicon के लिए Omarchy](44-mac-support.md#omarchy-for-apple-silicon)।

पहले [Omarchy ISO डाउनलोड करें](https://omarchy.org/), उसे USB stick पर डालें (Windows पर [Rufus](https://rufus.ie/) का, Mac पर [balenaEtcher](https://etcher.balena.io/) का, या Linux पर [caligula](https://github.com/ifd3f/caligula) का उपयोग करें), और stick से boot करें।

_आपको BIOS में Secure Boot और/या TPM बंद करना होगा। Omarchy इंस्टॉल कर पाने के लिए आपको इन्हें बंद करना ही होगा। ये Windows और Microsoft से जुड़े Linux distributions के लिए बनाई गई Microsoft सुरक्षा योजनाएँ हैं।_

फिर कॉन्फ़िगरेशन के सवालों के जवाब दें, और उनकी पुष्टि इस तरह करें:

 ![install-config](images/install-config.webp)

फिर अपने इंस्टॉलेशन के लिए एक drive चुनें, और आराम से बैठकर इंस्टॉलेशन का शो देखें। सबसे तेज़ आधुनिक मशीनों पर यह एक मिनट से भी कम समय में हो सकता है, लेकिन पुराने कंप्यूटर पर भी इसमें 5 मिनट से ज़्यादा समय नहीं लगना चाहिए।

 ![install-done](images/install-done.webp)

अब आप Omarchy के लिए तैयार हैं!

### wired या 2.4ghz keyboard का उपयोग करें!

full-disk encryption आपको startup पर Bluetooth keyboard से password डालने नहीं देगा। ठीक वैसे ही जैसे आप PC पर BIOS में प्रवेश करने के लिए Bluetooth keyboard का उपयोग नहीं कर सकते। आपको ऐसे keyboard की ज़रूरत होगी जो या तो 2.4ghz dongle का उपयोग करता हो या cable का (जो latency के लिए वैसे भी बहुत बेहतर है!)। मुझे व्यक्तिगत रूप से [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) बहुत पसंद है!

### किसी अन्य मालिक के लिए इंस्टॉल करना

यदि आप किसी अन्य व्यक्ति के लिए मशीन सेट अप कर रहे हैं — परिवार के किसी सदस्य, नए कर्मचारी, किसी खरीदार के लिए — तो आपको उनकी ओर से व्यक्तिगत सवालों के जवाब नहीं देने चाहिए। installer की बिल्कुल पहली screen (keyboard चयन) पर `Ctrl + C` दबाएँ, और Omarchy इसके बजाय मशीन को किसी अन्य मालिक के लिए तैयार करने का प्रस्ताव देगा। system तुरंत इंस्टॉल हो जाता है, लेकिन सारा व्यक्तिगत setup — keyboard layout, username, password — तब तक टल जाता है जब तक मशीन पहली बार boot न हो जाए। drive डिफ़ॉल्ट रूप से अभी भी encrypted रहती है, और नए मालिक द्वारा उस पहली boot पर चुना गया password ही encryption password भी बन जाता है। (जिस मशीन का आप पहले से उपयोग कर रहे हैं, उसे बिना दोबारा इंस्टॉल किए भी सौंपा जा सकता है — देखें [कंप्यूटर को reset करना](48-security.md)।)

### बिना देखरेख वाले इंस्टॉल

ISO अपने आप भी पूरी तरह इंस्टॉल हो सकता है — बिना keyboard, बिना wizard — जब उसे दूसरी drive पर उसका कॉन्फ़िगरेशन दिया जाता है। VMs और fleet मशीनों के लिए Omarchy को base image के रूप में उपयोग करने का यही तरीका है। देखें [बिना देखरेख वाले इंस्टॉल](51-unattended-installs.md)।

### एन्क्रिप्शन

Omarchy हमेशा encryption के साथ इंस्टॉल होता है। यह किसी भी ऐसे कंप्यूटर के लिए सुरक्षित, ज़िम्मेदाराना विकल्प है जो संभवतः खो सकता है या चोरी हो सकता है। आप नहीं चाहेंगे कि आपके hardware तक पहुँच रखने वाला कोई भी व्यक्ति आपका data हासिल कर सके!

ऐसी मशीन के लिए जिसे disk password टाइप करने के लिए वहाँ किसी के मौजूद हुए बिना boot होना हो, जैसे कोई remote मशीन या ऐसी मशीन जो आपने किसी agent को सौंप दी हो, इसके बजाय [पासवर्ड के बिना लॉगिन](48-security.md#passwordless-login) चालू करें।

### भाषा

Omarchy 50 भाषाएँ बोलता है — omarchy.org वाला ही सेट — और English डिफ़ॉल्ट है। बदलने के लिए, Omarchy menu खोलें और _सेटअप > क्षेत्र > भाषा_ पर जाएँ, या terminal में `omarchy language <code>` चलाएँ (`omarchy language list` codes दिखाता है)। menu, desktop, और Omarchy की अपनी सूचनाएँ तुरंत भाषा बदल देती हैं, और उसके बाद आप जो भी application खोलते हैं, वह भी उसी का पालन करता है। जो Apps पहले से खुले थे, वे उन्हें restart करने पर बदलते हैं।

भाषा को बनाए रखते हुए तारीखें, समय, संख्याएँ, पैसे, इकाइयाँ और कागज़ के आकार किसी अन्य क्षेत्र के तरीके से लिखने के लिए (जैसे European तारीखों और 24-घंटे वाली घड़ी के साथ English), _सेटअप > क्षेत्र > फ़ॉर्मैट_ के अंतर्गत एक क्षेत्र चुनें, जहाँ प्रत्येक विकल्प एक नमूना दिखाता है, या `omarchy region formats <code>` चलाएँ (`omarchy region formats list` codes दिखाता है)। _भाषा के समान_ भाषा के अपने फ़ॉर्मैट पर वापस ले जाता है। भाषा बदलने की तरह ही, यह उसके बाद आपके द्वारा खोले जाने वाले apps तक पहुँचता है।

Omarchy दो संस्करणों में आता है। China संस्करण में Omarchy के China mirrors, और अवरुद्ध किए गए apps की जगह मुख्य भूमि China में काम करने वाले apps, उनकी hotkeys के साथ होते हैं; global संस्करण बाकी सब कुछ है। installer मुख्य भूमि China के timezone से China संस्करण चुनता है। बदलने के लिए, _सेटअप > क्षेत्र > संस्करण_ के अंतर्गत _China_ या _Global_ चुनें, या `omarchy region set cn` या `omarchy region set global` चलाएँ। यह संस्करण के apps और hotkeys जोड़ता है और system को उसके mirrors से तुरंत update करता है; npm, pip और Go जैसे developer tools आपके अगले restart के बाद अनुसरण करते हैं।

### यदि आप अटक जाएँ तो सहायता

यदि आप अटक जाएँ, तो आमतौर पर आपको [समुदाय Discord](https://omarchy.org/discord) पर _#omarchy-help_ channel में मदद करने के लिए तैयार कोई न कोई मिल जाएगा।
