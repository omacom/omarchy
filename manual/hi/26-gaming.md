# गेमिंग

Omarchy सिर्फ़ _उत्पादकता_ के लिए नहीं है, यह मज़े के लिए भी है, और गेमिंग से ज़्यादा मज़ेदार क्या हो सकता है? Omarchy गेमिंग विकल्पों के पूरे समूह के साथ आता है — native और retro खेल के लिए Steam और RetroArch, non-Steam stores के लिए Epic Games Launcher, Battle.net, Lutris, और Heroic, PC streaming के लिए Moonlight, cloud के लिए Xbox Cloud Gaming + NVIDIA GeForce NOW, साथ ही हमेशा लोकप्रिय रहने वाला Minecraft।

Valve के [Proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)) पर किए गए अविश्वसनीय काम की बदौलत, अब Linux पर दसियों हज़ार आधुनिक games खेले जा सकते हैं। अरे, और क्या आपको पता था कि [Steam Deck](https://store.steampowered.com/steamdeck/) असल में Arch चलाता है!

सभी gaming installers Omarchy menu (`Super + Space`) में _Install > Gaming_ के अंदर मिलते हैं। अगर आप कभी किसी एक को हटाना चाहें, तो _Remove > Gaming_ का इस्तेमाल करें। Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, और Heroic केवल x86 machines पर ही उपलब्ध हैं।

जब किसी game पर focus होता है, तो mouse cursor रास्ते से हट जाता है: कुछ सेकंड तक स्थिर रहने के बाद यह छिप जाता है, और mouse हिलाते ही वापस आ जाता है। जब आप controller से खेलते हैं तो यह काम का है।

## Steam

Omarchy menu (`Super + Space`) से _Install > Gaming > Steam_ चुनकर [Steam](https://store.steampowered.com/) install करें।

इसे install करने के बाद, आप `Super + Space` से Steam launch कर पाएँगे।

ध्यान दें कि Steam को शुरू होने में 10-20 सेकंड लग सकते हैं, और यह कोई visual feedback नहीं देगा कि यह load हो रहा है।

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy menu (`Super + Space`) से _Install > Gaming > Epic Games_ चुनकर [Epic Games Launcher](https://launcher.epicgames.com/) install करें। यह Epic का अपना native Linux launcher है, अभी preview में है, और जब किसी Windows game को पहली बार Proton की ज़रूरत पड़ती है तो यह उसे अपने आप setup कर देता है। जो games anti-cheat पर निर्भर करती हैं, जैसे Fortnite, वे अभी Linux पर नहीं चलतीं।

## RetroArch

Omarchy menu (`Super + Space`) से _Install > Gaming > RetroArch_ चुनकर [RetroArch](https://www.retroarch.com/) install करें। यह libretro cores के पूरे set के साथ आता है, ताकि सभी classic systems कवर हो जाएँ।

RetroArch उस बेहतरीन retro look के लिए ख़ूबसूरत CRT Royale shader के साथ पूरी तरह preconfigured आता है। इसका menu एक neon grid के ऊपर pixel-art sunset है, जो आपके current theme के रंगों में बनाया गया है, और एक बार आप अपने ROMs scan कर लें तो हर game के बगल में box art दिखता है। Theme बदलें और अगली बार RetroArch शुरू करने पर menu भी उसी के अनुसार बदल जाएगा।

शुरू करने के लिए:

1. अपनी BIOS files को `~/Games/bios` में और अपने ROMs को `~/Games/roms` में डालें।
2. `Super + Space` से RetroArch launch करें और `retro` टाइप करें।
3. `~/Games/roms` directory को scan करें और आप खेलने के लिए तैयार हैं।

आप _Install > Gaming > RetroArch Game Launcher_ के साथ किसी पसंदीदा game को app launcher में उसकी अपनी entry भी दे सकते हैं, जिससे आप एक core और एक ROM चुन सकते हैं, और `Super + Space` से सीधे game में जा सकते हैं।

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy menu (`Super + Space`) से _Install > Gaming > Xbox Cloud Gaming_ चुनकर Xbox Cloud Gaming web app install करें। यह सेवा के लिए "बस" एक web app है, लेकिन यह जल्दी शुरू होता है और 1080p पर शानदार चलता है।

अगर आपके पास पहले से Xbox Game Pass है, तो यह Fortnite और दूसरे ऐसे titles खेलने का एक ठोस तरीका है जिन्हें आप Linux पर natively नहीं चला सकते।

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy menu (`Super + Space`) से _Install > Gaming > NVIDIA GeForce NOW_ चुनकर cloud-gaming सेवा [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) install करें। उन titles को खेलने का एक और शानदार तरीका जो Linux पर natively उपलब्ध नहीं हैं।

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy menu (`Super + Space`) से _Install > Gaming > Minecraft_ चुनकर Minecraft install करें।

Steam की तरह ही, ध्यान दें कि login करने या शुरू होने के बाद अगली screen आने में थोड़ा समय लग सकता है, और इंतज़ार करते समय आपको कोई feedback नहीं मिलेगा।

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchy menu (`Super + Space`) से _Install > Gaming > Xbox Controllers_ चुनकर Bluetooth Xbox controllers के लिए support install करें। Controllers को Bluetooth (`Super + Ctrl + B`) के ज़रिए pair करें और वे आपके सभी games में काम करेंगे। अगर आप अपने controller को बस USB-C cable से hardwire कर रहे हैं तो आपको इसकी ज़रूरत नहीं है।

## Moonlight (PC से game streaming)

Omarchy menu (`Super + Space`) से _Install > Gaming > Moonlight_ चुनकर [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) install करें, और आप [Sunshine](https://app.lizardbyte.dev/Sunshine/) चलाने वाले Windows PC से games stream कर सकते हैं।

अगर आपकी Omarchy machine और remote gaming PC दोनों hardwired हैं, तो अनुभव locally खेलने से अलग पहचान पाना नामुमकिन है। Resolution को native तक बढ़ाएँ, refresh को 120Hz पर set करें, और bitrate को max कर दें — Linux पर Fortnite जैसे competitive shooters खेलने का यह सबसे अच्छा तरीका है।

आप `omarchy install service sunshine` चलाकर किसी Omarchy machine को host में भी बदल सकते हैं, जो Sunshine install करता है और आपके LAN और Tailscale के लिए Moonlight streaming ports खोल देता है।

## Battle.net

Omarchy menu (`Super + Space`) से _Install > Gaming > Battle.net_ चुनकर [Battle.net](https://eu.shop.battle.net/en-us) install करें। यह आपको Diablo, Starcraft, और World of Warcraft जैसे titles GE-Proton के अंतर्गत चलने वाले standalone install के रूप में देता है — Steam, Lutris, या Heroic की कोई ज़रूरत नहीं।

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Omarchy menu (`Super + Space`) से _Install > Gaming > Lutris_ चुनकर [Lutris](https://lutris.net/) install करें। Lutris EA और Ubisoft Connect जैसे stores से Windows games खेलने का तरीका है जिनके ऊपर अपना installer नहीं है।

Installation थोड़ा अटपटा है और कई बार ऐसा लगता है जैसे कुछ हो ही नहीं रहा — बस धैर्य रखें, यह background में काम कर रहा है।

## Heroic Launcher

Omarchy menu (`Super + Space`) से _Install > Gaming > Heroic Launcher_ चुनकर [Heroic Launcher](https://heroicgameslauncher.com/) install करें। Heroic GOG और Amazon Prime Gaming के games के लिए एक open-source launcher है, और यह आपकी Epic Games library भी चला सकता है।

Lutris की तरह ही, games install करते समय यह धीमा और अटपटा महसूस हो सकता है। इसे समय दें।
