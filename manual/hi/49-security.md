# सुरक्षा

Omarchy सुरक्षा को बेहद गंभीरता से लेता है। इसका अर्थ एक ऐसा ऑपरेटिंग सिस्टम है जिसका उपयोग आप _वास्तविक दुनिया_ में _वास्तविक कार्य_ करने के लिए कर सकते हैं, जहाँ एक laptop खोने से सुरक्षा आपातकाल नहीं बन सकता। तुरंत उपयोग के लिए तैयार, आपके लिए कुछ भी सेट करने की आवश्यकता के बिना:

- **वर्तमान Omarchy ISO आपके सिस्टम और फ़ाइलों को एन्क्रिप्ट करता है।** यह LUKS, मानक Linux डिस्क एन्क्रिप्शन का उपयोग करता है। यदि आपका कंप्यूटर खो जाता है या चोरी हो जाता है तो आपका डिस्क पासवर्ड आपकी फ़ाइलों की सुरक्षा करता है। पुराने इंस्टॉल बिना एन्क्रिप्शन के सेट किए गए हो सकते हैं।
- **फ़ायरवॉल चालू है।** सभी आने वाला ट्रैफ़िक अवरुद्ध है, उस थोड़े से को छोड़कर जिसकी एक घरेलू network को आवश्यकता होती है। देखें [फ़ायरवॉल](#the-firewall)।
- **सुरक्षा फ़िक्स तेज़ी से आते हैं।** Arch, वह डिस्ट्रीब्यूशन जिस पर Omarchy बना है, एक rolling डिस्ट्रीब्यूशन है, इसलिए किसी भी भेद्यता के लिए फ़िक्स जैसे ही पैकेज किया जाता है उपलब्ध हो जाता है। `omarchy update` चलाएँ और यह आपके पास है।
- **आपका सॉफ़्टवेयर स्रोतों की एक छोटी सूची से आता है।** देखें [आपका सॉफ़्टवेयर कहाँ से आता है](#where-your-software-comes-from)।

इस अध्याय का बाकी हिस्सा वह है जो आप बदल सकते हैं: आपके पासवर्ड, मशीन कब उनसे पूछती है, किसी मशीन को आगे कैसे सौंपना है, और Secure Boot। fingerprint और FIDO2 login के लिए, देखें [हार्डवेयर प्रमाणीकरण](38-hardware-authentication.md)।

## अपने पासवर्ड बदलना

एक एन्क्रिप्टेड इंस्टॉल में दो पासवर्ड होते हैं: एक boot पर ड्राइव को अनलॉक करता है, दूसरा login और `sudo` के लिए है। Setup उन्हें एक समान बनाता है, और Omarchy मेनू (`Super + Space`) में _Update > Password_ दोनों को एक साथ बदलता है, ताकि वे एक समान बने रहें। यह वर्तमान ड्राइव पासवर्ड पूछता है, फिर नया पासवर्ड, ड्राइव का पासवर्ड बदलता है, और फिर आपके login पासवर्ड को उसी के बराबर सेट करता है।

- बिना ड्राइव एन्क्रिप्शन वाली मशीन पर, यह सिर्फ़ आपका login पासवर्ड बदलता है।
- यदि कोई परिवर्तन बीच में रुक जाता है, तो _Update > Password_ फिर से चलाएँ। यह वह पासवर्ड पूछता है जो अभी ड्राइव को अनलॉक करता है, परिवर्तन पूरा करता है, और आपके login पासवर्ड को उसी पर सेट करता है।
- किसी अन्य एन्क्रिप्टेड ड्राइव का पासवर्ड बदलने के लिए, terminal में `omarchy drive password` चलाएँ।

## पासवर्डरहित sudo

कभी-कभी आप चाहते हैं कि `sudo` पूछना बंद कर दे, सबसे अक्सर तब जब एक AI agent आपके लिए लंबा सिस्टम कार्य कर रहा हो। _Setup > Security > Passwordless Sudo_ इसे चालू करता है, और यह चालू रहता है, reboots के बाद भी, जब तक आप इसे बंद नहीं करते। एक चेतावनी आइकन, अधिकांश थीम में लाल, पूरे समय शीर्ष बार में अन्य संकेतकों के बगल में रहता है। इसे बंद करने के लिए उस पर क्लिक करें, या आदेश फिर से चलाएँ। terminal से, यह `omarchy security passwordless sudo` है।

यदि आदेश authorization या cleanup त्रुटि की रिपोर्ट करता है, तो फिर से प्रयास करने से पहले उसे हल करें: त्रुटि का अर्थ यह नहीं है कि पासवर्डरहित sudo बंद है।

इस बारे में साफ़ नज़र रखें: जब तक यह चालू है, आपके user के रूप में चलने वाली कोई भी चीज़ बिना पूछे root के रूप में कुछ भी कर सकती है। यही इसकी पूरी बात है, और यही इसका पूरा जोखिम भी है।

## डिस्क लॉक

TPM 2.0 सुरक्षा चिप वाले कंप्यूटर पर, _Setup > Security > Disk Lock_ आपकी एन्क्रिप्टेड डिस्क को इस कंप्यूटर से बाँध देता है। आप startup पर वही डिस्क पासवर्ड टाइप करते रहते हैं, लेकिन यह केवल चिप के साथ मिलकर काम करता है, इसलिए कोई व्यक्ति जो डिस्क को बाहर निकालता है, या उसकी प्रतिलिपि बनाता है, केवल पासवर्ड से उसे नहीं खोल सकता। एक नया इंस्टॉल सामान्यतः इसे स्वयं चालू कर देता है जब कंप्यूटर इसका समर्थन करता है, लेकिन इसे उस एन्क्रिप्टेड डिस्क पर बंद छोड़ देता है जिसे आपने स्वयं तैयार किया था।

इसे चालू करने से आपको एक recovery key मिलती है, जब तक कि डिस्क के पास पहले से एक न हो। इसे अपने password manager में सहेजें: यदि चिप कभी reset या प्रतिस्थापित हो जाती है तो यह डिस्क खोलती है। इसे बंद करने के लिए फिर से Disk Lock चुनें, जो आपको डिस्क को दूसरे कंप्यूटर में ले जाने या motherboard बदलने से पहले करना चाहिए। terminal में, `omarchy security tpm` वही काम करता है।

## पासवर्डरहित login

कुछ मशीनों को बिना किसी के वहाँ डिस्क पासवर्ड टाइप करने के लिए शुरू होना पड़ता है: एक remote मशीन, एक home server, या वह जिसे आपने किसी agent को सौंप दिया है। _Setup > Security > Passwordless Login_ एक key डालता है जो डिस्क को boot image में अनलॉक करती है, ताकि मशीन सीधे आपके desktop पर boot हो। sleep से जागने पर या idle screen से भी आपके पासवर्ड के लिए पूछना बंद हो जाता है, इसलिए आपसे केवल तभी पूछा जाता है जब आपने screen स्वयं lock की हो। यह चालू रहता है, शीर्ष बार में एक चेतावनी आइकन के साथ, जब तक आप उस आइकन पर क्लिक नहीं करते या इसे बंद करने के लिए फिर से नहीं चलाते, जो डिस्क से key हटा देता है।

जब तक यह चालू है, एन्क्रिप्शन अब मशीन को इसे ले जाने वाले किसी व्यक्ति के विरुद्ध सुरक्षित नहीं रखता: key इसके साथ यात्रा करती है। इसे केवल उतनी देर के लिए चालू करें जितनी देर आपको इसकी आवश्यकता हो। (ऐसी मशीनों के बिना उपस्थिति वाले इंस्टॉल के लिए, देखें [बिना उपस्थिति वाले इंस्टॉल](06-unattended-installs.md)।)

## SSH कुंजियाँ

TPM वाले प्रत्येक कंप्यूटर, 2016 से अधिकांश laptops में बनी सुरक्षा चिप, की अपनी SSH key हो सकती है, जो उस चिप से बँधी होती है। कोई गुप्त चीज़ कभी आपके कंप्यूटरों के बीच कॉपी नहीं होती, और एक laptop खोने का अर्थ एक key हटाना है। इस कंप्यूटर की public key देखने के लिए `omarchy security ssh key` चलाएँ। पहली बार, यह एक बनाता है।

key बिना passphrase या prompt के काम करती है, और इसकी फ़ाइल किसी अन्य मशीन पर बेकार है, इसलिए इसे कॉपी करके कहीं और उपयोग नहीं किया जा सकता। आपके रूप में इस कंप्यूटर पर चलने वाला प्रोग्राम चलने के दौरान अब भी इसका उपयोग कर सकता है। TPM keys ECDSA हैं, Ed25519 नहीं, जिसे GitHub और OpenSSH दोनों स्वीकार करते हैं।

TPM के बिना कंप्यूटर, जैसे Apple Silicon Mac, को Omarchy से कोई key नहीं मिलती। अपनी स्वयं की लाएँ, passphrase के साथ।

अपने कंप्यूटरों के बीच key का उपयोग करने के लिए, SSH मेनू में Publish और Revoke दिखाने के लिए `gh auth login` से sign in करें।

1. प्रत्येक कंप्यूटर पर _Setup > Security > SSH > Publish Key to GitHub_ चुनें, या `omarchy security ssh publish` चलाएँ। यह key बनाता है यदि अभी तक एक नहीं है, इसे कॉपी करता है, और इसे जोड़ने के लिए GitHub का पृष्ठ खोलता है। इसे कंप्यूटर के नाम से शीर्षक दें, ताकि आप उन्हें अलग-अलग पहचान सकें। यही आपको SSH पर `git push` करने देता है।
2. उस कंप्यूटर पर जहाँ आप log in करना चाहते हैं, _Setup > Security > SSH > Allow Logins_ चुनें और GitHub से अपनी keys प्राप्त करना चुनें।
3. जब आप कोई कंप्यूटर जोड़ते या हटाते हैं, तो उन कंप्यूटरों पर जहाँ आप log in करते हैं, _Setup > Security > SSH > Sync Keys from GitHub_ चुनें (या `omarchy security ssh sync` चलाएँ)। यह तब से प्रकाशित keys जोड़ता है और GitHub से हटाई गई keys हटाता है। आपने हाथ से जोड़ी गई keys को अकेला छोड़ दिया जाता है। प्रत्येक account अपने GitHub account ID से बँधा होता है, इसलिए यदि कोई अन्य व्यक्ति कभी आपका username ले लेता है, तो sync उनकी keys को अंदर आने देने के बजाय मना कर देता है। अपने स्वयं के account का नाम बदलने के बाद, नया नाम sync करें।

कंप्यूटर को हटाने, या खोए हुए कंप्यूटर को काटने के लिए, _Setup > Security > SSH > Revoke Key on GitHub_ चुनें (या `omarchy security ssh revoke` चलाएँ)। यह आपकी keys का GitHub पृष्ठ खोलता है और इस कंप्यूटर का fingerprint दिखाता है, ताकि आप सही वाली को हटा सकें, फिर चरण 3 की तरह sync करें। यदि आप अपने GitHub account पर अंतिम key हटाते हैं, तो sync आपको बाहर lock करने के बजाय मना कर देता है, इसलिए `~/.ssh/authorized_keys` से उसकी `github:` लाइन हाथ से हटाएँ।

यदि synced account पर प्रत्येक key के पास पहले से स्थानीय SSH प्रतिबंध हैं, तो sync उसके GitHub account ID को `~/.ssh/authorized_keys` में `# omarchy-ssh-sync` टिप्पणी में रिकॉर्ड करता है। अपनी प्रतिबंधित keys रखते हुए sync रोकने के लिए उस टिप्पणी को हटाएँ।

GitHub उन keys को हटा देता है जिनका एक वर्ष तक उसके साथ उपयोग नहीं किया गया है। एक कंप्यूटर जो केवल आपके अन्य कंप्यूटरों में log in करता है, वह इस तरह हट जाएगा, और अगला sync उसकी पहुँच हटा देगा।

## SSH agent

TPM वाले कंप्यूटर पर, Omarchy तुरंत उपयोग के लिए तैयार एक SSH agent चलाता है: TPM agent, जो इस कंप्यूटर की key रखता है। `ssh-add` से जोड़ी गई अन्य keys उसके पीछे OpenSSH के स्वयं के agent पर जाती हैं, इसलिए एक agent दोनों की सेवा करता है, और आप प्रति login एक बार key का passphrase टाइप करते हैं।

यदि आपने पहले पुराना gcr agent सेट किया था, तो Omarchy ने उसे अकेला छोड़ दिया। स्थानांतरित करने के लिए _Setup > Security > SSH > Switch to TPM_ चुनें, फिर log out करें और वापस log in करें। यह इस कंप्यूटर की key बनाता है, और यदि `~/.ssh/config` ssh को gcr भेजता है, तो यह उस लाइन को TPM agent की ओर इंगित करता है और पुरानी फ़ाइल को `~/.ssh/config.bak` के रूप में रखता है। प्रत्येक login के बाद `ssh-add path/to/private-key` चलाएँ ताकि वह key अनलॉक हो जिसे gcr आपकी keyring से अनलॉक करता था।

यदि आप SSH के लिए 1Password का उपयोग करते हैं, तो `~/.ssh/config` में इसकी `IdentityAgent` लाइन ssh को इस कंप्यूटर की key से आगे भेजती है, और `omarchy security ssh key` ऐसा कहता है। TPM key का उपयोग करने के लिए उस लाइन को हटाएँ, या दोनों रखें: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` दिखाता है कि TPM agent को 1Password की keys तक भी कैसे पहुँचने दें।

## फ़ायरवॉल

फ़ायरवॉल default रूप से चालू है और सभी आने वाले ट्रैफ़िक को अवरुद्ध करता है, कुछ अपवादों के साथ:

| अंदर आने की अनुमति | कारण |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) फ़ाइल साझाकरण |
| Multicast DNS (port 5353) | प्रिंटरों और आपके network पर अन्य उपकरणों को एक-दूसरे को खोजने देता है। यह वहाँ आपके कंप्यूटर का नाम भी घोषित करता है। |
| Ping, DHCP, और UPnP discovery | UFW की मानक अनुमतियाँ, जिसमें आपके router से पता प्राप्त करना शामिल है |
| Docker containers से DNS queries | केवल Docker bridge पते (172.17.0.1) पर स्वीकार की जाती हैं, कंप्यूटर का स्वयं का resolver, Docker द्वारा अपने containers को दिए गए private पता श्रेणियों से |

दो और चीज़ें बंद हैं जिनके खुले होने की आप अपेक्षा कर सकते हैं:

- **SSH बंद है** जब तक आप इसे _Setup > Security > SSH > Allow Logins_ के माध्यम से चालू नहीं करते, जो आपकी SSH key को अधिकृत करता है, password logins बंद करता है, और केवल तब port 22 खोलता है (brute force के विरुद्ध rate limited)। उसी मेनू में _Stop Logins_ इसे फिर से बंद कर देता है।
- **Docker गलती से दुनिया के लिए ports नहीं खोल सकता।** Omarchy आपके containers को उजागर होने से रोकने के लिए [ufw-docker](https://github.com/chaifeng/ufw-docker) setup का उपयोग करता है।

## आपका सॉफ़्टवेयर कहाँ से आता है

Default रूप से, Omarchy केवल Arch के स्वयं के core/extra/multilib repositories (ARM मशीनों पर Arch Linux ARM के) और अपने स्वयं के Omarchy Package Repository के packages पर निर्भर करता है। built-in browser और editor installers भी इन repositories का उपयोग करते हैं। आप अब भी _Install > AUR_ का उपयोग करके AUR से सॉफ़्टवेयर इंस्टॉल कर सकते हैं।

Omarchy का distribution infrastructure (ISOs, Omarchy packages, Arch mirror) Cloudflare के CDN पर hosted है, उसके DDoS सुरक्षा के पीछे, जो इसे उपलब्ध रखता है। सब कुछ signed है, देखें [हस्ताक्षर कुंजियाँ](#signing-keys)।

## पहले से उपयोग की गई मशीन को आगे सौंपना

यदि आप अपनी मशीन किसी और को सौंप रहे हैं, तो आपको इसे फिर से इंस्टॉल नहीं करना पड़ेगा। Omarchy मेनू में _Remove > Factory Reset_ चलाएँ, पुष्टि करने के लिए `reset` टाइप करें, पूछे जाने पर अपना drive encryption password दर्ज करें, और reboot करें।

यह प्रत्येक user account और `/home` में सब कुछ मिटा देता है, इंस्टॉलेशन के बाद से आपने किए सभी packages और सिस्टम परिवर्तन फेंक देता है, और मशीन की पहचान साफ़ कर देता है: network connections, host keys, और सब कुछ। जो वापस आता है वह पहली boot से setup wizard है, अपने नए मालिक के लिए अपना नाम और एक पासवर्ड दर्ज करने के लिए तैयार, जो ड्राइव को भी अनलॉक करता है यदि वह एन्क्रिप्टेड है।

पहले जानने योग्य तीन बातें:

- यह installer द्वारा लिए गए baseline [snapshot](48-system-snapshots.md) को restore करके काम करता है, इसलिए यह केवल Omarchy ISO से इंस्टॉल की गई मशीनों पर उपलब्ध है।
- Factory reset एक secure erase नहीं है। एक unencrypted ड्राइव पर यह आपकी फ़ाइलें हटाता है, और एक encrypted ड्राइव पर यह वहाँ जो था उसे फिर से एन्क्रिप्ट किए बिना पासवर्ड बदलता है। यदि डेटा संवेदनशील था, तो फिर से इंस्टॉल करने और मशीन सौंपने से पहले ड्राइव निर्माता की secure erase प्रक्रिया का उपयोग करें।
- यदि आपने Secure Boot चालू किया था, तो reset से पहले [इसे बंद करें](#turn-off-secure-boot)। एक मशीन जिसे Secure Boot के लिए systemd-boot पर ले जाया गया था, वह अपने मूल bootloader पर वापस जाती है, इसलिए इसका अगला मालिक शुरुआत से Secure Boot सेट करता है।

## हस्ताक्षर कुंजियाँ

प्रत्येक Omarchy ISO और package signed है, ताकि आप जाँच सकें कि आपने जो डाउनलोड किया वह वही है जो Omarchy ने प्रकाशित किया। सभी ISO signatures और Omarchy repo packages के लिए public key `40DFB630FF42BCFFB047046CF0134EE680CAC571` है ([openpgp.org पर सत्यापित करें](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))। `omarchy/omarchy-keyring` package में यह भी शामिल है, और इसी तरह कोई भी भविष्य का key परिवर्तन आपकी मशीन तक पहुँचता है।

आप किसी भी ISO release के लिए signature उसके URL में `.sig` जोड़कर पा सकते हैं, जैसे `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, या `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`। China edition के ISOs इसके बजाय `omarchy-cn` से शुरू होते हैं, जैसे `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`।

## Secure Boot

Secure Boot आपके कंप्यूटर को यह जाँचने देता है कि bootloader (वह छोटा प्रोग्राम जो Omarchy शुरू करता है) और kernel शुरू करने से पहले signed हैं, ताकि boot पर छेड़छाड़ की गई कोई चीज़ load न हो सके। आपको रोज़मर्रा के उपयोग के लिए इसकी आवश्यकता नहीं है, लेकिन कुछ games को होती है, जैसे [Fortnite](23-gaming.md#fortnite)।

यह अधिकांश Intel और AMD PCs पर, और TPM 2.0, ARM SMMU, और signed ARM64 kernel (`linux-omarchy-efi-signed`, जैसे समर्थित Snapdragon laptops) वाले UEFI ARM64 machines पर काम करता है। यह Macs, Raspberry Pi, Steam Deck, या TPM 2.0 या UEFI Secure Boot key management के बिना ARM machines पर उपलब्ध नहीं है।

इसे सेट करने का सबसे आसान तरीका Omarchy मेनू (`Super + Space`) में _Setup > Security > Secure Boot_ है, जो आपको setup के माध्यम से मार्गदर्शन करता है और प्रत्येक reboot के बाद फिर से खुलता है। यदि वह मेनू आइटम वहाँ नहीं है, तो Secure Boot इस इंस्टॉल पर उपलब्ध नहीं है। नीचे दिए गए चरण हाथ से किए गए वही काम हैं। MSI boards पर, [Secure Boot चालू करें](#turn-on-secure-boot) के चरण 4 में firmware preset भी जाँचें।

कई चरण आपकी UEFI settings में होते हैं, firmware setup screen जिसे पहले BIOS कहा जाता था। `systemctl reboot --firmware-setup` सीधे इसमें restart करता है।

### शुरू करने से पहले

जानें आप क्या छोड़ते हैं:

- Secure Boot चालू होने पर Hibernation काम नहीं करता।
- कुछ पुराने snapshots restore नहीं किए जा सकते।

फिर इनमें से प्रत्येक जाँचें:

- **BitLocker के साथ Windows?** अपनी UEFI settings में कुछ भी बदलने से पहले [BitLocker निलंबित करें](#windows-and-bitlocker)।
- **अप टू डेट?** `omarchy update` चलाएँ और यदि यह कहे तो reboot करें।
- **TPM 2.0 और IOMMU चालू हैं?** अपनी UEFI settings में, **TPM 2.0**, आपके कंप्यूटर में सुरक्षा चिप (अक्सर Intel PTT या AMD fTPM कहलाती है), और **IOMMU** चालू करें, जो यह बाड़ लगाता है कि उपकरण memory में क्या पहुँच सकते हैं (Intel VT-d या AMD-Vi)।
- **क्या आप Secure Boot keys साफ़ कर सकते हैं?** आपकी UEFI settings को आपको ऐसा करने देना चाहिए। कुछ laptops, जैसे कई Razer Blades, नहीं देते, और अभी Secure Boot का उपयोग नहीं कर सकते।
- **अभी भी MBR डिस्क के साथ Limine पर हैं?** Omarchy Secure Boot के लिए systemd-boot पर स्विच करने से पहले, आपकी EFI system partition रखने वाली डिस्क को GPT का उपयोग करना चाहिए। यदि यह MBR (`dos`) पाता है तो स्विच परिवर्तन करने से पहले रुक जाता है।
- **कौन सा bootloader?** `omarchy boot backend` चलाएँ। यदि यह `limine` कहता है, तो आपको नीचे दिए गए चरणों के बजाय मेनू का उपयोग करना होगा, क्योंकि यह पहले आपके कंप्यूटर को systemd-boot पर ले जाता है, वह bootloader जिसकी Secure Boot को आवश्यकता है। इसमें दो reboots लगते हैं और इसे पूर्ववत नहीं किया जा सकता। यह स्थानांतरण आपके पुराने snapshots हटाता है, और Windows boot मेनू से हट सकता है, इसलिए शुरू करने से पहले सुनिश्चित करें कि आपके कंप्यूटर का स्वयं का boot मेनू Windows शुरू कर सकता है।

### Secure Boot चालू करें

1. जाँचें कि आपका कंप्यूटर तैयार है या नहीं।

   ```bash
   sudo omarchy boot secure --check
   ```

   यदि यह कुछ नहीं छापता, तो आप तैयार हैं। यदि यह किसी समस्या की रिपोर्ट करता है, तो उसे ठीक करें (देखें [समस्या निवारण](#troubleshooting)) और जाँच फिर से चलाएँ।

2. यदि आपने पहले ही Omarchy Secure Boot सेट कर लिया है और उसकी keys रखी हैं, या आप अपनी keys को `sbctl` से प्रबंधित करते हैं, तो चरण 3 पर जाएँ। यदि आप अन्य custom Secure Boot keys पर निर्भर हैं, तो यहाँ रुकें और उन keys का प्रबंधन करने वाले से जाँच करें। उन्हें बदलने से कोई अन्य ऑपरेटिंग सिस्टम boot होना बंद हो सकता है। अन्यथा, `systemctl reboot --firmware-setup` से अपनी UEFI settings में reboot करें और Setup Mode में प्रवेश करने के लिए नीचे अपने firmware के चरणों का पालन करें। अपने अंतिम परिवर्तन सहेजें और Omarchy boot करें।

3. Omarchy में वापस आकर, Secure Boot keys enroll करें:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 पर, `systemctl reboot --firmware-setup` से सीधे UEFI settings में reboot करें और Omarchy boot करने से पहले **Secure Boot** को **Enabled** पर सेट करें। **Clear All Secure Boot Keys** के तुरंत बाद पहली boot पर, HP firmware एक बार नई enrolled keys मिटा सकता है (सीधे UEFI में प्रवेश करने पर भी); यदि UEFI अभी भी **Platform Key: Not Enrolled** दिखाता है, तो बिना सहेजे बाहर निकलें, एक बार और फिर से enroll करें, फिर UEFI में **Secure Boot** सक्षम करें। अन्य models पर, सामान्य रूप से reboot करें।

4. अधिकांश कंप्यूटर इसके बाद Secure Boot स्वयं चालू कर देते हैं। यदि आपका नहीं करता, तो इसे अपनी UEFI settings में चालू करें। ASUS boards पर, **OS Type** को **Windows UEFI Mode** पर भी सेट करें।

   MSI boards पर, यदि आपकी UEFI settings में **Secure Boot Preset** विकल्प है, तो सुनिश्चित करें कि यह **Maximum Security** पर सेट है, भले ही Secure Boot स्वचालित रूप से चालू हो गया हो। यदि आपने BitLocker निलंबित किया था तो उसे फिर से शुरू करने से पहले यह करें। **Hardware/OS Compatibility** preset उन boot components को अनुमति दे सकता है जो signature जाँच में विफल होते हैं।

5. जाँचें कि यह काम कर रहा है। प्रत्येक लाइन को `PASS` कहना चाहिए:

   ```bash
   sudo omarchy boot secure status
   ```

6. यदि आपने BitLocker निलंबित किया था, तो Windows में boot करें और [इसे फिर से चालू करें](#windows-and-bitlocker)।

### Secure Boot keys साफ़ करना

Setup Mode में प्रवेश करने के लिए अपने firmware के चरणों का उपयोग करें। अन्य brands पर, वह विकल्प चुनें जो **all** Secure Boot keys साफ़ करता है। **Restore Factory Keys** केवल तभी चुनें जब वे चरण ऐसा कहते हों। **Reset All Keys** और **Reset BIOS Defaults** से बचें। मेनू नाम models के बीच भिन्न होते हैं, इसलिए यदि आपको विकल्प नहीं मिलता तो अपने कंप्यूटर का manual जाँचें।

| ब्रांड | इसे कहाँ खोजें |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** सक्षम करें, फिर **Delete All Keys**। Custom Mode चालू छोड़ें। InsydeH2O _Security_ मेनू वाले models पर (जैसे XPS 13 DX13260), **Secure Boot** को **Enabled** पर सेट करें, **Select Secure Mode** को **Audit Mode** पर सेट करें, फिर _Expert Key Management_ के अंतर्गत **Custom Mode** सक्षम करें और **Delete all Keys** को **YES** पर सेट करें; reboot पर दिखाया गया कोई भी confirmation code स्वीकार करें। देखें [समस्या निवारण](#troubleshooting)। यदि बाद में graphics card वाले desktop पर startup पर screen काली रहती है, तो monitor को motherboard में लगाएँ। |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**। कुछ models पर, **Reset to Setup Mode** उन सभी को साफ़ नहीं करता। |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, फिर _Key Management > Clear Secure Boot Keys_। |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, **Provision Factory Default Keys** बंद करें, फिर _Key Management > Delete All Secure Boot Variables_। |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, फिर _Key Management > Reset to Setup Mode_। यदि यह **Reset without saving** का प्रस्ताव देता है तो नहीं उत्तर दें। |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, फिर _Key Management > Clear Secure Boot Keys_। |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (या OmniBook पर _Boot Options_): **Clear All Secure Boot Keys**, फिर reboot करने पर पुष्टि करें। |
| **Framework** | _Security > Secure Boot > PK Options_: केवल **Platform Key (PK)** हटाएँ। PK हटाते समय **Enforce Secure Boot** को जैसा है वैसा छोड़ें। **Erase all Secure Boot Settings** से बचें, जो प्रभावित firmware पर Secure Boot स्थिति को Linux से छिपा सकता है। यदि आपने पहले ही keys मिटा दी हैं, तो **Enforce Secure Boot** बंद करें, **Restore Secure Boot to Factory Settings** चुनें, फिर सहेजें और Omarchy एक बार boot करें। PK हटाने के लिए firmware पर लौटें और जब तक Omarchy अपनी keys enroll नहीं करता तब तक **Enforce Secure Boot** बंद छोड़ें। Enroll करने और reboot करने के बाद, यदि Secure Boot बंद रहता है तो UEFI में **Enforce Secure Boot** फिर से चालू करें। |

### Windows और BitLocker

BitLocker Windows का डिस्क एन्क्रिप्शन है, और boot setup बदलने पर यह अपनी recovery key माँग सकता है। इसलिए यदि आप BitLocker के साथ Windows का भी उपयोग करते हैं, तो Secure Boot सेट करते समय इसे निलंबित करें। (यहाँ निलंबित करना पर्याप्त है। Windows के बगल में Omarchy इंस्टॉल करना अलग है: उसके लिए, BitLocker को [पूरी तरह बंद](04-dual-boot-install.md#bitlocker) करना पड़ता है।)

पहले, अपनी 48-अंकों की recovery key इस कंप्यूटर के अलावा कहीं और सहेजें। फिर, कोई भी UEFI settings बदलने से पहले, Windows में administrator के रूप में terminal खोलें और चलाएँ:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

जब आप BitLocker फिर से चालू करने के लिए तैयार हों, तो अपने कंप्यूटर के स्वयं के boot मेनू से Windows शुरू करें और administrator terminal में यह चलाएँ।

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot बंद करें

1. यदि आप BitLocker के साथ Windows का उपयोग करते हैं, तो पहले [इसे निलंबित करें](#windows-and-bitlocker)।
2. `systemctl reboot --firmware-setup` से अपनी UEFI settings में reboot करें और **Secure Boot** को **Disabled** पर सेट करें।
3. Omarchy में वापस आकर, चलाएँ:

   ```bash
   sudo omarchy boot secure disable
   ```

4. यदि आपने BitLocker निलंबित किया था, तो Windows में boot करें और [इसे फिर से चालू करें](#windows-and-bitlocker)।

### समस्या निवारण

| समस्या | समाधान |
|---|---|
| जाँच DKMS modules का उल्लेख करती है | DKMS modules वे drivers हैं जो आपके कंप्यूटर ने स्वयं बनाए हैं, और Secure Boot उन्हें load नहीं कर सकता। इसके द्वारा नामित `-dkms` package और `/var/lib/dkms` में उसके बचे हुए folder को हटाएँ, या इसे Omarchy के signed संस्करण से बदलें, जैसे `nvidia-open-dkms` के लिए `linux-omarchy-nvidia-open`। Xbox controllers के लिए, `omarchy install gaming xbox-controllers` चलाएँ। Signed drivers को `linux-omarchy` का आपका एकमात्र kernel होना, और updates से रोका न जाना आवश्यक है। |
| TPM 2.0 गायब है | अपनी UEFI settings में **TPM 2.0** (Intel PTT या AMD fTPM) चालू करें। यदि PCR bank setting है, तो **SHA-256** चुनें। |
| IOMMU अनुपलब्ध है | अपनी UEFI settings में **Intel VT-d** या **AMD-Vi** चालू करें। |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` चलाएँ और reboot करें। |
| enrollment के दौरान `immutable` key त्रुटि | एक मौजूदा firmware key enrollment को अवरुद्ध कर सकती है। यदि आप नई keys के साथ सेट कर रहे हैं, तो Setup Mode में प्रवेश करने के लिए [अपने firmware के निर्देशों](#clearing-secure-boot-keys) का पालन करें। |
| Setup आपसे keys साफ़ करने के लिए कहता रहता है, या UEFI केवल **Audit Mode** प्रदान करता है | प्रभावित Dell firmware पर, सभी Secure Boot keys साफ़ करें और UEFI में **Audit Mode** चुनें। XPS 13 DX13260 InsydeH2O firmware (_Security_ tab) पर, **Secure Boot** को **Enabled** पर सेट करें, **Select Secure Mode** को **Audit Mode** पर सेट करें, फिर _Expert Key Management_ के अंतर्गत **Custom Mode** को **Enabled** पर और **Delete all Keys** को **YES** पर सेट करें, और reboot पर दिखाया गया confirmation code स्वीकार करें। जब तक firmware Audit Mode में है, Secure Boot enforcement बंद रहता है। Omarchy boot करें और _Setup > Security > Secure Boot_ खोलें। यदि प्रस्ताव दिया जाए तो **Re-enroll Secure Boot keys** चुनें, फिर **Enable Secure Boot now?** की पुष्टि करें और wizard के reboot निर्देशों का पालन करें। |
| reboot करने के बाद `SecureBoot=0` | अपनी UEFI settings में **Secure Boot** चालू करें। ASUS boards पर, **OS Type** को **Windows UEFI Mode** पर भी सेट करें। |
| `extra signature` त्रुटि | किसी अन्य tool, जैसे `sbctl sign`, ने Omarchy की boot फ़ाइलों को फिर से sign किया है। `sudo omarchy boot secure status` चलाएँ और `sbctl tracking` लाइन पर सूचीबद्ध प्रत्येक path के लिए `sudo sbctl remove-file <path>` का उपयोग करें। यदि त्रुटि kernel का नाम लेती है, तो इसे `sudo pacman -S linux-omarchy` से फिर से इंस्टॉल करें। यदि यह loader का नाम लेती है, तो `sudo pacman -S systemd-boot-omarchy-signed` चलाएँ। फिर `sudo omarchy boot rebuild` चलाएँ। Omarchy की फ़ाइलों पर `sbctl sign` का उपयोग न करें। |
| Factory reset या snapshot restore चलने से मना करता है | पहले [Secure Boot बंद करें](#turn-off-secure-boot)। |
