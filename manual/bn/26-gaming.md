# গেমিং

Omarchy শুধু _pRoDUcTiVItY_-এর জন্য নয়, এটি মজা করার জন্যও, আর গেমিংয়ের চেয়ে বেশি মজার আর কী আছে? Omarchy-র সঙ্গে গেমিংয়ের পুরো একটি স্যুট আসে — নেটিভ ও রেট্রো খেলার জন্য Steam ও RetroArch, নন-Steam স্টোরের জন্য Epic Games Launcher, Battle.net, Lutris ও Heroic, PC স্ট্রিমিংয়ের জন্য Moonlight, ক্লাউডের জন্য Xbox Cloud Gaming + NVIDIA GeForce NOW, আর সেইসঙ্গে চিরসবুজ Minecraft।

Valve-এর [proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software))-এর ওপর অবিশ্বাস্য কাজের সুবাদে, এখন Linux-এ হাজার হাজার আধুনিক গেম খেলা যায়। ওহ, আর আপনি কি জানতেন যে [Steam Deck](https://store.steampowered.com/steamdeck/) আসলে Arch-এ চলে!

সব গেমিং ইনস্টলার Omarchy মেনুতে (`Super + Space`) _Install > Gaming_-এর অধীনে থাকে। কখনো কোনোটি বাতিল করতে চাইলে _Remove > Gaming_ ব্যবহার করুন। Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ও Heroic শুধু x86 মেশিনেই দেওয়া হয়।

## Steam

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Steam_ নির্বাচন করে [Steam](https://store.steampowered.com/) ইনস্টল করুন।

এটি ইনস্টল করার পর, আপনি `Super + Space` দিয়ে Steam চালু করতে পারবেন।

মনে রাখবেন Steam শুরু হতে 10-20 সেকেন্ড সময় নিতে পারে, এবং এটি যে লোড হচ্ছে তার কোনো ভিজ্যুয়াল ফিডব্যাক এটি দেবে না।

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Epic Games_ নির্বাচন করে [Epic Games Launcher](https://launcher.epicgames.com/) ইনস্টল করুন। এটি Epic-এর নিজস্ব নেটিভ Linux লঞ্চার, এখনো প্রিভিউতে আছে, এবং কোনো Windows গেমের প্রথমবার এটির প্রয়োজন হলে এটি নিজে থেকেই Proton সেট আপ করে নেয়। যেসব গেম anti-cheat-এর ওপর নির্ভর করে, যেমন Fortnite, সেগুলো এখনো Linux-এ চলে না।

## RetroArch

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > RetroArch_ নির্বাচন করে [RetroArch](https://www.retroarch.com/) ইনস্টল করুন। এটি libretro কোরের পুরো সেটসহ আসে, তাই সব ক্লাসিক সিস্টেমই কভার করা হয়েছে।

নিখুঁত রেট্রো লুকের জন্য RetroArch সুন্দর CRT Royale shader দিয়ে সম্পূর্ণ প্রিকনফিগার করা থাকে।

শুরু করতে:

1. আপনার BIOS ফাইলগুলো `~/Games/bios`-এ এবং আপনার ROM-গুলো `~/Games/roms`-এ রাখুন।
2. `Super + Space` দিয়ে RetroArch চালু করুন এবং `retro` টাইপ করুন।
3. `~/Games/roms` ডিরেক্টরি স্ক্যান করুন, তাহলেই আপনি খেলার জন্য প্রস্তুত।

আপনি _Install > Gaming > RetroArch Game Launcher_ দিয়ে একটি প্রিয় গেমকে অ্যাপ লঞ্চারে তার নিজস্ব এন্ট্রিও দিতে পারেন, যেখানে আপনি একটি কোর ও একটি ROM বেছে নিতে পারেন, এবং `Super + Space` থেকে সরাসরি গেমে ঝাঁপিয়ে পড়তে পারেন।

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Xbox Cloud Gaming_ নির্বাচন করে Xbox Cloud Gaming ওয়েব অ্যাপ ইনস্টল করুন। এটি পরিষেবাটির জন্য "শুধুই" একটি ওয়েব অ্যাপ, কিন্তু এটি দ্রুত শুরু হয় এবং 1080p-তে দুর্দান্ত চলে।

আপনার কাছে ইতিমধ্যে Xbox Game Pass থাকলে, Fortnite এবং অন্যান্য যেসব টাইটেল আপনি Linux-এ নেটিভভাবে চালাতে পারেন না, সেগুলো খেলার এটি একটি শক্ত উপায়।

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > NVIDIA GeForce NOW_ নির্বাচন করে ক্লাউড-গেমিং পরিষেবা [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ইনস্টল করুন। যেসব টাইটেল Linux-এ নেটিভভাবে পাওয়া যায় না, সেগুলো খেলার আরেকটি দুর্দান্ত উপায়।

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Minecraft_ নির্বাচন করে Minecraft ইনস্টল করুন।

Steam-এর মতোই, মনে রাখবেন লগ ইন করার বা শুরু করার পর পরবর্তী স্ক্রিন আসতে কিছুটা সময় লাগতে পারে, এবং অপেক্ষা করার সময় আপনি কোনো ফিডব্যাক পাবেন না।

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Xbox Controllers_ নির্বাচন করে Bluetooth Xbox কন্ট্রোলারের জন্য সমর্থন ইনস্টল করুন। Bluetooth (`Super + Ctrl + B`) দিয়ে কন্ট্রোলারগুলো পেয়ার করুন, তাহলেই সেগুলো আপনার সব গেমে কাজ করবে। আপনি যদি USB-C কেবল দিয়ে কন্ট্রোলার সরাসরি সংযুক্ত করেই থাকেন, তাহলে আপনার এটির প্রয়োজন নেই।

## Moonlight (PC থেকে গেম স্ট্রিমিং)

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Moonlight_ নির্বাচন করে [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) ইনস্টল করুন, তাহলেই আপনি [Sunshine](https://app.lizardbyte.dev/Sunshine/) চলমান একটি Windows PC থেকে গেম স্ট্রিম করতে পারবেন।

আপনার Omarchy মেশিন এবং দূরবর্তী গেমিং PC দুটোই যদি সরাসরি তার দিয়ে সংযুক্ত থাকে, তাহলে অভিজ্ঞতা স্থানীয়ভাবে খেলার থেকে আলাদা করা যায় না। রেজোলিউশন নেটিভ পর্যন্ত বাড়ান, রিফ্রেশ 120Hz-এ সেট করুন, এবং bitrate সর্বোচ্চ করুন — Linux-এ Fortnite-এর মতো প্রতিযোগিতামূলক শুটার খেলার এটাই সেরা উপায়।

আপনি `omarchy install service sunshine` চালিয়ে একটি Omarchy মেশিনকে হোস্টেও পরিণত করতে পারেন, যা Sunshine ইনস্টল করে এবং আপনার LAN ও Tailscale-এর জন্য Moonlight স্ট্রিমিং পোর্টগুলো খুলে দেয়।

## Battle.net

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Battle.net_ নির্বাচন করে [Battle.net](https://eu.shop.battle.net/en-us) ইনস্টল করুন। এটি আপনাকে Diablo, Starcraft ও World of Warcraft-এর মতো টাইটেল GE-Proton-এর অধীনে চলমান স্বতন্ত্র ইনস্টল হিসেবে দেয় — কোনো Steam, Lutris বা Heroic-এর প্রয়োজন নেই।

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows গেম)

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Lutris_ নির্বাচন করে [Lutris](https://lutris.net/) ইনস্টল করুন। যেসব স্টোরের উপরে নিজস্ব ইনস্টলার নেই, যেমন EA ও Ubisoft Connect, সেখান থেকে Windows গেম খেলার উপায় হলো Lutris।

ইনস্টলেশন একটু অগোছালো এবং মাঝে মাঝে মনে হয় কিছুই হচ্ছে না — শুধু ধৈর্য ধরুন, এটি ব্যাকগ্রাউন্ডে কাজ করছে।

## Heroic Launcher

Omarchy মেনু (`Super + Space`) থেকে _Install > Gaming > Heroic Launcher_ নির্বাচন করে [Heroic Launcher](https://heroicgameslauncher.com/) ইনস্টল করুন। Heroic হলো GOG ও Amazon Prime Gaming থেকে গেমের জন্য একটি ওপেন-সোর্স লঞ্চার, এবং এটি আপনার Epic Games লাইব্রেরিও চালাতে পারে।

Lutris-এর মতোই, গেম ইনস্টল করার সময় এটি ধীর ও অগোছালো মনে হতে পারে। এটিকে সময় দিন।
