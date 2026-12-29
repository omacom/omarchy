# समस्या निवारण

### मैंने एक update से अपना system तोड़ दिया!

सबसे पहले अपने system को अपने हाल के update से पहले वाले version पर [rollback करें](47-system-snapshots.md)। अगर वह काम न करे, तो Discord में #omarchy-help पर अपनी समस्या के साथ साझा करने के लिए `omarchy-debug` का उपयोग करें। और अगर वह सब भी विफल हो जाए, तो आप `omarchy-reinstall` का उपयोग करके defaults configs और packages को फिर से install कर सकते हैं।

### मेरे display पर कुछ apps इतने बड़े क्यों हैं?

Omarchy GTK और X11 apps के लिए 2x high-resolution display मानकर चलता है, इसलिए यह `GDK_SCALE` को 2 पर set करता है, जब तक आप display panel (`Super + Ctrl + D`) में कोई scale न चुन लें। अगर आप 1x display पर हैं और GTK या X11 apps बहुत बड़े आकार में दिखते हैं, तो display panel में उसके लिए 1x चुनें, या `~/.config/hypr/monitors.lua` में `hl.env("GDK_SCALE", "1")` जोड़ें (और फिर जो भी app ज़रूरत से बड़ा है उसे restart करें)। [monitors पर manual](33-monitors.md) देखें।

Spotify के लिए, आप UI को छोटा करने के लिए `Ctrl + Minus` का उपयोग कर सकते हैं (और उसे बड़ा करने के लिए `Ctrl + Plus` का)।

### मेरे सभी Super key binds ने काम करना क्यों बंद कर दिया?

कुछ ASUS ROG और TUF laptops पर, `Fn + Super` एक आसानी से नज़रअंदाज़ हो जाने वाला chord है जो एक firmware Windows-key lock को toggle करता है (यह gaming के लिए बनाया गया है ताकि आप गलती से game से बाहर न निकलें)। screen पर कुछ भी आपको नहीं बताता कि ऐसा हुआ है। जब lock चालू होता है, तो Super कुछ भी emit नहीं करता — इसलिए Super का उपयोग करने वाला हर Omarchy bind बस काम करना बंद कर देता है, और ऐसा लगता है कि Hyprland टूट गया है।

`~/.config/hypr/` में गहराई से जाने से पहले एक बार `Fn + Super` दबाएँ, और अगर उससे Super वापस न आए, तो उसे फिर से दबाएँ ताकि lock चालू न रह जाए। यह Fn-lock नहीं है, जो केवल यह बदलता है कि F-key row क्या करती है।

### मेरा Wi-Fi, Bluetooth, audio, या trackpad बस काम करना बंद कर दिया

reboot करने से पहले, गड़बड़ी करने वाले subsystem को अकेले restart करके देखें। Omarchy menu में _Update > Hardware_ में Wi-Fi, Bluetooth, Audio, और Trackpad हैं, और उनमें से किसी एक को reload करने से "पाँच मिनट पहले यह काम कर रहा था" वाली ज़्यादातर स्थितियाँ ठीक हो जाती हैं — एक Bluetooth headset जो फिर से connect नहीं हो रहा, एक trackpad जो suspend के बाद बंद पड़ गया, आवाज़ जो monitor unplug करते ही गायब हो गई।

### मेरे external speakers क्यों नहीं बज रहे हैं?

शायद इसलिए क्योंकि वे primary output के रूप में set नहीं हैं। bar के दाईं ओर speaker icon पर click करें, और वह volume popup खोल देगा जहाँ आप output device चुन सकते हैं (और per-app volumes को mix भी कर सकते हैं)।

### मेरे laptop speakers की आवाज़ ठीक नहीं लगती

कुछ laptops पर, Omarchy अपने आप एक speaker tuning लागू करता है जो built-in speakers के frequency response को ठीक करता है। `omarchy audio tuning status` आपको बताता है कि आपकी machine पर कोई tuning active है या नहीं, और अगर आप speakers को raw सुनना पसंद करते हैं तो `omarchy audio tuning off` उसे बंद कर देता है।

### मैं अपने password से login या sudo क्यों नहीं कर पा रहा/रही हूँ?

आपने शायद इसे दस बार गलत type किया और lock out हो गए। lockout दो मिनट बाद अपने आप साफ़ हो जाता है। अगर आप इंतज़ार नहीं कर सकते, और यह lock screen पर हो रहा है, तो आप एक नया TTY शुरू करने के लिए `CTRL + ALT + F2` दबा सकते हैं जहाँ आप root के रूप में login कर सकते हैं, फिर `faillock --reset --user [your-username]` चलाएँ। वह lockout को reset कर देगा, और आप आगे बढ़ने के लिए तैयार हैं।

### मेरा password स्वीकार हो जाता है, लेकिन मैं login screen पर वापस आ जाता/जाती हूँ

एक खराब session environment file desktop को शुरू होने से रोक सकती है, भले ही आपका password सही हो। `~/.config/uwsm/env.d/` को edit करने के बाद यह जाँचना विशेष रूप से महत्वपूर्ण है।

`Ctrl + Alt + F2` दबाएँ, अपने सामान्य username और password से log in करें, और वर्तमान boot के user journal का निरीक्षण करें:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

ऐसी error खोजें जो आपकी environment files में से किसी एक का नाम लेती हो, जैसे `bad substitution`, उस message से ठीक पहले जिसमें कहा गया हो कि env output mark नहीं मिला। फिर से log in करने की कोशिश करने से पहले उस file को `env.d` से बाहर ले जाएँ। उदाहरण के लिए, अगर error `99-custom` का नाम लेती है:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM syntax error वाली file को skip कर देता है, लेकिन एक गंभीर error जो केवल file के चलने के दौरान ही सामने आती है, जैसे `bad substitution`, फिर भी desktop को शुरू होने से रोक सकती है। system snapshot rollback इन files को ठीक नहीं करता, क्योंकि `/home` rollback नहीं होता।

जब आप log in कर सकें, तो सहेजी गई copy को वापस ले जाने से पहले उसे ठीक करें। `sh -n` file को चलाए बिना syntax errors पकड़ लेता है, लेकिन sourced होते समय होने वाली हर error को नहीं पकड़ सकता। बदलावों का परीक्षण करते समय एक चालू terminal खुला रखें।

### मेरे 1Password SSH Agent / CLI के लिए 1Password authorization prompts क्यों नहीं दिखाई दे रहे हैं?

यह 2 कारणों से हो सकता है:

rich approval prompt के दिखाई देने के लिए, Settings > Advanced > Use Hardware Acceleration चालू होना चाहिए। _Note: इसके काम करना शुरू करने के लिए reboot आवश्यक है।_

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

या अगर आपने boot up करने के बाद से 1Password launch नहीं किया है, तो prompt दिखाई नहीं देगा।
