# सुरक्षा

Omarchy सुरक्षा को अत्यंत गंभीरता से लेता है। यह एक ऐसा operating system है जिसका उपयोग आप _Real Work_ को _Real World_ में करने के लिए कर सकते हैं, जहाँ laptop खो जाने से सुरक्षा आपात स्थिति पैदा नहीं हो सकती। बॉक्स से निकालते ही, आपको कुछ भी सेट अप करने की आवश्यकता नहीं है:

- **वर्तमान Omarchy ISO आपके system और files को encrypt करता है।** यह LUKS, मानक Linux disk encryption, का उपयोग करता है। यदि आपका computer खो जाता है या चोरी हो जाता है तो आपका disk password आपकी files की सुरक्षा करता है। पुराने installs बिना encryption के सेट अप किए गए हो सकते हैं।
- **फ़ायरवॉल चालू है।** सभी आने वाले traffic को रोका जाता है, सिवाय उस थोड़े से traffic के जिसकी home network को आवश्यकता होती है। देखें [फ़ायरवॉल](#the-firewall)।
- **सुरक्षा सुधार तेज़ी से आते हैं।** Arch, वह distribution जिस पर Omarchy आधारित है, एक rolling distribution है, इसलिए किसी भी vulnerability के लिए सुधार पैकेज होते ही उपलब्ध हो जाता है। `omarchy update` चलाएँ और वह आपके पास होगा।
- **आपका software स्रोतों की एक छोटी सूची से आता है।** देखें [आपका software कहाँ से आता है](#where-your-software-comes-from)।

इस अध्याय का शेष भाग वह है जिसे आप बदल सकते हैं: आपके passwords, machine कब उनसे पूछती है, machine को कैसे आगे सौंपा जाए, और Secure Boot। fingerprint और FIDO2 login के लिए, देखें [हार्डवेयर प्रमाणीकरण](38-hardware-authentication.md)।

## अपने passwords बदलना

एक encrypted install में दो passwords होते हैं: एक boot पर drive को unlock करता है, दूसरा login और `sudo` के लिए है। Setup उन्हें एक समान बनाता है, और Omarchy menu (`Super + Space`) में _Update > Password_ दोनों को एक साथ बदलता है, ताकि वे समान बने रहें। यह वर्तमान drive password पूछता है, फिर नया password पूछता है, drive का password बदलता है, और फिर आपके login password को उससे मेल खाने के लिए सेट करता है।

- बिना drive encryption वाली machine पर, यह केवल आपका login password बदलता है।
- यदि कोई परिवर्तन बीच में रुक जाता है, तो फिर से _Update > Password_ चलाएँ। यह वह password पूछता है जो drive को अब unlock करता है, परिवर्तन पूरा करता है, और आपके login password को उसी पर सेट करता है।
- किसी अन्य encrypted drive का password बदलने के लिए, terminal में `omarchy drive password` चलाएँ।

## computer साझा करना

_Setup > Users > Add_ किसी अन्य व्यक्ति को आपके computer पर एक account देता है। हर कोई अपना स्वयं का password चुनता है, और यह बताने के लिए कि आप कौन हैं, केवल वही password पर्याप्त है: जब computer शुरू हो तो अपना password लिखें और यह आपका desktop खोलता है, उनका password लिखें और यह उनका desktop खोलता है। login screen भी इसी तरह काम करती है।

व्यक्ति बदलने के लिए, screen को lock करें और उनसे उनका password लिखने को कहें। आपका desktop उनके desktop के पीछे खुला रहता है, और जब आप उनके desktop को lock करके अपना password लिखते हैं तो वह वैसा ही वापस आ जाता है जैसा आपने छोड़ा था। top bar के दाहिने सिरे पर स्थित people icon दिखाता है कि कौन signed in है और हर किसी की files कितनी जगह लेती हैं; वहाँ किसी को चुनने से screen आपके लिए lock हो जाती है। Shutting down या restarting आपको चेतावनी देता है जब कोई अन्य व्यक्ति अभी भी signed in हो।

- **Administrators** system को बदल सकते हैं और लोगों को जोड़ या हटा सकते हैं। **Standard** उपयोगकर्ता नहीं कर सकते।
- प्रत्येक password हर किसी के password से अलग होना चाहिए। एक administrator _Setup > Users_ के अंतर्गत किसी के लिए भी नया password सेट कर सकता है। Standard उपयोगकर्ता अपना password _Update > Password_ के अंतर्गत बदलते हैं, सिवाय इसके कि जब computer encrypted हो, जहाँ एक administrator यह करता है।
- एक encrypted computer पर हर व्यक्ति का password disk को खोलता है, इसलिए disk केवल उतनी ही सुरक्षित है जितना उनमें सबसे कमजोर password। Accounts रोज़मर्रा के उपयोग में लोगों को एक-दूसरे की files से बाहर रखते हैं, लेकिन जो कोई disk खोल सकता है और तरीका जानता है वह उस पर सब कुछ पढ़ सकता है, इसलिए computer उन लोगों के साथ साझा करें जिन पर आपको भरोसा है।
- Disk Lock (नीचे) एक व्यक्ति के लिए काम करता है। दूसरा व्यक्ति जोड़ने से यह बंद हो जाता है, इसकी recovery key के साथ।
- जब आप किसी को हटाते हैं, तो उनका password disk खोलना बंद कर देता है। आप उनकी files रख सकते हैं, जो फिर आपकी हो जाती हैं।

## बिना password का sudo

कभी-कभी आप चाहते हैं कि `sudo` पूछना बंद कर दे, सबसे अक्सर तब जब कोई AI agent आपके लिए system का लंबा काम कर रहा हो। _Setup > Security > Passwordless Sudo_ इसे चालू करता है, और यह चालू रहता है, reboots के बाद भी, जब तक आप इसे बंद नहीं करते। एक चेतावनी icon, अधिकांश themes में लाल, पूरे समय top bar में अन्य indicators के बगल में रहता है। इसे click करें, या command फिर से चलाएँ, ताकि passwordless sudo बंद हो जाए। terminal से, यह `omarchy security passwordless sudo` है।

यदि command authorization या cleanup error की रिपोर्ट करता है, तो फिर से प्रयास करने से पहले उसे हल करें: error का अर्थ यह नहीं है कि passwordless sudo बंद है।

इस बारे में साफ़ दृष्टि रखें: जब यह चालू होता है, तो आपके user के रूप में चलने वाली कोई भी चीज़ बिना पूछे root के रूप में कुछ भी कर सकती है। यही इसका पूरा उद्देश्य है, और यही इसका पूरा जोखिम भी है।

## Disk Lock

TPM 2.0 security chip वाले computer पर, _Setup > Security > Disk Lock_ आपकी encrypted disk को इस computer से जोड़ता है। आप startup पर अभी भी वही disk password लिखते हैं, लेकिन यह केवल chip के साथ मिलकर काम करता है, इसलिए जो कोई disk को बाहर निकालता है, या उसकी copy बनाता है, वह केवल password से उसे नहीं खोल सकता। एक नया install सामान्यतः इसे स्वयं चालू कर देता है जब computer इसका समर्थन करता है, लेकिन इसे उस encrypted disk पर बंद छोड़ देता है जिसे आपने स्वयं तैयार किया था।

इसे चालू करने से आपको एक recovery key मिलती है, जब तक कि disk में पहले से एक न हो। इसे अपने password manager में सहेजें: यदि chip कभी reset या बदली जाती है तो यह disk खोलती है। इसे बंद करने के लिए फिर से Disk Lock चुनें, जो आपको disk को किसी अन्य computer पर ले जाने या motherboard बदलने से पहले करना चाहिए। terminal में, `omarchy security tpm` भी यही करता है।

## बिना password का login

कुछ machines को ऐसे शुरू होना पड़ता है कि disk password लिखने के लिए वहाँ कोई न हो: एक remote machine, एक home server, या ऐसी machine जिसे आपने किसी agent को सौंपा हो। _Setup > Security > Passwordless Login_ एक key डालता है जो disk को boot image में unlock करती है, इसलिए machine सीधे आपके desktop पर boot होती है। sleep से जागने या idle screen से भी आपका password पूछना बंद हो जाता है, इसलिए आपसे केवल तब पूछा जाता है जब आपने स्वयं screen lock की हो। यह चालू रहता है, top bar में एक चेतावनी icon के साथ, जब तक आप उस icon को click नहीं करते या इसे बंद करने के लिए फिर से नहीं चलाते, जो disk से key को हटा देता है।

जब यह चालू होता है, तो encryption अब machine को किसी ऐसे व्यक्ति से नहीं बचाता जो इसे ले जाता है: key इसके साथ यात्रा करती है। इसे केवल उतने समय के लिए चालू करें जितने समय आपको इसकी आवश्यकता हो। (ऐसी machines के hands-off installs के लिए, देखें [unattended installs](06-unattended-installs.md)।)

## SSH keys

TPM वाले हर computer, वह security chip जो 2016 से अधिकांश laptops में अंतर्निहित है, की अपनी एक SSH key हो सकती है, जो उस chip से जुड़ी हो। आपके computers के बीच कभी कोई गुप्त जानकारी copy नहीं की जाती, और laptop खोने का अर्थ एक key हटाना होता है। इस computer की public key देखने के लिए `omarchy security ssh key` चलाएँ। पहली बार, यह एक key बनाता है।

key बिना passphrase या prompt के काम करती है, और इसकी file किसी अन्य machine पर बेकार है, इसलिए इसे copy करके कहीं और उपयोग नहीं किया जा सकता। इस computer पर आपके रूप में चलने वाला कोई program जब वह चलता है तो अभी भी इसका उपयोग कर सकता है। TPM keys ECDSA हैं, Ed25519 नहीं, जिसे GitHub और OpenSSH दोनों स्वीकार करते हैं।

बिना TPM वाले computer, जैसे Apple Silicon Mac, को Omarchy से कोई key नहीं मिलती। passphrase के साथ अपनी स्वयं की key लाएँ।

अपने computers के बीच key का उपयोग करने के लिए, SSH menu में Publish और Revoke दिखाने के लिए `gh auth login` से sign in करें।

1. प्रत्येक computer पर _Setup > Security > SSH > Publish Key to GitHub_ चुनें, या `omarchy security ssh publish` चलाएँ। यदि अभी तक कोई key नहीं है तो यह एक बनाता है, उसे copy करता है, और उसे जोड़ने के लिए GitHub का page खोलता है। इसे computer के नाम से शीर्षक दें, ताकि आप उन्हें अलग-अलग पहचान सकें। यही वह है जो आपको SSH पर `git push` करने देता है।
2. जिस computer पर आप login करना चाहते हैं, उस पर _Setup > Security > SSH > Allow Logins_ चुनें और GitHub से अपनी keys प्राप्त करना चुनें।
3. जब आप कोई computer जोड़ते या retire करते हैं, तो जिन computers पर आप login करते हैं उन पर _Setup > Security > SSH > Sync Keys from GitHub_ चुनें (या `omarchy security ssh sync` चलाएँ)। यह तब से प्रकाशित keys को जोड़ता है और उन keys को हटाता है जिन्हें आपने GitHub से हटाया है। हाथ से जोड़ी गई keys को अकेला छोड़ दिया जाता है। प्रत्येक account उसकी GitHub account ID से pinned होता है, इसलिए यदि कोई अन्य व्यक्ति कभी आपका username ले लेता है, तो sync उनकी keys को अंदर आने देने के बजाय इनकार कर देता है। अपने स्वयं के account का नाम बदलने के बाद, नए नाम को sync करें।

किसी computer को retire करने, या खोए हुए computer को काटने के लिए, _Setup > Security > SSH > Revoke Key on GitHub_ चुनें (या `omarchy security ssh revoke` चलाएँ)। यह आपकी keys का GitHub page खोलता है और इस computer का fingerprint दिखाता है, ताकि आप सही key हटा सकें, फिर चरण 3 के अनुसार sync करें। यदि आप अपने GitHub account पर अंतिम key हटाते हैं, तो sync आपको बाहर lock करने के बजाय इनकार कर देता है, इसलिए `~/.ssh/authorized_keys` से उसकी `github:` line को हाथ से हटाएँ।

यदि synced account की प्रत्येक key पर पहले से स्थानीय SSH restrictions हैं, तो sync उसकी GitHub account ID को `~/.ssh/authorized_keys` में `# omarchy-ssh-sync` comment में दर्ज करता है। अपनी restricted keys रखते हुए sync रोकने के लिए उस comment को हटाएँ।

GitHub उन keys को हटा देता है जिनका एक वर्ष तक उसके साथ उपयोग नहीं किया गया हो। एक computer जो केवल आपके अन्य computers पर login करता है वह इस तरह हट जाएगा, और अगला sync उसकी पहुँच हटा देगा।

## SSH agent

TPM वाले computer पर, Omarchy बॉक्स से ही एक SSH agent चलाता है: TPM agent, जो इस computer की key रखता है। `ssh-add` से जोड़ी गई अन्य keys उसके पीछे OpenSSH के अपने agent पर जाती हैं, इसलिए एक agent दोनों की सेवा करता है, और आप प्रत्येक login में एक बार key का passphrase लिखते हैं।

यदि आपने पहले पुराना gcr agent सेट अप किया था, तो Omarchy ने उसे अकेला छोड़ दिया। स्थानांतरित करने के लिए _Setup > Security > SSH > Switch to TPM_ चुनें, फिर log out करके वापस log in करें। यह इस computer की key बनाता है, और यदि `~/.ssh/config` ssh को gcr पर भेजता है, तो यह उस line को TPM agent की ओर इंगित करता है और पुरानी file को `~/.ssh/config.bak` के रूप में रखता है। प्रत्येक login के बाद `ssh-add path/to/private-key` चलाकर वह key unlock करें जिसे gcr आपकी keyring से unlock करता था।

यदि आप SSH के लिए 1Password का उपयोग करते हैं, तो `~/.ssh/config` में उसकी `IdentityAgent` line ssh को इस computer की key से आगे भेजती है, और `omarchy security ssh key` ऐसा कहता है। TPM key का उपयोग करने के लिए उस line को हटाएँ, या दोनों रखें: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` दिखाता है कि TPM agent को 1Password की keys तक भी कैसे पहुँचने दें।

## फ़ायरवॉल

फ़ायरवॉल डिफ़ॉल्ट रूप से चालू है और सभी आने वाले traffic को रोकता है, कुछ अपवादों के साथ:

| अंदर आने की अनुमति है | क्यों |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) file साझा करना |
| Multicast DNS (port 5353) | printers और आपके network पर अन्य devices को एक-दूसरे को खोजने देता है। यह वहाँ आपके computer का नाम भी घोषित करता है। |
| Ping, DHCP, और UPnP discovery | UFW की मानक अनुमतियाँ, जिसमें आपके router से address प्राप्त करना शामिल है |
| Docker containers से DNS queries | केवल Docker bridge address (172.17.0.1), computer के अपने resolver पर स्वीकार की जाती हैं, उन private address ranges से जिन्हें Docker अपने containers को देता है |

दो और चीज़ें बंद हैं जिनके खुले होने की आप अपेक्षा कर सकते हैं:

- **SSH बंद है** जब तक आप इसे _Setup > Security > SSH > Allow Logins_ के माध्यम से चालू नहीं करते, जो आपकी SSH key को अधिकृत करता है, password logins बंद करता है, और केवल तभी port 22 खोलता है (brute force के विरुद्ध rate limited)। उसी menu में _Stop Logins_ इसे फिर से बंद कर देता है।
- **Docker दुर्घटनावश world के लिए ports नहीं खोल सकता।** Omarchy आपके containers को exposed होने से बचाने के लिए [ufw-docker](https://github.com/chaifeng/ufw-docker) setup का उपयोग करता है।

## आपका software कहाँ से आता है

डिफ़ॉल्ट रूप से, Omarchy केवल Arch के अपने core/extra/multilib repositories (ARM machines पर Arch Linux ARM के) और अपने स्वयं के Omarchy Package Repository से packages पर निर्भर करता है। अंतर्निहित browser और editor installers भी इन्हीं repositories का उपयोग करते हैं। आप अभी भी _Install > AUR_ का उपयोग करके AUR से software install कर सकते हैं।

Omarchy का distribution infrastructure (ISOs, Omarchy packages, Arch mirror) Cloudflare के CDN पर hosted है, उसके DDoS protection के पीछे, जो इसे उपलब्ध रखता है। सब कुछ signed है, देखें [signing keys](#signing-keys)।

## पहले से उपयोग की गई machine को आगे सौंपना

यदि आप अपनी machine किसी अन्य व्यक्ति को सौंप रहे हैं, तो आपको इसे reinstall करने की आवश्यकता नहीं है। Omarchy menu में _Remove > Factory Reset_ चलाएँ, पुष्टि करने के लिए `reset` लिखें, पूछे जाने पर अपना drive encryption password दर्ज करें, और reboot करें।

यह प्रत्येक user account और `/home` में सब कुछ मिटा देता है, installation के बाद से आपके द्वारा बनाए गए सभी packages और system changes को फेंक देता है, और machine की पहचान साफ़ कर देता है: network connections, host keys, और सब कुछ। जो वापस आता है वह first boot का setup wizard है, जो अपने नए मालिक के लिए अपना स्वयं का नाम और password दर्ज करने के लिए तैयार है, जो drive encrypted होने पर उसे भी unlock करता है।

पहले जानने योग्य तीन बातें:

- यह installer द्वारा लिए गए baseline [snapshot](48-system-snapshots.md) को restore करके काम करता है, इसलिए यह केवल Omarchy ISO से installed machines पर उपलब्ध है।
- Factory reset एक secure erase नहीं है। एक unencrypted drive पर यह आपकी files हटाता है, और एक encrypted drive पर यह वहाँ जो था उसे फिर से encrypt किए बिना password बदलता है। यदि data संवेदनशील था, तो reinstall करने और machine सौंपने से पहले drive manufacturer की secure erase procedure का उपयोग करें।
- यदि आपने Secure Boot चालू किया था, तो reset से पहले [इसे बंद करें](#turn-off-secure-boot)। Secure Boot के लिए systemd-boot पर ले जाई गई machine अपने मूल bootloader पर वापस जाती है, इसलिए उसका अगला मालिक Secure Boot को शुरू से सेट अप करता है।

## हस्ताक्षर कुंजियाँ

प्रत्येक Omarchy ISO और package signed है, ताकि आप जाँच सकें कि आपने जो download किया वह वही है जो Omarchy ने प्रकाशित किया था। सभी ISO signatures और Omarchy repo packages के लिए public key `40DFB630FF42BCFFB047046CF0134EE680CAC571` है ([openpgp.org पर सत्यापित करें](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))। `omarchy/omarchy-keyring` package में भी यह है, और इसी तरह भविष्य में कोई भी key परिवर्तन आपकी machine तक पहुँचता है।

आप किसी भी ISO release के लिए उसके URL में `.sig` जोड़कर signature पा सकते हैं, जैसे `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, या `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`। China edition के ISOs इसके बजाय `omarchy-cn` से शुरू होते हैं, जैसे `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`।

## Secure Boot

Secure Boot आपके computer को यह जाँचने पर मजबूर करता है कि bootloader (वह छोटा program जो Omarchy शुरू करता है) और kernel शुरू करने से पहले signed हैं, इसलिए boot पर कोई छेड़छाड़ की गई चीज़ load नहीं हो सकती। रोज़मर्रा के उपयोग के लिए आपको इसकी आवश्यकता नहीं है, लेकिन कुछ games को होती है, जैसे [Fortnite](23-gaming.md#fortnite)।

यह अधिकांश Intel और AMD PCs पर, और TPM 2.0, ARM SMMU, और signed ARM64 kernel (`linux-omarchy-efi-signed`, जैसे समर्थित Snapdragon laptops) वाले UEFI ARM64 machines पर काम करता है। यह Macs, Raspberry Pi, Steam Deck, या बिना TPM 2.0 या UEFI Secure Boot key management वाले ARM machines पर उपलब्ध नहीं है।

इसे सेट अप करने का सबसे आसान तरीका Omarchy menu (`Super + Space`) में _Setup > Security > Secure Boot_ है, जो आपको setup के माध्यम से मार्गदर्शन करता है और प्रत्येक reboot के बाद फिर से खुलता है। यदि वह menu item वहाँ नहीं है, तो Secure Boot इस install पर उपलब्ध नहीं है। नीचे दिए गए चरण हाथ से किए गए वही काम हैं। MSI boards पर, [Secure Boot चालू करें](#turn-on-secure-boot) के चरण 4 में firmware preset भी जाँचें।

कई चरण आपकी UEFI settings में होते हैं, वह firmware setup screen जिसे पहले BIOS कहा जाता था। `systemctl reboot --firmware-setup` सीधे इसमें restart करता है।

### शुरू करने से पहले

जानें कि आप क्या छोड़ते हैं:

- Secure Boot चालू होने पर Hibernation काम नहीं करती।
- कुछ पुराने snapshots restore नहीं किए जा सकते।

फिर इनमें से प्रत्येक जाँचें:

- **BitLocker के साथ Windows?** अपनी UEFI settings में कुछ भी बदलने से पहले [BitLocker को suspend करें](#windows-and-bitlocker)।
- **Up to date?** `omarchy update` चलाएँ और यदि यह कहे तो reboot करें।
- **TPM 2.0 और IOMMU चालू?** अपनी UEFI settings में, **TPM 2.0**, आपके computer में security chip (अक्सर Intel PTT या AMD fTPM कहा जाता है), और **IOMMU** चालू करें, जो यह बाड़ लगाता है कि devices memory में क्या पहुँच सकते हैं (Intel VT-d या AMD-Vi)।
- **क्या आप Secure Boot keys साफ़ कर सकते हैं?** आपकी UEFI settings को आपको ऐसा करने देना चाहिए। कुछ laptops, जैसे कई Razer Blades, नहीं देते, और अभी Secure Boot का उपयोग नहीं कर सकते।
- **अभी भी MBR disk के साथ Limine पर?** Omarchy Secure Boot के लिए systemd-boot पर switch करने से पहले, आपकी EFI system partition रखने वाली disk को GPT का उपयोग करना चाहिए। यदि इसे MBR (`dos`) मिलता है तो switch परिवर्तन करने से पहले रुक जाता है।
- **कौन सा bootloader?** `omarchy boot backend` चलाएँ। यदि यह `limine` कहता है, तो आपको नीचे दिए गए चरणों के बजाय menu का उपयोग करना होगा, क्योंकि यह पहले आपके computer को systemd-boot पर ले जाता है, वह bootloader जिसकी Secure Boot को आवश्यकता है। इसमें दो reboots लगते हैं और इसे undo नहीं किया जा सकता। यह स्थानांतरण आपके पुराने snapshots हटाता है, और Windows boot menu से हट सकता है, इसलिए शुरू करने से पहले सुनिश्चित करें कि आपके computer का अपना boot menu Windows शुरू कर सकता है।

### Secure Boot चालू करें

1. जाँचें कि क्या आपका computer तैयार है।

   ```bash
   sudo omarchy boot secure --check
   ```

   यदि यह कुछ भी print नहीं करता, तो आप तैयार हैं। यदि यह किसी समस्या की रिपोर्ट करता है, तो उसे ठीक करें (देखें [समस्या निवारण](#troubleshooting)) और जाँच फिर से चलाएँ।

2. यदि आपने पहले ही Omarchy Secure Boot सेट अप किया है और उसकी keys रखी हैं, या आप अपनी keys को `sbctl` से manage करते हैं, तो चरण 3 पर जाएँ। यदि आप अन्य custom Secure Boot keys पर निर्भर करते हैं, तो यहाँ रुकें और उन keys को manage करने वाले व्यक्ति से जाँच करें। उन्हें बदलने से कोई अन्य operating system boot होना बंद हो सकता है। अन्यथा, `systemctl reboot --firmware-setup` से अपनी UEFI settings में reboot करें और Setup Mode में प्रवेश करने के लिए नीचे अपने firmware के चरणों का पालन करें। अपने अंतिम परिवर्तन सहेजें और Omarchy boot करें।

3. Omarchy में वापस, Secure Boot keys enroll करें:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 पर, `systemctl reboot --firmware-setup` से सीधे UEFI settings में reboot करें और Omarchy boot करने से पहले **Secure Boot** को **Enabled** पर सेट करें। **Clear All Secure Boot Keys** के तुरंत बाद पहले boot पर, HP firmware एक बार नई enrolled keys को मिटा सकता है (यहाँ तक कि सीधे UEFI में प्रवेश करने पर भी); यदि UEFI अभी भी **Platform Key: Not Enrolled** दिखाता है, तो बिना सहेजे बाहर निकलें, एक बार फिर enroll करें, फिर UEFI में **Secure Boot** enable करें। अन्य models पर, सामान्य रूप से reboot करें।

4. अधिकांश computers इसके बाद स्वयं Secure Boot चालू कर देते हैं। यदि आपका नहीं करता, तो इसे अपनी UEFI settings में चालू करें। ASUS boards पर, **OS Type** को भी **Windows UEFI Mode** पर सेट करें।

   MSI boards पर, यदि आपकी UEFI settings में **Secure Boot Preset** option है, तो सुनिश्चित करें कि यह **Maximum Security** पर सेट है, यहाँ तक कि यदि Secure Boot स्वचालित रूप से चालू हो गया हो। यदि आपने BitLocker suspend किया था तो उसे resume करने से पहले यह करें। **Hardware/OS Compatibility** preset उन boot components को अनुमति दे सकता है जो signature जाँचों में विफल रहते हैं।

5. जाँचें कि यह काम कर रहा है। प्रत्येक line को `PASS` कहना चाहिए:

   ```bash
   sudo omarchy boot secure status
   ```

6. यदि आपने BitLocker suspend किया था, तो Windows में boot करें और [इसे फिर से चालू करें](#windows-and-bitlocker)।

### Secure Boot keys साफ़ करना

Setup Mode में प्रवेश करने के लिए अपने firmware के चरणों का उपयोग करें। अन्य brands पर, वह option चुनें जो **सभी** Secure Boot keys साफ़ करता है। **Restore Factory Keys** केवल तब चुनें जब वे चरण ऐसा कहते हों। **Reset All Keys** और **Reset BIOS Defaults** से बचें। Menu names models के बीच भिन्न होते हैं, इसलिए यदि आपको option नहीं मिलता तो अपने computer का manual जाँचें।

| Brand | इसे कहाँ खोजें |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** enable करें, फिर **Delete All Keys**। Custom Mode चालू छोड़ें। InsydeH2O _Security_ menu वाले models पर (जैसे XPS 13 DX13260), **Secure Boot** को **Enabled** पर सेट करें, **Select Secure Mode** को **Audit Mode** पर सेट करें, फिर _Expert Key Management_ के अंतर्गत **Custom Mode** enable करें और **Delete all Keys** को **YES** पर सेट करें; reboot पर दिखाया गया कोई भी confirmation code स्वीकार करें। देखें [समस्या निवारण](#troubleshooting)। यदि बाद में graphics card वाले desktop पर startup पर screen काली रहती है, तो monitor को इसके बजाय motherboard में लगाएँ। |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**। कुछ models पर, **Reset to Setup Mode** उन सभी को साफ़ नहीं करता। |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, फिर _Key Management > Clear Secure Boot Keys_। |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, **Provision Factory Default Keys** बंद करें, फिर _Key Management > Delete All Secure Boot Variables_। |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, फिर _Key Management > Reset to Setup Mode_। यदि यह **Reset without saving** का प्रस्ताव देता है तो no उत्तर दें। |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** को **Custom** पर सेट करें, फिर _Key Management > Clear Secure Boot Keys_। |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (या OmniBook पर _Boot Options_): **Clear All Secure Boot Keys**, फिर reboot करने पर पुष्टि करें। |
| **Framework** | _Security > Secure Boot > PK Options_: केवल **Platform Key (PK)** हटाएँ। PK हटाते समय **Enforce Secure Boot** को जैसा है वैसा छोड़ें। **Erase all Secure Boot Settings** से बचें, जो प्रभावित firmware पर Secure Boot state को Linux से छिपा सकता है। यदि आपने पहले ही keys मिटा दी हैं, तो **Enforce Secure Boot** बंद करें, **Restore Secure Boot to Factory Settings** चुनें, फिर सहेजें और Omarchy एक बार boot करें। PK हटाने के लिए firmware पर लौटें और जब तक Omarchy अपनी keys enroll नहीं करता तब तक **Enforce Secure Boot** बंद छोड़ें। Enrolling और rebooting के बाद, यदि Secure Boot बंद रहता है तो UEFI में **Enforce Secure Boot** फिर से चालू करें। |

### Windows और BitLocker

BitLocker Windows का disk encryption है, और boot setup बदलने पर यह अपनी recovery key माँग सकता है। इसलिए यदि आप BitLocker के साथ Windows का भी उपयोग करते हैं, तो Secure Boot सेट अप करते समय इसे suspend करें। (यहाँ suspend करना पर्याप्त है। Windows के बगल में Omarchy install करना अलग है: उसके लिए, BitLocker को [पूरी तरह बंद](04-dual-boot-install.md#bitlocker) करना पड़ता है।)

पहले, अपनी 48-digit recovery key को इस computer के अलावा कहीं और सहेजें। फिर, कोई भी UEFI settings बदलने से पहले, Windows में administrator के रूप में terminal खोलें और चलाएँ:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

जब आप BitLocker को फिर से चालू करने के लिए तैयार हों, तो अपने computer के अपने boot menu से Windows शुरू करें और administrator terminal में यह चलाएँ।

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot बंद करें

1. यदि आप BitLocker के साथ Windows का उपयोग करते हैं, तो पहले [इसे suspend करें](#windows-and-bitlocker)।
2. `systemctl reboot --firmware-setup` से अपनी UEFI settings में reboot करें और **Secure Boot** को **Disabled** पर सेट करें।
3. Omarchy में वापस, चलाएँ:

   ```bash
   sudo omarchy boot secure disable
   ```

4. यदि आपने BitLocker suspend किया था, तो Windows में boot करें और [इसे फिर से चालू करें](#windows-and-bitlocker)।

### समस्या निवारण

| समस्या | समाधान |
|---|---|
| जाँच DKMS modules का उल्लेख करती है | DKMS modules वे drivers हैं जिन्हें आपके computer ने स्वयं बनाया है, और Secure Boot उन्हें load नहीं कर सकता। यह जिस `-dkms` package का नाम देता है उसे और `/var/lib/dkms` में उसके बचे हुए folder को हटाएँ, या उसे Omarchy के signed version से बदलें, जैसे `nvidia-open-dkms` के लिए `linux-omarchy-nvidia-open`। Xbox controllers के लिए, `omarchy install gaming xbox-controllers` चलाएँ। Signed drivers को `linux-omarchy` को आपकी एकमात्र kernel होना चाहिए, और updates से रोका नहीं होना चाहिए। |
| TPM 2.0 अनुपस्थित है | अपनी UEFI settings में **TPM 2.0** (Intel PTT या AMD fTPM) चालू करें। यदि PCR bank setting है, तो **SHA-256** चुनें। |
| IOMMU अनुपलब्ध है | अपनी UEFI settings में **Intel VT-d** या **AMD-Vi** चालू करें। |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` चलाएँ और reboot करें। |
| enrollment के दौरान `immutable` key error | एक मौजूदा firmware key enrollment को रोक रही हो सकती है। यदि आप नई keys के साथ सेट अप कर रहे हैं, तो Setup Mode में प्रवेश करने के लिए [अपने firmware के निर्देशों](#clearing-secure-boot-keys) का पालन करें। |
| Setup आपसे keys साफ़ करने के लिए कहता रहता है, या UEFI केवल **Audit Mode** प्रदान करता है | प्रभावित Dell firmware पर, सभी Secure Boot keys साफ़ करें और UEFI में **Audit Mode** चुनें। XPS 13 DX13260 InsydeH2O firmware (_Security_ tab) पर, **Secure Boot** को **Enabled** पर सेट करें, **Select Secure Mode** को **Audit Mode** पर सेट करें, फिर _Expert Key Management_ के अंतर्गत **Custom Mode** को **Enabled** पर सेट करें और **Delete all Keys** को **YES** पर सेट करें, और reboot पर दिखाया गया confirmation code स्वीकार करें। firmware Audit Mode में होने पर Secure Boot enforcement बंद रहती है। Omarchy boot करें और _Setup > Security > Secure Boot_ खोलें। यदि प्रस्ताव दिया जाए तो **Re-enroll Secure Boot keys** चुनें, फिर **Enable Secure Boot now?** की पुष्टि करें और wizard के reboot निर्देशों का पालन करें। |
| rebooting के बाद `SecureBoot=0` | अपनी UEFI settings में **Secure Boot** चालू करें। ASUS boards पर, **OS Type** को भी **Windows UEFI Mode** पर सेट करें। |
| `extra signature` error | किसी अन्य tool, जैसे `sbctl sign`, ने Omarchy की boot files को फिर से sign किया है। `sudo omarchy boot secure status` चलाएँ और `sbctl tracking` line पर सूचीबद्ध प्रत्येक path के लिए `sudo sbctl remove-file <path>` का उपयोग करें। यदि error kernel का नाम देता है, तो इसे `sudo pacman -S linux-omarchy` से reinstall करें। यदि यह loader का नाम देता है, तो `sudo pacman -S systemd-boot-omarchy-signed` चलाएँ। फिर `sudo omarchy boot rebuild` चलाएँ। Omarchy की files पर `sbctl sign` का उपयोग न करें। |
| Factory reset या snapshot restore चलने से इनकार करता है | पहले [Secure Boot बंद करें](#turn-off-secure-boot)। |
