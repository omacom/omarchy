# নিরাপত্তা

Omarchy নিরাপত্তাকে অত্যন্ত গুরুত্বের সঙ্গে নেয়। এটি এমন একটি অপারেটিং সিস্টেম হিসেবে তৈরি, যা দিয়ে আপনি _Real World_-এ _Real Work_ করতে পারবেন। যেখানে একটি ল্যাপটপ হারানো মানেই নিরাপত্তা জরুরি অবস্থা হয়ে উঠতে পারবে না। তাই আমরা যা করি তা এখানে দেওয়া হলো:

1. *ফুল-ডিস্ক এনক্রিপশন সবসময় চালু থাকে*: এটি আপনার ডেটার শারীরিক সুরক্ষা নিশ্চিত করার সবচেয়ে গুরুত্বপূর্ণ পদক্ষেপ। আপনার কম্পিউটার হারিয়ে গেলে বা চুরি হয়ে গেলে, স্ট্যান্ডার্ড LUKS (Linux Unified Key Setup) ব্যবহার করে ডেটা সম্পূর্ণ এনক্রিপ্ট করা থাকে।
2. *ডিফল্টভাবে Firewall চালু থাকে*: কয়েকটি ব্যতিক্রম ছাড়া ডিফল্টভাবে সব ইনকামিং ট্র্যাফিক ব্লক করা থাকে: [LocalSend](https://localsend.org/)-এর জন্য port 53317; Docker bridge ঠিকানা (172.17.0.1)-তে কম্পিউটারের নিজস্ব resolver-এর কাছে DNS কোয়েরি, যা Docker তার কন্টেইনারগুলোকে দেওয়া private address range গুলো থেকে গ্রহণ করা হয়; এবং multicast DNS (port 5353), যা আপনার নেটওয়ার্কে প্রিন্টার ও অন্যান্য ডিভাইসকে একে অপরকে খুঁজে পেতে দেয় এবং সেখানেও আপনার কম্পিউটারের নাম ঘোষণা করে। সেগুলোর পাশাপাশি, Firewall ping, আপনার রাউটার থেকে একটি ঠিকানা পাওয়া (DHCP), এবং UPnP discovery-এর জন্য UFW-এর স্ট্যান্ডার্ড অনুমতিগুলো বজায় রাখে। এমনকি ssh-ও বন্ধ থাকে যতক্ষণ না আপনি _Setup > Security > SSHD_ দিয়ে এটি চালু করেন, যা আপনার SSH key-কে অনুমোদন দেয়, password লগইন বন্ধ করে দেয়, এবং কেবল তারপরই port 22 খোলে (brute force-এর বিরুদ্ধে rate limited)। এমনকি আমরা [ufw-docker](https://github.com/chaifeng/ufw-docker) সেটআপ ব্যবহার করে Docker অ্যাক্সেসও লক ডাউন করি, যাতে আপনার কন্টেইনারগুলো দুর্ঘটনাবশত বিশ্বের কাছে উন্মুক্ত হয়ে না যায়।
3. *Arch-এ সবসময় সর্বশেষ আপডেট থাকে*: Arch, যে অন্তর্নিহিত distro-র উপর Omarchy তৈরি, তা একটি rolling distribution। এর মানে হলো, কোনো প্যাকেজে কোনো নিরাপত্তা দুর্বলতা আবিষ্কৃত ও patch করা হলে তা দ্রুত `omarchy-update` ব্যবহার করে ইনস্টলের জন্য উপলব্ধ হয়ে যায়। এভাবে আপনি সবসময় সবকিছুর সর্বশেষ, সবচেয়ে নিরাপদ সংস্করণ চালান।
4. *Omarchy তার নিজস্ব প্যাকেজ ও mirror বজায় রাখে*: Omarchy ডিফল্টভাবে শুধুমাত্র Arch-এর নিজস্ব core/extra/multilib repositories (ARM মেশিনে Arch Linux ARM-এর) এবং তার নিজস্ব Omarchy Package Repository থেকে প্যাকেজের উপর নির্ভর করে। আপনি সরাসরি AUR থেকে সফটওয়্যার ইনস্টল করতে পারেন, কিন্তু base ইনস্টল তা করে না — শুধুমাত্র কয়েকটি ঐচ্ছিক ইনস্টল, যেমন third-party ব্রাউজারগুলো, AUR থেকে নেয়।
5. *Cloudflare আমাদের DDoS থেকে রক্ষা করে*: Omarchy ডিস্ট্রিবিউশন অবকাঠামো — ISO গুলো, Omarchy প্যাকেজগুলো, Arch mirror — Cloudflare-এর শক্তিশালী DDoS shield-এর পেছনে সুরক্ষিত এবং তাদের CDN-এ hosted। এটি চমৎকার availability প্রদান করে।

## আপনার পাসওয়ার্ড পরিবর্তন করা

একটি এনক্রিপ্ট করা ইনস্টলে আপনার দুটি পাসওয়ার্ড থাকে: একটি যা boot-এর সময় ড্রাইভ আনলক করে, এবং অন্যটি যা দিয়ে আপনি লগ ইন করেন এবং `sudo` ব্যবহার করেন। Setup সেগুলোকে একই রাখে। Omarchy menu-তে _Update > Password_ একবারে দুটোই পরিবর্তন করে, তাই সেগুলো একই থাকে: এটি বর্তমান ড্রাইভ পাসওয়ার্ড, তারপর নতুনটি জিজ্ঞেস করে, ড্রাইভেরটি পরিবর্তন করে এবং তারপর মিল রেখে আপনার লগইন পাসওয়ার্ড সেট করে। ড্রাইভ এনক্রিপশন ছাড়া এটি শুধুমাত্র আপনার লগইন পাসওয়ার্ড পরিবর্তন করে। যদি কোনো পরিবর্তন বাধাগ্রস্ত হয়, আবার _Update > Password_ চালান: এটি এখন যে পাসওয়ার্ড দিয়ে ড্রাইভ আনলক হয় তা জিজ্ঞেস করে, পরিবর্তনটি সম্পন্ন করে, এবং আপনার লগইন পাসওয়ার্ড তাতেই সেট করে। অন্য কোনো এনক্রিপ্ট করা ড্রাইভের পাসওয়ার্ড পরিবর্তন করতে, একটি terminal-এ `omarchy-drive-password` চালান।

## আপনি ইতিমধ্যে ব্যবহার করেছেন এমন একটি মেশিন হস্তান্তর করা

আপনি যদি আপনার মেশিনটি অন্য কারো কাছে হস্তান্তর করেন, তাহলে আপনাকে এটি পুনরায় ইনস্টল করতে হবে না। Omarchy menu-তে _Remove > Factory Reset_ চালান, নিশ্চিত করতে `reset` টাইপ করুন, জিজ্ঞেস করা হলে আপনার ড্রাইভ এনক্রিপশন পাসওয়ার্ড দিন, এবং reboot করুন। এটি প্রতিটি user account এবং `/home`-এর সবকিছু মুছে ফেলে, ইনস্টলেশনের পর থেকে আপনি করা সব প্যাকেজ ও system পরিবর্তন ফেলে দেয়, এবং মেশিনের পরিচয় পরিষ্কার করে — network connections, host keys, সবকিছু। যা ফিরে আসে তা হলো প্রথম boot-এর setup wizard, যা তার নতুন মালিকের নিজের নাম ও একটি পাসওয়ার্ড প্রবেশের জন্য প্রস্তুত, যা ড্রাইভ এনক্রিপ্ট করা থাকলে তা-ও আনলক করে।

এটি installer নেওয়া baseline snapshot পুনরুদ্ধার করে কাজ করে, তাই এটি শুধুমাত্র Omarchy ISO থেকে ইনস্টল করা মেশিনগুলোতে উপলব্ধ। এবং এনক্রিপশন ছাড়া ইনস্টল করা একটি ড্রাইভে, যেমন পুরনো installer গুলো অনুমতি দিত, একটি reset secure erase না হয়ে deletion হয়, তাই ডেটা সংবেদনশীল হয়ে থাকলে তার পরিবর্তে একটি fresh ইনস্টল করুন। আপনি যদি Secure Boot চালু করে থাকেন, reset-এর আগে [এটি বন্ধ করুন](#turn-off-secure-boot)। Secure Boot-এর জন্য systemd-boot-এ সরানো একটি মেশিন তার আসল boot loader-এ ফিরে যায়, তাই এর পরবর্তী মালিক শুরু থেকে Secure Boot সেট আপ করেন।

## পাসওয়ার্ডবিহীন sudo

কখনো কখনো আপনি চান `sudo` জিজ্ঞেস করা বন্ধ করুক, সবচেয়ে বেশি তখন যখন একটি AI agent আপনার জন্য দীর্ঘ সময় ধরে system-এর কাজ করছে। _Setup > Security > Passwordless Sudo_ জিজ্ঞেস করে কতক্ষণ অ্যাক্সেসের অনুমতি দেবেন: **15 মিনিট**, **1 ঘণ্টা**, **1 দিন**, অথবা **স্থায়ীভাবে**। অ্যাক্সেস সক্রিয় থাকাকালে অন্যান্য menu bar indicator গুলোর পাশে একটি লাল সতর্কতা আইকন দেখা যায়। এটি ক্লিক করুন বা অ্যাক্সেস বন্ধ করতে আবার কমান্ডটি চালান। আপনি `omarchy-sudo-passwordless 30` দিয়ে আপনার নিজের মিনিটের সংখ্যাও (1 থেকে 1440 পর্যন্ত) দিতে পারেন, অথবা `omarchy-sudo-passwordless permanent` ব্যবহার করতে পারেন।

মেয়াদযুক্ত অ্যাক্সেস স্বয়ংক্রিয়ভাবে শেষ হয়ে যায়, যার মধ্যে সময়সীমা অতিক্রম করা একটি suspend থেকে resume করার সঙ্গে সঙ্গেই এটি শেষ হয়ে যাওয়াও অন্তর্ভুক্ত। কম্পিউটার restart করলে এটি আগেভাগেই শেষ হয়ে যায়। স্থায়ী অ্যাক্সেস reboot গুলোর পরেও টিকে থাকে এবং আপনি এটি নিষ্ক্রিয় না করা পর্যন্ত সক্রিয় থাকে।

Omarchy-এর settings প্যাকেজ আপডেট বা সরিয়ে ফেললে যেকোনো অস্থায়ী grant শেষ হয়ে যায়, তার আগে এর expiry support পরিবর্তিত হয়। যদি কমান্ডটি একটি authorization বা cleanup ত্রুটি রিপোর্ট করে, তাহলে অন্য একটি grant সক্রিয় করার চেষ্টা করার আগে এটি সমাধান করুন; একটি ত্রুটির মানে এই নয় যে পাসওয়ার্ডবিহীন অ্যাক্সেস নিষ্ক্রিয়।

এটি সম্পর্কে স্পষ্ট ধারণা রাখুন: এটি চালু থাকাকালে, আপনার user হিসেবে চলমান যেকোনো কিছু জিজ্ঞেস না করা ছাড়াই root হিসেবে যেকোনো কিছু করতে পারে। এটাই পুরো উদ্দেশ্য, এবং এটাই পুরো ঝুঁকি।

## পাসওয়ার্ডবিহীন লগইন

কিছু মেশিনকে ডিস্ক পাসওয়ার্ড টাইপ করার জন্য কেউ না থাকা অবস্থায় শুরু হতে হয়: একটি remote মেশিন, একটি home server, অথবা এমন একটি যা আপনি একটি agent-এর কাছে দিয়েছেন। _Setup > Security > Passwordless Login_ boot image-এ ডিস্ক আনলক করে এমন একটি key রাখে, তাই মেশিনটি **পরবর্তী boot**, **পরবর্তী 3 boot**, অথবা **সবসময়**-এর জন্য সরাসরি আপনার desktop-এ boot করে। sleep থেকে জাগলেও আপনার পাসওয়ার্ড জিজ্ঞেস করা বন্ধ হয়ে যায়। এটি বন্ধ করতে আবার চালান, যা ডিস্ক থেকে key-টি সরিয়ে ফেলে।

এটি চালু থাকাকালে, এনক্রিপশন আর মেশিনটিকে এমন কারো বিরুদ্ধে রক্ষা করে না যে এটি নিয়ে যায়: key-টি এর সঙ্গেই ভ্রমণ করে। আপনার যতক্ষণ প্রয়োজন শুধুমাত্র ততক্ষণের জন্যই এটি চালু করুন।

## Secure Boot

Secure Boot আপনার কম্পিউটারকে শুরু করার আগে bootloader এবং kernel সাইন করা আছে কিনা তা পরীক্ষা করায়। কিছু গেমের এটি প্রয়োজন, যেমন [Fortnite](26-gaming.md#fortnite)। এটি বেশিরভাগ Intel এবং AMD PC-তে কাজ করে। এটি ARM মেশিনে (RTX Spark ল্যাপটপ, DGX Spark, Snapdragon ল্যাপটপ, Raspberry Pi), Mac-এ, Steam Deck-এ, অথবা HP ZBook Ultra G3a 16-এ উপলব্ধ নয়। ZBook-এর একটি sleep workaround প্রয়োজন যা Secure Boot-এর সঙ্গে সংঘর্ষ সৃষ্টি করে।

### শুরু করার আগে

- আপনি যদি BitLocker সহ Windows-ও ব্যবহার করেন, আপনার UEFI settings-এ কিছু পরিবর্তন করার আগে [BitLocker স্থগিত করুন](#windows-and-bitlocker)।
- `omarchy update` চালান এবং এটি করতে বললে reboot করুন।
- আপনার UEFI settings-এ, **TPM 2.0** (প্রায়ই Intel PTT বা AMD fTPM বলা হয়) এবং **IOMMU** (Intel VT-d বা AMD-Vi) চালু করুন।
- আপনার UEFI settings অবশ্যই আপনাকে Secure Boot key গুলো মুছতে দেবে। কিছু ল্যাপটপ, যেমন অনেক Razer Blade, তা দেয় না, এবং এখনো Secure Boot ব্যবহার করতে পারে না।
- সবচেয়ে সহজ উপায় হলো Omarchy menu (`Super + Space`)-তে _Setup > Security > Secure Boot_, যা আপনাকে নিচের সবকিছুর মধ্য দিয়ে নিয়ে যায় এবং প্রতিটি reboot-এর পর আবার খোলে। যদি সেই menu item-টি সেখানে না থাকে, এই ইনস্টলে Secure Boot উপলব্ধ নয়।
- প্রথমে `omarchy-boot-backend` চালান। যদি এটি `limine` বলে, তাহলে আপনাকে menu ব্যবহার করতে হবে, কারণ এটি প্রথমে আপনার কম্পিউটারকে systemd-boot-এ সরায়, যে boot loader Secure Boot-এর প্রয়োজন। এতে দুটি reboot লাগে এবং এটি ফেরানো যায় না। এই সরানো আপনার পুরনো snapshot গুলো মুছে ফেলে, এবং Windows boot menu থেকে ঝরে পড়তে পারে, তাই শুরু করার আগে নিশ্চিত করুন যে আপনার কম্পিউটারের নিজস্ব boot menu Windows শুরু করতে পারে।
- Secure Boot চালু থাকাকালে Hibernation কাজ করে না, এবং কিছু পুরনো snapshot পুনরুদ্ধার করা যায় না।

### Secure Boot চালু করুন

1. আপনার কম্পিউটার প্রস্তুত কিনা পরীক্ষা করুন।

   ```bash
   sudo omarchy boot secure --check
   ```

   যদি এটি কিছুই print না করে, আপনি প্রস্তুত। যদি এটি একটি সমস্যা রিপোর্ট করে, এটি ঠিক করুন ([সমস্যা সমাধান](#troubleshooting) দেখুন) এবং আবার পরীক্ষাটি চালান।

2. আপনি যদি ইতিমধ্যে Omarchy Secure Boot সেট আপ করে এর key গুলো রেখে থাকেন, অথবা আপনি `sbctl` দিয়ে আপনার key গুলো পরিচালনা করেন, তাহলে ধাপ 3-এ যান। আপনি যদি অন্য custom Secure Boot key গুলোর উপর নির্ভর করেন, এখানে থামুন এবং যারা সেই key গুলো পরিচালনা করেন তাদের সঙ্গে পরীক্ষা করুন। সেগুলো মুছে ফেললে অন্য একটি অপারেটিং সিস্টেম boot করা বন্ধ হয়ে যেতে পারে। অন্যথায়, `systemctl reboot --firmware-setup` দিয়ে আপনার UEFI settings-এ reboot করুন, নিচের টেবিলে দেখানো অনুযায়ী সব Secure Boot key মুছে ফেলুন, তারপর save করে বের হয়ে আসুন।

3. Omarchy-তে ফিরে এসে, Secure Boot চালু করুন এবং reboot করুন:

   ```bash
   sudo omarchy boot secure enable
   ```

4. বেশিরভাগ কম্পিউটার এর পর নিজে থেকেই Secure Boot চালু করে। আপনারটি না করলে, আপনার UEFI settings-এ এটি চালু করুন। ASUS বোর্ডে, **OS Type**-কেও **Windows UEFI Mode**-এ সেট করুন।

5. এটি কাজ করছে কিনা পরীক্ষা করুন। প্রতিটি লাইনে `PASS` বলা উচিত:

   ```bash
   sudo omarchy boot secure status
   ```

6. আপনি যদি BitLocker স্থগিত করে থাকেন, Windows-এ boot করুন এবং [এটি আবার চালু করুন](#windows-and-bitlocker)।

### Secure Boot key গুলো মুছে ফেলা

**সব** key মুছে ফেলে এমন বিকল্পটি বেছে নিন। **Restore Factory Keys**, **Reset All Keys**, অথবা **Reset BIOS Defaults** বেছে নেবেন না। মডেলভেদে Menu-র নাম ভিন্ন হয়, তাই আপনি এটি খুঁজে না পেলে আপনার কম্পিউটারের manual পরীক্ষা করুন।

| ব্র্যান্ড | কোথায় পাবেন |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** সক্রিয় করুন, তারপর **Delete All Keys**। Custom Mode চালু রাখুন। এরপর গ্রাফিক্স কার্ডসহ একটি ডেস্কটপে শুরুতে স্ক্রিন কালো থাকলে, তার পরিবর্তে মনিটরটি motherboard-এ লাগান। |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**। কিছু মডেলে, **Reset to Setup Mode** সেগুলোর সবগুলো মোছে না। |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**-কে **Custom**-এ সেট করুন, তারপর _Key Management > Clear Secure Boot Keys_। |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**-কে **Custom**-এ সেট করুন, **Provision Factory Default Keys** বন্ধ করুন, তারপর _Key Management > Delete All Secure Boot Variables_। |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**-কে **Custom**-এ সেট করুন, তারপর _Key Management > Reset to Setup Mode_। যদি এটি **Reset without saving** প্রস্তাব দেয় তবে না উত্তর দিন। |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**-কে **Custom**-এ সেট করুন, তারপর _Key Management > Clear Secure Boot Keys_। |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, তারপর আপনি reboot করলে নিশ্চিত করুন। |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_। **Enforce Secure Boot** চালু রাখুন। |

### Windows এবং BitLocker

আপনি যদি BitLocker সহ Windows-ও ব্যবহার করেন, আপনার 48-digit recovery key এই কম্পিউটার ছাড়া অন্য কোথাও সংরক্ষণ করুন। কোনো UEFI settings পরিবর্তন করার আগে, Windows-এ administrator হিসেবে একটি terminal খুলুন এবং চালান:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

আপনি যখন BitLocker আবার চালু করতে প্রস্তুত হবেন, আপনার কম্পিউটারের নিজস্ব boot menu থেকে Windows শুরু করুন এবং একটি administrator terminal-এ এটি চালান।

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot বন্ধ করুন

1. আপনি যদি BitLocker সহ Windows ব্যবহার করেন, প্রথমে [এটি স্থগিত করুন](#windows-and-bitlocker)।
2. `systemctl reboot --firmware-setup` দিয়ে আপনার UEFI settings-এ reboot করুন এবং **Secure Boot**-কে **Disabled**-এ সেট করুন।
3. Omarchy-তে ফিরে এসে, চালান:

   ```bash
   sudo omarchy boot secure disable
   ```

4. আপনি যদি BitLocker স্থগিত করে থাকেন, Windows-এ boot করুন এবং [এটি আবার চালু করুন](#windows-and-bitlocker)।

### সমস্যা সমাধান

| সমস্যা | সমাধান |
|---|---|
| পরীক্ষাটি DKMS modules উল্লেখ করে | Secure Boot এমন ড্রাইভার লোড করতে পারে না যা আপনার কম্পিউটার নিজে তৈরি করেছে। এটি যে `-dkms` প্যাকেজের নাম দেয় তা এবং `/var/lib/dkms`-এ এর অবশিষ্ট ফোল্ডার সরিয়ে ফেলুন, অথবা Omarchy-এর signed সংস্করণ দিয়ে এটি প্রতিস্থাপন করুন, যেমন `nvidia-open-dkms`-এর জন্য `linux-omarchy-nvidia-open`। Xbox কন্ট্রোলারের জন্য, `omarchy install gaming xbox-controllers` চালান। Signed ড্রাইভারের জন্য `linux-omarchy` আপনার একমাত্র kernel হতে হবে, এবং আপডেট থেকে আটকে রাখা যাবে না। |
| TPM 2.0 অনুপস্থিত | আপনার UEFI settings-এ **TPM 2.0** (Intel PTT বা AMD fTPM) চালু করুন। যদি একটি PCR bank setting থাকে, **SHA-256** বেছে নিন। |
| IOMMU অনুপলব্ধ | আপনার UEFI settings-এ **Intel VT-d** বা **AMD-Vi** চালু করুন। |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild` চালান এবং reboot করুন। |
| enrollment চলাকালে একটি `immutable` key ত্রুটি | আপনার firmware হয়তো শুধুমাত্র একটি key মুছেছে। আপনি যদি নতুন key দিয়ে সেট আপ করেন, **সব** Secure Boot key মুছে ফেলে এমন বিকল্পটি ব্যবহার করুন। |
| reboot করার পর `SecureBoot=0` | আপনার UEFI settings-এ **Secure Boot** চালু করুন। ASUS বোর্ডে, **OS Type**-কেও **Windows UEFI Mode**-এ সেট করুন। |
| একটি `extra signature` ত্রুটি | `sbctl sign`-এর মতো অন্য একটি টুল, Omarchy-এর boot ফাইলগুলো আবার সাইন করেছে। `sudo omarchy boot secure status` চালান এবং `sbctl tracking` লাইনে তালিকাভুক্ত প্রতিটি path-এর জন্য `sudo sbctl remove-file <path>` ব্যবহার করুন। ত্রুটিটি kernel-এর নাম দিলে, `sudo pacman -S linux-omarchy` দিয়ে এটি পুনরায় ইনস্টল করুন। এটি loader-এর নাম দিলে, `sudo pacman -S systemd-boot-omarchy-signed` চালান। তারপর `sudo omarchy-boot-rebuild` চালান। Omarchy-এর ফাইলগুলোতে `sbctl sign` ব্যবহার করবেন না। |
| Factory reset বা snapshot restore চালাতে অস্বীকৃতি জানায় | প্রথমে [Secure Boot বন্ধ করুন](#turn-off-secure-boot)। |

## Signing Key গুলো

সব ISO স্বাক্ষর এবং Omarchy repo প্যাকেজের জন্য public key হলো `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org-এ যাচাই করুন](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))। `omarchy/omarchy-keyring` প্যাকেজেও এটি রয়েছে এবং সম্ভাব্য যেকোনো আপডেট নির্বিঘ্নে rollout করতে এটি ব্যবহার করা হবে।

আপনি যেকোনো ISO রিলিজের স্বাক্ষর এর URL-এ `.sig` যোগ করে খুঁজে পেতে পারেন, যেমন `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, অথবা `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`। China সংস্করণের ISO গুলো তার পরিবর্তে `omarchy-cn` দিয়ে শুরু হয়, যেমন `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`।
