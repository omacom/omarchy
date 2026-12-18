# गेमिंग

Omarchy सिर्फ़ _pRoDUcTiVItY_ के लिए नहीं है, यह मज़े के लिए भी है, और गेमिंग से ज़्यादा मज़ेदार क्या है? Windows गेम को Linux पर चलाने देने वाले [Proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)) पर Valve के अविश्वसनीय काम की बदौलत, अब यहाँ दसियों हज़ार आधुनिक गेम खेले जा सकते हैं। ओह, और क्या आप जानते थे कि [Steam Deck](https://store.steampowered.com/steamdeck/) असल में Arch चलाता है!

हर गेमिंग इंस्टॉलर Omarchy मेनू (`Super + Space`) में _Install > Gaming_ के अंदर रहता है, और _Remove > Gaming_ उनमें से किसी को भी हटाता है। इंस्टॉल हो जाने के बाद, आप किसी भी अन्य ऐप की तरह वहाँ इसका नाम टाइप करके हर एक को शुरू करते हैं।

| इंस्टॉलर | यह किसके लिए है | मशीनें |
| --- | --- | --- |
| [Steam](#steam) | आपकी Steam लाइब्रेरी, जिसमें Windows गेम Proton के ज़रिए चलते हैं | सभी |
| [Epic Games](#epic-games) | Epic Games Launcher, जिसमें Fortnite भी शामिल है | केवल x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | केवल x86 |
| [Lutris](#lutris-windows-games) | EA और Ubisoft Connect जैसे स्टोर से Windows गेम | केवल x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, और आपकी Epic लाइब्रेरी | केवल x86 |
| [RetroArch](#retroarch) | क्लासिक सिस्टम का एमुलेशन | सभी |
| [Minecraft](#minecraft) | Minecraft | केवल x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft से क्लाउड स्ट्रीमिंग | सभी |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA से क्लाउड स्ट्रीमिंग | केवल x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | आपके अपने गेमिंग PC से स्ट्रीमिंग | सभी |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope, और GameMode | सभी |
| [Xbox Controllers](#xbox-controllers) | पेयर न होने वाले वायरलेस कंट्रोलर के लिए एक फ़िक्स | सभी |

जब किसी गेम पर फ़ोकस होता है, तो माउस कर्सर रास्ते से हट जाता है: कुछ सेकंड तक स्थिर रहने के बाद यह छिप जाता है, और जब आप माउस हिलाते हैं तो वापस आ जाता है। जब आप कंट्रोलर से खेलते हैं तो यह काम आता है।

## Steam

_Install > Gaming > Steam_ से [Steam](https://store.steampowered.com/) इंस्टॉल करें।

ध्यान दें कि Steam को शुरू होने में 10-20 सेकंड लग सकते हैं, और यह कोई विज़ुअल फ़ीडबैक नहीं देगा कि यह लोड हो रहा है।

![Omarchy पर चलता Steam स्टोर](images/gaming-steam.webp)

## Epic Games

_Install > Gaming > Epic Games_ से [Epic Games Launcher](https://launcher.epicgames.com/) इंस्टॉल करें।

### Fortnite

Fortnite Omarchy पर Epic के Linux बीटा में चलता है, उन Intel और AMD PC पर जिनमें Secure Boot सेट अप है:

1. [Secure Boot](49-security.md#secure-boot) सेट अप करें।
2. Epic Games Launcher इंस्टॉल करें, साइन इन करें, और Fortnite इंस्टॉल करें।
3. Fortnite शुरू करें और Easy Anti-Cheat के किसी भी प्रॉम्प्ट का पालन करें।

टूर्नामेंट अभी Linux बीटा में उपलब्ध नहीं हैं। [Epic's Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) देखें।

## Battle.net

_Install > Gaming > Battle.net_ से [Battle.net](https://eu.shop.battle.net/en-us) इंस्टॉल करें। यह आपको Diablo, Starcraft, और World of Warcraft जैसे टाइटल GE-Proton (Proton का एक कम्युनिटी बिल्ड) के अंतर्गत चलने वाले स्टैंडअलोन इंस्टॉल के रूप में देता है, इसलिए Steam, Lutris, या Heroic की ज़रूरत नहीं है।

![Battle.net के ज़रिए चलता StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows गेम)

_Install > Gaming > Lutris_ से [Lutris](https://lutris.net/) इंस्टॉल करें। Lutris EA और Ubisoft Connect जैसे उन स्टोर से Windows गेम खेलने का तरीका है जिनका यहाँ अपना इंस्टॉलर नहीं है।

इंस्टॉलेशन थोड़ा अटपटा है और कई बार ऐसा लगता है जैसे कुछ हो ही न रहा हो। बस धैर्य रखें, यह बैकग्राउंड में काम कर रहा है।

## Heroic Launcher

_Install > Gaming > Heroic Launcher_ से [Heroic Launcher](https://heroicgameslauncher.com/) इंस्टॉल करें। Heroic GOG और Amazon Prime Gaming के गेम के लिए एक ओपन-सोर्स लॉन्चर है, और यह आपकी Epic Games लाइब्रेरी भी चला सकता है।

Lutris की तरह, गेम इंस्टॉल करते समय यह धीमा और अटपटा लग सकता है। इसे समय दें।

## RetroArch

_Install > Gaming > RetroArch_ से [RetroArch](https://www.retroarch.com/) इंस्टॉल करें। यह libretro कोर (स्वयं एमुलेटर) के पूरे सेट के साथ आता है, इसलिए सभी क्लासिक सिस्टम कवर हो जाते हैं।

RetroArch उस परफ़ेक्ट रेट्रो लुक के लिए खूबसूरत CRT Royale शेडर के साथ पूरी तरह प्रीकॉन्फ़िगर होकर आता है। इसका मेनू नियॉन ग्रिड पर एक पिक्सेल-आर्ट सूर्यास्त है, जो आपके मौजूदा थीम के रंगों में बनाया गया है, और आपके ROM स्कैन करने के बाद हर गेम के बगल में बॉक्स आर्ट होता है। थीम बदलें और अगली बार RetroArch शुरू करने पर मेनू उसके अनुसार बदल जाता है।

शुरू करने के लिए:

1. अपनी BIOS फ़ाइलें `~/Games/bios` में और अपने ROM `~/Games/roms` में डालें।
2. `Super + Space` दबाकर और `retro` टाइप करके RetroArch लॉन्च करें।
3. `~/Games/roms` डायरेक्टरी को स्कैन करें और आप खेलने के लिए तैयार हैं।

आप _Install > Gaming > RetroArch Game Launcher_ से किसी पसंदीदा गेम को Omarchy मेनू में उसकी अपनी एंट्री भी दे सकते हैं, जिससे आप एक कोर और एक ROM चुन सकते हैं, और `Super + Space` से सीधे गेम में जा सकते हैं।

![CRT फ़िल्टर के साथ RetroArch में चलता एक आर्केड गेम](images/gaming-retroarch.webp)

## Minecraft

_Install > Gaming > Minecraft_ से Minecraft इंस्टॉल करें।

Steam की तरह, लॉग इन करने या शुरू होने के बाद अगली स्क्रीन आने में कुछ समय लग सकता है, और इंतज़ार करते समय आपको कोई फ़ीडबैक नहीं मिलेगा।

![Minecraft लॉन्चर](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

_Install > Gaming > Xbox Cloud Gaming_ से Xbox Cloud Gaming वेब ऐप इंस्टॉल करें। यह सेवा के लिए "बस" एक वेब ऐप है, लेकिन यह जल्दी शुरू होता है और 1080p पर बहुत बढ़िया चलता है।

जहाँ यह सेवा उपलब्ध है, वहाँ Fortnite एक Microsoft खाते के साथ मुफ़्त में स्ट्रीम होता है, और क्लाउड प्ले वाले Game Pass प्लान बाकी कैटलॉग खोल देते हैं।

![Xbox Cloud Gaming लाइब्रेरी](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

_Install > Gaming > NVIDIA GeForce NOW_ से क्लाउड-गेमिंग सेवा [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) इंस्टॉल करें। उन टाइटल को खेलने का एक और बढ़िया तरीका जो Linux पर नेटिव रूप से उपलब्ध नहीं हैं।

![NVIDIA GeForce NOW गेम लाइब्रेरी](images/gaming-geforce-now.webp)

## Moonlight (PC से गेम स्ट्रीमिंग)

_Install > Gaming > Moonlight_ से [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) इंस्टॉल करें, और आप [Sunshine](https://app.lizardbyte.dev/Sunshine/) चलाने वाले Windows PC से गेम स्ट्रीम कर सकते हैं।

अगर दोनों मशीनें वायर्ड हैं, तो स्ट्रीम लोकल जैसा महसूस होता है। नेटिव रेज़ोल्यूशन, 120Hz, और अधिकतम बिटरेट सेट करें, और आप अपने Omarchy डेस्कटॉप से Valorant या Call of Duty जैसे केवल Windows गेम खेल सकते हैं।

आप `omarchy install service sunshine` चलाकर किसी Omarchy मशीन को होस्ट भी बना सकते हैं, जो Sunshine इंस्टॉल करता है और आपके LAN और Tailscale के लिए Moonlight स्ट्रीमिंग पोर्ट खोलता है।

## गेमिंग टूल्स

_Install > Gaming > Gaming Tools_ से MangoHud, Gamescope, और GameMode एक साथ इंस्टॉल करें। आप इन्हें Steam या किसी अन्य लॉन्चर में किसी गेम के लॉन्च विकल्पों से उपयोग करते हैं:

| लॉन्च विकल्प | यह क्या करता है |
| --- | --- |
| `MANGOHUD=1 %command%` | FPS और फ़्रेम टाइम के साथ एक ओवरले दिखाता है |
| `gamemoderun %command%` | गेम को CPU प्राथमिकता देता है |
| `gamescope -f -- %command%` | गेम को डेस्कटॉप से अलग, अपने छोटे कंपोज़िटर में पूर्ण स्क्रीन चलाता है |

इंस्टॉल करने के बाद लॉग आउट करके वापस लॉग इन करें ताकि GameMode अपने प्राथमिकता बूस्ट लागू कर सके।

## दो GPU वाले लैपटॉप

कुछ गेमिंग लैपटॉप, जैसे ASUS ROG Zephyrus G14, में बिजली बचाने वाला इंटीग्रेटेड GPU और गेम के लिए एक डेडिकेटेड GPU दोनों होते हैं। उन पर, Omarchy मेनू में _Trigger > Hardware_ (`Super + Ctrl + H`) के अंतर्गत एक स्विच होता है:

- _Switch to iGPU_ केवल इंटीग्रेटेड GPU का उपयोग करता है, और डेडिकेटेड GPU को बंद रखता है। यह बैटरी लाइफ़ के लिए है।
- _Switch to dGPU_ हाइब्रिड मोड पर वापस जाता है, जहाँ डेडिकेटेड GPU गेम के लिए उपलब्ध होता है।

केवल वही दिखाया जाता है जिसमें आप नहीं हैं। उसे चुनने पर आपसे पुष्टि करने के लिए कहा जाता है, फिर रीबूट होता है, क्योंकि बदलाव केवल नई शुरुआत पर ही प्रभावी होता है। पहली बार, यह स्विचिंग करने वाला `supergfxctl` टूल भी इंस्टॉल करता है।

टर्मिनल से, `omarchy device gpu hybrid` वही काम करता है। एक GPU वाली मशीन पर, यह एंट्री मेनू में होती ही नहीं है।

## Xbox कंट्रोलर

Xbox कंट्रोलर बस काम करते हैं। एक को USB केबल से लगाएँ, या Bluetooth (`Super + Ctrl + B`) पर पेयर करें।

अगर कोई वायरलेस कंट्रोलर पेयर करने के बाद लगातार फ़्लैश करता रहे, तो अगर वहाँ हो तो _Install > Gaming > Xbox Controllers_ चलाएँ, फिर कंट्रोलर को फ़ॉरगेट करें और उसे फिर से पेयर करें। अन्य Bluetooth डिवाइस को भी फिर से पेयर करना पड़ सकता है।

अगर आपने कोई अन्य कर्नेल इंस्टॉल किया है या Omarchy के कर्नेल को अपडेट से रोके रखा है, तो _Install > Gaming > Xbox Controllers_ वह Bluetooth सपोर्ट जोड़ता है जो केवल [Secure Boot](49-security.md#secure-boot) बंद होने पर काम करता है। साइन्ड ड्राइवर पर स्विच करने के लिए, केवल Omarchy के कर्नेल पर वापस जाएँ, उसे अपडेट होने दें, फिर `omarchy install gaming xbox-controllers` चलाएँ।
