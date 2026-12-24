# গেমিং

Omarchy শুধু _pRoDUcTiVItY_-র জন্য নয়, এটা মজা করার জন্যও, আর গেমিংয়ের চেয়ে মজার আর কী হতে পারে? Valve-এর [Proton কম্প্যাটিবিলিটি লেয়ার](https://en.wikipedia.org/wiki/Proton_(software))-এর ওপর অসাধারণ কাজের বদৌলতে, যা Windows গেমগুলোকে Linux-এ চালাতে দেয়, এখন এখানে হাজার হাজার আধুনিক গেম খেলা যায়। ওহ, আর আপনি কি জানতেন যে [Steam Deck](https://store.steampowered.com/steamdeck/) আসলে Arch চালায়!

প্রতিটি গেমিং ইনস্টলার Omarchy মেনুতে (`Super + Space`) _Install > Gaming_-এর অধীনে থাকে, আর _Remove > Gaming_ সেগুলোর যেকোনো একটিকে আনডু করে। ইনস্টল হয়ে গেলে, অন্য যেকোনো অ্যাপের মতোই সেখানে তার নাম টাইপ করে প্রতিটি চালু করতে পারবেন।

| ইনস্টলার | এটি কীসের জন্য | মেশিন |
| --- | --- | --- |
| [Steam](#steam) | Proton দিয়ে চলা Windows গেমসহ আপনার Steam লাইব্রেরি | সব |
| [Epic Games](#epic-games) | Fortnite-সহ Epic Games Launcher | শুধু x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | শুধু x86 |
| [Lutris](#lutris-windows-games) | EA এবং Ubisoft Connect-এর মতো স্টোর থেকে Windows গেম | শুধু x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, এবং আপনার Epic লাইব্রেরি | শুধু x86 |
| [RetroArch](#retroarch) | ক্লাসিক সিস্টেমগুলোর এমুলেশন | সব |
| [Minecraft](#minecraft) | Minecraft | শুধু x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft থেকে ক্লাউড স্ট্রিমিং | সব |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA থেকে ক্লাউড স্ট্রিমিং | শুধু x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | আপনার নিজের গেমিং PC থেকে স্ট্রিমিং | সব |
| [Xbox Controllers](#xbox-controllers) | পেয়ার হতে না চাওয়া ওয়্যারলেস কন্ট্রোলারের জন্য একটি ফিক্স | সব |

যখন কোনো গেমে ফোকাস থাকে, তখন মাউস কার্সর সরে যায়: কয়েক সেকেন্ড স্থির বসে থাকার পর এটি লুকিয়ে যায়, আর মাউস নাড়ালে ফিরে আসে। কন্ট্রোলার দিয়ে খেলার সময় এটি বেশ কাজে লাগে।

## Steam

_Install > Gaming > Steam_ দিয়ে [Steam](https://store.steampowered.com/) ইনস্টল করুন।

মনে রাখবেন Steam চালু হতে 10-20 সেকেন্ড সময় নিতে পারে, আর এটি যে লোড হচ্ছে তার কোনো ভিজ্যুয়াল ফিডব্যাক এটি দেবে না।

![Omarchy-তে চলমান Steam স্টোর](images/gaming-steam.webp)

## Epic Games

_Install > Gaming > Epic Games_ দিয়ে [Epic Games Launcher](https://launcher.epicgames.com/) ইনস্টল করুন।

### Fortnite

Secure Boot সেট আপ করা Intel এবং AMD PC-গুলোতে Fortnite Epic-এর Linux বিটায় Omarchy-তে চলে:

1. [Secure Boot](49-security.md#secure-boot) সেট আপ করুন।
2. Epic Games Launcher ইনস্টল করুন, সাইন ইন করুন, এবং Fortnite ইনস্টল করুন।
3. Fortnite চালু করুন এবং যেকোনো Easy Anti-Cheat প্রম্পট অনুসরণ করুন।

Linux বিটায় এখনো টুর্নামেন্ট পাওয়া যায় না। [Epic-এর Linux বিটা FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) দেখুন।

## Battle.net

_Install > Gaming > Battle.net_ দিয়ে [Battle.net](https://eu.shop.battle.net/en-us) ইনস্টল করুন। এটি আপনাকে Diablo, Starcraft, এবং World of Warcraft-এর মতো টাইটেলগুলো GE-Proton (Proton-এর একটি কমিউনিটি বিল্ড)-এর অধীনে চলা একটি স্ট্যান্ডঅ্যালোন ইনস্টল হিসেবে দেয়, তাই কোনো Steam, Lutris, বা Heroic-এর প্রয়োজন নেই।

![Battle.net দিয়ে চলমান StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows গেম)

_Install > Gaming > Lutris_ দিয়ে [Lutris](https://lutris.net/) ইনস্টল করুন। Lutris হলো EA এবং Ubisoft Connect-এর মতো যেসব স্টোরের এখানে নিজস্ব ইনস্টলার নেই, সেখান থেকে Windows গেম খেলার উপায়।

ইনস্টলেশনটা একটু জ্যাঙ্কি এবং মাঝে মাঝে মনে হয় যেন কিছুই হচ্ছে না। শুধু ধৈর্য ধরুন, এটি ব্যাকগ্রাউন্ডে কাজ করছে।

## Heroic Launcher

_Install > Gaming > Heroic Launcher_ দিয়ে [Heroic Launcher](https://heroicgameslauncher.com/) ইনস্টল করুন। Heroic হলো GOG এবং Amazon Prime Gaming থেকে গেমের জন্য একটি ওপেন-সোর্স লঞ্চার, আর এটি আপনার Epic Games লাইব্রেরিও চালাতে পারে।

Lutris-এর মতোই, গেম ইনস্টল করার সময় এটি ধীর এবং জ্যাঙ্কি মনে হতে পারে। এটিকে সময় দিন।

## RetroArch

_Install > Gaming > RetroArch_ দিয়ে [RetroArch](https://www.retroarch.com/) ইনস্টল করুন। এটি libretro কোরের (এমুলেটরগুলো নিজেই) সম্পূর্ণ সেটসহ আসে, তাই সব ক্লাসিক সিস্টেম কভার করা হয়।

সেই নিখুঁত রেট্রো লুকের জন্য RetroArch সুন্দর CRT Royale শেডার দিয়ে সম্পূর্ণ প্রিকনফিগার করা আছে। এর মেনুটি হলো একটি নিয়ন গ্রিডের ওপর পিক্সেল-আর্ট সূর্যাস্ত, যা আপনার বর্তমান থিমের রঙে আঁকা, আর আপনি আপনার ROM-গুলো স্ক্যান করার পর প্রতিটি গেমের পাশে বক্স আর্ট থাকে। থিম বদলান এবং পরের বার RetroArch চালু করলে মেনুটি তা অনুসরণ করবে।

শুরু করতে:

1. আপনার BIOS ফাইলগুলো `~/Games/bios`-এ এবং আপনার ROM-গুলো `~/Games/roms`-এ রাখুন।
2. `Super + Space` চেপে এবং `retro` টাইপ করে RetroArch চালু করুন।
3. `~/Games/roms` ডিরেক্টরি স্ক্যান করুন এবং আপনি খেলার জন্য প্রস্তুত।

আপনি _Install > Gaming > RetroArch Game Launcher_ দিয়ে একটি প্রিয় গেমকে Omarchy মেনুতে তার নিজস্ব এন্ট্রিও দিতে পারেন, যা আপনাকে একটি কোর এবং একটি ROM বেছে নিতে দেয়, আর `Super + Space` থেকে সরাসরি গেমে ঝাঁপিয়ে পড়তে দেয়।

![CRT ফিল্টারসহ RetroArch-এ চলমান একটি আর্কেড গেম](images/gaming-retroarch.webp)

## Minecraft

_Install > Gaming > Minecraft_ দিয়ে Minecraft ইনস্টল করুন।

Steam-এর মতোই, লগ ইন করার বা চালু হওয়ার পর পরের স্ক্রিনটি আসতে কিছুটা সময় লাগতে পারে, আর অপেক্ষা করার সময় আপনি কোনো ফিডব্যাক পাবেন না।

![Minecraft লঞ্চার](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

_Install > Gaming > Xbox Cloud Gaming_ দিয়ে Xbox Cloud Gaming ওয়েব অ্যাপ ইনস্টল করুন। এটি সার্ভিসটির জন্য "শুধুই" একটি ওয়েব অ্যাপ, কিন্তু এটি দ্রুত চালু হয় এবং 1080p-তে দারুণ চলে।

যেখানে সার্ভিসটি পাওয়া যায়, সেখানে একটি Microsoft অ্যাকাউন্ট দিয়ে Fortnite ফ্রিতে স্ট্রিম হয়, আর ক্লাউড প্লেসহ Game Pass প্ল্যানগুলো বাকি ক্যাটালগ খুলে দেয়।

![Xbox Cloud Gaming লাইব্রেরি](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

_Install > Gaming > NVIDIA GeForce NOW_ দিয়ে ক্লাউড-গেমিং সার্ভিস [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ইনস্টল করুন। যেসব টাইটেল Linux-এ নেটিভভাবে পাওয়া যায় না সেগুলো খেলার আরেকটি দারুণ উপায়।

![NVIDIA GeForce NOW গেম লাইব্রেরি](images/gaming-geforce-now.webp)

## Moonlight (PC থেকে গেম স্ট্রিমিং)

_Install > Gaming > Moonlight_ দিয়ে [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) ইনস্টল করুন, আর আপনি [Sunshine](https://app.lizardbyte.dev/Sunshine/) চালানো একটি Windows PC থেকে গেম স্ট্রিম করতে পারবেন।

যদি দুটি মেশিনই ওয়্যারড হয়, স্ট্রিমটি লোকাল মনে হয়। নেটিভ রেজোলিউশন, 120Hz, এবং সর্বোচ্চ বিটরেট সেট করুন, আর আপনি আপনার Omarchy ডেস্কটপ থেকে Valorant বা Call of Duty-এর মতো শুধু Windows-এর গেম খেলতে পারবেন।

আপনি `omarchy install service sunshine` চালিয়ে একটি Omarchy মেশিনকে হোস্টেও পরিণত করতে পারেন, যা Sunshine ইনস্টল করে এবং আপনার LAN এবং Tailscale-এর জন্য Moonlight স্ট্রিমিং পোর্টগুলো খুলে দেয়।

## দুটি GPU সহ ল্যাপটপ

কিছু গেমিং ল্যাপটপ, যেমন ASUS ROG Zephyrus G14, এতে বিদ্যুৎ-সাশ্রয়ী ইন্টিগ্রেটেড GPU এবং গেমের জন্য একটি ডেডিকেটেড GPU দুটোই থাকে। সেগুলোতে, Omarchy মেনুতে _Trigger > Hardware_ (`Super + Ctrl + H`)-এর অধীনে একটি সুইচ আছে:

- _Switch to iGPU_ শুধু ইন্টিগ্রেটেড GPU ব্যবহার করে, আর ডেডিকেটেডটিকে বন্ধ রাখে। ব্যাটারি লাইফের জন্য এটিই উপযুক্ত।
- _Switch to dGPU_ হাইব্রিড মোডে ফিরে যায়, যেখানে ডেডিকেটেড GPU গেমের জন্য পাওয়া যায়।

আপনি বর্তমানে যেটিতে নেই শুধু সেটিই দেখানো হয়। এটি বেছে নিলে নিশ্চিত করতে বলা হয়, তারপর রিবুট হয়, কারণ পরিবর্তনটি শুধু নতুন করে চালু হলেই কার্যকর হয়। প্রথমবার, এটি সুইচিংয়ের কাজ করা `supergfxctl` টুলটিও ইনস্টল করে।

টার্মিনাল থেকে, `omarchy device gpu hybrid` একই কাজ করে। একটি GPU সহ মেশিনে, এন্ট্রিটি মেনুতে একেবারেই থাকে না।

## Xbox Controllers

Xbox কন্ট্রোলারগুলো এমনিতেই কাজ করে। USB কেবল দিয়ে একটি প্লাগ ইন করুন, অথবা Bluetooth (`Super + Ctrl + B`) দিয়ে পেয়ার করুন।

যদি একটি ওয়্যারলেস কন্ট্রোলার পেয়ার করার পর জ্বলতে থাকে, তাহলে সেখানে থাকলে _Install > Gaming > Xbox Controllers_ চালান, তারপর কন্ট্রোলারটি ফরগেট করুন এবং আবার পেয়ার করুন। অন্য Bluetooth ডিভাইসগুলোকেও আবার পেয়ার করার প্রয়োজন হতে পারে।

আপনি যদি অন্য কোনো কার্নেল ইনস্টল করে থাকেন বা Omarchy-এর কার্নেলকে আপডেট থেকে আটকে রেখে থাকেন, তাহলে _Install > Gaming > Xbox Controllers_ এমন Bluetooth সাপোর্ট যোগ করে যা শুধু [Secure Boot](49-security.md#secure-boot) বন্ধ থাকলেই কাজ করে। সাইন করা ড্রাইভারে সুইচ করতে, শুধু Omarchy-এর কার্নেলে ফিরে যান, এটিকে আপডেট হতে দিন, তারপর `omarchy install gaming xbox-controllers` চালান।
