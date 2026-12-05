# গেমিং

Omarchy শুধু _pRoDUcTiVItY_-এর জন্য নয়, এটা মজা করার জন্যও, আর gaming-এর চেয়ে মজার আর কী হতে পারে? Omarchy-এর সঙ্গে gaming অপশনের একটি পুরো স্যুট আসে — native এবং retro খেলার জন্য Steam ও RetroArch, non-Steam স্টোরের জন্য Epic Games Launcher, Battle.net, Lutris, এবং Heroic, PC স্ট্রিমিংয়ের জন্য Moonlight, ক্লাউডের জন্য Xbox Cloud Gaming + NVIDIA GeForce NOW, আর তার ওপর চিরসবুজ Minecraft।

Valve-এর [Proton কম্প্যাটিবিলিটি লেয়ার](https://en.wikipedia.org/wiki/Proton_(software))-এর ওপর অবিশ্বাস্য কাজের কল্যাণে, এখন Linux-এ হাজার হাজার আধুনিক গেম খেলা যায়। ওহ, আর আপনি কি জানতেন যে [Steam Deck](https://store.steampowered.com/steamdeck/) আসলে Arch চালায়!

সব gaming ইনস্টলার Omarchy মেনুতে (`Super + Space`) _Install > Gaming_-এর অধীনে থাকে। আপনি যদি কখনও কোনো একটি বাতিল করতে চান, তাহলে _Remove > Gaming_ ব্যবহার করুন। Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, এবং Heroic শুধু x86 মেশিনে দেওয়া হয়।

কোনো গেমে ফোকাস থাকলে, mouse cursor পথ থেকে সরে যায়: কিছু সেকেন্ড স্থির বসে থাকার পর এটি লুকিয়ে যায়, আর আপনি mouse নাড়ালে ফিরে আসে। কন্ট্রোলার দিয়ে খেললে সুবিধাজনক।

## Steam

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Steam_ নির্বাচন করে [Steam](https://store.steampowered.com/) ইনস্টল করুন।

এটি ইনস্টল করার পর, আপনি `Super + Space` দিয়ে Steam চালু করতে পারবেন।

মনে রাখবেন Steam চালু হতে 10-20 সেকেন্ড সময় নিতে পারে, এবং এটি যে লোড হচ্ছে তার কোনো দৃশ্যমান ফিডব্যাক এটি দেবে না।

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Epic Games_ নির্বাচন করে [Epic Games Launcher](https://launcher.epicgames.com/) ইনস্টল করুন।

### Fortnite

Fortnite Omarchy-তে Epic-এর Linux beta-তে চলে, Secure Boot সেট আপ করা Intel এবং AMD PC-তে:

1. [Secure Boot](48-security.md#secure-boot) সেট আপ করুন।
2. Epic Games Launcher ইনস্টল করুন, সাইন ইন করুন, এবং Fortnite ইনস্টল করুন।
3. Fortnite চালু করুন এবং Easy Anti-Cheat-এর যেকোনো নির্দেশনা অনুসরণ করুন।

Linux beta-তে টুর্নামেন্ট এখনও উপলভ্য নয়। [Epic-এর Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) দেখুন।

## RetroArch

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > RetroArch_ নির্বাচন করে [RetroArch](https://www.retroarch.com/) ইনস্টল করুন। এটি libretro core-গুলোর সম্পূর্ণ সেট নিয়ে আসে, তাই সব ক্লাসিক সিস্টেমই কভার করা হয়েছে।

RetroArch সেই নিখুঁত retro লুকের জন্য সুন্দর CRT Royale shader দিয়ে সম্পূর্ণভাবে আগে থেকে কনফিগার করা থাকে। এর মেনু হলো একটি neon grid-এর ওপর pixel-art সূর্যাস্ত, আপনার বর্তমান থিমের রঙে আঁকা, আর আপনি আপনার ROM-গুলো স্ক্যান করার পর প্রতিটি গেমের পাশে box art থাকে। থিম বদলান, আর পরের বার RetroArch চালু করলে মেনুও তার সঙ্গে বদলে যাবে।

শুরু করতে:

1. আপনার BIOS ফাইলগুলো `~/Games/bios`-এ এবং আপনার ROM-গুলো `~/Games/roms`-এ রাখুন।
2. `Super + Space` দিয়ে এবং `retro` টাইপ করে RetroArch চালু করুন।
3. `~/Games/roms` ডিরেক্টরি স্ক্যান করুন, তাহলেই আপনি খেলার জন্য তৈরি।

আপনি _Install > Gaming > RetroArch Game Launcher_ দিয়ে আপনার পছন্দের কোনো গেমকে অ্যাপ লঞ্চারে নিজস্ব এন্ট্রিও দিতে পারেন, যা আপনাকে একটি core এবং একটি ROM বেছে নিতে দেয়, এবং `Super + Space` থেকে সরাসরি গেমে ঝাঁপিয়ে পড়তে দেয়।

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Xbox Cloud Gaming_ নির্বাচন করে Xbox Cloud Gaming ওয়েব অ্যাপ ইনস্টল করুন। এটি পরিষেবাটির জন্য "শুধুই" একটি ওয়েব অ্যাপ, কিন্তু এটি দ্রুত চালু হয় এবং 1080p-তে দারুণ চলে।

যেখানে পরিষেবাটি উপলভ্য, সেখানে একটি Microsoft অ্যাকাউন্ট দিয়ে Fortnite বিনামূল্যে স্ট্রিম হয়, এবং cloud play সহ Game Pass প্ল্যানগুলো বাকি ক্যাটালগ খুলে দেয়।

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > NVIDIA GeForce NOW_ নির্বাচন করে cloud-gaming পরিষেবা [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ইনস্টল করুন। Linux-এ nativeভাবে উপলভ্য নয় এমন টাইটেল খেলার আরেকটি দারুণ উপায়।

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Minecraft_ নির্বাচন করে Minecraft ইনস্টল করুন।

Steam-এর মতোই, মনে রাখবেন লগ ইন করার বা চালু হওয়ার পর পরের স্ক্রিন আসতে কিছুটা সময় লাগতে পারে, এবং অপেক্ষা করার সময় আপনি কোনো ফিডব্যাক পাবেন না।

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox কন্ট্রোলার

Xbox কন্ট্রোলার এমনিতেই কাজ করে। একটি USB কেবল দিয়ে লাগিয়ে দিন, অথবা Bluetooth (`Super + Ctrl + B`) দিয়ে পেয়ার করুন।

পেয়ার করার পরও যদি একটি ওয়্যারলেস কন্ট্রোলার জ্বলতেই থাকে, তাহলে Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Xbox Controllers_ চালান যদি সেটি সেখানে থাকে, তারপর কন্ট্রোলারটি forget করে আবার পেয়ার করুন। অন্য Bluetooth ডিভাইসগুলোকেও আবার পেয়ার করতে হতে পারে।

আপনি যদি অন্য কোনো kernel ইনস্টল করে থাকেন বা Omarchy-এর kernel-কে আপডেট থেকে আটকে রেখে থাকেন, তাহলে _Install > Gaming > Xbox Controllers_ Secure Boot বন্ধ থাকা অবস্থায় ব্যবহারের জন্য Bluetooth সমর্থন যোগ করে। signed driver-এ যেতে, শুধু Omarchy-এর kernel-এই ফিরে যান, সেটিকে আপডেট হতে দিন, তারপর `omarchy install gaming xbox-controllers` চালান।

## গেমিং টুলস

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Gaming Tools_ নির্বাচন করে একবারে MangoHud, Gamescope, এবং GameMode ইনস্টল করুন। Steam বা অন্য কোনো লঞ্চারে একটি গেমের launch options থেকে এগুলো ব্যবহার করুন: `MANGOHUD=1 %command%` FPS এবং frame time সহ একটি overlay দেখায়, `gamemoderun %command%` গেমটিকে CPU অগ্রাধিকার দেয়, এবং `gamescope -f -- %command%` এটিকে এর নিজস্ব micro-compositor-এ চালায়। ইনস্টল করার পর লগ আউট করে আবার লগ ইন করুন যাতে GameMode এর অগ্রাধিকারের সুবিধাগুলো প্রয়োগ করতে পারে।

## Moonlight (PC থেকে গেম স্ট্রিমিং)

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Moonlight_ নির্বাচন করে [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) ইনস্টল করুন, এবং আপনি [Sunshine](https://app.lizardbyte.dev/Sunshine/) চালানো একটি Windows PC থেকে গেম স্ট্রিম করতে পারবেন।

দুটি মেশিনই তারযুক্ত হলে, স্ট্রিমটি লোকালের মতোই মনে হয়। native resolution, 120Hz, এবং সর্বোচ্চ bitrate সেট করুন, এবং আপনি আপনার Omarchy ডেস্কটপ থেকে Valorant বা Call of Duty-এর মতো শুধু Windows-এর গেম খেলতে পারবেন।

আপনি `omarchy install service sunshine` চালিয়ে একটি Omarchy মেশিনকে হোস্টেও পরিণত করতে পারেন, যা Sunshine ইনস্টল করে এবং আপনার LAN ও Tailscale-এর জন্য Moonlight স্ট্রিমিং পোর্টগুলো খুলে দেয়।

## Battle.net

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Battle.net_ নির্বাচন করে [Battle.net](https://eu.shop.battle.net/en-us) ইনস্টল করুন। এটি আপনাকে Diablo, Starcraft, এবং World of Warcraft-এর মতো টাইটেলগুলো GE-Proton-এর অধীনে চলা একটি স্বতন্ত্র ইনস্টল হিসেবে দেয় — কোনো Steam, Lutris, বা Heroic লাগবে না।

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows গেম)

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Lutris_ নির্বাচন করে [Lutris](https://lutris.net/) ইনস্টল করুন। উপরে নিজস্ব ইনস্টলার নেই এমন EA এবং Ubisoft Connect-এর মতো স্টোর থেকে Windows গেম খেলার উপায় হলো Lutris।

ইনস্টলেশন কিছুটা খাপছাড়া এবং মাঝে মাঝে মনে হয় কিছুই হচ্ছে না — শুধু ধৈর্য ধরুন, এটি ব্যাকগ্রাউন্ডে কাজ করছে।

## Heroic Launcher

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Heroic Launcher_ নির্বাচন করে [Heroic Launcher](https://heroicgameslauncher.com/) ইনস্টল করুন। Heroic হলো GOG এবং Amazon Prime Gaming-এর গেমের জন্য একটি ওপেন-সোর্স লঞ্চার, এবং এটি আপনার Epic Games লাইব্রেরিও চালাতে পারে।

Lutris-এর মতোই, গেম ইনস্টল করার সময় এটি ধীর এবং খাপছাড়া মনে হতে পারে। এটিকে সময় দিন।
