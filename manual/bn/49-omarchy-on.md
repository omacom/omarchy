# Omarchy চলবে...

### Apple Silicon Mac-গুলোতে

Apple Silicon-এর জন্য Omarchy চলবে M1, M2 ও M3 Mac এবং MacBook Neo-তে, আর এটি macOS-এর পাশাপাশি ইনস্টল হয়। Mac সহায়তা অধ্যায়ে [Apple Silicon-এর জন্য Omarchy](44-mac-support.md#omarchy-for-apple-silicon) দেখুন।

### Mac-এ Omarchy চেষ্টা করে দেখুন

[Try Omarchy](https://github.com/omacom/try-omarchy) macOS 15 বা তার চেয়ে নতুন সংস্করণ থাকা যেকোনো Apple Silicon Mac-এ একটি ভার্চুয়াল মেশিনের ভেতরে Omarchy চালায়, যেখানে কিছু partition করতে হয় না কিংবা macOS-এর পাশে কিছু ইনস্টলও করতে হয় না।

### NVIDIA RTX Spark ল্যাপটপ

ASUS ProArt P14 এবং Dell XPS 16 Creator Edition সম্পূর্ণভাবে সমর্থিত। [শুরু করুন](02-getting-started.md) অধ্যায়ে যেভাবে বলা হয়েছে, সেভাবে ARM ISO দিয়ে ইনস্টল করুন। আগে ল্যাপটপের firmware আপডেট করুন: pre-release firmware-এ NVIDIA GPU চালু হতে পারে না, আর তার বদলে processor দিয়ে desktop আঁকা হয়।

### NVIDIA DGX Spark

DGX Spark সম্পূর্ণ Omarchy desktop চালায়, তাই এটি আপনার প্রতিদিনের কম্পিউটার হতে পারে, আবার [স্থানীয় মডেলগুলোর](17-ai.md#local-models) জন্য একটি বাক্সও হতে পারে। ARM ISO দিয়ে ইনস্টল করুন।

### Snapdragon ল্যাপটপ

Snapdragon ISO দিয়ে ইনস্টল করুন। ASUS Zenbook A14 এবং Zenbook A16 সবচেয়ে ভালোভাবে সমর্থিত, তার ঠিক পরেই আছে Lenovo Yoga Slim 7x। এগুলোতেও চলবে: ASUS Zenbook 14, Vivobook S 15 ও S 16, এবং ProArt PZ13; Lenovo IdeaPad Slim 5x ও IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, এবং Surface Pro 11; HP OmniBook X 14 ও OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; এবং Anduril BlueChip। আরও জানতে [Are We ARM Yet?](https://arewearmyet.com/) দেখুন।

Omarchy আপনার মডেলের জন্য sound, battery, এবং graphics firmware ইনস্টল করে দেয়, তাই এমন মেশিনেও এটি চলবে যেখানে কখনো Windows ছিলই না।

### Raspberry Pi 4

Raspberry Pi 4 Model B ARM ISO থেকে Omarchy চালায়, Bluetooth এবং 1440p পর্যন্ত display সহ।

### VirtualBox

VirtualBox একটি জনপ্রিয় VM runner। [এর ভেতরেও আপনি Omarchy চালাতে পারবেন](https://github.com/omacom/omarchy/discussions/176)। তবে performance সম্ভবত খুব ভালো হবে না।

### Windows 11-এ VMware Workstation

Windows-এর জন্য আরেকটি জনপ্রিয় VM runner। [এর ভেতরেও Omarchy সেট আপ করা হয়েছে](https://github.com/omacom/omarchy/discussions/572)।

### Steam Deck

Steam Deck চলে Arch-এ, মানে আপনি আপনার Steam Deck-এ Omarchy চালাতে পারবেন। Altynbek Orumbayev-এর কাছে আছে [এটি করার পুরো setup script এবং ব্যাখ্যা](https://github.com/aorumbayev/deckarchy)। ব্যাপারটা কতটা দারুণ, বলুন তো!

### NixOS

Omarchy আসলে Arch + Hyprland, কিন্তু Henry Sipp [এই setup-এর মূল সারাংশ NixOS-এ port করেছেন](https://github.com/henrysipp/omarchy-nix)। তাই আপনি যদি nix-pilled হয়ে থাকেন, তাহলে এটি শুরু করার জন্য ভালো একটি জায়গা। এটি Omarchy-এর সর্বশেষ পরিবর্তনগুলোর সঙ্গে আপ-টু-ডেট থাকতেও পারে, নাও থাকতে পারে, কিন্তু তারপরও এটি বেশ দারুণ!

### অন্য কিছু!

আপনি যদি default নয় এমন কোনো configuration-এ Omarchy চালানোর চেষ্টা করেন, তাহলে [আমাদের community Discord](https://discord.gg/tXFUdasqhY)-এ #omarchy-on-other channel-এ যোগ দেওয়া উচিত।
