# समर्थित हार्डवेयर और वर्चुअल मशीनें

Intel या AMD प्रोसेसर वाले PC पर, आप [Omarchy इंस्टॉल करना](02-getting-started.md) में बताए गए तरीके से x86 ISO के साथ Omarchy इंस्टॉल करते हैं। इस अध्याय में बाकी सब कुछ शामिल है: वे ARM मशीनें और Macs जिन्हें Omarchy सपोर्ट करता है, इसे वर्चुअल मशीन में कैसे आज़माएँ, और वे कम्युनिटी प्रोजेक्ट्स जो इसे और आगे ले जाते हैं।

## समर्थित मशीनें

| मशीन | कैसे इंस्टॉल करें | नोट्स |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, और MacBook Neo) | macOS से, macOS के साथ-साथ | देखें [Apple Silicon के लिए Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | macOS की जगह ले लेता है। देखें [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark लैपटॉप | ARM ISO | देखें [नीचे](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | देखें [नीचे](#nvidia-dgx-spark) |
| Snapdragon लैपटॉप | Snapdragon ISO | देखें [नीचे](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth और 1440p तक के डिस्प्ले |

### NVIDIA RTX Spark लैपटॉप

ASUS ProArt P14 और Dell XPS 16 Creator Edition पूरी तरह सपोर्टेड हैं। [Omarchy इंस्टॉल करना](02-getting-started.md) की तरह ARM ISO से इंस्टॉल करें।

पहले लैपटॉप का फ़र्मवेयर अपडेट करें: प्री-रिलीज़ फ़र्मवेयर पर NVIDIA GPU शुरू नहीं हो पाता, और डेस्कटॉप उसकी जगह प्रोसेसर द्वारा बनाया जाता है।

### NVIDIA DGX Spark

DGX Spark पूरा Omarchy डेस्कटॉप चलाता है, इसलिए यह आपका रोज़मर्रा का कंप्यूटर भी हो सकता है और [लोकल मॉडल्स](32-ai.md#local-models) के लिए एक बॉक्स भी। ARM ISO से इंस्टॉल करें। इस मशीन पर सस्पेंड और हाइबरनेशन बंद हैं, देखें [पावर, स्लीप और हाइबरनेशन](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)।

### Snapdragon लैपटॉप

Snapdragon ISO से इंस्टॉल करें। Omarchy आपके मॉडल के लिए साउंड, बैटरी और ग्राफ़िक्स फ़र्मवेयर इंस्टॉल करता है, इसलिए यह उस मशीन पर भी काम करता है जिस पर कभी Windows नहीं था।

| कितना अच्छा चलता है | मॉडल्स |
| --- | --- |
| सबसे अच्छा सपोर्टेड | ASUS Zenbook A14 और Zenbook A16 |
| ठीक उसके पीछे | Lenovo Yoga Slim 7x |
| ये भी चलते हैं | ASUS Zenbook 14, Vivobook S 15 और S 16, और ProArt PZ13; Lenovo IdeaPad Slim 5x और IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, और Surface Pro 11; HP OmniBook X 14 और OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

और जानकारी के लिए [Are We ARM Yet?](https://arewearmyet.com/) देखें।

### Raspberry Pi 4

Raspberry Pi 4 Model B ARM ISO से Omarchy चलाता है, Bluetooth और 1440p तक के डिस्प्ले के साथ।

## वर्चुअल मशीनें

वर्चुअल मशीन (VM) आपको Omarchy को उस ऑपरेटिंग सिस्टम के अंदर आज़माने देती है जिसे आप पहले से चलाते हैं, बिना अपनी डिस्क पर कुछ भी इंस्टॉल किए।

| कहाँ | कैसे |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) macOS 15 या उससे नए वाले किसी भी Apple Silicon Mac पर वर्चुअल मशीन में Omarchy चलाता है, बिना कुछ भी पार्टीशन किए या macOS के साथ कुछ इंस्टॉल किए |
| VirtualBox | [आप उसके अंदर भी Omarchy चला सकते हैं](https://github.com/omacom/omarchy/discussions/176), लेकिन परफ़ॉर्मेंस शायद बढ़िया नहीं होगी |
| Windows 11 पर VMware Workstation | [उसके अंदर भी Omarchy सेट अप किया गया है](https://github.com/omacom/omarchy/discussions/572) |

आप Omarchy को असली PC पर बिना इंस्टॉल किए भी आज़मा सकते हैं: इंस्टॉलर की वेलकम स्क्रीन पर `Space` दबाएँ, जैसा [Omarchy इंस्टॉल करना](02-getting-started.md) में बताया गया है।

## कम्युनिटी प्रोजेक्ट्स

ये कम्युनिटी के सदस्यों द्वारा बनाए गए हैं, Omarchy द्वारा खुद नहीं।

### Steam Deck

Steam Deck Arch पर चलता है, जिसका मतलब है कि आप अपने Steam Deck पर Omarchy चला सकते हैं। Altynbek Orumbayev के पास [इसे करने के तरीके पर पूरी सेटअप स्क्रिप्ट और व्याख्या](https://github.com/aorumbayev/deckarchy) है। कितनी मज़ेदार बात है!

### NixOS

Omarchy असल में Arch + Hyprland है, लेकिन Henry Sipp ने [सेटअप के सार को NixOS पर पोर्ट किया है](https://github.com/henrysipp/omarchy-nix)। तो अगर आप nix-pilled हो चुके हैं, तो यह एक अच्छी शुरुआत है। यह नवीनतम Omarchy बदलावों के साथ अप-टू-डेट रहे या न रहे, लेकिन फिर भी यह काफी मज़ेदार है!

## कुछ और!

अगर आप Omarchy को ऐसे कॉन्फ़िगरेशन पर चलाने की कोशिश कर रहे हैं जो यहाँ शामिल नहीं है, तो [कम्युनिटी Discord](https://discord.gg/tXFUdasqhY) पर #omarchy-on-other चैनल से जुड़ें।
