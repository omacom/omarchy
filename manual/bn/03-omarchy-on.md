# সমর্থিত হার্ডওয়্যার ও ভার্চুয়াল মেশিন

Intel বা AMD প্রসেসরওয়ালা PC-তে আপনি x86 ISO দিয়ে Omarchy ইনস্টল করেন, যেমনটা [Installing Omarchy](02-getting-started.md)-তে বর্ণনা করা হয়েছে। এই অধ্যায়ে বাকি সবকিছু রয়েছে: Omarchy যেসব ARM মেশিন ও Mac সমর্থন করে, ভার্চুয়াল মেশিনে কীভাবে এটি চেষ্টা করে দেখবেন, আর কমিউনিটির যেসব প্রজেক্ট এটিকে আরও এগিয়ে নিয়ে যায়।

## সমর্থিত মেশিন

| মেশিন | কীভাবে ইনস্টল করবেন | নোট |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, এবং MacBook Neo) | macOS থেকে, macOS-এর পাশাপাশি | দেখুন [Apple Silicon-এর জন্য Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | macOS-কে প্রতিস্থাপন করে। দেখুন [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark laptops | ARM ISO | দেখুন [নিচে](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | দেখুন [নিচে](#nvidia-dgx-spark) |
| Snapdragon laptops | Snapdragon ISO | দেখুন [নিচে](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth এবং 1440p পর্যন্ত ডিসপ্লে |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 এবং Dell XPS 16 Creator Edition সম্পূর্ণভাবে সমর্থিত। [Installing Omarchy](02-getting-started.md)-তে যেমন আছে, ARM ISO দিয়ে ইনস্টল করুন।

প্রথমে ল্যাপটপের ফার্মওয়্যার আপডেট করুন: প্রি-রিলিজ ফার্মওয়্যারে NVIDIA GPU চালু হতে পারে না, আর তার বদলে প্রসেসর দিয়েই ডেস্কটপ আঁকা হয়।

### NVIDIA DGX Spark

DGX Spark সম্পূর্ণ Omarchy ডেস্কটপ চালায়, তাই এটি আপনার প্রতিদিনের কম্পিউটারও হতে পারে, আবার [লোকাল মডেল](32-ai.md#local-models)-এর জন্য একটি বাক্সও হতে পারে। ARM ISO দিয়ে ইনস্টল করুন। এই মেশিনে Suspend এবং hibernation বন্ধ রাখা হয়েছে, দেখুন [পাওয়ার, স্লিপ ও হাইবারনেশন](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)।

### Snapdragon laptops

Snapdragon ISO দিয়ে ইনস্টল করুন। Omarchy আপনার মডেলের জন্য সাউন্ড, ব্যাটারি ও গ্রাফিক্স ফার্মওয়্যার ইনস্টল করে, তাই যেই মেশিনে কখনো Windows-ই ছিল না, সেখানেও এটি কাজ করে।

সেরা পছন্দগুলো হলো **ASUS Zenbook A14** এবং **Zenbook A16**, আর ঠিক পেছনেই আছে **Lenovo Yoga Slim 7x**। সব যাচাই করা মডেল:

| প্রজন্ম | মডেল |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) এবং Zenbook A16; HP OmniBook Ultra 14 এবং OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), এবং IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" এবং 15") এবং Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, এবং S 16, এবং ProArt PZ13; Dell XPS 13 9345 (Googlebook সহ) এবং Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, এবং OmniBook 3 (14-hz0 এবং 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, এবং IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" এবং 15"), Surface Pro 11, এবং Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" এবং 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

আরও জানতে দেখুন [Are We ARM Yet?](https://arewearmyet.com/)।

### Raspberry Pi 4

Raspberry Pi 4 Model B ARM ISO থেকে Omarchy চালায়, Bluetooth এবং 1440p পর্যন্ত ডিসপ্লেসহ।

## ভার্চুয়াল মেশিন

ভার্চুয়াল মেশিন (VM) আপনাকে আপনার ডিস্কে কিছু ইনস্টল না করেই, আপনি ইতিমধ্যে যেই অপারেটিং সিস্টেম চালাচ্ছেন তার ভেতরেই Omarchy চেষ্টা করে দেখতে দেয়।

| কোথায় | কীভাবে |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) macOS 15 বা তার চেয়ে নতুনসহ যেকোনো Apple Silicon Mac-এ ভার্চুয়াল মেশিনে Omarchy চালায়, macOS-এর পাশাপাশি কোনো কিছু পার্টিশন বা ইনস্টল করার প্রয়োজন ছাড়াই |
| VirtualBox | [এর ভেতরেও আপনি Omarchy চালাতে পারবেন](https://github.com/omacom/omarchy/discussions/176), তবে পারফরম্যান্স সম্ভবত খুব ভালো হবে না |
| VMware Workstation on Windows 11 | [এর ভেতরেও Omarchy সেট আপ করা হয়েছে](https://github.com/omacom/omarchy/discussions/572) |

ইনস্টল না করেও আপনি আসল PC-তে Omarchy চেষ্টা করে দেখতে পারবেন: ইনস্টলারের ওয়েলকাম স্ক্রিনে `Space` চাপুন, যেমনটা [Installing Omarchy](02-getting-started.md)-তে বর্ণনা করা হয়েছে।

## কমিউনিটি প্রজেক্ট

এগুলো কমিউনিটির সদস্যদের তৈরি, Omarchy নিজে নয়।

### Steam Deck

Steam Deck Arch-এ চলে, যার মানে আপনি আপনার Steam Deck-এ Omarchy চালাতে পারবেন। Altynbek Orumbayev-এর কাছে আছে [একটি সম্পূর্ণ সেটআপ স্ক্রিপ্ট এবং কীভাবে এটি করতে হয় তার ব্যাখ্যা](https://github.com/aorumbayev/deckarchy)। কত দারুণ ব্যাপার!

### NixOS

Omarchy আসলে Arch + Hyprland, কিন্তু Henry Sipp [এই সেটআপের সারাংশ NixOS-এ পোর্ট করেছেন](https://github.com/henrysipp/omarchy-nix)। তাই আপনি যদি nix-pilled হয়ে থাকেন, তাহলে এখানে একটি ভালো শুরু করার জায়গা পেয়ে যাবেন। এটি Omarchy-র সর্বশেষ পরিবর্তনগুলোর সঙ্গে আপ-টু-ডেট থাকতেও পারে, নাও থাকতে পারে, তবে তবুও এটি বেশ দারুণ!

## অন্য কিছু!

আপনি যদি এমন কোনো কনফিগারেশনে Omarchy চালানোর চেষ্টা করেন যা এখানে উল্লেখ করা হয়নি, তাহলে [কমিউনিটি Discord](https://discord.gg/tXFUdasqhY)-এ #omarchy-on-other চ্যানেলে যোগ দিন।
