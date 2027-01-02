# समर्थित हार्डवेयर और Virtual Machines

Intel या AMD प्रोसेसर वाले PC पर, आप [Omarchy इंस्टॉल करना](02-getting-started.md) में बताए गए तरीके से x86 ISO के साथ Omarchy इंस्टॉल करते हैं। इस अध्याय में बाकी सब कुछ शामिल है: वे ARM मशीनें और Macs जिन्हें Omarchy सपोर्ट करता है, और इसे virtual machine में कैसे आज़माएँ।

## समर्थित मशीनें

| मशीन | इंस्टॉल कैसे करें | नोट्स |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, और MacBook Neo) | macOS से, macOS के साथ-साथ | [Apple Silicon के लिए Omarchy](05-mac-support.md#omarchy-for-apple-silicon) देखें |
| Intel Macs | x86 ISO | macOS की जगह ले लेता है। [Intel Macs](05-mac-support.md#intel-macs) देखें |
| NVIDIA RTX Spark laptops | ARM ISO | [नीचे](#nvidia-rtx-spark-laptops) देखें |
| NVIDIA DGX Spark | ARM ISO | [नीचे](#nvidia-dgx-spark) देखें |
| Snapdragon laptops | Snapdragon ISO | [नीचे](#snapdragon-laptops) देखें |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth और 1440p तक के डिस्प्ले |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 और Dell XPS 16 Creator Edition पूरी तरह समर्थित हैं। [Omarchy इंस्टॉल करना](02-getting-started.md) की तरह ARM ISO के साथ इंस्टॉल करें। हम MSI, Lenovo, और HP की RTX Spark मशीनों को भी जल्द प्रमाणित करवाने पर काम कर रहे हैं।

पहले लैपटॉप का फ़र्मवेयर अपडेट करें: प्री-रिलीज़ फ़र्मवेयर पर NVIDIA GPU शुरू नहीं हो पाता, और डेस्कटॉप इसके बजाय प्रोसेसर द्वारा बनाया जाता है।

### NVIDIA DGX Spark

DGX Spark पूरा Omarchy डेस्कटॉप चलाता है, इसलिए यह आपके रोज़मर्रा के कंप्यूटर के साथ-साथ [स्थानीय मॉडल](32-ai.md#local-models) के लिए एक बॉक्स भी हो सकता है। ARM ISO के साथ इंस्टॉल करें। इस मशीन पर सस्पेंड और हाइबरनेशन बंद हैं, [बिजली, नींद और हाइबरनेशन](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) देखें।

### Snapdragon laptops

Snapdragon ISO के साथ इंस्टॉल करें। Omarchy आपके मॉडल के लिए साउंड, बैटरी और ग्राफ़िक्स फ़र्मवेयर इंस्टॉल करता है, इसलिए यह उस मशीन पर भी काम करता है जिस पर कभी Windows नहीं था।

फ़्लैगशिप पसंद हैं **ASUS Zenbook A14** और **Zenbook A16**, और **Lenovo Yoga Slim 7x**। सभी सत्यापित मॉडल:

| पीढ़ी | मॉडल |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) और Zenbook A16; HP OmniBook Ultra 14 और OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), और IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" और 15") और Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, और S 16, और ProArt PZ13; Dell XPS 13 9345 (Googlebook सहित) और Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, और OmniBook 3 (14-hz0 और 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, और IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" और 15"), Surface Pro 11, और Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" और 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

और अधिक के लिए [Are We ARM Yet?](https://arewearmyet.com/) देखें।

### Raspberry Pi 4

Raspberry Pi 4 Model B ARM ISO से Omarchy चलाता है, Bluetooth और 1440p तक के डिस्प्ले के साथ।

## वर्चुअल मशीनें

वर्चुअल मशीन (VM) आपको Omarchy को उस ऑपरेटिंग सिस्टम के अंदर आज़माने देती है जिसे आप पहले से चलाते हैं, आपकी डिस्क पर कुछ भी इंस्टॉल किए बिना।

| कहाँ | कैसे |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) macOS 15 या नए संस्करण वाले किसी भी Apple Silicon Mac पर वर्चुअल मशीन में Omarchy चलाता है, macOS के साथ-साथ कुछ भी पार्टीशन या इंस्टॉल किए बिना |
| VirtualBox | [आप Omarchy को उसके अंदर भी चला सकते हैं](https://github.com/omacom/omarchy/discussions/176), लेकिन प्रदर्शन शायद बढ़िया नहीं होगा |
| VMware Workstation on Windows 11 | [Omarchy को उसके अंदर भी सेट अप किया गया है](https://github.com/omacom/omarchy/discussions/572) |

पहले से Omarchy पर हैं? Omamox इसके अंदर और Omarchy मशीनें चलाता है, जो कुछ आज़माने या किसी agent को उसका अपना कंप्यूटर देने के लिए उपयोगी है। इसे `omarchy pkg add omamox` के साथ इंस्टॉल करें, फिर `omarchy vm open` चलाएँ।

आप Omarchy को किसी असली PC पर बिना इंस्टॉल किए भी आज़मा सकते हैं: [Omarchy इंस्टॉल करना](02-getting-started.md) में बताए गए तरीके से इंस्टॉलर की स्वागत स्क्रीन पर `Space` दबाएँ।

## कुछ और!

यदि आप Omarchy को ऐसे कॉन्फ़िगरेशन पर चलाने की कोशिश कर रहे हैं जो यहाँ शामिल नहीं है, तो [कम्युनिटी Discord](https://discord.gg/tXFUdasqhY) पर #omarchy-on-other चैनल से जुड़ें।
