# सुरक्षा

Omarchy सुरक्षा को बेहद गंभीरता से लेता है। यह एक ऐसा operating system होना चाहिए जिसे आप _असली दुनिया_ में _असली काम_ करने के लिए इस्तेमाल कर सकें, जहाँ एक laptop खो जाने से सुरक्षा आपातकाल नहीं बनना चाहिए। बॉक्स से निकालते ही, आपको कुछ भी सेट अप किए बिना:

- **वर्तमान Omarchy ISO आपके सिस्टम और फ़ाइलों को एन्क्रिप्ट करता है।** यह LUKS, मानक Linux डिस्क एन्क्रिप्शन, का उपयोग करता है। यदि आपका कंप्यूटर खो जाता है या चोरी हो जाता है, तो आपका डिस्क पासवर्ड आपकी फ़ाइलों की रक्षा करता है। पुराने इंस्टॉल बिना एन्क्रिप्शन के सेट अप किए गए हो सकते हैं।
- **फ़ायरवॉल चालू है।** घर के नेटवर्क को जितना थोड़ा चाहिए, उसके सिवाय सारा आने वाला ट्रैफ़िक ब्लॉक है। देखें [फ़ायरवॉल](#the-firewall)।
- **सुरक्षा फ़िक्स जल्दी आते हैं।** Arch, वह डिस्ट्रीब्यूशन जिस पर Omarchy बना है, एक rolling डिस्ट्रीब्यूशन है, इसलिए किसी भी भेद्यता का फ़िक्स पैकेज होते ही उपलब्ध हो जाता है। `omarchy update` चलाएँ और वह आपके पास है।
- **आपका सॉफ़्टवेयर स्रोतों की एक छोटी सूची से आता है।** देखें [आपका सॉफ़्टवेयर कहाँ से आता है](#where-your-software-comes-from)।

इस अध्याय का बाकी हिस्सा वह है जो आप बदल सकते हैं: आपके पासवर्ड, मशीन कब उनके लिए पूछती है, किसी मशीन को आगे कैसे सौंपना है, और Secure Boot। फ़िंगरप्रिंट और FIDO2 लॉगिन के लिए, देखें [हार्डवेयर प्रमाणीकरण](38-hardware-authentication.md)।

## अपने पासवर्ड बदलना

एक एन्क्रिप्टेड इंस्टॉल में दो पासवर्ड होते हैं: एक बूट पर ड्राइव को अनलॉक करता है, दूसरा लॉगिन और `sudo` के लिए है। सेटअप दोनों को एक ही बनाता है, और Omarchy मेनू (`Super + Space`) में _Update > Password_ दोनों को एक साथ बदलता है, ताकि वे एक ही बने रहें। यह वर्तमान ड्राइव पासवर्ड, फिर नया पासवर्ड माँगता है, ड्राइव का पासवर्ड बदलता है, और फिर आपके लॉगिन पासवर्ड को उससे मेल खाने के लिए सेट करता है।

- बिना ड्राइव एन्क्रिप्शन वाली मशीन पर, यह सिर्फ़ आपका लॉगिन पासवर्ड बदलता है।
- यदि कोई बदलाव बीच में रुक जाए, तो _Update > Password_ फिर से चलाएँ। यह वह पासवर्ड माँगता है जो अब ड्राइव को अनलॉक करता है, बदलाव पूरा करता है, और आपके लॉगिन पासवर्ड को उसी पर सेट करता है।
- किसी अन्य एन्क्रिप्टेड ड्राइव का पासवर्ड बदलने के लिए, एक टर्मिनल में `omarchy drive password` चलाएँ।

## पासवर्डरहित sudo

कभी-कभी आप चाहते हैं कि `sudo` पूछना बंद कर दे, सबसे अक्सर तब जब कोई AI agent आपके लिए सिस्टम का लंबा काम कर रहा हो। _Setup > Security > Passwordless Sudo_ पूछता है कि कितनी देर के लिए पहुँच देनी है: **15 मिनट**, **1 घंटा**, **1 दिन**, या **स्थायी रूप से**। जब पहुँच सक्रिय होती है, तो शीर्ष bar में अन्य संकेतकों के बगल में एक लाल चेतावनी आइकन दिखाई देता है। इसे बंद करने के लिए उस पर क्लिक करें या कमांड फिर से चलाएँ। आप `omarchy sudo passwordless 30` के साथ मिनटों की अपनी संख्या (1 से 1440 तक) भी दे सकते हैं, या `omarchy sudo passwordless permanent` का उपयोग कर सकते हैं।

समयबद्ध पहुँच अपने आप समाप्त हो जाती है, उस स्थिति में भी जब समय सीमा पार करने वाले suspend से वापस आने के तुरंत बाद हो। कंप्यूटर को restart करने से यह पहले ही समाप्त हो जाती है। स्थायी पहुँच reboots के बाद भी बनी रहती है और तब तक सक्षम रहती है जब तक आप इसे बंद नहीं करते।

एक Omarchy update समयबद्ध पहुँच को पहले समाप्त कर सकता है। और यदि कमांड कोई authorization या cleanup त्रुटि बताए, तो फिर से कोशिश करने से पहले उसे हल करें: त्रुटि का मतलब यह नहीं है कि पासवर्डरहित पहुँच बंद है।

इस बारे में आँखें खुली रखें: जब यह चालू होता है, तो आपके यूज़र के रूप में चलने वाली कोई भी चीज़ बिना पूछे root के रूप में कुछ भी कर सकती है। यही इसका पूरा मकसद है, और यही इसका पूरा जोखिम भी है।

## पासवर्डरहित लॉगिन

कुछ मशीनों को तब शुरू होना पड़ता है जब डिस्क पासवर्ड टाइप करने के लिए वहाँ कोई न हो: एक remote मशीन, एक home server, या एक ऐसी मशीन जो आपने किसी agent को सौंप दी हो। Omarchy मेनू में _Setup > Security > Passwordless Login_ बूट इमेज में एक कुंजी डालता है जो डिस्क को अनलॉक करती है, ताकि मशीन **अगले बूट**, **अगले 3 बूट**, या **हमेशा** के लिए सीधे आपके डेस्कटॉप तक बूट हो जाए। नींद से जागने पर भी यह आपका पासवर्ड पूछना बंद कर देता है। इसे बंद करने के लिए इसे फिर से चलाएँ, जिससे डिस्क से कुंजी हट जाती है।

जब यह चालू होता है, तो एन्क्रिप्शन अब मशीन को उसे ले जाने वाले किसी व्यक्ति से नहीं बचाता: कुंजी उसके साथ चलती है। इसे केवल उतनी देर के लिए चालू करें जितनी देर आपको इसकी आवश्यकता हो। (ऐसी मशीनों के हाथों के बिना इंस्टॉल के लिए, देखें [अनअटेंडेड इंस्टॉल](06-unattended-installs.md)।)

## SSH agent

यदि आपकी SSH कुंजी में एक passphrase है, तो हर बार जब आप `ssh` या `git push` करते हैं, आपसे वह माँगा जाता है। एक SSH agent आपके लिए अनलॉक की गई कुंजी रखता है, ताकि आप passphrase एक बार टाइप करें। Omarchy बॉक्स से निकालते ही एक नहीं चलाता, लेकिन इसे चालू करना एक कदम है:

1. Omarchy मेनू में _Setup > Security > SSH Agent_ चुनें।
2. लॉग आउट करके वापस लॉग इन करें, ताकि हर ऐप को इसके बारे में पता चले।

पहली बार जब आप passphrase वाली कुंजी का उपयोग करते हैं, तो एक संवाद वह माँगता है, इस विकल्प के साथ कि उसे आपके keyring में याद रखा जाए ताकि आपसे फिर न पूछा जाए।

इसे बंद करने के लिए, _Remove > Services > SSH Agent_ चुनें, और लॉग आउट करके वापस लॉग इन करें।

यदि आप अपनी SSH कुंजियों के लिए 1Password का उपयोग करते हैं, तो आपको इसकी आवश्यकता नहीं है। 1Password का अपना agent है।

## फ़ायरवॉल

फ़ायरवॉल डिफ़ॉल्ट रूप से चालू है और कुछ अपवादों के साथ सारा आने वाला ट्रैफ़िक ब्लॉक करता है:

| अंदर आने दिया गया | क्यों |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) फ़ाइल शेयरिंग |
| Multicast DNS (port 5353) | आपके नेटवर्क पर printers और अन्य डिवाइसों को एक-दूसरे को खोजने देता है। यह वहाँ आपके कंप्यूटर के नाम की घोषणा भी करता है। |
| Ping, DHCP, and UPnP discovery | UFW की मानक अनुमतियाँ, जिसमें आपके router से एक पता पाना शामिल है |
| DNS queries from Docker containers | केवल Docker bridge पते (172.17.0.1), कंप्यूटर के अपने resolver, पर स्वीकार किए जाते हैं, उन private पता श्रेणियों से जो Docker अपने containers को देता है |

दो और चीज़ें बंद हैं जिनके खुले होने की आप उम्मीद कर सकते हैं:

- **SSH बंद है** जब तक आप इसे _Setup > Security > SSHD_ के ज़रिए चालू नहीं करते, जो आपकी SSH कुंजी को अधिकृत करता है, पासवर्ड लॉगिन बंद करता है, और केवल तभी port 22 खोलता है (brute force के ख़िलाफ़ rate limited)।
- **Docker गलती से दुनिया के लिए ports नहीं खोल सकता।** Omarchy आपके containers को उजागर होने से बचाने के लिए [ufw-docker](https://github.com/chaifeng/ufw-docker) सेटअप का उपयोग करता है।

## आपका सॉफ़्टवेयर कहाँ से आता है

डिफ़ॉल्ट रूप से, Omarchy केवल Arch के अपने core/extra/multilib repositories (ARM मशीनों पर Arch Linux ARM के) और अपने Omarchy Package Repository के पैकेजों पर निर्भर करता है। आप AUR से सॉफ़्टवेयर इंस्टॉल कर सकते हैं, लेकिन base इंस्टॉल नहीं करता। केवल कुछ वैकल्पिक इंस्टॉल, जैसे third-party browsers, AUR से लेते हैं।

Omarchy का डिस्ट्रीब्यूशन बुनियादी ढाँचा (ISOs, Omarchy पैकेज, Arch mirror) Cloudflare के CDN पर hosted है, इसकी DDoS सुरक्षा के पीछे, जो इसे उपलब्ध रखती है। सब कुछ signed है, देखें [साइनिंग कुंजियाँ](#signing-keys)।

## पहले से इस्तेमाल की हुई मशीन को आगे सौंपना

यदि आप अपनी मशीन किसी और को सौंप रहे हैं, तो आपको इसे फिर से इंस्टॉल करने की आवश्यकता नहीं है। Omarchy मेनू में _Remove > Factory Reset_ चलाएँ, पुष्टि करने के लिए `reset` टाइप करें, पूछे जाने पर अपना ड्राइव एन्क्रिप्शन पासवर्ड दर्ज करें, और reboot करें।

यह हर यूज़र खाता और `/home` में सब कुछ मिटा देता है, इंस्टॉलेशन के बाद से आपके द्वारा किए गए सभी पैकेजों और सिस्टम बदलावों को फेंक देता है, और मशीन की पहचान साफ़ कर देता है: नेटवर्क कनेक्शन, host कुंजियाँ, और सब। जो वापस आता है वह पहले बूट का सेटअप विज़ार्ड है, अपने नए मालिक के लिए अपना नाम और एक पासवर्ड दर्ज करने के लिए तैयार, जो यदि ड्राइव एन्क्रिप्टेड है तो उसे भी अनलॉक करता है।

पहले तीन बातें जान लें:

- यह इंस्टॉलर द्वारा लिए गए baseline [स्नैपशॉट](48-system-snapshots.md) को restore करके काम करता है, इसलिए यह केवल Omarchy ISO से इंस्टॉल की गई मशीनों पर उपलब्ध है।
- Factory reset एक सुरक्षित मिटाव नहीं है। एक अनएन्क्रिप्टेड ड्राइव पर यह आपकी फ़ाइलें delete करता है, और एक एन्क्रिप्टेड ड्राइव पर यह वहाँ जो था उसे फिर से एन्क्रिप्ट किए बिना पासवर्ड बदल देता है। यदि डेटा संवेदनशील था, तो फिर से इंस्टॉल करके मशीन सौंपने से पहले ड्राइव निर्माता की secure erase प्रक्रिया का उपयोग करें।
- यदि आपने Secure Boot चालू किया था, तो reset से पहले [इसे बंद करें](#turn-off-secure-boot)। एक मशीन जिसे Secure Boot के लिए systemd-boot पर ले जाया गया था, अपने मूल bootloader पर वापस जाती है, ताकि उसका अगला मालिक शुरू से Secure Boot सेट अप करे।

## साइनिंग कुंजियाँ

हर Omarchy ISO और पैकेज signed है, ताकि आप जाँच सकें कि आपने जो डाउनलोड किया वह वही है जो Omarchy ने प्रकाशित किया। सभी ISO हस्ताक्षरों और Omarchy repo पैकेजों के लिए सार्वजनिक कुंजी `40DFB630FF42BCFFB047046CF0134EE680CAC571` है ([openpgp.org पर सत्यापित करें](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))। `omarchy/omarchy-keyring` पैकेज में भी यह है, और इसी तरह भविष्य में कोई भी कुंजी बदलाव आपकी मशीन तक पहुँचता है।

आप किसी भी ISO रिलीज़ के लिए हस्ताक्षर उसके URL में `.sig` जोड़कर पा सकते हैं, जैसे `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, या `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`। China edition के ISOs इसके बजाय `omarchy-cn` से शुरू होते हैं, जैसे `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`।

## Secure Boot

Secure Boot आपके कंप्यूटर से यह जाँच करवाता है कि bootloader (वह छोटा प्रोग्राम जो Omarchy शुरू करता है) और kernel उन्हें शुरू करने से पहले signed हैं, ताकि बूट पर छेड़छाड़ की गई कोई चीज़ load न हो सके। रोज़मर्रा के उपयोग के लिए आपको इसकी आवश्यकता नहीं है, लेकिन कुछ खेलों को है, जैसे [Fortnite](23-gaming.md#fortnite)।

यह ज़्यादातर Intel और AMD PCs पर काम करता है। यह ARM मशीनों (RTX Spark laptops, DGX Spark, Snapdragon laptops, Raspberry Pi), Macs, Steam Deck, या HP ZBook Ultra G3a 16 पर उपलब्ध नहीं है। ZBook को नींद के लिए एक workaround चाहिए जो Secure Boot से टकराता है।

इसे सेट अप करने का सबसे आसान तरीका Omarchy मेनू (`Super + Space`) में _Setup > Security > Secure Boot_ है, जो आपको नीचे की हर चीज़ से ले जाता है और हर reboot के बाद फिर खुलता है। यदि वह मेनू आइटम वहाँ नहीं है, तो इस इंस्टॉल पर Secure Boot उपलब्ध नहीं है। नीचे के कदम हाथ से की गई वही चीज़ हैं।

कई कदम आपके UEFI settings में होते हैं, वह firmware सेटअप स्क्रीन जिसे BIOS कहा जाता था। `systemctl reboot --firmware-setup` सीधे उसी में restart करता है।

### शुरू करने से पहले

जानें कि आप क्या छोड़ते हैं:

- जब Secure Boot चालू होता है, तो हाइबरनेशन काम नहीं करता।
- कुछ पुराने snapshots restore नहीं किए जा सकते।

फिर इनमें से हर एक को जाँचें:

- **Windows के साथ BitLocker?** अपने UEFI settings में कुछ भी बदलने से पहले [BitLocker को सस्पेंड करें](#windows-and-bitlocker)।
- **अप टू डेट हैं?** `omarchy update` चलाएँ और यदि यह कहे तो reboot करें।
- **TPM 2.0 और IOMMU चालू हैं?** अपने UEFI settings में, **TPM 2.0**, आपके कंप्यूटर में सुरक्षा चिप (अक्सर Intel PTT या AMD fTPM कहा जाता है), और **IOMMU** चालू करें, जो यह बाड़ लगाता है कि डिवाइस मेमोरी में क्या पहुँच सकते हैं (Intel VT-d या AMD-Vi)।
- **क्या आप Secure Boot कुंजियाँ साफ़ कर सकते हैं?** आपके UEFI settings को आपको इसकी अनुमति देनी चाहिए। कुछ laptops, जैसे कई Razer Blades, नहीं देते, और अभी Secure Boot का उपयोग नहीं कर सकते।
- **कौन सा bootloader?** `omarchy boot backend` चलाएँ। यदि यह `limine` कहता है, तो आपको नीचे के कदमों के बजाय मेनू का उपयोग करना होगा, क्योंकि यह पहले आपके कंप्यूटर को systemd-boot पर ले जाता है, वह bootloader जो Secure Boot को चाहिए। इसमें दो reboots लगते हैं और इसे undo नहीं किया जा सकता। यह कदम आपके पुराने snapshots delete कर देता है, और Windows बूट मेनू से निकल सकता है, इसलिए शुरू करने से पहले सुनिश्चित करें कि आपके कंप्यूटर का अपना बूट मेनू Windows शुरू कर सकता है।

### Secure Boot चालू करना

1. जाँचें कि क्या आपका कंप्यूटर तैयार है।

   ```bash
   sudo omarchy boot secure --check
   ```

   यदि यह कुछ नहीं छापता, तो आप तैयार हैं। यदि यह कोई समस्या बताए, तो उसे ठीक करें (देखें [समस्या निवारण](#troubleshooting)) और जाँच फिर से चलाएँ।

2. यदि आपने पहले से Omarchy Secure Boot सेट अप किया है और इसकी कुंजियाँ रखी हैं, या आप अपनी कुंजियाँ `sbctl` से प्रबंधित करते हैं, तो कदम 3 पर छोड़कर जाएँ। यदि आप अन्य कस्टम Secure Boot कुंजियों पर निर्भर करते हैं, तो यहाँ रुकें और उन कुंजियों का प्रबंधन करने वाले से जाँच करें। उन्हें साफ़ करना किसी अन्य operating system को बूट होने से रोक सकता है। अन्यथा, `systemctl reboot --firmware-setup` के साथ अपने UEFI settings में reboot करें, नीचे की तालिका में दिखाए अनुसार सभी Secure Boot कुंजियाँ साफ़ करें, फिर save करके exit करें।

3. Omarchy में वापस आकर, Secure Boot चालू करें और reboot करें:

   ```bash
   sudo omarchy boot secure enable
   ```

4. ज़्यादातर कंप्यूटर इसके बाद अपने आप Secure Boot चालू कर लेते हैं। यदि आपका नहीं करता, तो इसे अपने UEFI settings में चालू करें। ASUS boards पर, **OS Type** को **Windows UEFI Mode** पर भी सेट करें।

5. जाँचें कि यह काम कर रहा है। हर पंक्ति को `PASS` कहना चाहिए:

   ```bash
   sudo omarchy boot secure status
   ```

6. यदि आपने BitLocker सस्पेंड किया था, तो Windows में बूट करें और [इसे वापस चालू करें](#windows-and-bitlocker)।

### Secure Boot कुंजियाँ साफ़ करना

वह विकल्प चुनें जो **सभी** कुंजियाँ साफ़ करता है। **Restore Factory Keys**, **Reset All Keys**, या **Reset BIOS Defaults** न चुनें। मेनू के नाम मॉडलों के बीच बदलते हैं, इसलिए यदि आपको यह न मिले तो अपने कंप्यूटर का manual जाँचें।

| ब्रांड | इसे कहाँ खोजें |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** सक्षम करें, फिर **Delete All Keys**। Custom Mode चालू छोड़ दें। यदि किसी graphics card वाले desktop पर बाद में startup पर स्क्रीन काली बनी रहे, तो monitor को motherboard में लगाएँ। |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**। कुछ मॉडलों पर, **Reset to Setup Mode** वे सभी साफ़ नहीं करता। |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, फिर _Key Management > Clear Secure Boot Keys_। |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, **Provision Factory Default Keys** बंद करें, फिर _Key Management > Delete All Secure Boot Variables_। |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, फिर _Key Management > Reset to Setup Mode_। यदि यह **Reset without saving** का प्रस्ताव दे तो नहीं में जवाब दें। |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, फिर _Key Management > Clear Secure Boot Keys_। |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, फिर जब आप reboot करें तो पुष्टि करें। |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_। **Enforce Secure Boot** चालू छोड़ दें। |

### Windows और BitLocker

BitLocker Windows का डिस्क एन्क्रिप्शन है, और जब बूट सेटअप बदलता है तो यह अपनी recovery कुंजी माँग सकता है। इसलिए यदि आप BitLocker के साथ Windows का भी उपयोग करते हैं, तो Secure Boot सेट अप करते समय इसे सस्पेंड करें। (यहाँ सस्पेंड करना पर्याप्त है। Omarchy को Windows के बगल में इंस्टॉल करना अलग है: उसके लिए, BitLocker को [पूरी तरह बंद](04-dual-boot-install.md#bitlocker) करना पड़ता है।)

पहले, अपनी 48-अंकों की recovery कुंजी इस कंप्यूटर के अलावा कहीं और सहेजें। फिर, कोई भी UEFI settings बदलने से पहले, Windows में administrator के रूप में एक टर्मिनल खोलें और चलाएँ:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

जब आप BitLocker को वापस चालू करने के लिए तैयार हों, तो अपने कंप्यूटर के अपने बूट मेनू से Windows शुरू करें और इसे एक administrator टर्मिनल में चलाएँ।

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot बंद करना

1. यदि आप BitLocker के साथ Windows का उपयोग करते हैं, तो पहले [इसे सस्पेंड करें](#windows-and-bitlocker)।
2. `systemctl reboot --firmware-setup` के साथ अपने UEFI settings में reboot करें और **Secure Boot** को **Disabled** पर सेट करें।
3. Omarchy में वापस आकर, चलाएँ:

   ```bash
   sudo omarchy boot secure disable
   ```

4. यदि आपने BitLocker सस्पेंड किया था, तो Windows में बूट करें और [इसे वापस चालू करें](#windows-and-bitlocker)।

### समस्या निवारण

| समस्या | समाधान |
|---|---|
| जाँच में DKMS modules का उल्लेख है | DKMS modules वे drivers हैं जो आपके कंप्यूटर ने खुद बनाए हैं, और Secure Boot उन्हें load नहीं कर सकता। यह जिस `-dkms` पैकेज का नाम ले उसे और `/var/lib/dkms` में उसके बचे हुए फ़ोल्डर को हटाएँ, या इसे Omarchy के signed संस्करण से बदलें, जैसे `nvidia-open-dkms` के लिए `linux-omarchy-nvidia-open`। Xbox controllers के लिए, `omarchy install gaming xbox-controllers` चलाएँ। Signed drivers को `linux-omarchy` का आपका एकमात्र kernel होना चाहिए, और updates से रोका न गया हो। |
| TPM 2.0 गायब है | अपने UEFI settings में **TPM 2.0** (Intel PTT या AMD fTPM) चालू करें। यदि कोई PCR bank setting है, तो **SHA-256** चुनें। |
| IOMMU उपलब्ध नहीं है | अपने UEFI settings में **Intel VT-d** या **AMD-Vi** चालू करें। |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` चलाएँ और reboot करें। |
| enrollment के दौरान एक `immutable` कुंजी त्रुटि | आपके firmware ने शायद केवल एक कुंजी साफ़ की हो। यदि आप नई कुंजियों के साथ सेट अप कर रहे हैं, तो वह विकल्प उपयोग करें जो **सभी** Secure Boot कुंजियाँ साफ़ करता है। |
| reboot करने के बाद `SecureBoot=0` | अपने UEFI settings में **Secure Boot** चालू करें। ASUS boards पर, **OS Type** को **Windows UEFI Mode** पर भी सेट करें। |
| एक `extra signature` त्रुटि | किसी अन्य tool ने, जैसे `sbctl sign`, Omarchy की बूट फ़ाइलों को फिर से sign किया है। `sudo omarchy boot secure status` चलाएँ और `sbctl tracking` पंक्ति पर सूचीबद्ध हर पथ के लिए `sudo sbctl remove-file <path>` का उपयोग करें। यदि त्रुटि kernel का नाम ले, तो इसे `sudo pacman -S linux-omarchy` के साथ फिर से इंस्टॉल करें। यदि यह loader का नाम ले, तो `sudo pacman -S systemd-boot-omarchy-signed` चलाएँ। फिर `sudo omarchy boot rebuild` चलाएँ। Omarchy की फ़ाइलों पर `sbctl sign` का उपयोग न करें। |
| Factory reset या snapshot restore चलने से इनकार करता है | पहले [Secure Boot बंद करें](#turn-off-secure-boot)। |
