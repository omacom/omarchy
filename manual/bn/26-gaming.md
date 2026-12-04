# গেমিং

Omarchy শুধু _pRoDUcTiVItY_-র জন্য নয়, এটা মজা করার জন্যও, আর গেমিংয়ের চেয়ে মজার আর কী হতে পারে? Omarchy-র সঙ্গে গেমিংয়ের পুরো একটি স্যুট আসে — native ও retro খেলার জন্য Steam ও RetroArch, non-Steam স্টোরের জন্য Epic Games Launcher, Battle.net, Lutris ও Heroic, PC স্ট্রিমিংয়ের জন্য Moonlight, ক্লাউডের জন্য Xbox Cloud Gaming + NVIDIA GeForce NOW, আর তার সঙ্গে চিরসবুজ Minecraft।

[Proton কম্প্যাটিবিলিটি লেয়ার](https://en.wikipedia.org/wiki/Proton_(software))-এর উপর Valve-এর অবিশ্বাস্য কাজের সুবাদে, এখন Linux-এ হাজার হাজার আধুনিক গেম খেলা যায়। ওহ, আর আপনি কি জানতেন যে [Steam Deck](https://store.steampowered.com/steamdeck/) আসলে Arch চালায়!

সব গেমিং ইনস্টলার Omarchy মেনুতে (`Super + Space`) _Install > Gaming_-এর অধীনে থাকে। কখনও কোনো একটি বাতিল করতে চাইলে _Remove > Gaming_ ব্যবহার করুন। Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ও Heroic শুধুমাত্র x86 মেশিনে দেওয়া হয়।

কোনো গেমে ফোকাস থাকলে মাউস কার্সর পথ থেকে সরে যায়: কয়েক সেকেন্ড স্থির বসে থাকার পর এটি লুকিয়ে যায়, আর মাউস নাড়ালেই ফিরে আসে। কন্ট্রোলার দিয়ে খেলার সময় এটি বেশ কাজে দেয়।

## Steam

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Steam_ সিলেক্ট করে [Steam](https://store.steampowered.com/) ইনস্টল করুন।

ইনস্টল করার পর, আপনি `Super + Space` দিয়ে Steam চালু করতে পারবেন।

মনে রাখবেন, Steam শুরু হতে 10-20 সেকেন্ড সময় লাগতে পারে, এবং এটি যে লোড হচ্ছে তার কোনো ভিজ্যুয়াল ফিডব্যাক এটি দেবে না।

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Epic Games_ সিলেক্ট করে [Epic Games Launcher](https://launcher.epicgames.com/) ইনস্টল করুন। এটি Epic-এর নিজস্ব native Linux launcher, এখনও preview-তে আছে, এবং কোনো Windows গেমের প্রথমবার এটির প্রয়োজন হলে এটি নিজে থেকেই Proton সেট আপ করে দেয়। Fortnite-এর মতো যেসব গেম anti-cheat-এর উপর নির্ভর করে, সেগুলো এখনও Linux-এ চলে না।

## RetroArch

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > RetroArch_ সিলেক্ট করে [RetroArch](https://www.retroarch.com/) ইনস্টল করুন। এটি libretro কোরগুলোর পুরো সেটসহ আসে, তাই সব ক্লাসিক সিস্টেমই কভার করা হয়েছে।

RetroArch সেই নিখুঁত retro লুকের জন্য সুন্দর CRT Royale shader দিয়ে সম্পূর্ণ প্রিকনফিগার করা থাকে। এর মেনু হলো একটি neon গ্রিডের উপর pixel-art সূর্যাস্ত, আপনার বর্তমান থিমের রঙে আঁকা, এবং আপনার ROM স্ক্যান করার পর প্রতিটি গেমের পাশে box art থাকে। থিম বদলান, আর পরের বার RetroArch শুরু করার সময় মেনুও সেই অনুযায়ী বদলে যাবে।

শুরু করতে:

1. আপনার BIOS ফাইলগুলো `~/Games/bios`-এ এবং আপনার ROM গুলো `~/Games/roms`-এ রাখুন।
2. `Super + Space` দিয়ে এবং `retro` টাইপ করে RetroArch চালু করুন।
3. `~/Games/roms` ডিরেক্টরি স্ক্যান করুন, আর আপনি খেলতে প্রস্তুত।

_Install > Gaming > RetroArch Game Launcher_ দিয়ে আপনি কোনো প্রিয় গেমকে app launcher-এ তার নিজস্ব এন্ট্রিও দিতে পারেন, যেখানে আপনি একটি কোর ও একটি ROM বেছে নিতে পারেন, এবং `Super + Space` থেকে সরাসরি গেমে ঝাঁপিয়ে পড়তে পারেন।

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Xbox Cloud Gaming_ সিলেক্ট করে Xbox Cloud Gaming web app ইনস্টল করুন। এটি সার্ভিসটির জন্য "শুধু" একটি web app, কিন্তু এটি দ্রুত শুরু হয় এবং 1080p-তে চমৎকারভাবে চলে।

আপনার কাছে ইতিমধ্যেই Xbox Game Pass থাকলে, এটি Fortnite এবং অন্যান্য এমন টাইটেল খেলার একটি ভালো উপায় যেগুলো আপনি Linux-এ natively চালাতে পারেন না।

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > NVIDIA GeForce NOW_ সিলেক্ট করে ক্লাউড-গেমিং সার্ভিস [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ইনস্টল করুন। Linux-এ natively পাওয়া যায় না এমন টাইটেল খেলার আরেকটি দারুণ উপায়।

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Minecraft_ সিলেক্ট করে Minecraft ইনস্টল করুন।

Steam-এর মতোই, মনে রাখবেন লগ ইন করার পর বা শুরু হওয়ার পর পরের স্ক্রিন আসতে কিছুটা সময় লাগতে পারে, এবং অপেক্ষা করার সময় আপনি কোনো ফিডব্যাক পাবেন না।

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Xbox Controllers_ সিলেক্ট করে Bluetooth Xbox কন্ট্রোলারের জন্য সাপোর্ট ইনস্টল করুন। Bluetooth (`Super + Ctrl + B`) দিয়ে কন্ট্রোলারগুলো পেয়ার করুন, আর সেগুলো আপনার সব গেমে কাজ করবে। আপনি যদি USB-C কেবল দিয়ে কন্ট্রোলারটি সরাসরি সংযুক্ত করেই খেলেন, তাহলে আপনার এটির প্রয়োজন নেই।

## Moonlight (PC থেকে গেম স্ট্রিমিং)

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Moonlight_ সিলেক্ট করে [Moonlight ক্লায়েন্ট](https://github.com/moonlight-stream/moonlight-qt) ইনস্টল করুন, আর আপনি [Sunshine](https://app.lizardbyte.dev/Sunshine/) চালানো একটি Windows PC থেকে গেম স্ট্রিম করতে পারবেন।

আপনার Omarchy মেশিন এবং রিমোট গেমিং PC দুটোই তারে সংযুক্ত থাকলে, অভিজ্ঞতা স্থানীয়ভাবে খেলার থেকে আলাদা করা যায় না। রেজোলিউশন native পর্যন্ত বাড়িয়ে দিন, রিফ্রেশ 120Hz-এ সেট করুন, এবং bitrate সর্বোচ্চ করে দিন — Linux-এ Fortnite-এর মতো competitive shooter খেলার এটাই সেরা উপায়।

আপনি `omarchy install service sunshine` চালিয়ে একটি Omarchy মেশিনকে হোস্টেও পরিণত করতে পারেন, যা Sunshine ইনস্টল করে এবং আপনার LAN ও Tailscale-এর জন্য Moonlight স্ট্রিমিং পোর্টগুলো খুলে দেয়।

## Battle.net

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Battle.net_ সিলেক্ট করে [Battle.net](https://eu.shop.battle.net/en-us) ইনস্টল করুন। এটি আপনাকে Diablo, Starcraft ও World of Warcraft-এর মতো টাইটেল দেয় GE-Proton-এর অধীনে চলা একটি স্ট্যান্ডঅলোন ইনস্টল হিসেবে — Steam, Lutris বা Heroic-এর কোনো প্রয়োজন নেই।

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows গেম)

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Lutris_ সিলেক্ট করে [Lutris](https://lutris.net/) ইনস্টল করুন। Lutris হলো EA ও Ubisoft Connect-এর মতো স্টোর থেকে Windows গেম খেলার উপায় যেগুলোর উপরে নিজস্ব ইনস্টলার নেই।

ইনস্টলেশনটি একটু খাপছাড়া, এবং মাঝে মাঝে মনে হয় যেন কিছুই হচ্ছে না — শুধু ধৈর্য ধরুন, এটি ব্যাকগ্রাউন্ডে কাজ করছে।

## Heroic Launcher

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Heroic Launcher_ সিলেক্ট করে [Heroic Launcher](https://heroicgameslauncher.com/) ইনস্টল করুন। Heroic হলো GOG ও Amazon Prime Gaming থেকে গেমের জন্য একটি ওপেন-সোর্স launcher, এবং এটি আপনার Epic Games লাইব্রেরিও চালাতে পারে।

Lutris-এর মতোই, গেম ইনস্টল করার সময় এটি ধীর ও খাপছাড়া অনুভূত হতে পারে। এটিকে সময় দিন।
