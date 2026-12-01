# गेमिंग

Omarchy सिर्फ़ _pRoDUcTiVItY_ के लिए नहीं है, यह मज़े के लिए भी है, और गेमिंग से ज़्यादा मज़ेदार क्या है? Omarchy गेमिंग विकल्पों के पूरे समूह के साथ आता है — native और retro खेल के लिए Steam और RetroArch, non-Steam स्टोरों के लिए Epic Games Launcher, Battle.net, Lutris, और Heroic, PC streaming के लिए Moonlight, cloud के लिए Xbox Cloud Gaming + NVIDIA GeForce NOW, और साथ ही सदाबहार Minecraft।

Valve के [Proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)) पर किए गए अविश्वसनीय काम की बदौलत, अब Linux पर दसियों हज़ार खेले जा सकने वाले आधुनिक गेम उपलब्ध हैं। ओह, और क्या आप जानते थे कि [Steam Deck](https://store.steampowered.com/steamdeck/) वास्तव में Arch पर चलता है!

सभी गेमिंग इंस्टॉलर Omarchy मेनू (`Super + Space`) में _इंस्टॉल > गेमिंग_ के अंतर्गत मिलते हैं। यदि आप कभी किसी एक को हटाना चाहें, तो _हटाएँ > गेमिंग_ का उपयोग करें। Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, और Heroic केवल x86 मशीनों पर ही उपलब्ध कराए जाते हैं।

## Steam

Omarchy मेनू (`Super + Space`) से _इंस्टॉल > गेमिंग > Steam_ चुनकर [Steam](https://store.steampowered.com/) इंस्टॉल करें।

इसे इंस्टॉल करने के बाद, आप `Super + Space` से Steam लॉन्च कर सकेंगे।

ध्यान दें कि Steam को शुरू होने में 10-20 सेकंड लग सकते हैं, और यह कोई दृश्य संकेत नहीं देगा कि यह लोड हो रहा है।

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy मेनू (`Super + Space`) से _इंस्टॉल > गेमिंग > Epic Games Launcher_ चुनकर [Epic Games Launcher](https://launcher.epicgames.com/) इंस्टॉल करें। यह Epic का अपना native Linux लॉन्चर है, अभी भी preview में है, और पहली बार किसी Windows गेम को Proton की ज़रूरत पड़ने पर यह उसे अपने आप सेट अप कर देता है। Fortnite जैसे anti-cheat पर निर्भर गेम अभी Linux पर नहीं चलते।

## RetroArch

Omarchy मेनू (`Super + Space`) से _इंस्टॉल > गेमिंग > RetroArch_ चुनकर [RetroArch](https://www.retroarch.com/) इंस्टॉल करें। यह libretro cores के पूरे सेट के साथ आता है, इसलिए सभी classic सिस्टम कवर हो जाते हैं।

RetroArch उस परिपूर्ण retro लुक के लिए सुंदर CRT Royale shader के साथ पूरी तरह preconfigured आता है।

शुरू करने के लिए:

1. अपनी BIOS फ़ाइलें `~/Games/bios` में और अपने ROMs `~/Games/roms` में डालें।
2. `Super + Space` के साथ RetroArch लॉन्च करें और `retro` टाइप करें।
3. `~/Games/roms` डायरेक्टरी को स्कैन करें और आप खेलने के लिए तैयार हैं।

आप _इंस्टॉल > गेमिंग > RetroArch Game Launcher_ के साथ किसी पसंदीदा गेम को app launcher में उसकी अपनी प्रविष्टि भी दे सकते हैं, जिससे आप एक core और एक ROM चुन सकते हैं, और `Super + Space` से सीधे गेम में जा सकते हैं।

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy मेनू (`Super + Space`) से _इंस्टॉल > गेमिंग > Xbox Cloud Gaming_ चुनकर Xbox Cloud Gaming web app इंस्टॉल करें। यह सेवा के लिए "बस" एक web app है, लेकिन यह जल्दी शुरू होता है और 1080p पर शानदार चलता है।

यदि आपके पास पहले से Xbox Game Pass है, तो यह Fortnite और अन्य ऐसे टाइटल खेलने का एक मज़बूत तरीका है जिन्हें आप Linux पर native रूप से नहीं चला सकते।

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy मेनू (`Super + Space`) से _इंस्टॉल > गेमिंग > NVIDIA GeForce NOW_ चुनकर cloud-gaming सेवा [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) इंस्टॉल करें। उन टाइटलों को खेलने का एक और शानदार तरीका जो Linux पर native रूप से उपलब्ध नहीं हैं।

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy मेनू (`Super + Space`) से _इंस्टॉल > गेमिंग > Minecraft_ चुनकर Minecraft इंस्टॉल करें।

Steam की तरह, ध्यान दें कि लॉग इन करने या शुरू होने के बाद अगली स्क्रीन आने में कुछ समय लग सकता है, और इंतज़ार करते समय आपको कोई संकेत नहीं मिलेगा।

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchy मेनू (`Super + Space`) से _इंस्टॉल > गेमिंग > Xbox Controllers_ चुनकर Bluetooth Xbox controllers के लिए समर्थन इंस्टॉल करें। Bluetooth (`Super + Ctrl + B`) के ज़रिए controllers को pair करें और वे आपके सभी गेमों में काम करेंगे। यदि आप बस अपने controller को USB-C केबल से सीधे जोड़ रहे हैं तो आपको इसकी ज़रूरत नहीं है।

## Moonlight (PC से गेम streaming)

Omarchy मेनू (`Super + Space`) से _इंस्टॉल > गेमिंग > Moonlight_ चुनकर [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) इंस्टॉल करें, और आप [Sunshine](https://app.lizardbyte.dev/Sunshine/) चलाने वाले Windows PC से गेम stream कर सकते हैं।

यदि आपकी Omarchy मशीन और remote गेमिंग PC दोनों ही केबल से जुड़े हैं, तो अनुभव स्थानीय रूप से खेलने से अलग पहचानना मुश्किल होगा। resolution को native तक बढ़ाएँ, refresh को 120Hz पर सेट करें, और bitrate को अधिकतम करें — Linux पर Fortnite जैसे प्रतिस्पर्धी shooters खेलने का यह सबसे अच्छा तरीका है।

आप `omarchy install service sunshine` चलाकर किसी Omarchy मशीन को host भी बना सकते हैं, जो Sunshine इंस्टॉल करता है और आपके LAN और Tailscale के लिए Moonlight streaming ports खोलता है।

## Battle.net

Omarchy मेनू (`Super + Space`) से _इंस्टॉल > गेमिंग > Battle.net_ चुनकर [Battle.net](https://eu.shop.battle.net/en-us) इंस्टॉल करें। यह आपको Diablo, Starcraft, और World of Warcraft जैसे टाइटल GE-Proton के अंतर्गत चलने वाले standalone इंस्टॉल के रूप में देता है — Steam, Lutris, या Heroic की कोई ज़रूरत नहीं।

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows गेम)

Omarchy मेनू (`Super + Space`) से _इंस्टॉल > गेमिंग > Lutris_ चुनकर [Lutris](https://lutris.net/) इंस्टॉल करें। Lutris EA और Ubisoft Connect जैसे उन स्टोरों से Windows गेम खेलने का तरीका है जिनके ऊपर अपना कोई इंस्टॉलर नहीं है।

इंस्टॉलेशन थोड़ा अटपटा है और कई बार ऐसा लगता है जैसे कुछ हो ही नहीं रहा — बस धैर्य रखें, यह पृष्ठभूमि में काम कर रहा है।

## Heroic Launcher

Omarchy मेनू (`Super + Space`) से _इंस्टॉल > गेमिंग > Heroic Launcher_ चुनकर [Heroic Launcher](https://heroicgameslauncher.com/) इंस्टॉल करें। Heroic GOG और Amazon Prime Gaming के गेमों के लिए एक open-source लॉन्चर है, और यह आपकी Epic Games लाइब्रेरी भी चला सकता है।

Lutris की तरह, गेम इंस्टॉल करते समय यह धीमा और अटपटा महसूस हो सकता है। इसे समय दें।
