# সমর্থিত হার্ডওয়্যার ও ভার্চুয়াল মেশিন

Intel বা AMD প্রসেসরযুক্ত একটি PC-তে, আপনি [Omarchy ইনস্টল করা](02-getting-started.md)-তে বর্ণিত পদ্ধতিতে x86 ISO দিয়ে Omarchy ইনস্টল করেন। এই অধ্যায়ে বাকি সবকিছু রয়েছে: Omarchy যেসব ARM মেশিন ও Mac সমর্থন করে, এবং ভার্চুয়াল মেশিনে এটি কীভাবে চেষ্টা করে দেখবেন।

## সমর্থিত মেশিন

| মেশিন | কীভাবে ইনস্টল করবেন | নোট |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, এবং MacBook Neo) | macOS থেকে, macOS-এর পাশে | দেখুন [Apple Silicon-এর জন্য Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | macOS-কে প্রতিস্থাপন করে। দেখুন [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark ল্যাপটপ | ARM ISO | দেখুন [নিচে](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | দেখুন [নিচে](#nvidia-dgx-spark) |
| Snapdragon ল্যাপটপ | Snapdragon ISO | দেখুন [নিচে](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth এবং 1440p পর্যন্ত ডিসপ্লে |

### NVIDIA RTX Spark ল্যাপটপ

ASUS ProArt P14 এবং Dell XPS 16 Creator Edition সম্পূর্ণভাবে সমর্থিত। [Omarchy ইনস্টল করা](02-getting-started.md)-র মতো করে ARM ISO দিয়ে ইনস্টল করুন। আমরা শীঘ্রই MSI, Lenovo, এবং HP-র RTX Spark মেশিনগুলোরও সার্টিফিকেশন পাওয়ার জন্য কাজ করছি।

আগে ল্যাপটপের ফার্মওয়্যার আপডেট করুন: প্রি-রিলিজ ফার্মওয়্যারে NVIDIA GPU চালু হতে পারে না, এবং তার বদলে প্রসেসর দিয়ে ডেস্কটপ আঁকা হয়।

### NVIDIA DGX Spark

DGX Spark সম্পূর্ণ Omarchy ডেস্কটপ চালায়, তাই এটি আপনার প্রতিদিনের কম্পিউটার হওয়ার পাশাপাশি [স্থানীয় মডেল](32-ai.md#local-models)-এর জন্য একটি বক্সও হতে পারে। ARM ISO দিয়ে ইনস্টল করুন। এই মেশিনে সাসপেন্ড ও হাইবারনেশন বন্ধ থাকে, দেখুন [পাওয়ার, স্লিপ ও হাইবারনেশন](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)।

### Snapdragon ল্যাপটপ

Snapdragon ISO দিয়ে ইনস্টল করুন। Omarchy আপনার মডেলের জন্য সাউন্ড, ব্যাটারি ও গ্রাফিক্স ফার্মওয়্যার ইনস্টল করে, তাই এটি এমন মেশিনেও কাজ করে যাতে কখনো Windows ছিল না।

ফ্ল্যাগশিপ পছন্দগুলো হলো **ASUS Zenbook A14** এবং **Zenbook A16**, এবং **Lenovo Yoga Slim 7x**। যাচাই করা সব মডেল:

| প্রজন্ম | মডেল |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) and Zenbook A16; HP OmniBook Ultra 14 and OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), and IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" and 15") and Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, and S 16, and ProArt PZ13; Dell XPS 13 9345 (including Googlebook) and Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, and OmniBook 3 (14-hz0 and 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, and IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" and 15"), Surface Pro 11, and Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" and 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

আরও জানতে দেখুন [Are We ARM Yet?](https://arewearmyet.com/)।

### Raspberry Pi 4

Raspberry Pi 4 Model B ARM ISO থেকে Omarchy চালায়, Bluetooth এবং 1440p পর্যন্ত ডিসপ্লেসহ।

## ভার্চুয়াল মেশিন

একটি ভার্চুয়াল মেশিন (VM) আপনাকে আপনার ডিস্কে কিছু ইনস্টল না করেই, আপনি ইতিমধ্যে যে অপারেটিং সিস্টেম চালান তার ভিতরে Omarchy চেষ্টা করে দেখতে দেয়।

| কোথায় | কীভাবে |
| --- | --- |
| Apple Silicon Mac | [Omarchy চেষ্টা করে দেখুন](https://github.com/omacom/try-omarchy) macOS 15 বা তার চেয়ে নতুনসহ যেকোনো Apple Silicon Mac-এ একটি ভার্চুয়াল মেশিনে Omarchy চালায়, macOS-এর পাশে পার্টিশন বা ইনস্টল করার কিছু ছাড়াই |
| VirtualBox | [এর ভিতরেও আপনি Omarchy চালাতে পারেন](https://github.com/omacom/omarchy/discussions/176), তবে পারফরম্যান্স সম্ভবত তেমন ভালো হবে না |
| VMware Workstation on Windows 11 | [এর ভিতরেও Omarchy সেট আপ করা হয়েছে](https://github.com/omacom/omarchy/discussions/572) |

ইতিমধ্যে Omarchy-তে আছেন? Omamox এর ভিতরে আরও Omarchy মেশিন চালায়, যা কিছু চেষ্টা করে দেখার জন্য বা একটি agent-কে তার নিজের একটি কম্পিউটার দেওয়ার জন্য সুবিধাজনক। `omarchy pkg add omamox` দিয়ে এটি ইনস্টল করুন, তারপর `omarchy vm open` চালান।

ইনস্টল না করেও আপনি একটি আসল PC-তে Omarchy চেষ্টা করে দেখতে পারেন: [Omarchy ইনস্টল করা](02-getting-started.md)-তে বর্ণিত হিসাবে ইনস্টলারের স্বাগত স্ক্রিনে `Space` চাপুন।

## অন্য কিছু!

এখানে উল্লেখ নেই এমন কোনো কনফিগারেশনে Omarchy চালানোর চেষ্টা করলে, [কমিউনিটি Discord](https://discord.gg/tXFUdasqhY)-এর #omarchy-on-other চ্যানেলে যোগ দিন।
