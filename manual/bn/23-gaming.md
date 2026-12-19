# Gaming

Omarchy শুধু _pRoDUcTiVItY_-এর জন্য নয়, এটি মজা করার জন্যও, আর গেমিংয়ের চেয়ে মজার আর কী হতে পারে? [Proton কম্প্যাটিবিলিটি লেয়ারে](https://en.wikipedia.org/wiki/Proton_(software)) Valve-এর অবিশ্বাস্য কাজের জন্য ধন্যবাদ, যা Windows গেমগুলোকে Linux-এ চালাতে দেয়, এখন এখানে হাজার হাজার আধুনিক গেম খেলা যায়। ওহ, আর আপনি কি জানতেন যে [Steam Deck](https://store.steampowered.com/steamdeck/) আসলে Arch চালায়!

প্রতিটি গেমিং ইনস্টলার Omarchy মেনুতে (`Super + Space`) _Install > Gaming_-এর অধীনে থাকে, এবং _Remove > Gaming_ যেকোনো একটিকে আনইনস্টল করে দেয়। একবার ইনস্টল হয়ে গেলে, আপনি অন্য যেকোনো অ্যাপের মতো সেখানে এর নাম টাইপ করে প্রতিটি চালু করতে পারবেন।

| ইনস্টলার | এটি কীসের জন্য | মেশিন |
| --- | --- | --- |
| [Steam](#steam) | আপনার Steam লাইব্রেরি, Proton-এর মাধ্যমে চলমান Windows গেমসহ | সব |
| [Epic Games](#epic-games) | Epic Games Launcher, Fortnite-সহ | শুধু x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | শুধু x86 |
| [Lutris](#lutris-windows-games) | EA এবং Ubisoft Connect-এর মতো স্টোর থেকে Windows গেম | শুধু x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, এবং আপনার Epic লাইব্রেরি | শুধু x86 |
| [RetroArch](#retroarch) | ক্লাসিক সিস্টেমগুলোর এমুলেশন | সব |
| [Minecraft](#minecraft) | Minecraft | শুধু x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft থেকে ক্লাউড স্ট্রিমিং | সব |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA থেকে ক্লাউড স্ট্রিমিং | শুধু x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | আপনার নিজের গেমিং PC থেকে স্ট্রিমিং | সব |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope, এবং GameMode | সব |
| [Xbox Controllers](#xbox-controllers) | পেয়ার হচ্ছে না এমন ওয়্যারলেস কন্ট্রোলারের জন্য একটি ফিক্স | সব |

যখন একটি গেম ফোকাসে থাকে, মাউস কার্সর পথ থেকে সরে যায়: কয়েক সেকেন্ড স্থির থাকার পর এটি লুকিয়ে যায়, এবং আপনি মাউস নাড়ালে ফিরে আসে। যখন আপনি কন্ট্রোলার দিয়ে খেলেন তখন এটি কাজে লাগে।

## Steam

_Install > Gaming > Steam_ দিয়ে [Steam](https://store.steampowered.com/) ইনস্টল করুন।

মনে রাখবেন যে Steam শুরু হতে 10-20 সেকেন্ড সময় নিতে পারে, এবং এটি লোড হচ্ছে এমন কোনো ভিজ্যুয়াল ফিডব্যাক এটি দেবে না।

![Omarchy-তে চলমান Steam স্টোর](images/gaming-steam.webp)

## Epic Games

_Install > Gaming > Epic Games_ দিয়ে [Epic Games Launcher](https://launcher.epicgames.com/) ইনস্টল করুন।

### Fortnite

Fortnite Omarchy-তে Epic-এর Linux beta-তে চলে, Secure Boot সেট আপ করা Intel এবং AMD PC-তে:

1. [Secure Boot](49-security.md#secure-boot) সেট আপ করুন।
2. Epic Games Launcher ইনস্টল করুন, সাইন ইন করুন, এবং Fortnite ইনস্টল করুন।
3. Fortnite শুরু করুন এবং যেকোনো Easy Anti-Cheat প্রম্পট অনুসরণ করুন।

Linux beta-তে টুর্নামেন্ট এখনও উপলব্ধ নয়। [Epic-এর Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) দেখুন।

## Battle.net

_Install > Gaming > Battle.net_ দিয়ে [Battle.net](https://eu.shop.battle.net/en-us) ইনস্টল করুন। এটি আপনাকে Diablo, Starcraft, এবং World of Warcraft-এর মতো শিরোনামগুলো GE-Proton (Proton-এর একটি কমিউনিটি বিল্ড)-এর অধীনে চলমান একটি স্বতন্ত্র ইনস্টল হিসাবে দেয়, তাই কোনো Steam, Lutris, বা Heroic-এর প্রয়োজন নেই।

![Battle.net-এর মাধ্যমে চলমান StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows গেম)

_Install > Gaming > Lutris_ দিয়ে [Lutris](https://lutris.net/) ইনস্টল করুন। Lutris হল EA এবং Ubisoft Connect-এর মতো স্টোর থেকে Windows গেম খেলার উপায় যাদের এখানে নিজস্ব ইনস্টলার নেই।

ইনস্টলেশনটা একটু ঝামেলাপূর্ণ এবং মাঝে মাঝে মনে হয় কিছুই হচ্ছে না। শুধু ধৈর্য ধরুন, এটি ব্যাকগ্রাউন্ডে কাজ করছে।

## Heroic Launcher

_Install > Gaming > Heroic Launcher_ দিয়ে [Heroic Launcher](https://heroicgameslauncher.com/) ইনস্টল করুন। Heroic হল GOG এবং Amazon Prime Gaming থেকে গেমের জন্য একটি ওপেন-সোর্স লঞ্চার, এবং এটি আপনার Epic Games লাইব্রেরিও চালাতে পারে।

Lutris-এর মতো, গেম ইনস্টল করার সময় এটি ধীর এবং ঝামেলাপূর্ণ মনে হতে পারে। এটিকে সময় দিন।

## RetroArch

_Install > Gaming > RetroArch_ দিয়ে [RetroArch](https://www.retroarch.com/) ইনস্টল করুন। এটি libretro কোরের (এমুলেটরগুলো নিজেই) সম্পূর্ণ সেটসহ আসে, তাই সমস্ত ক্লাসিক সিস্টেম কভার করা হয়।

RetroArch সেই নিখুঁত রেট্রো লুকের জন্য সুন্দর CRT Royale শেডার দিয়ে সম্পূর্ণরূপে প্রি-কনফিগার করা আছে। এর মেনু হল একটি নিয়ন গ্রিডের উপর একটি পিক্সেল-আর্ট সূর্যাস্ত, আপনার বর্তমান থিমের রঙে আঁকা, একবার আপনি আপনার ROM স্ক্যান করলে প্রতিটি গেমের পাশে বক্স আর্টসহ। থিম পরিবর্তন করুন এবং পরের বার আপনি RetroArch শুরু করলে মেনুটি সেই অনুযায়ী চলবে।

শুরু করতে:

1. আপনার BIOS ফাইলগুলো `~/Games/bios`-এ এবং আপনার ROM গুলো `~/Games/roms`-এ রাখুন।
2. `Super + Space` চেপে এবং `retro` টাইপ করে RetroArch চালু করুন।
3. `~/Games/roms` ডিরেক্টরি স্ক্যান করুন এবং আপনি খেলার জন্য প্রস্তুত।

আপনি _Install > Gaming > RetroArch Game Launcher_ দিয়ে একটি প্রিয় গেমকে Omarchy মেনুতে তার নিজস্ব এন্ট্রিও দিতে পারেন, যা আপনাকে একটি কোর এবং একটি ROM বেছে নিতে দেয়, এবং `Super + Space` থেকে সরাসরি গেমে ঝাঁপিয়ে পড়তে দেয়।

![CRT ফিল্টারসহ RetroArch-এ চলমান একটি আর্কেড গেম](images/gaming-retroarch.webp)

## Minecraft

_Install > Gaming > Minecraft_ দিয়ে Minecraft ইনস্টল করুন।

Steam-এর মতো, লগ ইন করার বা শুরু করার পর পরবর্তী স্ক্রিন আসতে কিছুটা সময় লাগতে পারে, এবং আপনি অপেক্ষা করার সময় কোনো ফিডব্যাক পাবেন না।

![Minecraft লঞ্চার](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

_Install > Gaming > Xbox Cloud Gaming_ দিয়ে Xbox Cloud Gaming ওয়েব অ্যাপ ইনস্টল করুন। এটি পরিষেবাটির জন্য "শুধুমাত্র" একটি ওয়েব অ্যাপ, কিন্তু এটি দ্রুত শুরু হয় এবং 1080p-তে দুর্দান্ত চলে।

যেখানে পরিষেবাটি উপলব্ধ, সেখানে Fortnite একটি Microsoft অ্যাকাউন্ট দিয়ে বিনামূল্যে স্ট্রিম হয়, এবং ক্লাউড প্লেসহ Game Pass প্ল্যানগুলো বাকি ক্যাটালগ খুলে দেয়।

![Xbox Cloud Gaming লাইব্রেরি](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

_Install > Gaming > NVIDIA GeForce NOW_ দিয়ে ক্লাউড-গেমিং পরিষেবা [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ইনস্টল করুন। Linux-এ নেটিভভাবে উপলব্ধ নয় এমন শিরোনাম খেলার আরেকটি দুর্দান্ত উপায়।

![NVIDIA GeForce NOW গেম লাইব্রেরি](images/gaming-geforce-now.webp)

## Moonlight (PC থেকে গেম স্ট্রিমিং)

_Install > Gaming > Moonlight_ দিয়ে [Moonlight ক্লায়েন্ট](https://github.com/moonlight-stream/moonlight-qt) ইনস্টল করুন, এবং আপনি [Sunshine](https://app.lizardbyte.dev/Sunshine/) চালানো একটি Windows PC থেকে গেম স্ট্রিম করতে পারবেন।

যদি উভয় মেশিনই ওয়্যার্ড থাকে, স্ট্রিমটি লোকাল মনে হয়। নেটিভ রেজোলিউশন, 120Hz, এবং সর্বোচ্চ বিটরেট সেট করুন, এবং আপনি আপনার Omarchy ডেস্কটপ থেকে Valorant বা Call of Duty-এর মতো শুধুমাত্র Windows-এর জন্য তৈরি গেম খেলতে পারবেন।

আপনি `omarchy install service sunshine` চালিয়ে একটি Omarchy মেশিনকে হোস্টেও পরিণত করতে পারেন, যা Sunshine ইনস্টল করে এবং আপনার LAN এবং Tailscale-এর জন্য Moonlight স্ট্রিমিং পোর্টগুলো খুলে দেয়।

## Gaming Tools

_Install > Gaming > Gaming Tools_ দিয়ে একসাথে MangoHud, Gamescope, এবং GameMode ইনস্টল করুন। আপনি Steam বা অন্য লঞ্চারে একটি গেমের লঞ্চ অপশন থেকে এগুলো ব্যবহার করেন:

| লঞ্চ অপশন | এটি যা করে |
| --- | --- |
| `MANGOHUD=1 %command%` | FPS এবং ফ্রেম টাইমসহ একটি ওভারলে দেখায় |
| `gamemoderun %command%` | গেমটিকে CPU অগ্রাধিকার দেয় |
| `gamescope -f -- %command%` | ডেস্কটপ থেকে বিচ্ছিন্নভাবে, তার নিজস্ব ছোট কম্পোজিটরে গেমটিকে ফুল স্ক্রিনে চালায় |

ইনস্টল করার পরে লগ আউট করে আবার লগ ইন করুন যাতে GameMode তার অগ্রাধিকার বুস্ট প্রয়োগ করতে পারে।

## দুটি GPU সহ ল্যাপটপ

কিছু গেমিং ল্যাপটপ, যেমন ASUS ROG Zephyrus G14, -এ একটি শক্তি-সাশ্রয়ী ইন্টিগ্রেটেড GPU এবং গেমের জন্য একটি ডেডিকেটেড GPU উভয়ই থাকে। সেগুলোতে, Omarchy মেনুতে _Trigger > Hardware_ (`Super + Ctrl + H`)-এর অধীনে একটি সুইচ থাকে:

- _Switch to iGPU_ শুধুমাত্র ইন্টিগ্রেটেড GPU ব্যবহার করে, এবং ডেডিকেটেডটিকে বন্ধ রাখে। ব্যাটারি লাইফের জন্য এটাই উপযুক্ত।
- _Switch to dGPU_ হাইব্রিড মোডে ফিরে যায়, যেখানে ডেডিকেটেড GPU গেমের জন্য উপলব্ধ থাকে।

শুধুমাত্র যেটিতে আপনি বর্তমানে নেই সেটিই দেখানো হয়। এটি বেছে নিলে আপনাকে নিশ্চিত করতে বলা হয়, তারপর রিবুট হয়, যেহেতু পরিবর্তনটি শুধুমাত্র নতুন করে শুরু করলেই কার্যকর হয়। প্রথমবার, এটি সুইচিংয়ের কাজটি করা `supergfxctl` টুলটিও ইনস্টল করে।

একটি টার্মিনাল থেকে, `omarchy device gpu hybrid` একই কাজ করে। একটি GPU সহ একটি মেশিনে, এন্ট্রিটি মেনুতে একেবারেই থাকে না।

## Xbox Controllers

Xbox কন্ট্রোলারগুলো এমনিতেই কাজ করে। একটি USB কেবল দিয়ে একটি প্লাগ ইন করুন, বা Bluetooth (`Super + Ctrl + B`) দিয়ে পেয়ার করুন।

যদি একটি ওয়্যারলেস কন্ট্রোলার পেয়ার করার পরেও জ্বলজ্বল করতে থাকে, তাহলে যদি থাকে তবে _Install > Gaming > Xbox Controllers_ চালান, তারপর কন্ট্রোলারটি ভুলে যান এবং আবার পেয়ার করুন। অন্যান্য Bluetooth ডিভাইসগুলোকেও আবার পেয়ার করার প্রয়োজন হতে পারে।

আপনি যদি অন্য একটি কার্নেল ইনস্টল করে থাকেন বা Omarchy-এর কার্নেলকে আপডেট থেকে আটকে রেখে থাকেন, তাহলে _Install > Gaming > Xbox Controllers_ এমন Bluetooth সমর্থন যোগ করে যা শুধুমাত্র [Secure Boot](49-security.md#secure-boot) বন্ধ থাকলেই কাজ করে। সাইন করা ড্রাইভারে স্যুইচ করতে, শুধুমাত্র Omarchy-এর কার্নেলে ফিরে যান, এটিকে আপডেট হতে দিন, তারপর `omarchy install gaming xbox-controllers` চালান।
