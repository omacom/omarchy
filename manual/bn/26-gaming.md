# গেমিং

Omarchy শুধু _pRoDUcTiVItY_-র জন্য নয়, এটা মজা করার জন্যও, আর গেমিংয়ের চেয়ে মজার আর কী হতে পারে? Omarchy-র সঙ্গে গেমিং বিকল্পের পুরো একটা স্যুট আসে — নেটিভ ও রেট্রো খেলার জন্য Steam আর RetroArch, non-Steam স্টোরের জন্য Epic Games Launcher, Battle.net, Lutris আর Heroic, PC স্ট্রিমিংয়ের জন্য Moonlight, ক্লাউডের জন্য Xbox Cloud Gaming + NVIDIA GeForce NOW, আর তার সঙ্গে চিরসবুজ Minecraft।

Valve-এর [proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software))-এর ওপর অবিশ্বাস্য কাজের সৌজন্যে, এখন Linux-এ দশ হাজারেরও বেশি আধুনিক গেম খেলা যায়। ওহ, আর আপনি কি জানতেন যে [Steam Deck](https://store.steampowered.com/steamdeck/) আসলে Arch চালায়!

সমস্ত গেমিং ইনস্টলার থাকে Omarchy মেনুর (`Super + Space`) _Install > Gaming_-এর অধীনে। কখনো কোনো একটা বাতিল করতে চাইলে _Remove > Gaming_ ব্যবহার করুন। Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris আর Heroic শুধু x86 মেশিনেই দেওয়া হয়।

কোনো গেম ফোকাসে থাকলে মাউস কার্সর পথ থেকে সরে যায়: কিছু সেকেন্ড স্থির বসে থাকার পর সেটা লুকিয়ে যায়, আর মাউস নাড়ালেই ফিরে আসে। কন্ট্রোলার দিয়ে খেললে সুবিধাজনক।

## Steam

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Steam_ নির্বাচন করে [Steam](https://store.steampowered.com/) ইনস্টল করুন।

এটা ইনস্টল করার পর, আপনি `Super + Space` দিয়ে Steam চালু করতে পারবেন।

খেয়াল রাখুন, Steam শুরু হতে 10-20 সেকেন্ড লাগতে পারে, আর এটা লোড হচ্ছে এমন কোনো ভিজ্যুয়াল ফিডব্যাক দেবে না।

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Epic Games_ নির্বাচন করে [Epic Games Launcher](https://launcher.epicgames.com/) ইনস্টল করুন।

### Fortnite

Fortnite Omarchy-তে Epic-এর Linux beta-তে চলে, Secure Boot সেট আপ করা Intel ও AMD PC-তে:

1. [Secure Boot](48-security.md#secure-boot) সেট আপ করুন।
2. Epic Games Launcher ইনস্টল করুন, সাইন ইন করুন, আর Fortnite ইনস্টল করুন।
3. Fortnite শুরু করুন এবং যেকোনো Easy Anti-Cheat প্রম্পট অনুসরণ করুন।

Linux beta-তে টুর্নামেন্ট এখনো পাওয়া যাচ্ছে না। [Epic-এর Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) দেখুন।

## RetroArch

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > RetroArch_ নির্বাচন করে [RetroArch](https://www.retroarch.com/) ইনস্টল করুন। এর সঙ্গে libretro কোরের পুরো সেট আসে, তাই সমস্ত ক্লাসিক সিস্টেমই কভার করা হয়েছে।

সেই নিখুঁত রেট্রো লুকের জন্য RetroArch সুন্দর CRT Royale শেডার দিয়ে পুরোপুরি আগে থেকেই কনফিগার করা থাকে। এর মেনু হলো নিয়ন গ্রিডের ওপর পিক্সেল-আর্ট সূর্যাস্ত, আপনার বর্তমান থিমের রঙে আঁকা, আর আপনার ROM স্ক্যান করা হয়ে গেলে প্রতিটি গেমের পাশে বক্স আর্ট থাকে। থিম বদলান, আর পরের বার RetroArch শুরু করলেই মেনু তার সঙ্গে তাল মিলিয়ে বদলে যাবে।

শুরু করতে:

1. আপনার BIOS ফাইলগুলো `~/Games/bios`-এ আর আপনার ROM গুলো `~/Games/roms`-এ রাখুন।
2. `Super + Space` দিয়ে আর `retro` টাইপ করে RetroArch চালু করুন।
3. `~/Games/roms` ডিরেক্টরি স্ক্যান করুন, ব্যাস, আপনি খেলার জন্য প্রস্তুত।

আপনি _Install > Gaming > RetroArch Game Launcher_ দিয়ে কোনো পছন্দের গেমকে অ্যাপ লঞ্চারে তার নিজের এন্ট্রিও দিতে পারেন, যা আপনাকে একটা কোর আর একটা ROM বেছে নিতে দেয়, আর `Super + Space` থেকে সরাসরি গেমে ঝাঁপিয়ে পড়তে দেয়।

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Xbox Cloud Gaming_ নির্বাচন করে Xbox Cloud Gaming ওয়েব অ্যাপ ইনস্টল করুন। এটা এই সার্ভিসের জন্য “শুধুই” একটা ওয়েব অ্যাপ, কিন্তু এটা দ্রুত শুরু হয় আর 1080p-তে দারুণ চলে।

যেখানে সার্ভিসটি পাওয়া যায়, সেখানে Microsoft অ্যাকাউন্ট দিয়ে Fortnite ফ্রিতে স্ট্রিম হয়, আর ক্লাউড প্লেসহ Game Pass প্ল্যানগুলো বাকি ক্যাটালগ খুলে দেয়।

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > NVIDIA GeForce NOW_ নির্বাচন করে ক্লাউড-গেমিং সার্ভিস [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ইনস্টল করুন। যেসব টাইটেল Linux-এ নেটিভভাবে পাওয়া যায় না, সেগুলো খেলার আরেকটা দারুণ উপায়।

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Minecraft_ নির্বাচন করে Minecraft ইনস্টল করুন।

Steam-এর মতোই, খেয়াল রাখুন লগ ইন করার বা শুরু করার পর পরের স্ক্রিন আসতে কিছুটা সময় লাগতে পারে, আর অপেক্ষা করার সময় আপনি কোনো ফিডব্যাক পাবেন না।

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox কন্ট্রোলারগুলো এমনিতেই কাজ করে। USB কেবল দিয়ে একটা লাগিয়ে দিন, অথবা Bluetooth দিয়ে পেয়ার করুন (`Super + Ctrl + B`)।

পেয়ার করার পর কোনো ওয়্যারলেস কন্ট্রোলার যদি জ্বলতেই থাকে, তাহলে Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Xbox Controllers_ চালান, যদি সেটা সেখানে থাকে, তারপর কন্ট্রোলারটি ভুলে যান আর আবার পেয়ার করুন। অন্য Bluetooth ডিভাইসগুলোকেও আবার পেয়ার করার প্রয়োজন হতে পারে।

আপনি যদি অন্য কোনো কার্নেল ইনস্টল করে থাকেন বা Omarchy-র কার্নেলকে আপডেট থেকে আটকে রেখে থাকেন, তাহলে _Install > Gaming > Xbox Controllers_ Secure Boot বন্ধ থাকা অবস্থায় ব্যবহারের জন্য Bluetooth সাপোর্ট যোগ করে। সাইন করা ড্রাইভারে ফিরতে, শুধু Omarchy-র কার্নেলে ফিরে যান, সেটাকে আপডেট হতে দিন, তারপর `omarchy install gaming xbox-controllers` চালান।

## Moonlight (PC থেকে গেম স্ট্রিমিং)

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Moonlight_ নির্বাচন করে [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) ইনস্টল করুন, আর আপনি [Sunshine](https://app.lizardbyte.dev/Sunshine/) চালানো Windows PC থেকে গেম স্ট্রিম করতে পারবেন।

দুটি মেশিনই তারযুক্ত হলে স্ট্রিমটাকে স্থানীয় বলেই মনে হয়। নেটিভ রেজোলিউশন, 120Hz আর সর্বোচ্চ বিটরেট সেট করুন, আর আপনি আপনার Omarchy ডেস্কটপ থেকে Valorant বা Call of Duty-এর মতো শুধু Windows-এর গেম খেলতে পারবেন।

আপনি `omarchy install service sunshine` চালিয়ে কোনো Omarchy মেশিনকে হোস্টও বানাতে পারেন, যা Sunshine ইনস্টল করে আর আপনার LAN ও Tailscale-এর জন্য Moonlight স্ট্রিমিং পোর্টগুলো খুলে দেয়।

## Battle.net

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Battle.net_ নির্বাচন করে [Battle.net](https://eu.shop.battle.net/en-us) ইনস্টল করুন। এটা আপনাকে Diablo, Starcraft আর World of Warcraft-এর মতো টাইটেল GE-Proton-এর অধীনে চলা স্বতন্ত্র ইনস্টল হিসেবে দেয় — কোনো Steam, Lutris বা Heroic লাগবে না।

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows গেম)

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Lutris_ নির্বাচন করে [Lutris](https://lutris.net/) ইনস্টল করুন। EA আর Ubisoft Connect-এর মতো যেসব স্টোরের ওপরে নিজস্ব ইনস্টলার নেই, সেখান থেকে Windows গেম খেলার উপায় হলো Lutris।

ইনস্টলেশনটা একটু খাপছাড়া, আর মাঝে মাঝে মনে হয় কিছুই হচ্ছে না — শুধু ধৈর্য ধরুন, এটা ব্যাকগ্রাউন্ডে কাজ করছে।

## Heroic Launcher

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Heroic Launcher_ নির্বাচন করে [Heroic Launcher](https://heroicgameslauncher.com/) ইনস্টল করুন। Heroic হলো GOG আর Amazon Prime Gaming থেকে গেমের জন্য একটা ওপেন-সোর্স লঞ্চার, আর এটা আপনার Epic Games লাইব্রেরিও চালাতে পারে।

Lutris-এর মতোই, গেম ইনস্টল করার সময় এটা ধীর আর খাপছাড়া মনে হতে পারে। একে সময় দিন।
