# समर्थित हार्डवेयर और वर्चुअल मशीनें

Intel या AMD प्रोसेसर वाले PC पर, आप [Omarchy इंस्टॉल करना](02-getting-started.md) में बताए गए तरीके से x86 ISO के साथ Omarchy इंस्टॉल करते हैं। यह अध्याय बाकी सब कुछ कवर करता है: वे ARM मशीनें और Mac जिन्हें Omarchy सपोर्ट करता है, इसे वर्चुअल मशीन में कैसे आज़माएँ, और वे कम्युनिटी प्रोजेक्ट जो इसे और आगे ले जाते हैं।

## समर्थित मशीनें

| मशीन | कैसे इंस्टॉल करें | नोट्स |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, और MacBook Neo) | macOS से, macOS के बगल में | [Apple Silicon के लिए Omarchy](05-mac-support.md#omarchy-for-apple-silicon) देखें |
| Intel Macs | x86 ISO | macOS की जगह ले लेता है। [Intel Macs](05-mac-support.md#intel-macs) देखें |
| NVIDIA RTX Spark लैपटॉप | ARM ISO | [नीचे](#nvidia-rtx-spark-laptops) देखें |
| NVIDIA DGX Spark | ARM ISO | [नीचे](#nvidia-dgx-spark) देखें |
| Snapdragon लैपटॉप | Snapdragon ISO | [नीचे](#snapdragon-laptops) देखें |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth और 1440p तक के डिस्प्ले |

### NVIDIA RTX Spark लैपटॉप

ASUS ProArt P14 और Dell XPS 16 Creator Edition पूरी तरह समर्थित हैं। [Omarchy इंस्टॉल करना](02-getting-started.md) की तरह ARM ISO के साथ इंस्टॉल करें।

पहले लैपटॉप का फ़र्मवेयर अपडेट करें: प्री-रिलीज़ फ़र्मवेयर पर NVIDIA GPU शुरू नहीं हो पाता, और डेस्कटॉप इसके बजाय प्रोसेसर द्वारा बनाया जाता है।

### NVIDIA DGX Spark

DGX Spark पूरा Omarchy डेस्कटॉप चलाता है, इसलिए यह [लोकल मॉडल](32-ai.md#local-models) के लिए एक बॉक्स होने के साथ-साथ आपका रोज़मर्रा का कंप्यूटर भी हो सकता है। ARM ISO के साथ इंस्टॉल करें। इस मशीन पर सस्पेंड और हाइबरनेशन बंद हैं, [पावर, स्लीप और हाइबरनेशन](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) देखें।

### Snapdragon लैपटॉप

Snapdragon ISO के साथ इंस्टॉल करें। Omarchy आपके मॉडल के लिए साउंड, बैटरी और ग्राफ़िक्स फ़र्मवेयर इंस्टॉल करता है, इसलिए यह उस मशीन पर भी काम करता है जिस पर कभी Windows रहा ही न हो।

सबसे बेहतरीन विकल्प **ASUS Zenbook A14** और **Zenbook A16** हैं, और **Lenovo Yoga Slim 7x** ठीक उनके पीछे है। सभी सत्यापित मॉडल:

| पीढ़ी | मॉडल |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) और Zenbook A16; HP OmniBook Ultra 14 और OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 और Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" और 15") और Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, और S 16, और ProArt PZ13; Dell XPS 13 9345 (Googlebook सहित) और Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, और OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x, और IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" और 15"), Surface Pro 11, और Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" और 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

और जानकारी के लिए [Are We ARM Yet?](https://arewearmyet.com/) देखें।

### Raspberry Pi 4

Raspberry Pi 4 Model B ARM ISO से Omarchy चलाता है, Bluetooth और 1440p तक के डिस्प्ले के साथ।

## वर्चुअल मशीनें

एक वर्चुअल मशीन (VM) आपको अपने डिस्क पर कुछ भी इंस्टॉल किए बिना, पहले से चल रहे अपने ऑपरेटिंग सिस्टम के अंदर Omarchy आज़माने देती है।

| कहाँ | कैसे |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) macOS 15 या उससे नए वाले किसी भी Apple Silicon Mac पर वर्चुअल मशीन में Omarchy चलाता है, जिसमें macOS के बगल में न कुछ पार्टीशन करना होता है और न कुछ इंस्टॉल करना होता है |
| VirtualBox | [आप इसके अंदर भी Omarchy चला सकते हैं](https://github.com/omacom/omarchy/discussions/176), लेकिन परफ़ॉर्मेंस शायद बढ़िया नहीं होगी |
| Windows 11 पर VMware Workstation | [Omarchy को उसके अंदर भी सेट अप किया गया है](https://github.com/omacom/omarchy/discussions/572) |

आप Omarchy को इंस्टॉल किए बिना असली PC पर भी आज़मा सकते हैं: [Omarchy इंस्टॉल करना](02-getting-started.md) में बताए गए तरीके से इंस्टॉलर की वेलकम स्क्रीन पर `Space` दबाएँ।

## कम्युनिटी प्रोजेक्ट

ये कम्युनिटी के सदस्यों द्वारा बनाए गए हैं, खुद Omarchy द्वारा नहीं।

### Steam Deck

Steam Deck Arch पर चलता है, जिसका मतलब है कि आप अपने Steam Deck पर Omarchy चला सकते हैं। Altynbek Orumbayev के पास [इसे करने के तरीके पर एक पूरा सेटअप स्क्रिप्ट और स्पष्टीकरण](https://github.com/aorumbayev/deckarchy) है। कितना बढ़िया है यह!

### NixOS

Omarchy असल में Arch + Hyprland है, लेकिन Henry Sipp ने [इस सेटअप के सार को NixOS पर पोर्ट कर दिया है](https://github.com/henrysipp/omarchy-nix)। इसलिए अगर आप nix के रंग में रंग गए हैं, तो शुरुआत के लिए यह एक अच्छी जगह है। यह Omarchy के नवीनतम बदलावों के साथ अपडेटेड रह भी सकता है और नहीं भी, लेकिन फिर भी यह काफी बढ़िया है!

## कुछ और ही!

अगर आप Omarchy को किसी ऐसे कॉन्फ़िगरेशन पर चलाने की कोशिश कर रहे हैं जो यहाँ कवर नहीं है, तो [कम्युनिटी Discord](https://discord.gg/tXFUdasqhY) पर #omarchy-on-other चैनल से जुड़ें।
