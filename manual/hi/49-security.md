# सुरक्षा

Omarchy सुरक्षा को बेहद गंभीरता से लेता है। इसका उद्देश्य एक ऐसा operating system होना है जिसे आप _असली दुनिया_ में _असली काम_ करने के लिए इस्तेमाल कर सकें, जहाँ एक laptop खो जाने से सुरक्षा आपातकाल न बन जाए। बिना कुछ setup किए, box से बाहर निकलते ही:

- **वर्तमान Omarchy ISO आपके system और files को encrypt करता है।** यह LUKS का इस्तेमाल करता है, जो मानक Linux disk encryption है। यदि आपका computer खो जाता है या चोरी हो जाता है, तो आपका disk password आपकी files की सुरक्षा करता है। पुराने installs बिना encryption के setup किए गए हो सकते हैं।
- **firewall चालू है।** घर के network को जितनी थोड़ी-सी ज़रूरत होती है, उसे छोड़कर सभी incoming traffic रोका जाता है। [firewall](#the-firewall) देखें।
- **सुरक्षा fixes तेज़ी से आते हैं।** Arch, जिस distribution पर Omarchy बना है, एक rolling distribution है, इसलिए किसी भी vulnerability का fix package होते ही उपलब्ध हो जाता है। `omarchy update` चलाएँ और वह आपके पास आ जाएगा।
- **आपका software स्रोतों की एक छोटी सूची से आता है।** [आपका software कहाँ से आता है](#where-your-software-comes-from) देखें।

इस chapter का बाकी हिस्सा वह है जिसे आप बदल सकते हैं: आपके passwords, machine कब उनसे पूछती है, किसी machine को आगे कैसे सौंपना है, और Secure Boot। fingerprint और FIDO2 login के लिए, [हार्डवेयर प्रमाणीकरण](38-hardware-authentication.md) देखें।

## अपने passwords बदलना

एक encrypted install में दो passwords होते हैं: एक boot के समय drive को unlock करता है, दूसरा login और `sudo` के लिए होता है। Setup उन्हें एक समान बनाता है, और Omarchy menu (`Super + Space`) में _Update > Password_ दोनों को एक साथ बदलता है, ताकि वे एक समान बने रहें। यह वर्तमान drive password पूछता है, फिर नया password पूछता है, drive का password बदलता है, और फिर आपके login password को उससे मेल खाने के लिए set करता है।

- बिना drive encryption वाली machine पर, यह केवल आपका login password बदलता है।
- यदि कोई बदलाव बीच में रुक जाता है, तो _Update > Password_ फिर से चलाएँ। यह वह password पूछेगा जो अब drive को unlock करता है, बदलाव पूरा करेगा, और आपके login password को उसी पर set करेगा।
- किसी अन्य encrypted drive का password बदलने के लिए, terminal में `omarchy drive password` चलाएँ।

## बिना password के sudo

कभी-कभी आप चाहते हैं कि `sudo` पूछना बंद कर दे, सबसे अक्सर तब जब कोई AI agent आपके लिए लंबे समय तक system का काम कर रहा हो। _Setup > Security > Passwordless Sudo_ पूछता है कि कितने समय तक access की अनुमति देनी है: **15 मिनट**, **1 घंटा**, **1 दिन**, या **स्थायी रूप से**। जब तक access सक्रिय रहता है, top bar में अन्य indicators के बगल में एक लाल चेतावनी icon दिखाई देता है। इसे बंद करने के लिए उस पर click करें या command फिर से चलाएँ। आप `omarchy security passwordless sudo 30` के साथ अपने मन के मिनटों की संख्या (1 से 1440 तक) भी दे सकते हैं, या `omarchy security passwordless sudo permanent` का इस्तेमाल कर सकते हैं।

समयबद्ध access अपने आप समाप्त हो जाता है, जिसमें किसी suspend से resume होने के तुरंत बाद का समय भी शामिल है यदि वह deadline को पार कर गया हो। computer को restart करने से यह समय से पहले समाप्त हो जाता है। स्थायी access reboots के बाद भी बना रहता है और तब तक सक्षम रहता है जब तक आप इसे बंद नहीं करते।

कोई Omarchy update समयबद्ध access को समय से पहले समाप्त कर सकता है। और यदि command कोई authorization या cleanup error रिपोर्ट करता है, तो फिर से कोशिश करने से पहले उसे हल करें: error का मतलब यह नहीं है कि passwordless access बंद है।

इस बारे में साफ़ नज़रिए से सोचें: जब तक यह चालू है, आपके user के रूप में चल रही कोई भी चीज़ बिना पूछे root के रूप में कुछ भी कर सकती है। यही इसकी पूरी बात है, और यही इसका पूरा जोखिम भी है।

## बिना password के login

कुछ machines को ऐसे शुरू होना पड़ता है कि disk password टाइप करने के लिए वहाँ कोई न हो: कोई remote machine, कोई home server, या कोई ऐसी machine जिसे आपने किसी agent को सौंप दिया हो। _Setup > Security > Passwordless Login_ boot image में एक key डाल देता है जो disk को unlock करती है, ताकि machine **अगली boot**, **अगली 3 boots**, या **हमेशा** के लिए सीधे आपके desktop तक boot हो जाए। sleep से जागने पर भी आपका password पूछना बंद हो जाता है। इसे बंद करने के लिए इसे फिर से चलाएँ, जिससे key disk से हट जाती है।

जब तक यह चालू है, encryption अब machine को उसे ले जाने वाले किसी व्यक्ति से नहीं बचाता: key उसके साथ ही यात्रा करती है। इसे केवल उतने समय के लिए चालू करें जितने समय आपको इसकी ज़रूरत हो। (ऐसी machines के hands-off installs के लिए, [unattended installs](06-unattended-installs.md) देखें।)

## SSH agent

यदि आपकी SSH key में कोई passphrase है, तो हर बार `ssh` या `git push` करने पर आपसे वह पूछा जाता है। एक SSH agent आपके लिए unlocked key को अपने पास रखता है, ताकि आप passphrase केवल एक बार टाइप करें। Omarchy box से बाहर कोई SSH agent नहीं चलाता, लेकिन इसे चालू करना एक ही कदम है:

1. Omarchy menu में _Setup > Security > SSH Agent_ चुनें।
2. Log out करके फिर से log in करें, ताकि हर app को इसके बारे में पता चल जाए।

पहली बार जब आप passphrase वाली key का इस्तेमाल करते हैं, तो एक dialog उससे पूछता है, जिसमें उसे अपने keyring में याद रखने का विकल्प होता है ताकि आपसे फिर न पूछा जाए।

इसे बंद करने के लिए, _Remove > Services > SSH Agent_ चुनें, और log out करके फिर से log in करें।

यदि आप अपनी SSH keys के लिए 1Password का इस्तेमाल करते हैं, तो आपको इसकी ज़रूरत नहीं है। 1Password का अपना agent होता है।

## firewall

firewall डिफ़ॉल्ट रूप से चालू रहता है और कुछ अपवादों के साथ सभी incoming traffic को रोकता है:

| अंदर आने की अनुमति | क्यों |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) file sharing |
| Multicast DNS (port 5353) | printers और आपके network पर मौजूद अन्य devices को एक-दूसरे को खोजने देता है। यह वहाँ आपके computer का नाम भी घोषित करता है। |
| Ping, DHCP, और UPnP discovery | UFW की मानक अनुमतियाँ, जिसमें आपके router से address प्राप्त करना शामिल है |
| Docker containers से DNS queries | केवल Docker bridge address (172.17.0.1) पर स्वीकार की जाती हैं, जो computer का अपना resolver है, Docker अपने containers को देने वाले private address ranges से |

दो और चीज़ें बंद रखी गई हैं जिनके खुले होने की आप अपेक्षा कर सकते हैं:

- **SSH बंद रहता है** जब तक आप इसे _Setup > Security > SSHD_ के माध्यम से चालू नहीं करते, जो आपकी SSH key को अधिकृत करता है, password logins बंद करता है, और केवल तभी port 22 खोलता है (brute force के विरुद्ध rate limited)।
- **Docker गलती से दुनिया के लिए ports नहीं खोल सकता।** Omarchy [ufw-docker](https://github.com/chaifeng/ufw-docker) setup का इस्तेमाल करता है ताकि आपके containers उजागर न हों।

## आपका software कहाँ से आता है

डिफ़ॉल्ट रूप से, Omarchy केवल Arch के अपने core/extra/multilib repositories (ARM machines पर Arch Linux ARM के) और अपने Omarchy Package Repository के packages पर निर्भर करता है। आप AUR से software install कर सकते हैं, लेकिन base install ऐसा नहीं करता। केवल कुछ वैकल्पिक installs, जैसे third-party browsers, AUR से लेते हैं।

Omarchy का distribution infrastructure (ISOs, Omarchy packages, Arch mirror) Cloudflare के CDN पर hosted है, उसके DDoS protection के पीछे, जो इसे उपलब्ध रखता है। सब कुछ signed है, [signing keys](#signing-keys) देखें।

## इस्तेमाल की हुई machine किसी और को सौंपना

यदि आप अपनी machine किसी और को सौंप रहे हैं, तो आपको इसे फिर से install करने की ज़रूरत नहीं है। Omarchy menu में _Remove > Factory Reset_ चलाएँ, पुष्टि करने के लिए `reset` टाइप करें, पूछे जाने पर अपना drive encryption password डालें, और reboot करें।

यह हर user account और `/home` में मौजूद सब कुछ मिटा देता है, installation के बाद आपके द्वारा किए गए सभी packages और system बदलावों को फेंक देता है, और machine की पहचान साफ़ कर देता है: network connections, host keys, और सब कुछ। जो वापस आता है वह पहले boot का setup wizard होता है, जो अपने नए मालिक के लिए अपना नाम और password डालने के लिए तैयार होता है, जो drive encrypted होने पर उसे भी unlock करता है।

पहले तीन बातें जान लें:

- यह installer द्वारा लिए गए baseline [snapshot](48-system-snapshots.md) को restore करके काम करता है, इसलिए यह केवल Omarchy ISO से installed machines पर उपलब्ध है।
- Factory reset कोई secure erase नहीं है। unencrypted drive पर यह आपकी files हटा देता है, और encrypted drive पर यह वहाँ मौजूद चीज़ों को फिर से encrypt किए बिना password बदल देता है। यदि data संवेदनशील था, तो फिर से install करने और machine सौंपने से पहले drive निर्माता की secure erase प्रक्रिया का इस्तेमाल करें।
- यदि आपने Secure Boot चालू किया था, तो reset से पहले [उसे बंद कर दें](#turn-off-secure-boot)। Secure Boot के लिए systemd-boot पर ले जाई गई machine अपने मूल bootloader पर वापस चली जाती है, इसलिए उसका अगला मालिक Secure Boot को शुरू से setup करता है।

## हस्ताक्षर कुंजियाँ

हर Omarchy ISO और package signed होता है, ताकि आप जाँच सकें कि आपने जो download किया है वही Omarchy ने प्रकाशित किया है। सभी ISO signatures और Omarchy repo packages के लिए public key `40DFB630FF42BCFFB047046CF0134EE680CAC571` है ([openpgp.org पर सत्यापित करें](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))। `omarchy/omarchy-keyring` package में भी यह मौजूद है, और इसी तरह भविष्य में key का कोई भी बदलाव आपकी machine तक पहुँचता है।

आप किसी भी ISO release के signature को उसके URL में `.sig` जोड़कर पा सकते हैं, जैसे `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, या `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`। China edition के ISOs इसके बजाय `omarchy-cn` से शुरू होते हैं, जैसे `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`।

## Secure Boot

Secure Boot आपके computer को यह जाँचने पर मजबूर करता है कि bootloader (वह छोटा program जो Omarchy को शुरू करता है) और kernel शुरू करने से पहले signed हैं, ताकि boot के समय छेड़छाड़ की गई कोई चीज़ load न हो सके। रोज़मर्रा के इस्तेमाल के लिए आपको इसकी ज़रूरत नहीं है, लेकिन कुछ games को होती है, जैसे [Fortnite](23-gaming.md#fortnite)।

यह अधिकांश Intel और AMD PCs पर, और TPM 2.0, ARM SMMU, और signed ARM64 kernel (`linux-omarchy-efi-signed`, जैसे समर्थित Snapdragon laptops) वाले UEFI ARM64 machines पर काम करता है। यह Macs, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, या TPM 2.0 या UEFI Secure Boot key management के बिना वाले ARM machines पर उपलब्ध नहीं है। ZBook को एक sleep workaround की ज़रूरत होती है जो Secure Boot से टकराता है।

इसे setup करने का सबसे आसान तरीका Omarchy menu (`Super + Space`) में _Setup > Security > Secure Boot_ है, जो आपको नीचे दी गई हर चीज़ से गुज़ारता है और हर reboot के बाद फिर से खुलता है। यदि वह menu item वहाँ नहीं है, तो इस install पर Secure Boot उपलब्ध नहीं है। नीचे दिए गए कदम वही काम हाथ से किए गए हैं।

कई कदम आपकी UEFI settings में होते हैं, वह firmware setup screen जिसे पहले BIOS कहा जाता था। `systemctl reboot --firmware-setup` सीधे उसी में restart करता है।

### शुरू करने से पहले

जान लें कि आप क्या छोड़ रहे हैं:

- Secure Boot चालू होने पर Hibernation काम नहीं करता।
- कुछ पुराने snapshots restore नहीं किए जा सकते।

फिर इनमें से प्रत्येक की जाँच करें:

- **BitLocker के साथ Windows?** अपनी UEFI settings में कुछ भी बदलने से पहले [BitLocker को suspend करें](#windows-and-bitlocker)।
- **Up to date हैं?** `omarchy update` चलाएँ और यदि यह कहे तो reboot करें।
- **TPM 2.0 और IOMMU चालू हैं?** अपनी UEFI settings में, **TPM 2.0**, आपके computer में मौजूद security chip (अक्सर Intel PTT या AMD fTPM कहा जाता है), और **IOMMU** चालू करें, जो यह सीमा लगाता है कि devices memory में क्या पहुँच सकते हैं (Intel VT-d या AMD-Vi)।
- **क्या आप Secure Boot keys साफ़ कर सकते हैं?** आपकी UEFI settings को आपको इसकी अनुमति देनी चाहिए। कुछ laptops, जैसे कई Razer Blades, ऐसा नहीं करते, और अभी Secure Boot का इस्तेमाल नहीं कर सकते।
- **कौन-सा bootloader?** `omarchy boot backend` चलाएँ। यदि यह `limine` कहता है, तो आपको नीचे दिए गए कदमों के बजाय menu का इस्तेमाल करना होगा, क्योंकि यह पहले आपके computer को systemd-boot पर ले जाता है, वह bootloader जिसकी Secure Boot को ज़रूरत होती है। इसमें दो reboots लगते हैं और इसे undo नहीं किया जा सकता। यह कदम आपके पुराने snapshots हटा देता है, और Windows boot menu से हट सकता है, इसलिए शुरू करने से पहले सुनिश्चित करें कि आपके computer का अपना boot menu Windows शुरू कर सकता है।

### Secure Boot चालू करें

1. जाँचें कि आपका computer तैयार है या नहीं।

   ```bash
   sudo omarchy boot secure --check
   ```

   यदि यह कुछ भी print नहीं करता, तो आप तैयार हैं। यदि यह कोई समस्या रिपोर्ट करता है, तो उसे ठीक करें ([Troubleshooting](#troubleshooting) देखें) और जाँच फिर से चलाएँ।

2. यदि आपने पहले से Omarchy Secure Boot setup कर रखा है और उसकी keys रखी हैं, या आप अपनी keys को `sbctl` से manage करते हैं, तो कदम 3 पर जाएँ। यदि आप अन्य custom Secure Boot keys पर निर्भर हैं, तो यहीं रुकें और उन keys को manage करने वाले से जाँच करें। उन्हें साफ़ करने से कोई अन्य operating system boot होना बंद हो सकता है। अन्यथा, `systemctl reboot --firmware-setup` के साथ अपनी UEFI settings में reboot करें, नीचे दी गई table में दिखाए अनुसार सभी Secure Boot keys साफ़ करें, फिर save करके exit करें।

3. Omarchy में वापस आकर, Secure Boot keys enroll करें:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 पर, `systemctl reboot --firmware-setup` के साथ सीधे UEFI settings में reboot करें और Omarchy boot करने से पहले **Secure Boot** को **Enabled** पर set करें। **Clear All Secure Boot Keys** के तुरंत बाद पहले boot पर, HP firmware एक बार नई enrolled keys को मिटा सकता है (सीधे UEFI में प्रवेश करने पर भी); यदि UEFI अभी भी **Platform Key: Not Enrolled** दिखाता है, तो बिना save किए exit करें, एक बार फिर enroll करें, फिर UEFI में **Secure Boot** सक्षम करें। अन्य models पर, सामान्य रूप से reboot करें।

4. अधिकांश computers इसके बाद Secure Boot को अपने आप चालू कर देते हैं। यदि आपका नहीं करता, तो इसे अपनी UEFI settings में चालू करें। ASUS boards पर, **OS Type** को भी **Windows UEFI Mode** पर set करें।

5. जाँचें कि यह काम कर रहा है। हर line को `PASS` कहना चाहिए:

   ```bash
   sudo omarchy boot secure status
   ```

6. यदि आपने BitLocker suspend किया था, तो Windows में boot करें और [उसे फिर से चालू करें](#windows-and-bitlocker)।

### Secure Boot keys साफ़ करना

वह विकल्प चुनें जो **सभी** keys साफ़ करता है। **Restore Factory Keys**, **Reset All Keys**, या **Reset BIOS Defaults** न चुनें। Menu के नाम models के बीच अलग-अलग होते हैं, इसलिए यदि आपको यह न मिले तो अपने computer के manual की जाँच करें।

| Brand | यह कहाँ मिलेगा |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** सक्षम करें, फिर **Delete All Keys**। Custom Mode चालू रखें। यदि किसी graphics card वाले desktop पर इसके बाद startup पर screen काली रहती है, तो monitor को इसके बजाय motherboard में लगाएँ। |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**। कुछ models पर, **Reset to Setup Mode** उन सभी को साफ़ नहीं करता। |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** को **Custom** पर set करें, फिर _Key Management > Clear Secure Boot Keys_। |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** को **Custom** पर set करें, **Provision Factory Default Keys** बंद करें, फिर _Key Management > Delete All Secure Boot Variables_। |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** को **Custom** पर set करें, फिर _Key Management > Reset to Setup Mode_। यदि यह **Reset without saving** का प्रस्ताव दे तो no जवाब दें। |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** को **Custom** पर set करें, फिर _Key Management > Clear Secure Boot Keys_। |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (या OmniBook पर _Boot Options_): **Clear All Secure Boot Keys**, फिर reboot करने पर पुष्टि करें। |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_। **Enforce Secure Boot** चालू रखें। |

### Windows और BitLocker

BitLocker Windows का disk encryption है, और boot setup बदलने पर यह अपनी recovery key माँग सकता है। इसलिए यदि आप BitLocker के साथ Windows का भी इस्तेमाल करते हैं, तो Secure Boot setup करते समय इसे suspend कर दें। (यहाँ suspend करना ही काफ़ी है। Windows के बगल में Omarchy install करना अलग बात है: उसके लिए, BitLocker को [पूरी तरह बंद](04-dual-boot-install.md#bitlocker) करना पड़ता है।)

पहले, अपनी 48-अंकों वाली recovery key को इस computer के अलावा कहीं और save करें। फिर, कोई भी UEFI settings बदलने से पहले, Windows में administrator के रूप में terminal खोलें और चलाएँ:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

जब आप BitLocker को फिर से चालू करने के लिए तैयार हों, तो अपने computer के अपने boot menu से Windows शुरू करें और administrator terminal में यह चलाएँ।

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot बंद करें

1. यदि आप BitLocker के साथ Windows का इस्तेमाल करते हैं, तो पहले [उसे suspend करें](#windows-and-bitlocker)।
2. `systemctl reboot --firmware-setup` के साथ अपनी UEFI settings में reboot करें और **Secure Boot** को **Disabled** पर set करें।
3. Omarchy में वापस आकर, चलाएँ:

   ```bash
   sudo omarchy boot secure disable
   ```

4. यदि आपने BitLocker suspend किया था, तो Windows में boot करें और [उसे फिर से चालू करें](#windows-and-bitlocker)।

### समस्या निवारण

| समस्या | समाधान |
|---|---|
| जाँच DKMS modules का उल्लेख करती है | DKMS modules वे drivers हैं जिन्हें आपके computer ने खुद बनाया है, और Secure Boot उन्हें load नहीं कर सकता। यह जिस `-dkms` package का नाम लेता है उसे और `/var/lib/dkms` में उसके बचे हुए folder को हटाएँ, या उसे Omarchy के signed version से बदलें, जैसे `nvidia-open-dkms` के लिए `linux-omarchy-nvidia-open`। Xbox controllers के लिए, `omarchy install gaming xbox-controllers` चलाएँ। Signed drivers के लिए `linux-omarchy` का आपका एकमात्र kernel होना ज़रूरी है, और updates से रोका न गया हो। |
| TPM 2.0 गायब है | अपनी UEFI settings में **TPM 2.0** (Intel PTT या AMD fTPM) चालू करें। यदि कोई PCR bank setting है, तो **SHA-256** चुनें। |
| IOMMU उपलब्ध नहीं है | अपनी UEFI settings में **Intel VT-d** या **AMD-Vi** चालू करें। |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` चलाएँ और reboot करें। |
| enrollment के दौरान `immutable` key error | आपके firmware ने शायद केवल एक key साफ़ की हो। यदि आप नई keys के साथ setup कर रहे हैं, तो वह विकल्प इस्तेमाल करें जो **सभी** Secure Boot keys साफ़ करता है। |
| reboot करने के बाद `SecureBoot=0` | अपनी UEFI settings में **Secure Boot** चालू करें। ASUS boards पर, **OS Type** को भी **Windows UEFI Mode** पर set करें। |
| `extra signature` error | किसी अन्य tool, जैसे `sbctl sign`, ने Omarchy की boot files को फिर से sign कर दिया है। `sudo omarchy boot secure status` चलाएँ और `sbctl tracking` line पर सूचीबद्ध प्रत्येक path के लिए `sudo sbctl remove-file <path>` का इस्तेमाल करें। यदि error kernel का नाम लेता है, तो उसे `sudo pacman -S linux-omarchy` के साथ फिर से install करें। यदि यह loader का नाम लेता है, तो `sudo pacman -S systemd-boot-omarchy-signed` चलाएँ। फिर `sudo omarchy boot rebuild` चलाएँ। Omarchy की files पर `sbctl sign` का इस्तेमाल न करें। |
| Factory reset या snapshot restore चलने से इनकार करता है | पहले [Secure Boot बंद करें](#turn-off-secure-boot)। |
