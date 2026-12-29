# गेमिंग

Omarchy सिर्फ़ _pRoDUcTiVItY_ के लिए नहीं है, यह मज़े के लिए भी है, और गेमिंग से ज़्यादा मज़ेदार क्या है? Omarchy गेमिंग विकल्पों के पूरे सूट के साथ आता है — नेटिव और रेट्रो खेल के लिए Steam और RetroArch, non-Steam स्टोर के लिए Epic Games Launcher, Battle.net, Lutris और Heroic, PC स्ट्रीमिंग के लिए Moonlight, क्लाउड के लिए Xbox Cloud Gaming + NVIDIA GeForce NOW, साथ में सदाबहार Minecraft।

Valve के [proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)) पर अविश्वसनीय काम की बदौलत, अब Linux पर दसियों हज़ार आधुनिक गेम खेले जा सकते हैं। अरे, और क्या आप जानते थे कि [Steam Deck](https://store.steampowered.com/steamdeck/) असल में Arch चलाता है!

सभी गेमिंग इंस्टॉलर Omarchy मेनू (`Super + Space`) में _Install > Gaming_ के तहत मिलते हैं। अगर आप कभी किसी को हटाना चाहें, तो _Remove > Gaming_ का उपयोग करें। Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris और Heroic केवल x86 मशीनों पर पेश किए जाते हैं।

जब किसी गेम पर फ़ोकस होता है, तो mouse कर्सर रास्ते से हट जाता है: कुछ सेकंड तक स्थिर बैठे रहने के बाद यह छिप जाता है, और mouse हिलाते ही वापस आ जाता है। कंट्रोलर से खेलते समय यह काम का है।

## Steam

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Steam_ चुनकर [Steam](https://store.steampowered.com/) इंस्टॉल करें।

इसे इंस्टॉल करने के बाद, आप `Super + Space` से Steam लॉन्च कर पाएँगे।

ध्यान दें कि Steam को शुरू होने में 10-20 सेकंड लग सकते हैं, और यह लोड हो रहा है इसका कोई विज़ुअल फ़ीडबैक नहीं मिलेगा।

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Epic Games_ चुनकर [Epic Games Launcher](https://launcher.epicgames.com/) इंस्टॉल करें।

### Fortnite

Fortnite, Secure Boot सेट अप किए हुए Intel और AMD PC पर Epic के Linux beta में Omarchy पर चलता है:

1. [Secure Boot](48-security.md#secure-boot) सेट अप करें।
2. Epic Games Launcher इंस्टॉल करें, साइन इन करें, और Fortnite इंस्टॉल करें।
3. Fortnite शुरू करें और Easy Anti-Cheat के किसी भी प्रॉम्प्ट का पालन करें।

Linux beta में अभी टूर्नामेंट उपलब्ध नहीं हैं। [Epic's Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) देखें।

## RetroArch

Omarchy मेनू (`Super + Space`) से _Install > Gaming > RetroArch_ चुनकर [RetroArch](https://www.retroarch.com/) इंस्टॉल करें। यह libretro cores के पूरे सेट के साथ आता है, इसलिए सभी क्लासिक सिस्टम कवर हैं।

RetroArch उस परफ़ेक्ट रेट्रो लुक के लिए खूबसूरत CRT Royale shader के साथ पूरी तरह प्रीकॉन्फ़िगर किया हुआ आता है। इसका मेनू neon ग्रिड के ऊपर एक pixel-art सूर्यास्त है, जो आपकी वर्तमान थीम के रंगों में बनाया गया है, और आपके ROMs स्कैन करने के बाद प्रत्येक गेम के बगल में box art दिखता है। थीम बदलें और अगली बार RetroArch शुरू करने पर मेनू उसी के अनुसार बदल जाएगा।

शुरू करने के लिए:

1. अपनी BIOS फ़ाइलें `~/Games/bios` में और अपने ROMs `~/Games/roms` में डालें।
2. `Super + Space` के साथ RetroArch लॉन्च करें और `retro` टाइप करें।
3. `~/Games/roms` डायरेक्टरी स्कैन करें और आप खेलने के लिए तैयार हैं।

आप _Install > Gaming > RetroArch Game Launcher_ के साथ किसी पसंदीदा गेम को ऐप लॉन्चर में उसकी अपनी एंट्री भी दे सकते हैं, जिससे आप एक core और एक ROM चुन सकते हैं, और `Super + Space` से सीधे गेम में जा सकते हैं।

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Xbox Cloud Gaming_ चुनकर Xbox Cloud Gaming web ऐप इंस्टॉल करें। यह सेवा के लिए "बस" एक web ऐप है, लेकिन यह तेज़ी से शुरू होता है और 1080p पर बहुत बढ़िया चलता है।

जहाँ यह सेवा उपलब्ध है, वहाँ Fortnite एक Microsoft खाते के साथ मुफ़्त में स्ट्रीम होता है, और cloud play वाले Game Pass प्लान बाकी कैटलॉग खोल देते हैं।

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy मेनू (`Super + Space`) से _Install > Gaming > NVIDIA GeForce NOW_ चुनकर cloud-गेमिंग सेवा [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) इंस्टॉल करें। उन टाइटल को खेलने का एक और बढ़िया तरीका जो Linux पर नेटिव रूप से उपलब्ध नहीं हैं।

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Minecraft_ चुनकर Minecraft इंस्टॉल करें।

Steam की तरह, ध्यान दें कि लॉग इन करने या शुरू होने के बाद अगली स्क्रीन आने में कुछ समय लग सकता है, और इंतज़ार करते समय आपको कोई फ़ीडबैक नहीं मिलेगा।

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox कंट्रोलर

Xbox कंट्रोलर बस काम करते हैं। एक को USB केबल से लगाएँ, या Bluetooth (`Super + Ctrl + B`) पर पेयर करें।

अगर पेयर करने के बाद कोई wireless कंट्रोलर लगातार फ़्लैश करता रहे, तो अगर वहाँ हो तो Omarchy मेनू (`Super + Space`) से _Install > Gaming > Xbox Controllers_ चलाएँ, फिर कंट्रोलर को भूल जाएँ और उसे फिर से पेयर करें। अन्य Bluetooth डिवाइस को भी फिर से पेयर करने की ज़रूरत पड़ सकती है।

अगर आपने कोई दूसरा kernel इंस्टॉल किया है या Omarchy के kernel को अपडेट से रोके रखा है, तो _Install > Gaming > Xbox Controllers_ Secure Boot बंद होने पर उपयोग के लिए Bluetooth सपोर्ट जोड़ता है। signed ड्राइवर पर स्विच करने के लिए, केवल Omarchy के kernel पर वापस जाएँ, उसे अपडेट होने दें, फिर `omarchy install gaming xbox-controllers` चलाएँ।

## गेमिंग टूल्स

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Gaming Tools_ चुनकर MangoHud, Gamescope और GameMode एक साथ इंस्टॉल करें। उन्हें Steam या किसी अन्य लॉन्चर में किसी गेम के launch options से उपयोग करें: `MANGOHUD=1 %command%` FPS और frame times के साथ एक ओवरले दिखाता है, `gamemoderun %command%` गेम को CPU प्राथमिकता देता है, और `gamescope -f -- %command%` उसे उसके अपने micro-compositor में चलाता है। इंस्टॉल करने के बाद लॉग आउट करके वापस लॉग इन करें ताकि GameMode अपने priority boosts लागू कर सके।

## Moonlight (PC से गेम स्ट्रीमिंग)

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Moonlight_ चुनकर [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) इंस्टॉल करें, और आप [Sunshine](https://app.lizardbyte.dev/Sunshine/) चलाने वाले Windows PC से गेम स्ट्रीम कर सकते हैं।

अगर दोनों मशीनें wired हैं, तो स्ट्रीम लोकल जैसी लगती है। नेटिव resolution, 120Hz और अधिकतम bitrate सेट करें, और आप अपने Omarchy डेस्कटॉप से Valorant या Call of Duty जैसे केवल Windows वाले गेम खेल सकते हैं।

आप `omarchy install service sunshine` चलाकर किसी Omarchy मशीन को होस्ट भी बना सकते हैं, जो Sunshine इंस्टॉल करता है और आपके LAN और Tailscale के लिए Moonlight स्ट्रीमिंग पोर्ट खोलता है।

## Battle.net

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Battle.net_ चुनकर [Battle.net](https://eu.shop.battle.net/en-us) इंस्टॉल करें। यह आपको Diablo, Starcraft और World of Warcraft जैसे टाइटल GE-Proton के तहत चलने वाले एक standalone इंस्टॉल के रूप में देता है — Steam, Lutris या Heroic की ज़रूरत नहीं।

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows गेम)

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Lutris_ चुनकर [Lutris](https://lutris.net/) इंस्टॉल करें। Lutris EA और Ubisoft Connect जैसे स्टोर से Windows गेम खेलने का तरीका है जिनके ऊपर अपना इंस्टॉलर नहीं है।

इंस्टॉलेशन थोड़ा जर्जर है और कई बार ऐसा लगता है जैसे कुछ हो ही नहीं रहा — बस धैर्य रखें, यह बैकग्राउंड में काम कर रहा है।

## Heroic Launcher

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Heroic Launcher_ चुनकर [Heroic Launcher](https://heroicgameslauncher.com/) इंस्टॉल करें। Heroic GOG और Amazon Prime Gaming के गेम के लिए एक open-source लॉन्चर है, और यह आपकी Epic Games लाइब्रेरी भी चला सकता है।

Lutris की तरह, गेम इंस्टॉल करते समय यह धीमा और जर्जर महसूस हो सकता है। इसे समय दें।
