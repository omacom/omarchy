# Windows के साथ Dual Boot

आप उसी drive पर Windows (या किसी अन्य OS) के साथ-साथ Omarchy इंस्टॉल कर सकते हैं, और कंप्यूटर शुरू होने पर उनमें से चुन सकते हैं। Omarchy को केवल unallocated space चाहिए, जो आप Windows को shrink करके बनाते हैं। Omarchy वाला हिस्सा ठीक full-drive इंस्टॉल की तरह ही एन्क्रिप्ट किया जाता है, LUKS के साथ, जो मानक Linux disk encryption है।

पूरी प्रक्रिया चार चरणों में होती है:

1. यदि Windows में [BitLocker](#bitlocker) चालू है, तो उसे बंद करें।
2. Windows partition को shrink करके [जगह बनाएँ](#making-space-on-windows)।
3. खाली जगह में [Omarchy इंस्टॉल करें](#installing-omarchy)।
4. बूट के समय [अपना OS चुनें](#choosing-your-os-at-boot)।

शुरू करने से पहले हर उस चीज़ का backup ले लें जिसे खोना आप बर्दाश्त नहीं कर सकते। Partitions का आकार बदलना रोज़मर्रा का काम है, लेकिन फिर भी यह आपकी drive की सर्जरी है।

## BitLocker

BitLocker Windows का disk encryption है, और यदि disk अभी भी इसका उपयोग कर रही है तो Omarchy installer रुक जाएगा। इसलिए पहले इसे बंद करें:

1. Windows में, **Control Panel > BitLocker Drive Encryption** में उस disk की हर drive के लिए BitLocker बंद करें, या **Settings > Privacy & security > Device encryption** बंद करें।
2. Volume को shrink करने से पहले decryption पूरी तरह समाप्त होने तक प्रतीक्षा करें।

यहाँ BitLocker को suspend करना पर्याप्त नहीं है। (Suspend करना वह काम है जो आप [Secure Boot सेट अप करने](49-security.md#windows-and-bitlocker) से पहले करते हैं, जो एक अलग काम है।)

![Windows Settings जिसमें Device encryption बंद है](images/dual-boot-7.webp)

## Windows पर जगह बनाना

1. Start menu में `disk management` टाइप करें और **Create and format hard disk partitions** के लिए विकल्प चुनें।

   ![Windows start menu में "disk management" खोजना](images/dual-boot-1.webp)

2. Windows partition पर right-click करें और **Shrink Volume** चुनें।

   ![Disk Management में C: partition पर right-click करके Shrink Volume चुनना](images/dual-boot-2.webp)

3. वह मात्रा दर्ज करें जितना आप volume को shrink करना चाहते हैं। यही आपके भविष्य के Omarchy इंस्टॉल का आकार होगा, इसके boot partition सहित।

   ![Shrink dialog जिसमें shrink की जाने वाली मात्रा के रूप में 51200 MB दर्ज है](images/dual-boot-3.webp)

जब आप काम पूरा कर लें, तो आपको कुछ इस तरह का दृश्य दिखना चाहिए, जहाँ इस उदाहरण में 50GB वाला हिस्सा वह जगह है जहाँ Omarchy इंस्टॉल किया जाएगा।

![Disk Management जिसमें C: partition के बाद 50 GB unallocated space दिख रहा है](images/dual-boot-4.webp)

## Omarchy इंस्टॉल करना

Omarchy USB stick से बूट करें और [Omarchy इंस्टॉल करना](02-getting-started.md) में बताए अनुसार installer से आगे बढ़ें। एकमात्र अंतर आपकी disk चुनने के बाद आता है: आपको **Free space install** का विकल्प दिया जाता है। Installer को पूरी disk मिटाने से रोकने के लिए इसे चुनें।

![Installer जिसमें "Free space install (alongside existing data)" चुना गया है](images/dual-boot-5.webp)

पुष्टि करें कि सब कुछ ठीक लग रहा है और इंस्टॉल सामान्य रूप से समाप्त होने तक प्रतीक्षा करें।

![Installer जो 50 GB खाली जगह में Omarchy इंस्टॉल करने की पुष्टि माँग रहा है](images/dual-boot-6.webp)

## बूट के समय अपना OS चुनना

आप Omarchy और Windows के बीच कैसे चुनते हैं, यह आपके bootloader पर निर्भर करता है, वह छोटा program जो operating system को शुरू करता है। आपके पास कौन सा है, यह देखने के लिए `omarchy boot backend` चलाएँ:

| यह प्रिंट करता है | Windows तक कैसे पहुँचें |
| --- | --- |
| `systemd-boot` | Windows अपने आप boot menu में दिखाई देता है। यदि menu दिखाई न दे, तो कंप्यूटर शुरू होते समय `Space` दबाए रखें। यदि Windows सूची में न हो, तो इसके बजाय अपने कंप्यूटर के अपने boot menu से Windows Boot Manager चुनें। |
| `limine` | Windows को menu में जोड़ने के लिए `limine-scan` चलाएँ। Menu खोलने के लिए Limine शुरू होते ही कोई भी key दबाएँ। |

## BitLocker को फिर से चालू करना

यदि आप बाद में BitLocker को फिर से चालू करते हैं, तो Windows को Omarchy के menu के बजाय अपने कंप्यूटर के अपने boot menu से शुरू करें। Omarchy के menu से शुरू करने पर Windows अपनी BitLocker recovery key माँगता है।

और यदि आप बाद में Secure Boot सेट अप करते हैं, तो ऐसा करने से पहले [BitLocker को suspend करें](49-security.md#windows-and-bitlocker)।

## Windows को फिर से इंस्टॉल करना

यदि यह कंप्यूटर Windows के साथ आया था, तो इसकी product key firmware में संग्रहीत है। इसे प्रिंट करने के लिए `omarchy windows key` चलाएँ, ताकि यदि आप कभी इस machine पर Windows फिर से इंस्टॉल करें तो उसे फिर से activate कर सकें।
