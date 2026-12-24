# सुरक्षा

Omarchy सुरक्षा को बेहद गंभीरता से लेता है। इसका उद्देश्य एक ऐसा operating system होना है जिसका उपयोग आप _Real Work_ को _Real World_ में करने के लिए कर सकें, जहाँ laptop खो जाने से सुरक्षा आपातकाल न बन जाए। Box से बाहर, आपके लिए कुछ भी set up किए बिना:

- **वर्तमान Omarchy ISO आपके system और files को encrypt करता है।** यह LUKS, मानक Linux disk encryption, का उपयोग करता है। यदि आपका computer खो जाता है या चोरी हो जाता है, तो आपका disk password आपकी files की सुरक्षा करता है। पुराने installs बिना encryption के set up किए गए हो सकते हैं।
- **Firewall चालू है।** घर के network को जितनी थोड़ी-सी ज़रूरत होती है, उसे छोड़कर सभी incoming traffic को block किया गया है। देखें [firewall](#the-firewall)।
- **सुरक्षा fixes जल्दी आते हैं।** Arch, वह distribution जिस पर Omarchy बना है, एक rolling distribution है, इसलिए किसी भी vulnerability के लिए fix जैसे ही package होता है, उपलब्ध हो जाता है। `omarchy update` चलाएँ और वह आपके पास होगा।
- **आपका software sources की एक छोटी सूची से आता है।** देखें [आपका software कहाँ से आता है](#where-your-software-comes-from)।

इस chapter का बाकी हिस्सा वह है जिसे आप बदल सकते हैं: आपके passwords, machine कब उनसे पूछती है, machine को आगे कैसे सौंपना है, और Secure Boot। Fingerprint और FIDO2 login के लिए, देखें [hardware authentication](38-hardware-authentication.md)।

## अपने passwords बदलना

एक encrypted install में दो passwords होते हैं: एक boot पर drive को unlock करता है, दूसरा login और `sudo` के लिए है। Setup उन्हें एक समान बनाता है, और Omarchy menu (`Super + Space`) में _Update > Password_ दोनों को एक साथ बदलता है, इसलिए वे एक समान बने रहते हैं। यह वर्तमान drive password से पूछता है, फिर नया password पूछता है, drive का password बदलता है, और फिर आपके login password को उससे मिलान के लिए set करता है।

- बिना drive encryption वाली machine पर, यह केवल आपका login password बदलता है।
- यदि कोई बदलाव बीच में रुक जाता है, तो फिर से _Update > Password_ चलाएँ। यह वह password पूछेगा जो अब drive को unlock करता है, बदलाव को पूरा करेगा, और आपके login password को उसी पर set करेगा।
- किसी अन्य encrypted drive का password बदलने के लिए, terminal में `omarchy drive password` चलाएँ।

## बिना password के sudo

कभी-कभी आप चाहते हैं कि `sudo` पूछना बंद कर दे, सबसे अक्सर तब जब कोई AI agent आपके लिए system का लंबा काम कर रहा हो। _Setup > Security > Passwordless Sudo_ उसे चालू करता है, और यह reboots के बाद भी, जब तक आप इसे बंद नहीं करते, चालू रहता है। पूरे समय top bar में अन्य indicators के बगल में एक लाल warning icon बैठा रहता है। इसे बंद करने के लिए उस पर click करें, या command फिर से चलाएँ। Terminal से, यह `omarchy security passwordless sudo` है।

यदि command कोई authorization या cleanup error बताती है, तो फिर से प्रयास करने से पहले उसे हल करें: error का अर्थ यह नहीं है कि passwordless sudo बंद है।

इस बारे में आँखें खुली रखें: जब यह चालू होता है, तो आपके user के रूप में चलने वाली कोई भी चीज़ बिना पूछे root के रूप में कुछ भी कर सकती है। यही इसका पूरा उद्देश्य है, और यही इसका पूरा जोखिम भी है।

## Disk Lock

TPM 2.0 security chip वाले computer पर, _Setup > Security > Disk Lock_ आपकी encrypted disk को इस computer से बाँध देता है। आप startup पर वही disk password type करते हैं, लेकिन यह केवल chip के साथ मिलकर काम करता है, इसलिए जो कोई disk को बाहर निकालता है, या उसकी copy बनाता है, वह केवल password से उसे नहीं खोल सकता। एक नया install सामान्यतः जब computer इसका support करता है तो इसे अपने आप चालू कर देता है, लेकिन स्वयं आपके द्वारा तैयार की गई encrypted disk पर इसे बंद छोड़ देता है।

इसे चालू करने से आपको एक recovery key मिलती है, जब तक कि disk में पहले से एक न हो। इसे अपने password manager में सहेजें: यदि chip कभी reset या बदली जाती है, तो यह disk को खोलती है। इसे बंद करने के लिए फिर से Disk Lock चुनें, जो आपको disk को किसी अन्य computer में ले जाने या motherboard बदलने से पहले करना चाहिए। Terminal में, `omarchy security tpm` यही करता है।

## बिना password के login

कुछ machines को बिना किसी के वहाँ disk password type किए शुरू होना पड़ता है: एक remote machine, एक home server, या वह जिसे आपने किसी agent को सौंप दिया है। _Setup > Security > Passwordless Login_ boot image में एक key डालता है जो disk को unlock करती है, इसलिए machine सीधे आपके desktop पर boot होती है। Sleep से जागने पर भी आपका password पूछना बंद हो जाता है। यह top bar में एक लाल warning icon के साथ, जब तक आप उस icon पर click नहीं करते या इसे बंद करने के लिए फिर से नहीं चलाते, चालू रहता है, जो disk से key को हटा देता है।

जब यह चालू होता है, तो encryption अब machine को किसी ऐसे व्यक्ति से नहीं बचाता जो उसे ले जाता है: key उसके साथ यात्रा करती है। इसे केवल उतने समय तक चालू रखें जितने समय आपको इसकी ज़रूरत हो। (ऐसी machines के hands-off installs के लिए, देखें [unattended installs](06-unattended-installs.md)।)

## SSH keys

TPM, वह security chip जो 2016 से अधिकांश laptops में built-in है, वाले हर computer की अपनी SSH key हो सकती है, जो उस chip से बँधी हो। आपकी computers के बीच कभी कुछ भी secret copy नहीं होता, और laptop खोने का अर्थ है एक key हटाना। इस computer की public key देखने के लिए `omarchy security ssh key` चलाएँ। पहली बार, यह एक key बनाता है।

Key बिना passphrase या prompt के काम करती है, और इसकी file किसी अन्य machine पर बेकार है, इसलिए इसे copy करके कहीं और उपयोग नहीं किया जा सकता। इस computer पर आपके रूप में चलने वाला कोई program जब तक वह चलता है, तब तक भी इसका उपयोग कर सकता है। TPM keys ECDSA हैं, Ed25519 नहीं, जिन्हें GitHub और OpenSSH दोनों स्वीकार करते हैं।

बिना TPM वाला computer, जैसे Apple Silicon Mac, को Omarchy से कोई key नहीं मिलती। Passphrase के साथ अपनी स्वयं की key लाएँ।

अपनी computers के बीच key का उपयोग करने के लिए, SSH menu में Publish और Revoke दिखाने के लिए `gh auth login` से sign in करें।

1. प्रत्येक computer पर _Setup > Security > SSH > Publish SSH Key to GitHub_ चुनें, या `omarchy security ssh publish` चलाएँ। यदि पहले से एक नहीं है तो यह key बनाता है, उसे copy करता है, और उसे जोड़ने के लिए GitHub का page खोलता है। इसे computer के नाम से title दें, ताकि आप उन्हें अलग-अलग पहचान सकें। यही आपको SSH पर `git push` करने की सुविधा भी देता है।
2. जिस computer में आप login करना चाहते हैं, उस पर _Setup > Security > SSH > Allow SSH Logins_ चुनें और अपनी keys को GitHub से लेने का विकल्प चुनें।
3. जब आप कोई computer जोड़ते या retire करते हैं, तो जिन computers में आप login करते हैं उन पर _Setup > Security > SSH > Sync SSH Keys from GitHub_ चुनें (या `omarchy security ssh sync` चलाएँ)। यह तब से publish की गई keys को जोड़ता है और उन keys को हटाता है जिन्हें आपने GitHub से delete किया है। हाथ से जोड़ी गई keys को अकेला छोड़ दिया जाता है। प्रत्येक account उसके GitHub account ID से pin किया गया है, इसलिए यदि कोई अन्य व्यक्ति कभी आपका username ले लेता है, तो sync उनकी keys को अंदर आने देने के बजाय मना कर देती है। अपने स्वयं के account का नाम बदलने के बाद, नए नाम को sync करें।

किसी computer को retire करने के लिए, या खोए हुए computer को काटने के लिए, _Setup > Security > SSH > Revoke SSH Key on GitHub_ चुनें (या `omarchy security ssh revoke` चलाएँ)। यह आपकी keys का GitHub page खोलता है और इस computer का fingerprint दिखाता है, ताकि आप सही key को delete कर सकें, फिर step 3 के रूप में sync करें। यदि आप अपने GitHub account पर आखिरी key delete करते हैं, तो sync आपको lock out करने के बजाय मना कर देती है, इसलिए हाथ से `~/.ssh/authorized_keys` से उसकी `github:` line हटाएँ।

यदि किसी synced account पर हर key में पहले से ही local SSH restrictions हैं, तो sync उसके GitHub account ID को `~/.ssh/authorized_keys` में `# omarchy-ssh-sync` comment में record करती है। अपनी restricted keys को रखते हुए syncing रोकने के लिए वह comment हटाएँ।

GitHub उन keys को हटा देती है जिनका उसके साथ एक वर्ष से उपयोग नहीं किया गया है। एक computer जो केवल आपकी अन्य computers में login करता है, वह इस तरह drop off हो जाएगा, और अगली sync उसकी access हटा देगी।

## SSH agent

TPM वाले computer पर, Omarchy box से बाहर एक SSH agent चलाता है: TPM agent, जो इस computer की key रखता है। `ssh-add` से जोड़ी गई अन्य keys उसके पीछे OpenSSH के अपने agent पर जाती हैं, इसलिए एक agent दोनों की सेवा करता है, और आप प्रत्येक login में एक बार key का passphrase type करते हैं।

यदि आपने पहले older gcr agent set up किया था, तो Omarchy ने उसे अकेला छोड़ दिया। आगे बढ़ने के लिए _Setup > Security > SSH > Switch SSH to TPM_ चुनें, फिर log out करें और वापस log in करें। यह इस computer की key बनाता है, और यदि `~/.ssh/config` ssh को gcr पर भेजता है, तो यह उस line को TPM agent की ओर इंगित करता है और पुरानी file को `~/.ssh/config.bak` के रूप में रखता है। हर login के बाद उस key को unlock करने के लिए `ssh-add path/to/private-key` चलाएँ जिसे gcr आपकी keyring से unlock करता था।

यदि आप SSH के लिए 1Password का उपयोग करते हैं, तो `~/.ssh/config` में इसकी `IdentityAgent` line ssh को इस computer की key के पार भेजती है, और `omarchy security ssh key` ऐसा कहता है। TPM key का उपयोग करने के लिए वह line हटाएँ, या दोनों रखें: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` दिखाता है कि TPM agent को 1Password की keys तक भी कैसे पहुँचने दें।

## Firewall

Firewall default रूप से चालू है और कुछ exceptions के साथ सभी incoming traffic को block करता है:

| अंदर आने की अनुमति | क्यों |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) file sharing |
| Multicast DNS (port 5353) | Printers और आपके network पर अन्य devices को एक-दूसरे को खोजने देता है। यह वहाँ आपके computer का नाम भी announce करता है। |
| Ping, DHCP, और UPnP discovery | UFW की मानक allowances, जिसमें आपके router से address प्राप्त करना शामिल है |
| Docker containers से DNS queries | केवल Docker bridge address (172.17.0.1), computer के अपने resolver पर, उन private address ranges से स्वीकार की जाती हैं जो Docker अपने containers को देता है |

दो और चीज़ें बंद हैं जिनके खुले होने की आप अपेक्षा कर सकते हैं:

- **SSH बंद है** जब तक आप इसे _Setup > Security > SSH > Allow SSH Logins_ के माध्यम से चालू नहीं करते, जो आपकी SSH key को authorize करता है, password logins को बंद करता है, और केवल तब port 22 खोलता है (brute force के विरुद्ध rate limited)। उसी menu में _Stop SSH Logins_ इसे फिर से बंद कर देता है।
- **Docker दुर्घटनावश दुनिया के लिए ports नहीं खोल सकता।** Omarchy आपके containers को exposed होने से रोकने के लिए [ufw-docker](https://github.com/chaifeng/ufw-docker) setup का उपयोग करता है।

## आपका software कहाँ से आता है

Default रूप से, Omarchy केवल Arch के अपने core/extra/multilib repositories (ARM machines पर Arch Linux ARM के) और अपने स्वयं के Omarchy Package Repository से packages पर निर्भर करता है। आप AUR से software install कर सकते हैं, लेकिन base install ऐसा नहीं करता। केवल कुछ optional installs, जैसे third-party browsers, AUR से लेते हैं।

Omarchy का distribution infrastructure (ISOs, Omarchy packages, Arch mirror) Cloudflare के CDN पर, उसकी DDoS protection के पीछे hosted है, जो इसे उपलब्ध रखता है। सब कुछ signed है, देखें [signing keys](#signing-keys)।

## पहले से उपयोग की गई machine को आगे देना

यदि आप अपनी machine किसी अन्य व्यक्ति को सौंप रहे हैं, तो आपको इसे reinstall करने की ज़रूरत नहीं है। Omarchy menu में _Remove > Factory Reset_ चलाएँ, पुष्टि करने के लिए `reset` type करें, यदि पूछा जाए तो अपना drive encryption password दर्ज करें, और reboot करें।

यह हर user account और `/home` में सब कुछ मिटा देता है, installation के बाद से आपके द्वारा किए गए सभी packages और system changes को फेंक देता है, और machine की identity साफ़ करता है: network connections, host keys, और सब कुछ। जो वापस आता है वह पहले boot से setup wizard है, जो अपने नए owner के लिए अपना स्वयं का नाम और password दर्ज करने के लिए तैयार है, जो यदि drive encrypted है तो उसे भी unlock करता है।

पहले जानने योग्य तीन बातें:

- यह installer द्वारा लिए गए baseline [snapshot](48-system-snapshots.md) को restore करके काम करता है, इसलिए यह केवल Omarchy ISO से installed machines पर उपलब्ध है।
- Factory reset एक secure erase नहीं है। एक unencrypted drive पर यह आपकी files delete करता है, और एक encrypted drive पर यह वहाँ जो था उसे फिर से encrypt किए बिना password बदलता है। यदि data संवेदनशील था, तो reinstall करने और machine को सौंपने से पहले drive manufacturer की secure erase procedure का उपयोग करें।
- यदि आपने Secure Boot चालू किया था, तो reset से पहले [उसे बंद करें](#turn-off-secure-boot)। एक machine जो Secure Boot के लिए systemd-boot पर चली गई थी, वह अपने original bootloader पर वापस जाती है, इसलिए उसका अगला owner शुरू से Secure Boot set up करता है।

## Signing Keys

प्रत्येक Omarchy ISO और package signed है, इसलिए आप जाँच सकते हैं कि आपने जो download किया है वह वही है जो Omarchy ने publish किया था। सभी ISO signatures और Omarchy repo packages के लिए public key `40DFB630FF42BCFFB047046CF0134EE680CAC571` है ([openpgp.org पर verify करें](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))। `omarchy/omarchy-keyring` package में भी यह है, और यही तरीका है जिससे भविष्य में कोई key change आपकी machine तक पहुँचता है।

आप किसी भी ISO release के लिए उसके URL में `.sig` जोड़कर signature पा सकते हैं, जैसे `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, या `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`। China edition के ISOs इसके बजाय `omarchy-cn` से शुरू होते हैं, जैसे `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`।

## Secure Boot

Secure Boot आपके computer को यह जाँचने देता है कि bootloader (वह छोटा program जो Omarchy शुरू करता है) और kernel शुरू होने से पहले signed हैं, इसलिए boot पर छेड़छाड़ की गई कोई चीज़ load नहीं हो सकती। आपको रोज़मर्रा के उपयोग के लिए इसकी ज़रूरत नहीं है, लेकिन कुछ games को होती है, जैसे [Fortnite](23-gaming.md#fortnite)।

यह अधिकांश Intel और AMD PCs पर, और TPM 2.0, ARM SMMU, और signed ARM64 kernel (`linux-omarchy-efi-signed`, जैसे supported Snapdragon laptops) वाले UEFI ARM64 machines पर काम करता है। यह Macs, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, या बिना TPM 2.0 या UEFI Secure Boot key management वाले ARM machines पर उपलब्ध नहीं है। ZBook को एक sleep workaround की ज़रूरत होती है जो Secure Boot से टकराती है।

इसे set up करने का सबसे आसान तरीका Omarchy menu (`Super + Space`) में _Setup > Security > Secure Boot_ है, जो आपको setup के माध्यम से guide करता है और प्रत्येक reboot के बाद फिर से खुलता है। यदि वह menu item वहाँ नहीं है, तो इस install पर Secure Boot उपलब्ध नहीं है। नीचे दिए गए steps हाथ से की गई वही चीज़ हैं। MSI boards पर, [Secure Boot चालू करें](#turn-on-secure-boot) के step 4 में firmware preset भी जाँचें।

कई steps आपकी UEFI settings में होते हैं, वह firmware setup screen जिसे पहले BIOS कहा जाता था। `systemctl reboot --firmware-setup` सीधे उसी में restart करता है।

### शुरू करने से पहले

जानें कि आप क्या छोड़ते हैं:

- Secure Boot चालू होने पर Hibernation काम नहीं करता।
- कुछ पुराने snapshots restore नहीं किए जा सकते।

फिर इनमें से प्रत्येक को जाँचें:

- **BitLocker के साथ Windows?** अपनी UEFI settings में कुछ भी बदलने से पहले [BitLocker को suspend करें](#windows-and-bitlocker)।
- **Up to date?** `omarchy update` चलाएँ और यदि यह कहे तो reboot करें।
- **TPM 2.0 और IOMMU चालू?** अपनी UEFI settings में, **TPM 2.0**, आपके computer में security chip (अक्सर Intel PTT या AMD fTPM कहा जाता है), और **IOMMU** चालू करें, जो यह बाड़ लगाता है कि devices memory में किस तक पहुँच सकते हैं (Intel VT-d या AMD-Vi)।
- **क्या आप Secure Boot keys साफ़ कर सकते हैं?** आपकी UEFI settings को आपको ऐसा करने देना चाहिए। कुछ laptops, जैसे कई Razer Blades, ऐसा नहीं करते, और अभी Secure Boot का उपयोग नहीं कर सकते।
- **MBR disk के साथ अभी भी Limine पर?** Omarchy के Secure Boot के लिए systemd-boot पर switch करने से पहले, आपकी EFI system partition वाली disk को GPT का उपयोग करना चाहिए। यदि इसे MBR (`dos`) मिलता है तो switch बदलाव करने से पहले रुक जाता है।
- **कौन सा bootloader?** `omarchy boot backend` चलाएँ। यदि यह `limine` कहता है, तो आपको नीचे दिए गए steps के बजाय menu का उपयोग करना होगा, क्योंकि यह पहले आपके computer को systemd-boot पर ले जाता है, वह bootloader जिसकी Secure Boot को ज़रूरत होती है। इसमें दो reboots लगते हैं और इसे undo नहीं किया जा सकता। यह कदम आपके पुराने snapshots delete करता है, और Windows boot menu से हट सकता है, इसलिए शुरू करने से पहले सुनिश्चित करें कि आपके computer का अपना boot menu Windows शुरू कर सकता है।

### Secure Boot चालू करें

1. जाँचें कि आपका computer तैयार है या नहीं।

   ```bash
   sudo omarchy boot secure --check
   ```

   यदि यह कुछ भी print नहीं करता, तो आप तैयार हैं। यदि यह कोई समस्या बताता है, तो उसे ठीक करें (देखें [समस्या निवारण](#troubleshooting)) और check फिर से चलाएँ।

2. यदि आपने पहले से Omarchy Secure Boot set up किया है और उसकी keys रखी हैं, या आप अपनी keys को `sbctl` से manage करते हैं, तो step 3 पर जाएँ। यदि आप अन्य custom Secure Boot keys पर निर्भर हैं, तो यहीं रुकें और उन keys को manage करने वाले से जाँच करें। उन्हें साफ़ करने से कोई अन्य operating system boot होने से रुक सकता है। अन्यथा, `systemctl reboot --firmware-setup` से अपनी UEFI settings में reboot करें, नीचे दी गई table में दिखाए अनुसार सभी Secure Boot keys साफ़ करें, फिर save करें और exit करें।

3. Omarchy में वापस आकर, Secure Boot keys enroll करें:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 पर, `systemctl reboot --firmware-setup` से सीधे UEFI settings में reboot करें और Omarchy boot करने से पहले **Secure Boot** को **Enabled** पर set करें। **Clear All Secure Boot Keys** के तुरंत बाद पहले boot पर, HP firmware एक बार नई enrolled keys को मिटा सकता है (यहाँ तक कि सीधे UEFI में प्रवेश करने पर भी); यदि UEFI अभी भी **Platform Key: Not Enrolled** दिखाता है, तो बिना save किए exit करें, एक बार फिर enroll करें, फिर UEFI में **Secure Boot** enable करें। अन्य models पर, सामान्य रूप से reboot करें।

4. अधिकांश computers इसके बाद अपने आप Secure Boot चालू कर देते हैं। यदि आपका नहीं करता, तो इसे अपनी UEFI settings में चालू करें। ASUS boards पर, **OS Type** को **Windows UEFI Mode** पर भी set करें।

   MSI boards पर, यदि आपकी UEFI settings में **Secure Boot Preset** option है, तो सुनिश्चित करें कि यह **Maximum Security** पर set है, भले ही Secure Boot अपने आप चालू हो गया हो। यदि आपने BitLocker suspend किया था तो उसे resume करने से पहले यह करें। **Hardware/OS Compatibility** preset उन boot components को अनुमति दे सकता है जो signature checks में fail होते हैं।

5. जाँचें कि यह काम कर रहा है। प्रत्येक line को `PASS` कहना चाहिए:

   ```bash
   sudo omarchy boot secure status
   ```

6. यदि आपने BitLocker suspend किया था, तो Windows में boot करें और [उसे फिर से चालू करें](#windows-and-bitlocker)।

### Secure Boot keys साफ़ करना

वह option चुनें जो **सभी** keys साफ़ करता है। **Restore Factory Keys**, **Reset All Keys**, या **Reset BIOS Defaults** न चुनें। Menu names models के बीच भिन्न होते हैं, इसलिए यदि आप इसे नहीं पा सकते तो अपने computer के manual को जाँचें।

| Brand | यह कहाँ मिलेगा |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** enable करें, फिर **Delete All Keys**। Custom Mode को चालू छोड़ें। InsydeH2O _Security_ menu वाले models पर (जैसे XPS 13 DX13260), **Secure Boot** को **Enabled** पर set करें, **Select Secure Mode** को **Audit Mode** पर set करें, फिर _Expert Key Management_ के अंतर्गत **Custom Mode** enable करें और **Delete all Keys** को **YES** पर set करें; reboot पर दिखाया गया कोई भी confirmation code स्वीकार करें। देखें [समस्या निवारण](#troubleshooting)। यदि desktop पर graphics card के साथ इसके बाद startup पर screen काली रहती है, तो monitor को इसके बजाय motherboard में plug करें। |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**। कुछ models पर, **Reset to Setup Mode** उन सभी को साफ़ नहीं करता। |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** को **Custom** पर set करें, फिर _Key Management > Clear Secure Boot Keys_। |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** को **Custom** पर set करें, **Provision Factory Default Keys** बंद करें, फिर _Key Management > Delete All Secure Boot Variables_। |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** को **Custom** पर set करें, फिर _Key Management > Reset to Setup Mode_। यदि यह **Reset without saving** का offer दे तो no का उत्तर दें। |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** को **Custom** पर set करें, फिर _Key Management > Clear Secure Boot Keys_। |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (या OmniBook पर _Boot Options_): **Clear All Secure Boot Keys**, फिर reboot करने पर पुष्टि करें। |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_। **Enforce Secure Boot** को चालू छोड़ें। |

### Windows और BitLocker

BitLocker Windows का disk encryption है, और boot setup बदलने पर यह अपनी recovery key माँग सकता है। इसलिए यदि आप BitLocker के साथ Windows का भी उपयोग करते हैं, तो Secure Boot set up करते समय इसे suspend करें। (यहाँ suspend करना पर्याप्त है। Windows के बगल में Omarchy install करना अलग है: उसके लिए, BitLocker को [पूरी तरह बंद](04-dual-boot-install.md#bitlocker) करना पड़ता है।)

पहले, अपनी 48-digit recovery key को इस computer के अलावा कहीं और सहेजें। फिर, कोई भी UEFI settings बदलने से पहले, Windows में administrator के रूप में terminal खोलें और चलाएँ:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

जब आप BitLocker को फिर से चालू करने के लिए तैयार हों, तो अपने computer के अपने boot menu से Windows शुरू करें और इसे administrator terminal में चलाएँ।

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot बंद करें

1. यदि आप BitLocker के साथ Windows का उपयोग करते हैं, तो पहले [उसे suspend करें](#windows-and-bitlocker)।
2. `systemctl reboot --firmware-setup` से अपनी UEFI settings में reboot करें और **Secure Boot** को **Disabled** पर set करें।
3. Omarchy में वापस आकर, चलाएँ:

   ```bash
   sudo omarchy boot secure disable
   ```

4. यदि आपने BitLocker suspend किया था, तो Windows में boot करें और [उसे फिर से चालू करें](#windows-and-bitlocker)।

### समस्या निवारण

| समस्या | समाधान |
|---|---|
| Check DKMS modules का उल्लेख करता है | DKMS modules वे drivers हैं जिन्हें आपके computer ने स्वयं बनाया है, और Secure Boot उन्हें load नहीं कर सकता। यह जिस `-dkms` package का नाम देता है उसे और `/var/lib/dkms` में उसके बचे हुए folder को हटाएँ, या उसे Omarchy के signed version से बदलें, जैसे `nvidia-open-dkms` के लिए `linux-omarchy-nvidia-open`। Xbox controllers के लिए, `omarchy install gaming xbox-controllers` चलाएँ। Signed drivers को `linux-omarchy` को आपका एकमात्र kernel होना चाहिए, और updates से रोका नहीं जाना चाहिए। |
| TPM 2.0 गायब है | अपनी UEFI settings में **TPM 2.0** (Intel PTT या AMD fTPM) चालू करें। यदि PCR bank setting है, तो **SHA-256** चुनें। |
| IOMMU उपलब्ध नहीं है | अपनी UEFI settings में **Intel VT-d** या **AMD-Vi** चालू करें। |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` चलाएँ और reboot करें। |
| Enrollment के दौरान `immutable` key error | आपके firmware ने केवल एक key साफ़ की हो सकती है। यदि आप नई keys के साथ set up कर रहे हैं, तो वह option उपयोग करें जो **सभी** Secure Boot keys साफ़ करता है। |
| Setup आपसे keys साफ़ करने के लिए कहता रहता है, या UEFI केवल **Audit Mode** offer करता है | प्रभावित Dell firmware पर, सभी Secure Boot keys साफ़ करें और UEFI में **Audit Mode** चुनें। XPS 13 DX13260 InsydeH2O firmware (_Security_ tab) पर, **Secure Boot** को **Enabled** पर set करें, **Select Secure Mode** को **Audit Mode** पर set करें, फिर _Expert Key Management_ के अंतर्गत **Custom Mode** को **Enabled** और **Delete all Keys** को **YES** पर set करें, और reboot पर दिखाया गया confirmation code स्वीकार करें। जब तक firmware Audit Mode में है, Secure Boot enforcement बंद रहता है। Omarchy boot करें और _Setup > Security > Secure Boot_ खोलें। यदि offer किया जाए तो **Re-enroll Secure Boot keys** चुनें, फिर **Enable Secure Boot now?** की पुष्टि करें और wizard के reboot निर्देशों का पालन करें। |
| Reboot करने के बाद `SecureBoot=0` | अपनी UEFI settings में **Secure Boot** चालू करें। ASUS boards पर, **OS Type** को **Windows UEFI Mode** पर भी set करें। |
| `extra signature` error | किसी अन्य tool, जैसे `sbctl sign`, ने Omarchy की boot files को फिर से sign किया है। `sudo omarchy boot secure status` चलाएँ और `sbctl tracking` line पर सूचीबद्ध प्रत्येक path के लिए `sudo sbctl remove-file <path>` का उपयोग करें। यदि error kernel का नाम देता है, तो उसे `sudo pacman -S linux-omarchy` से reinstall करें। यदि यह loader का नाम देता है, तो `sudo pacman -S systemd-boot-omarchy-signed` चलाएँ। फिर `sudo omarchy boot rebuild` चलाएँ। Omarchy की files पर `sbctl sign` का उपयोग न करें। |
| Factory reset या snapshot restore चलने से मना करता है | पहले [Secure Boot बंद करें](#turn-off-secure-boot)। |
