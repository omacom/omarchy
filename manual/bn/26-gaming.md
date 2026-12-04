# গেমিং

Omarchy শুধু _pRoDUcTiVItY_-র জন্য নয়, এটি মজা করার জন্যও, আর গেমিংয়ের চেয়ে মজার আর কী আছে? Omarchy-র সঙ্গে গেমিং অপশনের পুরো একটি স্যুট আসে — নেটিভ ও রেট্রো খেলার জন্য Steam এবং RetroArch, Epic Games Launcher, Battle.net, Lutris, এবং নন-Steam স্টোরের জন্য Heroic, PC স্ট্রিমিংয়ের জন্য Moonlight, ক্লাউডের জন্য Xbox Cloud Gaming + NVIDIA GeForce NOW, আর চিরসবুজ Minecraft।

Valve-এর [proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software))-এর ওপর অবিশ্বাস্য কাজের কল্যাণে, এখন Linux-এ খেলার মতো হাজার হাজার আধুনিক গেম রয়েছে। ওহ, আর আপনি কি জানতেন যে [Steam Deck](https://store.steampowered.com/steamdeck/) আসলে Arch-এই চলে!

সব গেমিং ইনস্টলার Omarchy মেনুতে (`Super + Space`) _Install > Gaming_-এর অধীনে থাকে। কখনো কোনো একটি বাতিল করতে চাইলে _Remove > Gaming_ ব্যবহার করুন। Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, এবং Heroic শুধু x86 মেশিনে দেওয়া হয়।

কোনো গেমে ফোকাস থাকা অবস্থায় মাউস কার্সর সরে যায়: কয়েক সেকেন্ড স্থির বসে থাকার পর এটি লুকিয়ে যায়, আর মাউস নাড়ালে ফিরে আসে। কন্ট্রোলার দিয়ে খেলার সময় এটি কাজে লাগে।

## Steam

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Steam_ নির্বাচন করে [Steam](https://store.steampowered.com/) ইনস্টল করুন।

এটি ইনস্টল করার পর, আপনি `Super + Space` দিয়ে Steam চালু করতে পারবেন।

মনে রাখবেন Steam শুরু হতে 10-20 সেকেন্ড লাগতে পারে, আর এটি লোড হচ্ছে এমন কোনো ভিজ্যুয়াল ফিডব্যাক এটি দেবে না।

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Epic Games_ নির্বাচন করে [Epic Games Launcher](https://launcher.epicgames.com/) ইনস্টল করুন। এটি Epic-এর নিজস্ব নেটিভ Linux লঞ্চার, এখনো preview-তে রয়েছে, আর কোনো Windows গেমের প্রথমবার এটির প্রয়োজন হলে এটি নিজে থেকেই Proton সেট আপ করে। Fortnite-এর মতো anti-cheat-এর ওপর নির্ভরশীল গেম এখনো Linux-এ চলে না।

## RetroArch

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > RetroArch_ নির্বাচন করে [RetroArch](https://www.retroarch.com/) ইনস্টল করুন। এটি libretro cores-এর পুরো সেটসহ আসে, তাই সব ক্লাসিক সিস্টেমই কভার করা হয়েছে।

সেই নিখুঁত রেট্রো চেহারার জন্য RetroArch সুন্দর CRT Royale shader দিয়ে সম্পূর্ণভাবে আগে থেকেই কনফিগার করা থাকে।

শুরু করতে:

1. আপনার BIOS ফাইলগুলো `~/Games/bios`-এ এবং আপনার ROM-গুলো `~/Games/roms`-এ রাখুন।
2. `Super + Space` দিয়ে RetroArch চালু করুন এবং `retro` টাইপ করুন।
3. `~/Games/roms` ডিরেক্টরি স্ক্যান করুন, আর আপনি খেলার জন্য প্রস্তুত।

আপনি _Install > Gaming > RetroArch Game Launcher_ দিয়ে একটি প্রিয় গেমকে অ্যাপ লঞ্চারে তার নিজস্ব এন্ট্রিও দিতে পারেন, যেখানে আপনি একটি core এবং একটি ROM বেছে নিতে পারবেন, আর `Super + Space` থেকে সরাসরি গেমে ঝাঁপিয়ে পড়তে পারবেন।

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Xbox Cloud Gaming_ নির্বাচন করে Xbox Cloud Gaming web app ইনস্টল করুন। এটি সার্ভিসটির জন্য "শুধুই" একটি web app, কিন্তু এটি দ্রুত শুরু হয় এবং 1080p-তে দারুণ চলে।

আপনার কাছে ইতিমধ্যে Xbox Game Pass থাকলে, Fortnite এবং Linux-এ নেটিভভাবে চালাতে না পারা অন্যান্য টাইটেল খেলার এটি একটি নির্ভরযোগ্য উপায়।

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > NVIDIA GeForce NOW_ নির্বাচন করে ক্লাউড-গেমিং সার্ভিস [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ইনস্টল করুন। Linux-এ নেটিভভাবে উপলব্ধ নয় এমন টাইটেল খেলার আরেকটি দারুণ উপায়।

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Minecraft_ নির্বাচন করে Minecraft ইনস্টল করুন।

Steam-এর মতোই, মনে রাখবেন লগ ইন করার পর বা শুরু হওয়ার পর পরের স্ক্রিন আসতে কিছুটা সময় লাগতে পারে, আর অপেক্ষা করার সময় আপনি কোনো ফিডব্যাক পাবেন না।

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Xbox Controllers_ নির্বাচন করে Bluetooth Xbox controllers-এর জন্য সাপোর্ট ইনস্টল করুন। Bluetooth (`Super + Ctrl + B`) দিয়ে কন্ট্রোলারগুলো পেয়ার করুন, আর সেগুলো আপনার সব গেমে কাজ করবে। USB-C কেবল দিয়ে কন্ট্রোলারটি সরাসরি লাগিয়েই খেললে এটির দরকার নেই।

## Moonlight (Game streaming from a PC)

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Moonlight_ নির্বাচন করে [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) ইনস্টল করুন, আর আপনি [Sunshine](https://app.lizardbyte.dev/Sunshine/) চালিত একটি Windows PC থেকে গেম স্ট্রিম করতে পারবেন।

আপনার Omarchy মেশিন এবং রিমোট গেমিং PC দুটোই তারে সংযুক্ত থাকলে, অভিজ্ঞতাটি স্থানীয়ভাবে খেলার থেকে আলাদা করে বোঝা যাবে না। রেজোলিউশন নেটিভ পর্যন্ত বাড়িয়ে দিন, রিফ্রেশ 120Hz-এ সেট করুন, আর bitrate সর্বোচ্চ করে দিন — Linux-এ Fortnite-এর মতো প্রতিযোগিতামূলক শুটার খেলার এটাই সেরা উপায়।

আপনি `omarchy install service sunshine` চালিয়ে একটি Omarchy মেশিনকে হোস্টেও পরিণত করতে পারেন, যা Sunshine ইনস্টল করে এবং আপনার LAN ও Tailscale-এর জন্য Moonlight স্ট্রিমিং পোর্টগুলো খুলে দেয়।

## Battle.net

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Battle.net_ নির্বাচন করে [Battle.net](https://eu.shop.battle.net/en-us) ইনস্টল করুন। এটি GE-Proton-এর অধীনে চলা একটি স্ট্যান্ডঅ্যালোন ইনস্টল হিসেবে Diablo, Starcraft, এবং World of Warcraft-এর মতো টাইটেল দেয় — Steam, Lutris, বা Heroic-এর কোনো দরকার নেই।

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Lutris_ নির্বাচন করে [Lutris](https://lutris.net/) ইনস্টল করুন। Lutris হলো EA এবং Ubisoft Connect-এর মতো যেসব স্টোরের ওপরে নিজস্ব ইনস্টলার নেই, সেগুলো থেকে Windows গেম খেলার উপায়।

ইনস্টলেশনটা একটু এলোমেলো, আর মাঝে মাঝে মনে হয় কিছুই হচ্ছে না — শুধু ধৈর্য ধরুন, এটি ব্যাকগ্রাউন্ডে কাজ করছে।

## Heroic Launcher

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Heroic Launcher_ নির্বাচন করে [Heroic Launcher](https://heroicgameslauncher.com/) ইনস্টল করুন। Heroic হলো GOG এবং Amazon Prime Gaming-এর গেমের জন্য একটি ওপেন-সোর্স লঞ্চার, আর এটি আপনার Epic Games লাইব্রেরিও চালাতে পারে।

Lutris-এর মতোই, গেম ইনস্টল করার সময় এটিকে ধীর ও এলোমেলো মনে হতে পারে। এটিকে সময় দিন।
