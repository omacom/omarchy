# থিম

একটি থিম একসঙ্গে পুরো সিস্টেমের রঙ ও ব্যাকগ্রাউন্ড সেট করে। Omarchy-এর সঙ্গে তেইশটি সুন্দর থিম আসে। আপনি Omarchy মেনুতে (`Super + Space`) _চেহারা > থিম > বেছে নিন_ এর মাধ্যমে সেগুলোর মধ্যে থেকে বেছে নিতে পারেন, অথবা `Super + Ctrl + T` ব্যবহার করে সরাসরি থিম নির্বাচকে চলে যেতে পারেন।

প্রতিটি থিম ডেস্কটপ, টার্মিনাল, Neovim, Activity Monitor (btop), আপনার ব্রাউজার (Chrome, Chromium, Edge বা Brave) এবং পুরো Omarchy শেলকে স্টাইল করে: উপরের বার, মেনু, বিজ্ঞপ্তি, ভলিউম ও উজ্জ্বলতার পপআপ এবং লক স্ক্রিন। Obsidian-এর জন্য, আপনাকে অ্যাপের ভিতরে _চেহারা > থিম_ এর মাধ্যমে Omarchy থিমটি ম্যানুয়ালি বেছে নিতে হবে।

থিমগুলোর সঙ্গে ব্যাকগ্রাউন্ড ছবির একটি সেট থাকে, যেগুলোর মধ্যে থেকে আপনি `Super + Ctrl + W` ব্যবহার করে বেছে নিতে পারেন। নিজের ব্যাকগ্রাউন্ড যোগ করার জন্য [ব্যাকগ্রাউন্ড](40-backgrounds.md) দেখুন।

আপনি [অতিরিক্ত থিমের পেজে](https://omarchy.org/themes/) আরও থিম খুঁজে পেতে পারেন, এমনকি [নিজের থিমও তৈরি করতে পারেন](43-making-your-own-theme.md)।

### মাউস কার্সর

আপনার বর্তমান রঙে সেটগুলোর প্রিভিউ দেখতে _চেহারা > কার্সর > বেছে নিন_ খুলুন। **Kite**, ডিফল্টটি, একটি ভাঁজ করা পয়েন্টার ও একটি ঘূর্ণায়মান রিং রয়েছে। **Arcade** ধাপযুক্ত প্রান্ত ও একটি পিক্সেল বালিঘড়িকে Arcade আইকনের সঙ্গে জুড়ে দেয়। **Monolith** হলো গম্ভীরটি: একটি লেজহীন কীলক, সর্বত্র সোজা প্রান্ত ও কঠিন কোণ, এবং অপেক্ষার জন্য ব্লকের একটি রিং। আপনি থিম বদলালে তিনটিই আপনার রঙ অনুসরণ করে। স্ট্যান্ডার্ড কার্সরে ফিরতে **Adwaita** বেছে নিন।

আপনি নিজে ইনস্টল করা কার্সর থিম, কোনো প্যাকেজ থেকে বা `~/.local/share/icons` এ, একই নির্বাচকে তাদের নিজস্ব প্রিভিউসহ দেখা যায়। তারা তাদের নিজস্ব রঙ ধরে রাখে।

আপনি `omarchy cursors list`, `omarchy cursors current` এবং `omarchy cursors set Kite` ও চালাতে পারেন। একটি Git রিপোজিটরি থেকে একটি সেট ইনস্টল করুন _চেহারা > কার্সর > ইনস্টল করুন_ এর অধীনে অথবা `omarchy cursors install <git-url>` দিয়ে। একটি সরাতে, _চেহারা > কার্সর > সরান_ অথবা `omarchy cursors remove <name>` ব্যবহার করুন। সক্রিয় সেটটি সরালে Kite ফিরে আসে।

ডেস্কটপ পয়েন্টার সঙ্গে সঙ্গে বদলে যায়। কোনো উইন্ডোতে এখনও আগের পয়েন্টার দেখালে, অ্যাপটি বন্ধ করে লঞ্চার থেকে আবার খুলুন। Qt, Electron, XWayland এবং Flatpak অ্যাপগুলো স্টার্টআপে লোড করা কার্সরটি ধরে রাখতে পারে। আপনার আগে থেকে খোলা একটি টার্মিনাল আগের পছন্দটি তার চাইল্ডদের কাছে পৌঁছে দিতে পারে।

### অ্যাপ আইকন

অ্যাপ লঞ্চার ও ডকের আইকনগুলো আপনার থিমের রঙে আঁকা হয়, তাই থিমের সঙ্গে সঙ্গে সেগুলোও বদলে যায়। সেগুলো একটি আইকন সেট থেকে আসে, যা আপনি থিম থেকে আলাদাভাবে _চেহারা > আইকন > বেছে নিন_ এর অধীনে বেছে নেন, প্রতিটি সেটের প্রিভিউ থেকে, ঠিক যেভাবে আপনি একটি থিম বেছে নেন:

- _Papercraft_ হলো ডিফল্ট: ইনস্টল করা সবকিছু, একই স্টাইলে আঁকা। Chrome, HEY, বা YouTube-এর মতো লোগো দিয়ে পরিচিত অ্যাপগুলো তাদের আকার ধরে রাখে এবং থিমের রঙ ধারণ করে।
- _Arcade_ একই অ্যাপগুলোকে 8-bit পিক্সেল আর্ট হিসেবে আঁকে, যেমনটা একটি পুরোনো গেম কনসোল করত।
- _Original_ প্রতিটি অ্যাপকে তার নির্মাতার দেওয়া আইকনসহ দেখায়।

#### আইকন সেট ইনস্টল করা ও তৈরি করা

আপনি অন্য কারও তৈরি একটি আইকন সেট _চেহারা > আইকন > ইনস্টল করুন_ (অথবা `omarchy icons install <git url>`) দিয়ে ইনস্টল করতে পারেন, এবং _চেহারা > আইকন > সরান_ এর অধীনে তা আবার সরাতে পারেন। _চেহারা > আইকন > আপডেট করুন_ আপনার ইনস্টল করা সেটগুলোর সর্বশেষ সংস্করণ নিয়ে আসে।

নিজের আইকন সেট তৈরি করতে, আপনার আইকনগুলো `~/.config/omarchy/icons/<name>/` এ রাখুন, প্রতি অ্যাপের জন্য একটি ফাইল, অ্যাপের `.desktop` ফাইলের (এর লঞ্চার এন্ট্রি) `Icon=` লাইনের নাম অনুসারে নাম দেওয়া:

- `.svg` দিয়ে শেষ হওয়া একটি ফাইল যেমন আছে তেমনই দেখানো হয়।
- `.svg.tpl` দিয়ে শেষ হওয়া একটি ফাইল থিমের রঙে আঁকা হয়: যেখানে একটি রঙ যাবে সেখানে `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` অথবা `{{ icon_orange }}` লিখুন।
- নির্বাচকে আপনার সেটটি দেখাতে একটি `preview.png` যোগ করুন। একটি ছাড়া, Omarchy আপনার আইকন থেকে একটি প্রিভিউ আঁকে।

`/usr/share/omarchy/icons/papercraft/` এ থাকা ডিফল্ট সেটটি শুরু করার জন্য একটি ভালো জায়গা। ডিফল্ট সেটের একটি একক আইকন বদলাতে, আপনার সংস্করণটি `~/.config/omarchy/icons/papercraft/` এ রাখুন।

### বুট ও লগইন

কম্পিউটার চালু হলে যে স্ক্রিনটি আপনার ড্রাইভ পাসওয়ার্ড চায়, এবং লগইন স্ক্রিন, তারাও থিম অনুসরণ করে। প্রতিবার আপনি থিম বদলালে, তারা এর ব্যাকগ্রাউন্ড, টেক্সট, অ্যাকসেন্ট এবং লাল রঙ গ্রহণ করে, তাই বেছে নেওয়ার জন্য আলাদা কোনো আনলক ডিজাইন নেই। Apple Silicon Mac-এ, থিম যাই হোক না কেন ড্রাইভ পাসওয়ার্ড স্ক্রিন Omarchy-এর ডিফল্ট রূপ ধরে রাখে।

![তিনটি থিমে ড্রাইভ পাসওয়ার্ড স্ক্রিন, প্রতিটিতে সেই থিমের রঙে Omarchy লোগো ও পাসওয়ার্ড ফিল্ড](images/themes-login.webp)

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
