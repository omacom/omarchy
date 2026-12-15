# सुरक्षा

Omarchy सुरक्षा को अत्यंत गंभीरता से लेता है। यह एक ऐसा operating system बनना चाहता है जिसका उपयोग आप _असली काम_ को _असली दुनिया_ में करने के लिए कर सकें, जहाँ laptop के खो जाने से सुरक्षा आपात स्थिति पैदा न हो। बिना कुछ सेट अप किए, सीधे शुरुआत से:

- **वर्तमान Omarchy ISO आपके system और आपकी files को encrypt करता है।** यह LUKS का उपयोग करता है, जो मानक Linux disk encryption है। यदि आपका computer खो जाता है या चोरी हो जाता है तो आपका disk password आपकी files की रक्षा करता है। पुराने installs शायद encryption के बिना सेट अप किए गए होंगे।
- **फ़ायरवॉल चालू है।** घर के network को जितनी आवश्यकता होती है, उसके अलावा आने वाला सारा traffic रोका जाता है। [फ़ायरवॉल](#the-firewall) देखें।
- **सुरक्षा सुधार तेज़ी से आते हैं।** Arch, वह distribution जिस पर Omarchy बना है, एक rolling distribution है, इसलिए किसी भी भेद्यता के लिए सुधार उसके package होते ही उपलब्ध हो जाता है। `omarchy update` चलाएँ और वह आपके पास आ जाएगा।
- **आपका software स्रोतों की एक छोटी सूची से आता है।** [आपका software कहाँ से आता है](#where-your-software-comes-from) देखें।

इस अध्याय का शेष भाग वह है जिसे आप बदल सकते हैं: आपके passwords, machine कब वे माँगता है, किसी machine को आगे कैसे सौंपें, और Secure Boot। fingerprint और FIDO2 login के लिए, [hardware authentication](38-hardware-authentication.md) देखें।

## अपने passwords बदलना

एक encrypted install में दो passwords होते हैं: एक boot पर drive को unlock करता है, दूसरा login और `sudo` के लिए होता है। Setup उन्हें एक समान बनाता है, और Omarchy menu (`Super + Space`) में _Update > Password_ उन दोनों को एक साथ बदलता है, ताकि वे एक समान बने रहें। यह वर्तमान drive password माँगता है, फिर नया password माँगता है, drive का password बदलता है, और फिर आपके login password को उसके अनुरूप सेट करता है।

- drive encryption रहित machine पर, यह केवल आपका login password बदलता है।
- यदि कोई बदलाव बीच में रुक जाता है, तो _Update > Password_ फिर से चलाएँ। यह वह password माँगता है जो अब drive को unlock करता है, बदलाव को पूरा करता है, और आपके login password को उस पर सेट करता है।
- किसी अन्य encrypted drive का password बदलने के लिए, terminal में `omarchy drive password` चलाएँ।

## password रहित sudo

कभी-कभी आप चाहते हैं कि `sudo` पूछना बंद कर दे, सबसे अक्सर तब जब कोई AI agent आपके लिए system का लंबा काम कर रहा हो। _Setup > Security > Passwordless Sudo_ पूछता है कि कितनी देर तक पहुँच की अनुमति देनी है: **15 मिनट**, **1 घंटा**, **1 दिन**, या **स्थायी रूप से**। जब तक पहुँच सक्रिय रहती है, top bar में अन्य indicators के बगल में एक लाल चेतावनी icon दिखाई देता है। पहुँच बंद करने के लिए उस पर click करें या command फिर से चलाएँ। आप `omarchy security passwordless sudo 30` के साथ अपनी स्वयं की मिनटों की संख्या (1 से 1440 तक) भी दे सकते हैं, या `omarchy security passwordless sudo permanent` का उपयोग कर सकते हैं।

समयबद्ध पहुँच स्वचालित रूप से समाप्त हो जाती है, जिसमें वह स्थिति भी शामिल है जब समय सीमा पार करने वाले suspend से वापस आते ही ऐसा होता है। computer को restart करने से यह पहले ही समाप्त हो जाती है। स्थायी पहुँच reboots के बाद भी बनी रहती है और जब तक आप उसे बंद न करें, तब तक सक्षम रहती है।

एक Omarchy update समयबद्ध पहुँच को पहले ही समाप्त कर सकता है। और यदि command कोई authorization या cleanup error बताता है, तो फिर से प्रयास करने से पहले उसे हल करें: error का अर्थ यह नहीं है कि password रहित पहुँच बंद है।

इस बारे में स्पष्ट दृष्टि रखें: जब यह चालू होता है, तो आपके user के रूप में चल रही कोई भी चीज़ बिना पूछे root के रूप में कुछ भी कर सकती है। यही इसका पूरा उद्देश्य है, और यही इसका पूरा जोखिम भी है।

## password रहित login

कुछ machines को तब शुरू होना पड़ता है जब disk password लिखने के लिए वहाँ कोई न हो: कोई remote machine, कोई home server, या कोई ऐसी machine जिसे आपने किसी agent को सौंप दिया हो। _Setup > Security > Passwordless Login_ boot image में disk को unlock करने वाली एक key डालता है, ताकि machine सीधे आपके desktop पर boot हो जाए, **अगले boot** के लिए, **अगले 3 boots** के लिए, या **हमेशा** के लिए। नींद से जागने पर भी यह आपका password पूछना बंद कर देता है। इसे बंद करने के लिए इसे फिर से चलाएँ, जिससे disk से key हट जाती है।

जब यह चालू होता है, तो encryption उस व्यक्ति के विरुद्ध machine की रक्षा नहीं करता जो उसे ले जाता है: key उसके साथ चलती है। इसे केवल उतनी देर के लिए चालू करें जितनी देर आपको इसकी आवश्यकता हो। (ऐसी machines के अप्राप्य installs के लिए, [unattended installs](06-unattended-installs.md) देखें।)

## SSH keys

TPM वाले प्रत्येक computer, 2016 से अधिकांश laptops में अंतर्निहित सुरक्षा chip, की अपनी SSH key हो सकती है, जो उस chip से बंधी होती है। आपके computers के बीच कभी कोई गुप्त चीज़ copy नहीं होती, और laptop खोने का अर्थ एक key हटाना होता है। इस computer की public key देखने के लिए `omarchy security ssh key` चलाएँ। पहली बार, यह एक key बनाता है।

यह key बिना किसी passphrase या prompt के काम करती है, और इसकी file किसी अन्य machine पर बेकार है, इसलिए इसे copy करके कहीं और उपयोग नहीं किया जा सकता। इस computer पर आपके रूप में चल रहा कोई program, जब तक वह चलता है, तब तक इसका उपयोग कर सकता है। TPM keys ECDSA होती हैं, Ed25519 नहीं, जिन्हें GitHub और OpenSSH दोनों स्वीकार करते हैं।

TPM रहित computer, जैसे Apple Silicon Mac, को Omarchy से कोई key नहीं मिलती। passphrase के साथ अपनी स्वयं की key लाएँ।

अपने computers के बीच key का उपयोग करने के लिए, SSH menu में Publish और Revoke दिखाने के लिए `gh auth login` से sign in करें।

1. प्रत्येक computer पर _Setup > Security > SSH > Publish SSH Key to GitHub_ चुनें, या `omarchy security ssh publish` चलाएँ। यदि अभी तक कोई key नहीं है तो यह एक बनाता है, उसे copy करता है, और उसे जोड़ने के लिए GitHub का page खोलता है। उसे computer के नाम से शीर्षक दें, ताकि आप उन्हें अलग-अलग पहचान सकें। यही वह चीज़ है जो आपको SSH पर `git push` करने देती है।
2. जिस computer में आप login करना चाहते हैं, उस पर _Setup > Security > SSH > Allow SSH Logins_ चुनें और GitHub से अपनी keys लेने का विकल्प चुनें।
3. जब आप कोई computer जोड़ते या हटाते हैं, तो जिन computers में आप login करते हैं, उन पर _Setup > Security > SSH > Sync SSH Keys from GitHub_ चुनें (या `omarchy security ssh sync` चलाएँ)। यह तब से प्रकाशित keys जोड़ता है और GitHub से आपके द्वारा हटाई गई keys हटाता है। आपके द्वारा हाथ से जोड़ी गई keys को अकेला छोड़ दिया जाता है। प्रत्येक account उसकी GitHub account ID से बंधा होता है, इसलिए यदि कोई अन्य व्यक्ति कभी आपका username ले लेता है, तो sync उनकी keys को अंदर आने देने के बजाय मना कर देता है। अपने स्वयं के account का नाम बदलने के बाद, नए नाम को sync करें।

किसी computer को हटाने, या खोए हुए computer की पहुँच काटने के लिए, _Setup > Security > SSH > Revoke SSH Key on GitHub_ चुनें (या `omarchy security ssh revoke` चलाएँ)। यह आपकी keys का GitHub page खोलता है और इस computer का fingerprint दिखाता है, ताकि आप सही key हटा सकें, फिर चरण 3 के अनुसार sync करें। यदि आप अपने GitHub account की अंतिम key हटा देते हैं, तो sync आपको बाहर lock करने के बजाय मना कर देता है, इसलिए `~/.ssh/authorized_keys` से उसकी `github:` पंक्ति हाथ से हटाएँ।

यदि synced account की प्रत्येक key पर पहले से स्थानीय SSH प्रतिबंध हैं, तो sync `~/.ssh/authorized_keys` में `# omarchy-ssh-sync` टिप्पणी में उसकी GitHub account ID दर्ज करता है। अपनी प्रतिबंधित keys रखते हुए sync रोकने के लिए वह टिप्पणी हटाएँ।

GitHub उन keys को हटाता है जिनका उसके साथ एक वर्ष तक उपयोग नहीं किया गया है। कोई computer जो केवल आपके अन्य computers में ही login करता है, वह इस तरह हट जाएगा, और अगला sync उसकी पहुँच हटा देगा।

## SSH agent

TPM वाले computer पर, Omarchy सीधे एक SSH agent चलाता है: TPM agent, जो इस computer की key रखता है। `ssh-add` से आपके द्वारा जोड़ी गई अन्य keys उसके पीछे OpenSSH के अपने agent के पास जाती हैं, इसलिए एक agent दोनों की सेवा करता है, और आप प्रति login एक बार key का passphrase लिखते हैं।

यदि आपने पहले पुराना gcr agent सेट अप किया था, तो Omarchy ने उसे अकेला छोड़ दिया। स्थानांतरित होने के लिए _Setup > Security > SSH > Switch SSH to TPM_ चुनें, फिर log out करके वापस log in करें। यह इस computer की key बनाता है, और यदि `~/.ssh/config` ssh को gcr के पास भेजता है, तो यह उस पंक्ति को TPM agent की ओर इंगित करता है और पुरानी file को `~/.ssh/config.bak` के रूप में रखता है। प्रत्येक login के बाद उस key को unlock करने के लिए `ssh-add path/to/private-key` चलाएँ जिसे gcr आपकी keyring से unlock करता था।

यदि आप SSH के लिए 1Password का उपयोग करते हैं, तो `~/.ssh/config` में उसकी `IdentityAgent` पंक्ति ssh को इस computer की key से आगे भेजती है, और `omarchy security ssh key` ऐसा कहता है। TPM key का उपयोग करने के लिए उस पंक्ति को हटाएँ, या दोनों रखें: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` दिखाता है कि TPM agent को 1Password की keys तक भी कैसे पहुँचने दें।

## फ़ायरवॉल

फ़ायरवॉल डिफ़ॉल्ट रूप से चालू है और कुछ अपवादों के साथ आने वाले सारे traffic को रोकता है:

| अंदर आने की अनुमति है | क्यों |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) file sharing |
| Multicast DNS (port 5353) | printers और आपके network पर अन्य devices को एक-दूसरे को खोजने देता है। यह वहाँ आपके computer का नाम भी घोषित करता है। |
| Ping, DHCP, और UPnP discovery | UFW की मानक अनुमतियाँ, जिसमें आपके router से address प्राप्त करना शामिल है |
| Docker containers से DNS queries | केवल Docker bridge address (172.17.0.1), computer के अपने resolver पर, Docker द्वारा अपने containers को दिए गए private address ranges से स्वीकार की जाती हैं |

दो और चीज़ें बंद हैं जिनके खुले होने की आप अपेक्षा कर सकते हैं:

- **SSH बंद है** जब तक आप इसे _Setup > Security > SSH > Allow SSH Logins_ के माध्यम से चालू न करें, जो आपकी SSH key को अधिकृत करता है, password logins बंद करता है, और केवल तभी port 22 खोलता है (brute force के विरुद्ध rate limited)। उसी menu में _Stop SSH Logins_ इसे फिर से बंद कर देता है।
- **Docker गलती से दुनिया के लिए ports नहीं खोल सकता।** Omarchy आपके containers को उजागर होने से बचाने के लिए [ufw-docker](https://github.com/chaifeng/ufw-docker) setup का उपयोग करता है।

## आपका software कहाँ से आता है

डिफ़ॉल्ट रूप से, Omarchy केवल Arch के अपने core/extra/multilib repositories (ARM machines पर Arch Linux ARM के) और अपने स्वयं के Omarchy Package Repository के packages पर निर्भर करता है। आप AUR से software install कर सकते हैं, लेकिन base install ऐसा नहीं करता। केवल कुछ वैकल्पिक installs, जैसे third-party browsers, AUR से लेते हैं।

Omarchy का distribution infrastructure (ISOs, Omarchy packages, Arch mirror) Cloudflare के CDN पर, उसके DDoS protection के पीछे hosted है, जो उसे उपलब्ध रखता है। सब कुछ signed है, [signing keys](#signing-keys) देखें।

## किसी ऐसी machine को आगे सौंपना जिसका आप पहले से उपयोग कर चुके हैं

यदि आप अपनी machine किसी अन्य व्यक्ति को सौंप रहे हैं, तो आपको उसे फिर से install नहीं करना पड़ता। Omarchy menu में _Remove > Factory Reset_ चलाएँ, पुष्टि करने के लिए `reset` लिखें, पूछे जाने पर अपना drive encryption password दर्ज करें, और reboot करें।

यह प्रत्येक user account और `/home` में सब कुछ मिटा देता है, installation के बाद से आपके द्वारा किए गए सभी packages और system परिवर्तनों को हटा देता है, और machine की पहचान साफ़ कर देता है: network connections, host keys, और सब कुछ। जो वापस आता है वह पहले boot का setup wizard है, जो अपने नए मालिक के लिए अपना स्वयं का नाम और password दर्ज करने के लिए तैयार है, जो drive के encrypted होने पर उसे भी unlock करता है।

पहले जानने योग्य तीन बातें:

- यह installer द्वारा लिए गए baseline [snapshot](48-system-snapshots.md) को restore करके काम करता है, इसलिए यह केवल Omarchy ISO से installed machines पर उपलब्ध है।
- Factory reset एक secure erase नहीं है। unencrypted drive पर यह आपकी files हटाता है, और encrypted drive पर यह वहाँ मौजूद चीज़ों को फिर से encrypt किए बिना password बदलता है। यदि data संवेदनशील था, तो फिर से install करने और machine सौंपने से पहले drive निर्माता की secure erase प्रक्रिया का उपयोग करें।
- यदि आपने Secure Boot चालू किया था, तो reset से पहले [उसे बंद करें](#turn-off-secure-boot)। Secure Boot के लिए systemd-boot पर ले जाई गई machine अपने मूल bootloader पर वापस जाती है, इसलिए उसका अगला मालिक Secure Boot को शुरुआत से सेट अप करता है।

## signing keys

प्रत्येक Omarchy ISO और package signed है, ताकि आप जाँच सकें कि आपने जो download किया है वही है जो Omarchy ने प्रकाशित किया था। सभी ISO signatures और Omarchy repo packages के लिए public key `40DFB630FF42BCFFB047046CF0134EE680CAC571` है ([openpgp.org पर सत्यापित करें](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))। `omarchy/omarchy-keyring` package में भी यह है, और इसी तरह भविष्य में key का कोई भी परिवर्तन आपकी machine तक पहुँचेगा।

आप किसी भी ISO release के लिए उसके URL में `.sig` जोड़कर signature पा सकते हैं, जैसे `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, या `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`। China edition के ISOs इसके बजाय `omarchy-cn` से शुरू होते हैं, जैसे `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`।

## Secure Boot

Secure Boot आपके computer को यह जाँचने देता है कि bootloader (Omarchy शुरू करने वाला छोटा program) और kernel उन्हें शुरू करने से पहले signed हैं, ताकि boot पर छेड़छाड़ की गई कोई चीज़ load न हो सके। आपको दैनिक उपयोग के लिए इसकी आवश्यकता नहीं है, लेकिन कुछ games को होती है, जैसे [Fortnite](23-gaming.md#fortnite)।

यह अधिकांश Intel और AMD PCs पर, और TPM 2.0, ARM SMMU, और signed ARM64 kernel (`linux-omarchy-efi-signed`, जैसे समर्थित Snapdragon laptops) वाले UEFI ARM64 machines पर काम करता है। यह Macs, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, या TPM 2.0 या UEFI Secure Boot key management रहित ARM machines पर उपलब्ध नहीं है। ZBook को एक sleep workaround की आवश्यकता है जो Secure Boot से टकराता है।

इसे सेट अप करने का सबसे आसान तरीका Omarchy menu (`Super + Space`) में _Setup > Security > Secure Boot_ है, जो नीचे दी गई हर चीज़ में आपका मार्गदर्शन करता है और प्रत्येक reboot के बाद फिर से खुलता है। यदि वह menu item वहाँ नहीं है, तो इस install पर Secure Boot उपलब्ध नहीं है। नीचे दिए गए चरण हाथ से की गई वही चीज़ हैं।

कई चरण आपकी UEFI settings में होते हैं, वह firmware setup screen जिसे पहले BIOS कहा जाता था। `systemctl reboot --firmware-setup` सीधे उसी में restart करता है।

### शुरू करने से पहले

जानें कि आप क्या छोड़ते हैं:

- Secure Boot चालू होने पर Hibernation काम नहीं करता।
- कुछ पुराने snapshots restore नहीं किए जा सकते।

फिर इनमें से प्रत्येक की जाँच करें:

- **BitLocker के साथ Windows?** अपनी UEFI settings में कुछ भी बदलने से पहले [BitLocker को suspend करें](#windows-and-bitlocker)।
- **अप टू डेट?** `omarchy update` चलाएँ और यदि यह कहे तो reboot करें।
- **TPM 2.0 और IOMMU चालू?** अपनी UEFI settings में, **TPM 2.0**, आपके computer में सुरक्षा chip (अक्सर Intel PTT या AMD fTPM कहा जाता है), और **IOMMU** चालू करें, जो memory में devices की पहुँच को सीमित करता है (Intel VT-d या AMD-Vi)।
- **क्या आप Secure Boot keys साफ़ कर सकते हैं?** आपकी UEFI settings को आपको इसकी अनुमति देनी चाहिए। कुछ laptops, जैसे कई Razer Blades, ऐसा नहीं करते, और अभी Secure Boot का उपयोग नहीं कर सकते।
- **MBR disk के साथ अभी भी Limine पर?** Omarchy के Secure Boot के लिए systemd-boot पर switch करने से पहले, आपके EFI system partition वाली disk को GPT का उपयोग करना चाहिए। यदि उसे MBR (`dos`) मिलता है तो switch परिवर्तन करने से पहले रुक जाता है।
- **कौन सा bootloader?** `omarchy boot backend` चलाएँ। यदि यह `limine` कहता है, तो आपको नीचे दिए गए चरणों के बजाय menu का उपयोग करना होगा, क्योंकि यह पहले आपके computer को systemd-boot पर ले जाता है, वह bootloader जिसकी Secure Boot को आवश्यकता होती है। इसमें दो reboots लगते हैं और इसे undo नहीं किया जा सकता। यह स्थानांतरण आपके पुराने snapshots हटाता है, और Windows boot menu से हट सकता है, इसलिए शुरू करने से पहले सुनिश्चित करें कि आपके computer का अपना boot menu Windows शुरू कर सकता है।

### Secure Boot चालू करें

1. जाँचें कि आपका computer तैयार है या नहीं।

   ```bash
   sudo omarchy boot secure --check
   ```

   यदि यह कुछ नहीं छापता है, तो आप तैयार हैं। यदि यह कोई समस्या बताता है, तो उसे ठीक करें ([Troubleshooting](#troubleshooting) देखें) और जाँच फिर से चलाएँ।

2. यदि आपने पहले से Omarchy Secure Boot सेट अप किया है और उसकी keys रखी हैं, या आप अपनी keys को `sbctl` से प्रबंधित करते हैं, तो चरण 3 पर जाएँ। यदि आप अन्य custom Secure Boot keys पर निर्भर हैं, तो यहाँ रुकें और उन keys को प्रबंधित करने वाले व्यक्ति से जाँच करें। उन्हें साफ़ करने से कोई अन्य operating system boot होने से रुक सकता है। अन्यथा, `systemctl reboot --firmware-setup` के साथ अपनी UEFI settings में reboot करें, नीचे दी गई तालिका के अनुसार सभी Secure Boot keys साफ़ करें, फिर save करके exit करें।

3. Omarchy में वापस आकर, Secure Boot keys enroll करें:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 पर, `systemctl reboot --firmware-setup` के साथ सीधे UEFI settings में reboot करें और Omarchy boot करने से पहले **Secure Boot** को **Enabled** पर सेट करें। **Clear All Secure Boot Keys** के तुरंत बाद पहले boot पर, HP firmware नई enrolled keys को एक बार मिटा सकता है (यहाँ तक कि सीधे UEFI में प्रवेश करने पर भी); यदि UEFI अभी भी **Platform Key: Not Enrolled** दिखाता है, तो बिना save किए exit करें, एक बार फिर enroll करें, फिर UEFI में **Secure Boot** सक्षम करें। अन्य models पर, सामान्य रूप से reboot करें।

4. अधिकांश computers इसके बाद स्वयं Secure Boot चालू कर देते हैं। यदि आपका नहीं करता है, तो इसे अपनी UEFI settings में चालू करें। ASUS boards पर, **OS Type** को **Windows UEFI Mode** पर भी सेट करें।

5. जाँचें कि यह काम कर रहा है। प्रत्येक पंक्ति को `PASS` कहना चाहिए:

   ```bash
   sudo omarchy boot secure status
   ```

6. यदि आपने BitLocker suspend किया था, तो Windows में boot करें और [उसे फिर से चालू करें](#windows-and-bitlocker)।

### Secure Boot keys साफ़ करना

वह विकल्प चुनें जो **सभी** keys साफ़ करता है। **Restore Factory Keys**, **Reset All Keys**, या **Reset BIOS Defaults** न चुनें। menu के नाम models के बीच भिन्न होते हैं, इसलिए यदि आपको यह नहीं मिलता है तो अपने computer के manual की जाँच करें।

| Brand | यह कहाँ मिलेगा |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** सक्षम करें, फिर **Delete All Keys**। Custom Mode को चालू रखें। InsydeH2O _Security_ menu वाले models (जैसे XPS 13 DX13260) पर, **Secure Boot** को **Enabled** पर सेट करें, **Select Secure Mode** को **Audit Mode** पर सेट करें, फिर _Expert Key Management_ के अंतर्गत **Custom Mode** सक्षम करें और **Delete all Keys** को **YES** पर सेट करें; reboot पर दिखाया गया कोई भी पुष्टि code स्वीकार करें। [Troubleshooting](#troubleshooting) देखें। यदि बाद में graphics card वाले desktop पर startup पर screen काली रहती है, तो monitor को motherboard में लगाएँ। |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**। कुछ models पर, **Reset to Setup Mode** उन सभी को साफ़ नहीं करता। |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, फिर _Key Management > Clear Secure Boot Keys_। |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, **Provision Factory Default Keys** बंद करें, फिर _Key Management > Delete All Secure Boot Variables_। |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, फिर _Key Management > Reset to Setup Mode_। यदि यह **Reset without saving** का प्रस्ताव देता है तो नहीं कहें। |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, फिर _Key Management > Clear Secure Boot Keys_। |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (या OmniBook पर _Boot Options_): **Clear All Secure Boot Keys**, फिर reboot करने पर पुष्टि करें। |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_। **Enforce Secure Boot** को चालू रखें। |

### Windows और BitLocker

BitLocker Windows का disk encryption है, और boot setup बदलने पर यह अपनी recovery key माँग सकता है। इसलिए यदि आप BitLocker के साथ Windows का भी उपयोग करते हैं, तो Secure Boot सेट अप करते समय उसे suspend करें। (यहाँ suspend करना पर्याप्त है। Windows के बगल में Omarchy install करना अलग है: उसके लिए, BitLocker को [पूरी तरह बंद करना](04-dual-boot-install.md#bitlocker) पड़ता है।)

पहले, अपनी 48-अंकों की recovery key को इस computer के अलावा कहीं और save करें। फिर, कोई भी UEFI settings बदलने से पहले, Windows में administrator के रूप में terminal खोलें और चलाएँ:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

जब आप BitLocker को फिर से चालू करने के लिए तैयार हों, तो अपने computer के अपने boot menu से Windows शुरू करें और administrator terminal में यह चलाएँ।

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot बंद करें

1. यदि आप BitLocker के साथ Windows का उपयोग करते हैं, तो पहले [उसे suspend करें](#windows-and-bitlocker)।
2. `systemctl reboot --firmware-setup` के साथ अपनी UEFI settings में reboot करें और **Secure Boot** को **Disabled** पर सेट करें।
3. Omarchy में वापस आकर, चलाएँ:

   ```bash
   sudo omarchy boot secure disable
   ```

4. यदि आपने BitLocker suspend किया था, तो Windows में boot करें और [उसे फिर से चालू करें](#windows-and-bitlocker)।

### समस्या निवारण

| समस्या | समाधान |
|---|---|
| जाँच DKMS modules का उल्लेख करती है | DKMS modules वे drivers हैं जिन्हें आपके computer ने स्वयं बनाया है, और Secure Boot उन्हें load नहीं कर सकता। उसके द्वारा नामित `-dkms` package और `/var/lib/dkms` में उसके बचे हुए folder को हटाएँ, या उसे Omarchy के signed संस्करण से बदलें, जैसे `nvidia-open-dkms` के लिए `linux-omarchy-nvidia-open`। Xbox controllers के लिए, `omarchy install gaming xbox-controllers` चलाएँ। signed drivers को `linux-omarchy` को आपकी एकमात्र kernel होना चाहिए, और updates से रोका गया नहीं होना चाहिए। |
| TPM 2.0 अनुपस्थित है | अपनी UEFI settings में **TPM 2.0** (Intel PTT या AMD fTPM) चालू करें। यदि कोई PCR bank setting है, तो **SHA-256** चुनें। |
| IOMMU उपलब्ध नहीं है | अपनी UEFI settings में **Intel VT-d** या **AMD-Vi** चालू करें। |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` चलाएँ और reboot करें। |
| enrollment के दौरान `immutable` key error | आपके firmware ने शायद केवल एक key साफ़ की है। यदि आप नई keys के साथ सेट अप कर रहे हैं, तो वह विकल्प उपयोग करें जो **सभी** Secure Boot keys साफ़ करता है। |
| Setup आपसे keys साफ़ करने के लिए कहता रहता है, या UEFI केवल **Audit Mode** प्रदान करता है | प्रभावित Dell firmware पर, सभी Secure Boot keys साफ़ करें और UEFI में **Audit Mode** चुनें। XPS 13 DX13260 InsydeH2O firmware (_Security_ tab) पर, **Secure Boot** को **Enabled** पर सेट करें, **Select Secure Mode** को **Audit Mode** पर सेट करें, फिर _Expert Key Management_ के अंतर्गत **Custom Mode** को **Enabled** और **Delete all Keys** को **YES** पर सेट करें, और reboot पर दिखाया गया पुष्टि code स्वीकार करें। जब तक firmware Audit Mode में रहता है, Secure Boot enforcement बंद रहता है। Omarchy boot करें और _Setup > Security > Secure Boot_ खोलें। यदि प्रस्ताव दिया जाए तो **Re-enroll Secure Boot keys** चुनें, फिर **Enable Secure Boot now?** की पुष्टि करें और wizard के reboot निर्देशों का पालन करें। |
| reboot करने के बाद `SecureBoot=0` | अपनी UEFI settings में **Secure Boot** चालू करें। ASUS boards पर, **OS Type** को **Windows UEFI Mode** पर भी सेट करें। |
| `extra signature` error | किसी अन्य tool, जैसे `sbctl sign`, ने Omarchy की boot files को फिर से sign किया है। `sudo omarchy boot secure status` चलाएँ और `sbctl tracking` पंक्ति पर सूचीबद्ध प्रत्येक path के लिए `sudo sbctl remove-file <path>` का उपयोग करें। यदि error kernel का नाम लेता है, तो उसे `sudo pacman -S linux-omarchy` से फिर से install करें। यदि यह loader का नाम लेता है, तो `sudo pacman -S systemd-boot-omarchy-signed` चलाएँ। फिर `sudo omarchy boot rebuild` चलाएँ। Omarchy की files पर `sbctl sign` का उपयोग न करें। |
| Factory reset या snapshot restore चलने से मना करता है | पहले [Secure Boot बंद करें](#turn-off-secure-boot)। |
