# সমর্থিত হার্ডওয়্যার ও ভার্চুয়াল মেশিন

Intel বা AMD প্রসেসরওয়ালা PC-তে আপনি x86 ISO দিয়ে Omarchy ইনস্টল করেন, যেমনটা [Omarchy ইনস্টল করা](02-getting-started.md)-তে বর্ণনা করা হয়েছে। এই অধ্যায়ে বাকি সবকিছু রয়েছে: Omarchy যেসব ARM মেশিন ও Mac সমর্থন করে, কীভাবে একটি virtual machine-এ এটি চালিয়ে দেখবেন, এবং কমিউনিটি প্রকল্পগুলো যা এটিকে আরও এগিয়ে নিয়ে যায়।

## সমর্থিত মেশিন

| মেশিন | কীভাবে ইনস্টল করবেন | নোট |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, এবং MacBook Neo) | macOS থেকে, macOS-এর পাশে | দেখুন [Apple Silicon-এর জন্য Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | macOS-কে প্রতিস্থাপন করে। দেখুন [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark ল্যাপটপ | ARM ISO | দেখুন [নিচে](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | দেখুন [নিচে](#nvidia-dgx-spark) |
| Snapdragon ল্যাপটপ | Snapdragon ISO | দেখুন [নিচে](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth এবং 1440p পর্যন্ত display |

### NVIDIA RTX Spark ল্যাপটপ

ASUS ProArt P14 এবং Dell XPS 16 Creator Edition সম্পূর্ণ সমর্থিত। ARM ISO দিয়ে ইনস্টল করুন, যেমনটা [Omarchy ইনস্টল করা](02-getting-started.md)-তে বলা হয়েছে।

প্রথমে ল্যাপটপের firmware আপডেট করুন: pre-release firmware-এ NVIDIA GPU শুরু হতে পারে না, আর desktop আঁকা হয় processor দিয়েই।

### NVIDIA DGX Spark

DGX Spark পুরো Omarchy desktop চালায়, তাই এটি আপনার প্রতিদিনের কম্পিউটারও হতে পারে, আবার [local models](32-ai.md#local-models)-এর জন্য একটি box-ও হতে পারে। ARM ISO দিয়ে ইনস্টল করুন। এই মেশিনে suspend এবং hibernation বন্ধ রাখা হয়েছে, দেখুন [বিদ্যুৎ, ঘুম এবং hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)।

### Snapdragon ল্যাপটপ

Snapdragon ISO দিয়ে ইনস্টল করুন। Omarchy আপনার মডেলের জন্য sound, battery এবং graphics firmware ইনস্টল করে, তাই এটি এমন মেশিনেও কাজ করে যেখানে কখনো Windows ছিল না।

| কতটা ভালোভাবে চলে | মডেল |
| --- | --- |
| সবচেয়ে ভালোভাবে সমর্থিত | ASUS Zenbook A14 এবং Zenbook A16 |
| ঠিক তার পেছনেই | Lenovo Yoga Slim 7x |
| এগুলোতেও চলে | ASUS Zenbook 14, Vivobook S 15 এবং S 16, এবং ProArt PZ13; Lenovo IdeaPad Slim 5x এবং IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, এবং Surface Pro 11; HP OmniBook X 14 এবং OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

আরও জানতে [Are We ARM Yet?](https://arewearmyet.com/) দেখুন।

### Raspberry Pi 4

Raspberry Pi 4 Model B ARM ISO থেকে Omarchy চালায়, Bluetooth এবং 1440p পর্যন্ত display সহ।

## ভার্চুয়াল মেশিন

একটি virtual machine (VM) আপনাকে আপনার ইতিমধ্যে চালানো operating system-এর ভেতরেই Omarchy চালিয়ে দেখতে দেয়, আপনার disk-এ কিছু ইনস্টল না করেই।

| কোথায় | কীভাবে |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) macOS 15 বা তার চেয়ে নতুন সংস্করণসহ যেকোনো Apple Silicon Mac-এ একটি virtual machine-এ Omarchy চালায়, macOS-এর পাশে কিছু partition করা বা ইনস্টল করার ঝামেলা ছাড়াই |
| VirtualBox | [এর ভেতরেও আপনি Omarchy চালাতে পারেন](https://github.com/omacom/omarchy/discussions/176), কিন্তু performance সম্ভবত খুব একটা ভালো হবে না |
| Windows 11-এ VMware Workstation | [এর ভেতরেও Omarchy সেট আপ করা হয়েছে](https://github.com/omacom/omarchy/discussions/572) |

আপনি ইনস্টল না করেও একটি আসল PC-তে Omarchy চালিয়ে দেখতে পারেন: ইনস্টলারের welcome screen-এ `Space` চাপুন, যেমনটা [Omarchy ইনস্টল করা](02-getting-started.md)-তে বর্ণনা করা হয়েছে।

## কমিউনিটি প্রকল্প

এগুলো কমিউনিটির সদস্যদের তৈরি, Omarchy নিজে তৈরি করেনি।

### Steam Deck

Steam Deck চলে Arch-এ, মানে আপনি আপনার Steam Deck-এ Omarchy চালাতে পারেন। Altynbek Orumbayev-এর কাছে রয়েছে [এটি করার পুরো setup script ও ব্যাখ্যা](https://github.com/aorumbayev/deckarchy)। কী দারুণ ব্যাপার, তাই না!

### NixOS

Omarchy আসলে Arch + Hyprland, কিন্তু Henry Sipp [এই সেটআপের মূল নির্যাস NixOS-এ port করেছেন](https://github.com/henrysipp/omarchy-nix)। তাই আপনি যদি nix-pilled হয়ে থাকেন, তাহলে শুরু করার জন্য এটি একটি ভালো জায়গা। এটি Omarchy-র সর্বশেষ পরিবর্তনগুলোর সাথে আপ-টু-ডেট নাও থাকতে পারে, কিন্তু তবু এটি বেশ দারুণ!

## অন্য কিছু!

আপনি যদি এখানে উল্লেখ নেই এমন কোনো কনফিগারেশনে Omarchy চালানোর চেষ্টা করেন, তাহলে [কমিউনিটি Discord](https://discord.gg/tXFUdasqhY)-এ #omarchy-on-other চ্যানেলে যোগ দিন।
