# गेमिंग

Omarchy सिर्फ़ _pRoDUcTiVItY_ के लिए नहीं है, यह मज़े के लिए भी है, और गेमिंग से ज़्यादा मज़ेदार क्या है? Omarchy गेमिंग विकल्पों के पूरे समूह के साथ आता है — नेटिव और रेट्रो खेल के लिए Steam और RetroArch, गैर-Steam स्टोर्स के लिए Epic Games Launcher, Battle.net, Lutris, और Heroic, PC स्ट्रीमिंग के लिए Moonlight, क्लाउड के लिए Xbox Cloud Gaming + NVIDIA GeForce NOW, और साथ ही हमेशा हरा रहने वाला Minecraft।

Valve के [Proton कंपैटिबिलिटी लेयर](https://en.wikipedia.org/wiki/Proton_(software)) पर अविश्वसनीय काम की बदौलत, अब Linux पर दसियों हज़ार आधुनिक गेम खेले जा सकते हैं। ओह, और क्या आप जानते थे कि [Steam Deck](https://store.steampowered.com/steamdeck/) वास्तव में Arch पर चलता है!

सभी गेमिंग इंस्टॉलर Omarchy मेनू (`Super + Space`) में _Install > Gaming_ के अंतर्गत रहते हैं। यदि आप कभी किसी को हटाना चाहते हैं, तो _Remove > Gaming_ का उपयोग करें। Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, और Heroic केवल x86 मशीनों पर पेश किए जाते हैं।

जब किसी गेम पर फ़ोकस होता है, तो माउस कर्सर रास्ते से हट जाता है: यह कुछ सेकंड तक स्थिर रहने के बाद छिप जाता है, और जब आप माउस हिलाते हैं तो वापस आ जाता है। कंट्रोलर के साथ खेलते समय यह सुविधाजनक है।

## Steam

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Steam_ चुनकर [Steam](https://store.steampowered.com/) इंस्टॉल करें।

इसे इंस्टॉल करने के बाद, आप `Super + Space` के साथ Steam लॉन्च कर पाएंगे।

ध्यान दें कि Steam को शुरू होने में 10-20 सेकंड लग सकते हैं, और यह कोई दृश्य फ़ीडबैक नहीं देगा कि यह लोड हो रहा है।

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Epic Games_ चुनकर [Epic Games Launcher](https://launcher.epicgames.com/) इंस्टॉल करें।

### Fortnite

Fortnite Omarchy पर Epic के Linux बीटा में चलता है, Secure Boot सेट अप किए हुए Intel और AMD PC पर:

1. [Secure Boot](48-security.md#secure-boot) सेट अप करें।
2. Epic Games Launcher इंस्टॉल करें, साइन इन करें, और Fortnite इंस्टॉल करें।
3. Fortnite शुरू करें और किसी भी Easy Anti-Cheat प्रॉम्प्ट का पालन करें।

टूर्नामेंट Linux बीटा में अभी उपलब्ध नहीं हैं। [Epic का Linux बीटा FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) देखें।

## RetroArch

Omarchy मेनू (`Super + Space`) से _Install > Gaming > RetroArch_ चुनकर [RetroArch](https://www.retroarch.com/) इंस्टॉल करें। यह libretro cores के पूरे सेट के साथ आता है, इसलिए सभी क्लासिक सिस्टम कवर हो जाते हैं।

RetroArch उस परफ़ेक्ट रेट्रो लुक के लिए खूबसूरत CRT Royale shader के साथ पूरी तरह प्रीकॉन्फ़िगर किया हुआ आता है। इसका मेनू नियॉन ग्रिड पर एक पिक्सेल-आर्ट सूर्यास्त है, आपके वर्तमान थीम के रंगों में बनाया गया, और एक बार जब आप अपने ROMs स्कैन कर लेते हैं तो हर गेम के बगल में बॉक्स आर्ट दिखता है। थीम बदलें और अगली बार जब आप RetroArch शुरू करेंगे तो मेनू उसके अनुसार बदल जाएगा।

शुरू करने के लिए:

1. अपनी BIOS फ़ाइलें `~/Games/bios` में और अपने ROMs `~/Games/roms` में डालें।
2. `Super + Space` के साथ RetroArch लॉन्च करें और `retro` टाइप करें।
3. `~/Games/roms` डायरेक्टरी स्कैन करें और आप खेलने के लिए तैयार हैं।

आप _Install > Gaming > RetroArch Game Launcher_ के साथ किसी पसंदीदा गेम को ऐप लॉन्चर में उसकी अपनी एंट्री भी दे सकते हैं, जो आपको एक core और एक ROM चुनने देता है, और `Super + Space` से सीधे गेम में ले जाता है।

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Xbox Cloud Gaming_ चुनकर Xbox Cloud Gaming वेब ऐप इंस्टॉल करें। यह सेवा के लिए ‘सिर्फ़’ एक वेब ऐप है, लेकिन यह जल्दी शुरू होता है और 1080p पर बढ़िया चलता है।

जहाँ सेवा उपलब्ध है, वहाँ Fortnite एक Microsoft खाते के साथ मुफ़्त में स्ट्रीम होता है, और cloud play वाले Game Pass प्लान बाकी कैटलॉग को खोल देते हैं।

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy मेनू (`Super + Space`) से _Install > Gaming > NVIDIA GeForce NOW_ चुनकर क्लाउड-गेमिंग सेवा [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) इंस्टॉल करें। उन टाइटल को खेलने का एक और बढ़िया तरीका जो Linux पर नेटिव रूप से उपलब्ध नहीं हैं।

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Minecraft_ चुनकर Minecraft इंस्टॉल करें।

Steam की तरह, ध्यान दें कि लॉग इन करने या शुरू करने के बाद अगली स्क्रीन दिखने में कुछ समय लग सकता है, और इंतज़ार करते समय आपको कोई फ़ीडबैक नहीं मिलेगा।

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox कंट्रोलर

Xbox कंट्रोलर बस काम करते हैं। एक को USB केबल से जोड़ें, या इसे Bluetooth (`Super + Ctrl + B`) पर पेयर करें।

यदि पेयरिंग के बाद कोई वायरलेस कंट्रोलर लगातार चमकता रहता है, तो Omarchy मेनू (`Super + Space`) से _Install > Gaming > Xbox Controllers_ चलाएँ यदि वह वहाँ मौजूद है, फिर कंट्रोलर को भूल जाएँ और इसे फिर से पेयर करें। अन्य Bluetooth डिवाइस को भी फिर से पेयर करना पड़ सकता है।

यदि आपने कोई अन्य kernel इंस्टॉल किया है या Omarchy के kernel को अपडेट से रोक रखा है, तो _Install > Gaming > Xbox Controllers_ Secure Boot बंद होने पर उपयोग के लिए Bluetooth सपोर्ट जोड़ता है। साइन्ड ड्राइवर पर स्विच करने के लिए, केवल Omarchy के kernel पर वापस जाएँ, उसे अपडेट होने दें, फिर `omarchy install gaming xbox-controllers` चलाएँ।

## Moonlight (PC से गेम स्ट्रीमिंग)

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Moonlight_ चुनकर [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) इंस्टॉल करें, और आप [Sunshine](https://app.lizardbyte.dev/Sunshine/) चलाने वाले Windows PC से गेम स्ट्रीम कर सकते हैं।

यदि दोनों मशीनें वायर्ड हैं, तो स्ट्रीम लोकल जैसा महसूस होता है। नेटिव रेज़ोल्यूशन, 120Hz, और अधिकतम bitrate सेट करें, और आप अपने Omarchy डेस्कटॉप से Valorant या Call of Duty जैसे केवल Windows वाले गेम खेल सकते हैं।

आप `omarchy install service sunshine` चलाकर किसी Omarchy मशीन को होस्ट भी बना सकते हैं, जो Sunshine इंस्टॉल करता है और आपके LAN और Tailscale के लिए Moonlight स्ट्रीमिंग पोर्ट खोलता है।

## Battle.net

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Battle.net_ चुनकर [Battle.net](https://eu.shop.battle.net/en-us) इंस्टॉल करें। यह आपको Diablo, Starcraft, और World of Warcraft जैसे टाइटल GE-Proton के तहत चलने वाले स्टैंडअलोन इंस्टॉल के रूप में देता है — Steam, Lutris, या Heroic की कोई ज़रूरत नहीं है।

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows गेम)

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Lutris_ चुनकर [Lutris](https://lutris.net/) इंस्टॉल करें। Lutris उन EA और Ubisoft Connect जैसे स्टोर्स से Windows गेम खेलने का तरीका है जिनके पास ऊपर अपना इंस्टॉलर नहीं है।

इंस्टॉलेशन थोड़ा अटपटा है और कई बार ऐसा लगता है जैसे कुछ हो ही नहीं रहा है — बस धैर्य रखें, यह पृष्ठभूमि में काम कर रहा है।

## Heroic Launcher

Omarchy मेनू (`Super + Space`) से _Install > Gaming > Heroic Launcher_ चुनकर [Heroic Launcher](https://heroicgameslauncher.com/) इंस्टॉल करें। Heroic GOG और Amazon Prime Gaming के गेम के लिए एक ओपन-सोर्स लॉन्चर है, और यह आपकी Epic Games लाइब्रेरी भी चला सकता है।

Lutris की तरह, गेम इंस्टॉल करते समय यह धीमा और अटपटा महसूस हो सकता है। इसे समय दें।
