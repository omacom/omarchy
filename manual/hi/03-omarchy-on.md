# समर्थित हार्डवेयर और वर्चुअल मशीनें

Intel या AMD प्रोसेसर वाले PC पर, आप [Omarchy इंस्टॉल करना](02-getting-started.md) में बताए अनुसार x86 ISO के साथ Omarchy इंस्टॉल करते हैं। यह अध्याय बाकी सब कुछ कवर करता है: Omarchy जिन ARM मशीनों और Mac का समर्थन करता है, इसे वर्चुअल मशीन में कैसे आज़माएँ, और वे सामुदायिक प्रोजेक्ट जो इसे और आगे ले जाते हैं।

## समर्थित मशीनें

| मशीन | कैसे इंस्टॉल करें | नोट्स |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, और MacBook Neo) | macOS से, macOS के साथ-साथ | देखें [Apple Silicon के लिए Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | macOS को बदल देता है। देखें [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark लैपटॉप | ARM ISO | देखें [नीचे](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | देखें [नीचे](#nvidia-dgx-spark) |
| Snapdragon लैपटॉप | Snapdragon ISO | देखें [नीचे](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth और 1440p तक के डिस्प्ले |

### NVIDIA RTX Spark लैपटॉप

ASUS ProArt P14 और Dell XPS 16 Creator Edition पूरी तरह समर्थित हैं। [Omarchy इंस्टॉल करना](02-getting-started.md) में बताए अनुसार ARM ISO के साथ इंस्टॉल करें।

पहले लैपटॉप का फ़र्मवेयर अपडेट करें: प्री-रिलीज़ फ़र्मवेयर पर NVIDIA GPU शुरू नहीं हो पाता, और डेस्कटॉप को इसके बजाय प्रोसेसर द्वारा बनाया जाता है।

### NVIDIA DGX Spark

DGX Spark पूरा Omarchy डेस्कटॉप चलाता है, इसलिए यह आपके रोज़मर्रा के कंप्यूटर के साथ-साथ [स्थानीय मॉडल](32-ai.md#local-models) के लिए एक बॉक्स भी हो सकता है। ARM ISO के साथ इंस्टॉल करें। इस मशीन पर सस्पेंड और हाइबरनेशन बंद हैं, देखें [पावर, स्लीप और हाइबरनेशन](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)।

### Snapdragon लैपटॉप

Snapdragon ISO के साथ इंस्टॉल करें। Omarchy आपके मॉडल के लिए साउंड, बैटरी और ग्राफ़िक्स फ़र्मवेयर इंस्टॉल करता है, इसलिए यह उस मशीन पर भी काम करता है जिस पर कभी Windows नहीं रहा हो।

फ्लैगशिप पसंद हैं **ASUS Zenbook A14** और **Zenbook A16**, जिनके ठीक पीछे **Lenovo Yoga Slim 7x** है। सभी सत्यापित मॉडल:

| पीढ़ी | मॉडल |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) और Zenbook A16; HP OmniBook Ultra 14 और OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), और IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" और 15") और Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, और S 16, और ProArt PZ13; Dell XPS 13 9345 (Googlebook सहित) और Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, और OmniBook 3 (14-hz0 और 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, और IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" और 15"), Surface Pro 11, और Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" और 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

और जानकारी के लिए [क्या हम ARM के लिए तैयार हैं?](https://arewearmyet.com/) देखें।

### Raspberry Pi 4

Raspberry Pi 4 Model B ARM ISO से Omarchy चलाता है, Bluetooth और 1440p तक के डिस्प्ले के साथ।

## वर्चुअल मशीनें

एक वर्चुअल मशीन (VM) आपको Omarchy को उस ऑपरेटिंग सिस्टम के अंदर आज़माने देती है जो आप पहले से चलाते हैं, बिना अपनी डिस्क पर कुछ भी इंस्टॉल किए।

| कहाँ | कैसे |
| --- | --- |
| Apple Silicon Mac | [Omarchy आज़माएँ](https://github.com/omacom/try-omarchy) macOS 15 या उससे नए वाले किसी भी Apple Silicon Mac पर एक वर्चुअल मशीन में Omarchy चलाता है, macOS के साथ-साथ कुछ भी पार्टीशन या इंस्टॉल किए बिना |
| VirtualBox | [आप Omarchy को उसके अंदर भी चला सकते हैं](https://github.com/omacom/omarchy/discussions/176), लेकिन प्रदर्शन शायद बढ़िया नहीं होगा |
| VMware Workstation on Windows 11 | [Omarchy को उसके अंदर भी सेट अप किया गया है](https://github.com/omacom/omarchy/discussions/572) |

आप Omarchy को असली PC पर बिना इंस्टॉल किए भी आज़मा सकते हैं: इंस्टॉलर की स्वागत स्क्रीन पर `Space` दबाएँ, जैसा [Omarchy इंस्टॉल करना](02-getting-started.md) में बताया गया है।

## सामुदायिक प्रोजेक्ट

ये Omarchy द्वारा खुद नहीं, बल्कि समुदाय के सदस्यों द्वारा बनाए गए हैं।

### Steam Deck

Steam Deck Arch पर चलता है, जिसका मतलब है कि आप अपने Steam Deck पर Omarchy चला सकते हैं। Altynbek Orumbayev के पास [इसे करने के तरीके पर एक पूरी सेटअप स्क्रिप्ट और व्याख्या](https://github.com/aorumbayev/deckarchy) है। कितना बढ़िया है यह!

### NixOS

Omarchy असल में Arch + Hyprland है, लेकिन Henry Sipp ने [सेटअप के सार को NixOS पर पोर्ट किया है](https://github.com/henrysipp/omarchy-nix)। तो अगर आप nix-pilled हो चुके हैं, तो यह एक अच्छी शुरुआत है। यह नवीनतम Omarchy बदलावों के साथ अपडेटेड रहे या न रहे, लेकिन फिर भी यह काफी बढ़िया है!

## कुछ और!

अगर आप Omarchy को किसी ऐसे कॉन्फ़िगरेशन पर चलाने की कोशिश कर रहे हैं जो यहाँ कवर नहीं है, तो [समुदाय Discord](https://discord.gg/tXFUdasqhY) पर #omarchy-on-other चैनल से जुड़ें।
