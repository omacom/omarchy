# থিম

একটি থিম একসাথে পুরো সিস্টেমের রং ও পটভূমি নির্ধারণ করে। Omarchy-র সঙ্গে তেইশটি সুন্দর থিম আসে। Omarchy মেনুতে (`Super + Space`) _চেহারা > থিম > বেছে নিন_ এর মাধ্যমে আপনি এগুলোর মধ্যে থেকে নির্বাচন করতে পারেন, অথবা `Super + Ctrl + T` ব্যবহার করে সরাসরি থিম নির্বাচকে যেতে পারেন।

প্রতিটি থিম ডেস্কটপ, টার্মিনাল, Neovim, Activity Monitor (btop), আপনার ব্রাউজার (Chrome, Chromium, Edge বা Brave) এবং পুরো Omarchy শেলের স্টাইল নির্ধারণ করে: উপরের বার, মেনু, বিজ্ঞপ্তি, ভলিউম ও উজ্জ্বলতার পপআপ এবং লক স্ক্রিন। Obsidian-এর জন্য, অ্যাপের ভিতরে _চেহারা > থিম_ এর মাধ্যমে আপনাকে ম্যানুয়ালি Omarchy থিমটি নির্বাচন করতে হবে।

থিমগুলোর সঙ্গে একগুচ্ছ পটভূমির ছবি থাকে, যেগুলোর মধ্যে থেকে আপনি `Super + Ctrl + W` ব্যবহার করে বেছে নিতে পারেন। নিজের ছবি যোগ করার জন্য [পটভূমি](40-backgrounds.md) দেখুন।

আপনি [অতিরিক্ত থিমের পৃষ্ঠায়](https://omarchy.org/themes/) আরও থিম খুঁজে পেতে পারেন, এমনকি [নিজের থিমও তৈরি করতে পারেন](43-making-your-own-theme.md)।

### মাউস কার্সর

আপনার বর্তমান রঙে সেটগুলোর প্রিভিউ দেখতে _চেহারা > কার্সর > বেছে নিন_ খুলুন। **Kite**, ডিফল্টটি, একটি ভাঁজ করা পয়েন্টার ও একটি ঘূর্ণায়মান রিং রয়েছে। **Arcade** ধাপযুক্ত প্রান্ত ও একটি পিক্সেল বালিঘড়িকে Arcade আইকনগুলোর সঙ্গে জুড়ে দেয়। আপনি থিম বদলালে দুটোই আপনার রঙ অনুসরণ করে। স্ট্যান্ডার্ড কার্সরে ফিরতে **Adwaita** বেছে নিন।

আপনি নিজে ইনস্টল করা কার্সর থিমগুলো, কোনো প্যাকেজ থেকে বা `~/.local/share/icons`-এ, একই পিকারে নিজস্ব প্রিভিউসহ দেখা যায়। সেগুলো নিজেদের রঙ ধরে রাখে।

আপনি `omarchy cursors list`, `omarchy cursors current` এবং `omarchy cursors set Kite`-ও চালাতে পারেন। একটি Git রিপোজিটরি থেকে একটি সেট ইনস্টল করুন _চেহারা > কার্সর > ইনস্টল_ এর অধীনে অথবা `omarchy cursors install <git-url>` দিয়ে। একটি সরাতে, _চেহারা > কার্সর > সরান_ অথবা `omarchy cursors remove <name>` ব্যবহার করুন। সক্রিয় সেটটি সরালে Kite ফিরে আসে।

ডেস্কটপ পয়েন্টার সঙ্গে সঙ্গে বদলে যায়। যদি কোনো উইন্ডোতে এখনও আগের পয়েন্টার দেখায়, লঞ্চার থেকে অ্যাপটি বন্ধ করে আবার খুলুন। Qt, Electron, XWayland এবং Flatpak অ্যাপগুলো স্টার্টআপে লোড করা কার্সর ধরে রাখতে পারে। আগে থেকে খোলা একটি টার্মিনাল তার চাইল্ড প্রসেসগুলোতে আগের পছন্দটি পাঠিয়ে দিতে পারে।

### অ্যাপ আইকন

অ্যাপ লঞ্চার ও ডকে থাকা আইকনগুলো আপনার থিমের রঙে আঁকা হয়, তাই থিমের সঙ্গেই সেগুলো বদলে যায়। এগুলো একটি আইকন সেট থেকে আসে, যা আপনি থিম থেকে আলাদাভাবে _চেহারা > আইকন > বেছে নিন_ এর অধীনে বেছে নেন, প্রতিটি সেটের প্রিভিউ থেকে, ঠিক যেভাবে আপনি একটি থিম বেছে নেন:

- _Papercraft_ হলো ডিফল্ট: ইনস্টল করা সবকিছু, একই স্টাইলে আঁকা। Chrome, HEY, বা YouTube-এর মতো লোগো দিয়ে পরিচিত অ্যাপগুলো তাদের আকৃতি ধরে রাখে এবং থিমের রঙ ধারণ করে।
- _Arcade_ একই অ্যাপগুলোকে 8-bit পিক্সেল আর্ট হিসেবে আঁকে, পুরনো গেম কনসোল যেভাবে আঁকত।
- _Original_ প্রতিটি অ্যাপকে তার নির্মাতার দেওয়া আইকন দিয়ে দেখায়।

#### আইকন সেট ইনস্টল করা ও তৈরি করা

আপনি _চেহারা > আইকন > ইনস্টল_ (অথবা `omarchy icons install <git url>`) দিয়ে অন্য কারও তৈরি একটি আইকন সেট ইনস্টল করতে পারেন, এবং _চেহারা > আইকন > সরান_ এর অধীনে আবার সরিয়েও দিতে পারেন। _চেহারা > আইকন > আপডেট_ আপনার ইনস্টল করা সেটগুলোর সর্বশেষ সংস্করণ নিয়ে আসে।

নিজের সেট তৈরি করতে, আপনার আইকনগুলো `~/.config/omarchy/icons/<name>/`-এ রাখুন, প্রতি অ্যাপের জন্য একটি ফাইল, অ্যাপের `.desktop` ফাইলের (এর লঞ্চার এন্ট্রি) `Icon=` লাইন অনুযায়ী নামকরণ করে:

- `.svg` দিয়ে শেষ হওয়া একটি ফাইল যেমন আছে তেমনই দেখানো হয়।
- `.svg.tpl` দিয়ে শেষ হওয়া একটি ফাইল থিমের রঙে আঁকা হয়: রঙ যেখানে যাবে সেখানে `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` বা `{{ icon_orange }}` লিখুন।
- পিকারে আপনার সেট দেখাতে একটি `preview.png` যোগ করুন। একটি না থাকলে, Omarchy আপনার আইকনগুলো থেকে একটি প্রিভিউ আঁকে।

`/usr/share/omarchy/icons/papercraft/`-এ থাকা ডিফল্ট সেটটি শুরু করার জন্য ভালো একটি জায়গা। ডিফল্ট সেটের একটি মাত্র আইকন বদলাতে, আপনার সংস্করণটি `~/.config/omarchy/icons/papercraft/`-এ রাখুন।

### বুট ও লগইন

কম্পিউটার চালু হলে যে স্ক্রিনটি আপনার ড্রাইভের পাসওয়ার্ড চায়, এবং লগইন স্ক্রিন, সেগুলোও থিম অনুসরণ করে। প্রতিবার আপনি থিম বদলালেই, সেগুলো এর পটভূমি, টেক্সট, অ্যাকসেন্ট ও লাল রঙ গ্রহণ করে, তাই আলাদা করে বেছে নেওয়ার মতো কোনো আনলক ডিজাইন নেই। Apple Silicon Mac-গুলোতে, ড্রাইভ পাসওয়ার্ডের স্ক্রিনটি থিম যাই হোক না কেন Omarchy-র ডিফল্ট চেহারা ধরে রাখে।

![তিনটি থিমে ড্রাইভ পাসওয়ার্ডের স্ক্রিন, প্রতিটিতে সেই থিমের রঙে Omarchy লোগো ও পাসওয়ার্ড ফিল্ড](images/themes-login.webp)

### থিমগুলো

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
