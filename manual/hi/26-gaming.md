# गेमिंग

Omarchy सिर्फ़ _उत्पादकता_ के लिए नहीं है, यह मज़े के लिए भी है, और गेमिंग से ज़्यादा मज़ेदार क्या है? Omarchy गेमिंग विकल्पों के पूरे समूह के साथ आता है — नेटिव और रेट्रो खेल के लिए Steam और RetroArch, गैर-Steam स्टोर के लिए Epic Games Launcher, Battle.net, Lutris, और Heroic, PC स्ट्रीमिंग के लिए Moonlight, क्लाउड के लिए Xbox Cloud Gaming + NVIDIA GeForce NOW, साथ ही सदाबहार Minecraft।

Valve के [Proton संगतता परत](https://en.wikipedia.org/wiki/Proton_(software)) पर अविश्वसनीय काम की बदौलत, अब Linux पर खेलने योग्य दसियों हज़ार आधुनिक गेम हैं। ओह, और क्या आपको पता था कि [Steam Deck](https://store.steampowered.com/steamdeck/) वास्तव में Arch चलाता है!

सभी गेमिंग इंस्टॉलर Omarchy मेनू (`Super + Space`) में _Install > Gaming_ के अंतर्गत रहते हैं। यदि आप कभी किसी को हटाना चाहें, तो _Remove > Gaming_ का उपयोग करें। Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, और Heroic केवल x86 मशीनों पर पेश किए जाते हैं।

## Steam

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Steam_ चुनकर [Steam](https://store.steampowered.com/) इंस्टॉल करें।

इसे इंस्टॉल करने के बाद, आप `Super + Space` से Steam लॉन्च कर पाएँगे।

ध्यान दें कि Steam को शुरू होने में 10-20 सेकंड लग सकते हैं, और यह कोई दृश्य संकेत नहीं देगा कि यह लोड हो रहा है।

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Epic Games_ चुनकर [Epic Games Launcher](https://launcher.epicgames.com/) इंस्टॉल करें। यह Epic का अपना नेटिव Linux लॉन्चर है, अभी भी प्रीव्यू में है, और पहली बार जब किसी Windows गेम को इसकी आवश्यकता होती है तो यह अपने आप Proton सेट अप कर देता है। Fortnite जैसे anti-cheat पर निर्भर गेम अभी तक Linux पर नहीं चलते हैं।

## RetroArch

Omarchy मेनू (`Super + Space`) से _Install > Gaming > RetroArch_ चुनकर [RetroArch](https://www.retroarch.com/) इंस्टॉल करें। यह libretro cores के पूरे सेट के साथ आता है, इसलिए सभी क्लासिक सिस्टम कवर हो जाते हैं।

RetroArch उस परफेक्ट रेट्रो लुक के लिए खूबसूरत CRT Royale shader के साथ पूरी तरह प्रीकॉन्फ़िगर किया हुआ आता है।

शुरू करने के लिए:

1. अपनी BIOS फ़ाइलें `~/Games/bios` में और अपने ROMs `~/Games/roms` में डालें।
2. `Super + Space` से और `retro` टाइप करके RetroArch लॉन्च करें।
3. `~/Games/roms` डायरेक्टरी को स्कैन करें और आप खेलने के लिए तैयार हैं।

आप _Install > Gaming > RetroArch Game Launcher_ के साथ किसी पसंदीदा गेम को ऐप लॉन्चर में उसकी अपनी एंट्री भी दे सकते हैं, जो आपको एक core और एक ROM चुनने देता है, और `Super + Space` से सीधे गेम में कूदने देता है।

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Xbox Cloud Gaming_ चुनकर Xbox Cloud Gaming वेब ऐप इंस्टॉल करें। यह सेवा के लिए "बस" एक वेब ऐप है, लेकिन यह तेज़ी से शुरू होता है और 1080p पर बहुत बढ़िया चलता है।

यदि आपके पास पहले से Xbox Game Pass है, तो यह Fortnite और अन्य ऐसे टाइटल खेलने का एक ठोस तरीका है जिन्हें आप Linux पर नेटिव रूप से नहीं चला सकते।

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy मेनू (`Super + Space`) से _Install > Gaming > NVIDIA GeForce NOW_ चुनकर क्लाउड-गेमिंग सेवा [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) इंस्टॉल करें। ऐसे टाइटल खेलने का एक और बढ़िया तरीका जो Linux पर नेटिव रूप से उपलब्ध नहीं हैं।

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Minecraft_ चुनकर Minecraft इंस्टॉल करें।

Steam की तरह, ध्यान दें कि लॉग इन करने या शुरू होने के बाद अगली स्क्रीन आने में थोड़ी देर लग सकती है, और इंतज़ार करते समय आपको कोई संकेत नहीं मिलेगा।

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Xbox Controllers_ चुनकर Bluetooth Xbox controllers के लिए समर्थन इंस्टॉल करें। Bluetooth (`Super + Ctrl + B`) के माध्यम से controllers को पेयर करें और वे आपके सभी गेम में काम करेंगे। यदि आप अपने controller को बस USB-C केबल से जोड़ रहे हैं तो आपको इसकी आवश्यकता नहीं है।

## Moonlight (PC से गेम स्ट्रीमिंग)

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Moonlight_ चुनकर [Moonlight क्लाइंट](https://github.com/moonlight-stream/moonlight-qt) इंस्टॉल करें, और आप [Sunshine](https://app.lizardbyte.dev/Sunshine/) चलाने वाले Windows PC से गेम स्ट्रीम कर सकते हैं।

यदि आपकी Omarchy मशीन और रिमोट गेमिंग PC दोनों हार्डवायर्ड हैं, तो अनुभव स्थानीय रूप से खेलने से अलग पहचानना मुश्किल है। रिज़ॉल्यूशन को नेटिव तक बढ़ाएँ, रिफ्रेश को 120Hz पर सेट करें, और bitrate को अधिकतम करें — Linux पर Fortnite जैसे प्रतिस्पर्धी शूटर खेलने का यह सबसे अच्छा तरीका है।

आप `omarchy install service sunshine` चलाकर किसी Omarchy मशीन को होस्ट में भी बदल सकते हैं, जो Sunshine इंस्टॉल करता है और आपके LAN और Tailscale के लिए Moonlight स्ट्रीमिंग पोर्ट खोलता है।

## Battle.net

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Battle.net_ चुनकर [Battle.net](https://eu.shop.battle.net/en-us) इंस्टॉल करें। यह आपको Diablo, Starcraft, और World of Warcraft जैसे टाइटल GE-Proton के अंतर्गत चलने वाले एक स्टैंडअलोन इंस्टॉल के रूप में देता है — Steam, Lutris, या Heroic की कोई आवश्यकता नहीं।

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows गेम)

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Lutris_ चुनकर [Lutris](https://lutris.net/) इंस्टॉल करें। Lutris EA और Ubisoft Connect जैसे स्टोर से Windows गेम खेलने का तरीका है जिनके ऊपर अपना इंस्टॉलर नहीं है।

इंस्टॉलेशन थोड़ा झटकेदार है और कई बार ऐसा लगता है जैसे कुछ हो ही नहीं रहा है — बस धैर्य रखें, यह बैकग्राउंड में काम कर रहा है।

## Heroic Launcher

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Heroic Launcher_ चुनकर [Heroic Launcher](https://heroicgameslauncher.com/) इंस्टॉल करें। Heroic GOG और Amazon Prime Gaming के गेम के लिए एक ओपन-सोर्स लॉन्चर है, और यह आपकी Epic Games लाइब्रेरी भी चला सकता है।

Lutris की तरह, गेम इंस्टॉल करते समय यह धीमा और झटकेदार महसूस हो सकता है। इसे समय दें।
