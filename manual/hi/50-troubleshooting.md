# समस्या निवारण

यह अध्याय तब के लिए है जब कुछ खराब हो गया हो। नीचे अपना लक्षण खोजें। "मैं कैसे करूँ..." वाले सवालों के लिए, [अक्सर पूछे जाने वाले सवाल](51-faq.md) देखें।

अगर आपकी समस्या यहाँ नहीं है, तो terminal में `omarchy debug` चलाएँ। _Upload log_ चुनें और [Discord](https://omarchy.org/discord) पर #omarchy-help में link share करें। अगर आप offline हैं, तो _Save in current directory_ चुनें और जब आप वापस online हों, तब log share करें।

## Install करना और start होना

### USB stick boot नहीं होती

stick को boot करने से पहले अपनी UEFI settings (firmware setup screen, जिसे BIOS भी कहा जाता है) में **Secure Boot** बंद करें, लेकिन **TPM 2.0** चालू रहने दें। Secure Boot चालू होने पर installer start नहीं हो सकता। Omarchy install हो जाने के बाद आप फिर से [Secure Boot set up](49-security.md#secure-boot) करते हैं। [Omarchy install करना](02-getting-started.md) देखें।

### मैं startup पर disk password नहीं लिख पाता

आप शायद Bluetooth keyboard पर हैं। startup पर किसी Bluetooth keyboard से disk password नहीं डाला जा सकता, ठीक वैसे ही जैसे आप PC पर Bluetooth keyboard से BIOS में नहीं जा सकते। cable वाले keyboard या 2.4GHz dongle वाले keyboard का उपयोग करें। [Omarchy install करना](02-getting-started.md) देखें।

### boot menu से Windows गायब है

आपके पास कौन सा bootloader है, यह देखने के लिए `omarchy boot backend` चलाएँ। `systemd-boot` के साथ, menu दिखाने के लिए computer start होते समय `Space` दबाकर रखें, और अगर Windows सूची में नहीं है, तो इसके बजाय अपने computer के अपने boot menu से Windows Boot Manager चुनें। `limine` के साथ, Windows जोड़ने के लिए `limine-scan` चलाएँ। [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot) देखें।

### Windows BitLocker recovery key माँगता है

ऐसा तब होता है जब BitLocker वाले Windows को Omarchy के boot menu से start किया जाता है। इसके बजाय उसे अपने computer के अपने boot menu से start करें। [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on) देखें।

### Secure Boot setup विफल होता है या error देता है

[Secure Boot समस्या निवारण तालिका](49-security.md#troubleshooting) देखें।

## Update

### किसी update ने मेरा system तोड़ दिया

update से ठीक पहले लिए गए snapshot पर वापस जाएँ: [system snapshots](48-system-snapshots.md) देखें। अगर उससे ठीक नहीं होता, तो `omarchy debug` चलाएँ, _Upload log_ चुनें, और [Discord](https://omarchy.org/discord) पर #omarchy-help में link share करें। आखिरी उपाय के रूप में, `omarchy reinstall` हर default package और config वापस रख देता है, और आपके अपने config बदलावों को overwrite कर देता है। [defaults पर reset करना](44-dotfiles.md#resetting-to-the-defaults) देखें।

## Login करना

### login या sudo पर मेरा password अस्वीकार कर दिया जाता है

आपने शायद उसे दस बार गलत लिखा होगा और आप lock out हो गए होंगे। lockout दो मिनट बाद अपने आप साफ़ हो जाता है।

अगर आपके पास कोई दूसरा administrator account है, तो text console पर उसमें sign in करने के लिए `Ctrl + Alt + F2` दबाएँ और `sudo faillock --reset --user <your-username>` चलाएँ। नहीं तो, दोबारा कोशिश करने से पहले lockout के साफ़ होने का इंतज़ार करें।

### मेरा password स्वीकार कर लिया जाता है, लेकिन मैं login screen पर वापस आ जाता हूँ

कोई खराब session environment file, आपका password सही होने पर भी, desktop को start होने से रोक सकती है। `~/.config/uwsm/env.d/` को edit करने के बाद यह जाँचना खास तौर पर ज़रूरी है।

`Ctrl + Alt + F2` दबाएँ, अपने सामान्य username और password से log in करें, और वर्तमान boot के user journal को देखें:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

ऐसी error खोजें जो आपकी किसी environment file का नाम लेती हो और दोबारा log in करने की कोशिश करने से पहले उस file को `env.d` से बाहर ले जाएँ। उदाहरण के लिए, अगर error `99-custom` का नाम लेती है:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

किसी override के चलते समय हुई fatal error desktop को start होने से रोक सकती है। system snapshot rollback इन files को `/home` में जैसी हैं वैसी ही छोड़ देता है।

जब आप log in कर सकें, तो सहेजी हुई copy को वापस ले जाने से पहले उसे ठीक करें। `bash -n` file को चलाए बिना syntax errors पकड़ लेता है। बदलावों को test करते समय एक चलता हुआ terminal खुला रखें।

### desktop start नहीं होता, या machine के पास उसके लिए बहुत कम memory है

Tiny, window manager को छोड़कर बाकी सब कुछ हटाया हुआ Omarchy है। आपको अपने hotkeys और असली windows के साथ Hyprland मिलता है, workspaces, clock और battery वाला एक छोटा status bar मिलता है, और `Super + Space` पर एक छोटा launcher मिलता है जो apps खोलता है और reboot या shut down करता है। top bar, panels, notifications और animations बंद रहते हैं।

आप इसे दो स्थितियों में चाहेंगे: वापस अंदर आने के तरीके के रूप में जब पूरा desktop नहीं आता, या बहुत कम memory वाली machine (2 GB laptop, Raspberry Pi) चलाने के लिए या ऐसी machine के लिए जिसे अपनी सारी memory एक ही काम को देनी चाहिए, जैसे कोई local model।

एक boot के लिए अंदर जाने के लिए, जब desktop खराब हो:

1. computer start होते समय boot menu लाएँ। systemd-boot पर, `Space` दबाकर रखें। Limine पर, उसके दिखते ही कोई भी key दबाएँ। (`omarchy boot backend` ने आपको बताया था कि आपके पास कौन सा है, तब जब सब कुछ चल रहा था; अगर आपको नहीं पता, तो दोनों को आज़माएँ।)
2. systemd-boot पर, _Tiny Omarchy_ चुनें। Limine पर, Omarchy entry पर `e` दबाएँ और kernel command line के अंत में `omarchy.tiny` जोड़ें।
3. Log in करें, terminal खोलें, और जो खराब है उसे ठीक करें। अगला boot फिर से पूरा desktop होगा।

जब तक आप अन्यथा न कहें, Tiny में रहने के लिए:

1. System menu (`Super + Escape`) खोलें, `Ctrl` दबाकर रखें, और _Reboot_, _Reboot into Tiny_ में बदल जाता है। या `omarchy system tiny on` चलाएँ।
2. वापस आने के लिए, `omarchy system tiny off` चलाएँ, जो पूरे desktop में reboot करता है।

`omarchy system tiny status` आपको बताता है कि आप किसमें हैं और अगला boot कौन सा होगा।

Tiny में कुछ चीज़ें अलग तरह से काम करती हैं, क्योंकि जो हिस्से सामान्य रूप से उन्हें करते हैं, वे चल नहीं रहे होते:

- `Super + Ctrl + L` से lock करना, ढक्कन बंद करना, या suspend करना आपको login screen पर sign out कर देता है। machine के idle बैठे रहने पर कुछ भी lock नहीं होता, लेकिन laptop पर बिना लिखे या pointer हिलाए दस मिनट बाद screen बंद हो जाती है (केवल scrolling, clicking या छूना गिनती में नहीं आता), और कोई भी key उसे वापस चालू कर देती है। Videos और games उसे चालू रखते हैं।
- कोई notifications नहीं हैं।
- Wi-Fi और Bluetooth terminal से set up किए जाते हैं: Wi-Fi के लिए `nmtui`, और `omarchy bluetooth` का उपयोग करने से पहले Bluetooth चालू करने के लिए `omarchy bluetooth start`।
- कोई भी चीज़ जो password prompt दिखाती, उसके लिए इसके बजाय terminal में `sudo` की ज़रूरत होती है।
- Themes को `omarchy theme set` से बदला जाता है।

## Keyboard और display

### मेरी सभी Super hotkeys ने काम करना बंद कर दिया

कुछ ASUS ROG और TUF laptops पर, `Fn + Super` एक आसानी से छूट जाने वाला chord है जो firmware Windows-key lock को toggle करता है (gaming के लिए बनाया गया ताकि आप गलती से game न छोड़ दें)। screen पर कुछ भी आपको नहीं बताता कि ऐसा हुआ। जब lock चालू होता है, तो Super बिल्कुल कुछ भी emit नहीं करता, इसलिए Super का उपयोग करने वाली हर Omarchy hotkey बस रुक जाती है, और ऐसा लगता है कि Hyprland टूट गया।

`~/.config/hypr/` में खोदने से पहले एक बार `Fn + Super` दबाएँ, और अगर उससे Super वापस नहीं आता, तो उसे फिर से दबाएँ ताकि आप lock को चालू न छोड़ दें। यह Fn-lock नहीं है, जो केवल यह बदलता है कि F-key row क्या करती है।

### कुछ apps मेरे display पर बहुत बड़े हैं

GTK और X11 apps शुरुआत में 2x display के लिए बने हुए आते हैं। अगर आप 1x display पर हैं, तो display panel (`Super + Ctrl + D`) में उसके लिए 1x चुनें, फिर जो भी app बहुत बड़ा है उसे restart करें। [monitors](34-monitors.md#when-some-apps-come-out-oversized) देखें।

Spotify के लिए, आप UI को छोटा करने के लिए `Ctrl + Minus` का उपयोग कर सकते हैं (और उसे बड़ा करने के लिए `Ctrl + Plus` का)।

## Hardware

### क्या मेरा सारा hardware काम कर रहा है?

terminal में `omarchy rollcall` चलाएँ। यह उन चीज़ों की जाँच करता है जो नए या असामान्य hardware पर गायब होने की प्रवृत्ति रखती हैं, और कारण के साथ हर एक के लिए pass, fail या skip कहता है:

| जाँच | कब पास होती है |
| --- | --- |
| `wifi` | Wi-Fi adapter के पास driver है और NetworkManager उसका उपयोग कर सकता है |
| `bluetooth` | Bluetooth controller के पास driver है और वह powered है |
| `audio-output` | Speakers या headphones sound system तक पहुँचते हैं |
| `audio-input` | built-in microphone भी पहुँचता है (laptops) |
| `panel` | built-in screen जुड़ी हुई है (laptops) |
| `backlight` | built-in screen की brightness set की जा सकती है (laptops) |
| `touchpad` | built-in touchpad का पता चला है (laptops) |
| `graphics` | desktop CPU से नहीं, GPU से बनाया जाता है |
| `battery` | Battery charge और health पढ़ी जा सकती है |
| `services` | कोई system service विफल नहीं हुई है |

जो hardware आपकी machine के पास नहीं है, उसे skip कर दिया जाता है, और उस radio को भी जिसे आपने खुद बंद किया हो। जो hardware वहाँ है लेकिन उसके पास काम करने वाला driver नहीं है, वह failure है।

केवल कुछ जाँचें चलाने के लिए उनके नाम दें, जैसे `omarchy rollcall wifi bluetooth`। यह कुछ भी नहीं बदलता और इसे किसी password की ज़रूरत नहीं है।

report किसी भी निजी चीज़ को छोड़ देती है, जैसे network names, serial numbers और आपका username, इसलिए आप उसे सीधे किसी [GitHub issue](https://github.com/omacom/omarchy/issues) या Discord पर #omarchy-help में paste कर सकते हैं।

### Wi-Fi, Bluetooth, audio या trackpad ने बस काम करना बंद कर दिया

reboot करने से पहले, खराब हिस्से को अपने आप restart करने की कोशिश करें। Omarchy menu (`Super + Space`) में _Update > Hardware_ के पास Wi-Fi, Bluetooth, Audio और Trackpad हैं, और उनमें से किसी एक को reload करना "पाँच मिनट पहले तो चल रहा था" वाली ज़्यादातर स्थितियों को साफ़ कर देता है: कोई Bluetooth headset जो फिर से connect नहीं होगा, suspend के बाद मर गया trackpad, monitor को unplug करने पर गायब हो गई आवाज़।

### मेरे external speakers नहीं बज रहे हैं

शायद इसलिए क्योंकि वे primary output के रूप में set नहीं हैं। top bar के दाईं ओर speaker icon पर click करें, और यह volume panel खोलता है जहाँ आप output device चुन सकते हैं (और per-app volumes को mix भी कर सकते हैं)।

### मेरे laptop speakers अजीब सुनाई देते हैं

कुछ laptops पर, Omarchy अपने आप एक speaker tuning लागू करता है जो built-in speakers की frequency response को ठीक करता है। `omarchy audio tuning status` आपको बताता है कि आपकी machine पर कोई tuning सक्रिय है या नहीं, और अगर आप speakers को raw सुनना पसंद करते हैं तो `omarchy audio tuning off` उसे बंद कर देता है।

### Suspend या hibernation विश्वसनीय रूप से काम नहीं करता

सारा hardware अच्छी तरह नहीं सोता। आप `omarchy toggle suspend` से suspend को छिपा सकते हैं और `omarchy hibernation remove` से hibernation हटा सकते हैं। [power, sleep और hibernation](37-system-sleep.md) देखें।

### मेरे Intel Mac पर camera नहीं दिखता

Mac के online होने के बाद उसका firmware download किया जाता है। [FaceTime HD camera](05-mac-support.md#the-facetime-hd-camera) देखें।

## ऐप्स

### SSH agent या CLI के लिए 1Password के authorization prompts नहीं दिखते

इसके दो संभावित कारण हैं:

1. Hardware acceleration बंद है। rich approval prompt के दिखने के लिए, 1Password में _Settings > Advanced > Use Hardware Acceleration_ चालू होना चाहिए। इसके काम करना शुरू करने के लिए reboot की ज़रूरत होती है।
2. आपने boot up करने के बाद से 1Password launch नहीं किया है। उसे start करें, और prompts दिखने लगते हैं।

![Use Hardware Acceleration पर टिक किए हुए 1Password की Advanced settings](images/troubleshooting-1password.webp)
