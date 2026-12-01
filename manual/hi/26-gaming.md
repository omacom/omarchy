# गेमिंग

Omarchy सिर्फ़ _pRoDUcTiVItY_ के लिए नहीं है, यह मज़े के लिए भी है, और गेमिंग से ज़्यादा मज़ेदार क्या है? Omarchy गेमिंग विकल्पों के पूरे सूट के साथ आता है — native और retro खेल के लिए Steam और RetroArch, non-Steam स्टोर्स के लिए Epic Games Launcher, Battle.net, Lutris, और Heroic, PC स्ट्रीमिंग के लिए Moonlight, cloud के लिए Xbox Cloud Gaming + NVIDIA GeForce NOW, और साथ ही सदाबहार Minecraft।

Valve के [Proton संगतता परत](https://en.wikipedia.org/wiki/Proton_(software)) पर किए गए अविश्वसनीय काम की बदौलत, अब Linux पर दसियों हज़ार आधुनिक गेम खेले जा सकते हैं। और, क्या आपको पता था कि [Steam Deck](https://store.steampowered.com/steamdeck/) वास्तव में Arch चलाता है!

सभी गेमिंग इंस्टॉलर Omarchy मेनू (`Super + Space`) में _Install > Gaming_ के अंतर्गत मिलते हैं। यदि आप कभी किसी को हटाना चाहें, तो _Remove > Gaming_ का उपयोग करें। Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, और Heroic केवल x86 मशीनों पर उपलब्ध हैं।

## Steam

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Steam_ चुनकर [Steam](https://store.steampowered.com/) इंस्टॉल करें।

इसे इंस्टॉल करने के बाद, आप `Super + Space` से Steam लॉन्च कर पाएँगे।

ध्यान दें कि Steam को शुरू होने में 10-20 सेकंड लग सकते हैं, और यह लोड हो रहा है, इसका कोई दृश्य संकेत नहीं मिलेगा।

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Epic Games_ चुनकर [Epic Games Launcher](https://launcher.epicgames.com/) इंस्टॉल करें। यह Epic का अपना native Linux लॉन्चर है, अभी भी preview में है, और जब किसी Windows गेम को पहली बार इसकी ज़रूरत पड़ती है, तो यह अपने आप Proton सेट अप कर देता है। Fortnite जैसे anti-cheat पर निर्भर गेम अभी Linux पर नहीं चलते।

## RetroArch

Omarchy मेनू (`Super + Space`) से _Install > Gaming > RetroArch_ चुनकर [RetroArch](https://www.retroarch.com/) इंस्टॉल करें। यह libretro cores के पूरे सेट के साथ आता है, इसलिए सभी classic सिस्टम कवर हो जाते हैं।

RetroArch उस परफेक्ट retro लुक के लिए सुंदर CRT Royale shader के साथ पूरी तरह पहले से कॉन्फ़िगर किया हुआ आता है।

शुरू करने के लिए:

1. अपनी BIOS फ़ाइलें `~/Games/bios` में और अपने ROMs `~/Games/roms` में डालें।
2. `Super + Space` से RetroArch लॉन्च करें और `retro` टाइप करें।
3. `~/Games/roms` डायरेक्टरी को स्कैन करें और आप खेलने के लिए तैयार हैं।

आप _Install > Gaming > RetroArch Game Launcher_ के साथ किसी पसंदीदा गेम को app launcher में उसकी अपनी एंट्री भी दे सकते हैं, जिससे आप एक core और एक ROM चुन सकते हैं, और `Super + Space` से सीधे गेम में जा सकते हैं।

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Xbox Cloud Gaming_ चुनकर Xbox Cloud Gaming web app इंस्टॉल करें। यह सेवा के लिए "बस" एक web app है, लेकिन यह तेज़ी से शुरू होता है और 1080p पर बढ़िया चलता है।

यदि आपके पास पहले से Xbox Game Pass है, तो यह Fortnite और अन्य ऐसे टाइटल खेलने का ठोस तरीका है जिन्हें आप Linux पर native रूप से नहीं चला सकते।

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy मेनू (`Super + Space`) से _Install > Gaming > NVIDIA GeForce NOW_ चुनकर cloud-gaming सेवा [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) इंस्टॉल करें। उन टाइटल को खेलने का एक और बढ़िया तरीका जो Linux पर native रूप से उपलब्ध नहीं हैं।

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Minecraft_ चुनकर Minecraft इंस्टॉल करें।

Steam की तरह, ध्यान दें कि लॉग इन करने या शुरू करने के बाद अगली स्क्रीन आने में कुछ समय लग सकता है, और इंतज़ार करते समय आपको कोई संकेत नहीं मिलेगा।

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Xbox Controllers_ चुनकर Bluetooth Xbox controllers के लिए समर्थन इंस्टॉल करें। Bluetooth (`Super + Ctrl + B`) के ज़रिए controllers को पेयर करें और वे आपके सभी गेम्स में काम करेंगे। यदि आप अपने controller को USB-C केबल से सीधे जोड़ रहे हैं, तो आपको इसकी ज़रूरत नहीं है।

## Moonlight (PC से गेम स्ट्रीमिंग)

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Moonlight_ चुनकर [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) इंस्टॉल करें, और आप [Sunshine](https://app.lizardbyte.dev/Sunshine/) चला रहे Windows PC से गेम स्ट्रीम कर सकते हैं।

यदि आपकी Omarchy मशीन और remote gaming PC दोनों hardwired हैं, तो अनुभव स्थानीय रूप से खेलने से अलग पहचानना मुश्किल है। resolution को native तक बढ़ाएँ, refresh को 120Hz पर सेट करें, और bitrate को अधिकतम करें — Linux पर Fortnite जैसे competitive shooters खेलने का यह सबसे अच्छा तरीका है।

आप `omarchy install service sunshine` चलाकर किसी Omarchy मशीन को host में भी बदल सकते हैं, जो Sunshine इंस्टॉल करता है और आपके LAN और Tailscale के लिए Moonlight स्ट्रीमिंग पोर्ट खोलता है।

## Battle.net

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Battle.net_ चुनकर [Battle.net](https://eu.shop.battle.net/en-us) इंस्टॉल करें। इससे आपको Diablo, Starcraft, और World of Warcraft जैसे टाइटल GE-Proton के अंतर्गत चलने वाले standalone इंस्टॉल के रूप में मिलते हैं — Steam, Lutris, या Heroic की कोई ज़रूरत नहीं।

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows गेम)

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Lutris_ चुनकर [Lutris](https://lutris.net/) इंस्टॉल करें। Lutris EA और Ubisoft Connect जैसे उन स्टोर्स से Windows गेम खेलने का तरीका है जिनका ऊपर अपना कोई इंस्टॉलर नहीं है।

इंस्टॉलेशन थोड़ा अटपटा है और कई बार लगता है कि कुछ हो ही नहीं रहा है — बस धैर्य रखें, यह background में काम कर रहा है।

## Heroic Launcher

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Heroic Launcher_ चुनकर [Heroic Launcher](https://heroicgameslauncher.com/) इंस्टॉल करें। Heroic GOG और Amazon Prime Gaming के गेम्स के लिए एक open-source लॉन्चर है, और यह आपकी Epic Games लाइब्रेरी भी चला सकता है।

Lutris की तरह, गेम इंस्टॉल करते समय यह धीमा और अटपटा लग सकता है। इसे समय दें।
