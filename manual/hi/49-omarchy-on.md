# ... पर Omarchy

### Apple Silicon Macs

Apple Silicon के लिए Omarchy M1, M2 और M3 Macs और MacBook Neo पर चलता है, और macOS के बगल में इंस्टॉल होता है। Mac सपोर्ट अध्याय में [Apple Silicon के लिए Omarchy](44-mac-support.md#omarchy-for-apple-silicon) देखें।

### Mac पर Omarchy आज़माएं

[Omarchy आज़माएं](https://github.com/omacom/try-omarchy) macOS 15 या उससे नए वाले किसी भी Apple Silicon Mac पर एक वर्चुअल मशीन में Omarchy चलाता है, जिसमें macOS के बगल में कुछ भी पार्टीशन या इंस्टॉल करने की ज़रूरत नहीं पड़ती।

### NVIDIA RTX Spark लैपटॉप

ASUS ProArt P14 और Dell XPS 16 Creator Edition पूरी तरह सपोर्ट किए जाते हैं। ARM ISO के साथ इंस्टॉल करें, जैसा कि [शुरुआत करना](02-getting-started.md) में बताया गया है। पहले लैपटॉप का फ़र्मवेयर अपडेट करें: प्री-रिलीज़ फ़र्मवेयर पर NVIDIA GPU शुरू नहीं हो सकता, और उसकी जगह डेस्कटॉप प्रोसेसर द्वारा बनाया जाता है।

### NVIDIA DGX Spark

DGX Spark पूरा Omarchy डेस्कटॉप चलाता है, इसलिए यह आपके रोज़मर्रा के कंप्यूटर के साथ-साथ [स्थानीय मॉडल](17-ai.md#local-models) के लिए एक बॉक्स भी हो सकता है। ARM ISO के साथ इंस्टॉल करें।

### Snapdragon लैपटॉप

Snapdragon ISO के साथ इंस्टॉल करें। ASUS Zenbook A14 और Zenbook A16 सबसे अच्छी तरह सपोर्ट किए जाते हैं, और Lenovo Yoga Slim 7x उनके ठीक पीछे है। ये भी काम करते हैं: ASUS Zenbook 14, Vivobook S 15 और S 16, और ProArt PZ13; Lenovo IdeaPad Slim 5x और IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, और Surface Pro 11; HP OmniBook X 14 और OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; और Anduril BlueChip। अधिक जानकारी के लिए [Are We ARM Yet?](https://arewearmyet.com/) देखें।

Omarchy आपके मॉडल के लिए साउंड, बैटरी और ग्राफ़िक्स फ़र्मवेयर इंस्टॉल करता है, इसलिए यह उस मशीन पर भी काम करता है जिस पर कभी Windows नहीं रहा हो।

### Raspberry Pi 4

Raspberry Pi 4 Model B ARM ISO से Omarchy चलाता है, Bluetooth और 1440p तक के डिस्प्ले के साथ।

### VirtualBox

VirtualBox एक लोकप्रिय VM रनर है। [आप इसके अंदर भी Omarchy चला सकते हैं](https://github.com/omacom/omarchy/discussions/176)। लेकिन परफ़ॉर्मेंस शायद बहुत बढ़िया नहीं होगी।

### Windows 11 पर VMware Workstation

Windows के लिए एक और लोकप्रिय VM रनर। [Omarchy को इसके अंदर भी सेटअप किया जा चुका है](https://github.com/omacom/omarchy/discussions/572)।

### Steam Deck

Steam Deck Arch पर चलता है, जिसका मतलब है कि आप अपने Steam Deck पर Omarchy चला सकते हैं। Altynbek Orumbayev के पास [इसे कैसे करना है, इसकी पूरी सेटअप स्क्रिप्ट और व्याख्या](https://github.com/aorumbayev/deckarchy) मौजूद है। कितना बढ़िया है यह!

### NixOS

Omarchy असल में Arch + Hyprland है, लेकिन Henry Sipp ने [इस सेटअप के सार को NixOS पर पोर्ट कर दिया है](https://github.com/henrysipp/omarchy-nix)। इसलिए अगर आप nix-pilled हो चुके हैं, तो यह एक अच्छी शुरुआत है। यह Omarchy के नवीनतम बदलावों के साथ अप-टू-डेट रहे या न रहे, लेकिन फिर भी यह काफी बढ़िया है!

### कुछ और!

अगर आप Omarchy को किसी ऐसे कॉन्फ़िगरेशन पर चलाने की कोशिश कर रहे हैं जो डिफ़ॉल्ट नहीं है, तो आपको [हमारे कम्युनिटी Discord](https://discord.gg/tXFUdasqhY) पर #omarchy-on-other चैनल जॉइन करना चाहिए।
