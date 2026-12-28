# থিম

একটি থিম একবারে পুরো সিস্টেমের রঙ আর পটভূমি ঠিক করে দেয়। Omarchy-র সঙ্গে আসে তেইশটি সুন্দর থিম। Omarchy মেনুতে (`Super + Space`) _চেহারা > থিম > বেছে নিন_ থেকে এগুলোর মধ্যে বেছে নিতে পারেন, কিংবা `Super + Ctrl + T` দিয়ে সরাসরি থিম নির্বাচকে চলে যেতে পারেন।

প্রতিটি থিম ডেস্কটপ, টার্মিনাল, Neovim, Activity Monitor (btop), আপনার ব্রাউজার (Chrome, Chromium, Edge বা Brave) এবং পুরো Omarchy শেলকে সাজায়: উপরের বার, মেনু, বিজ্ঞপ্তি, ভলিউম ও উজ্জ্বলতার পপআপ, আর লক স্ক্রিন। Obsidian-এর জন্য, অ্যাপের ভিতরে _চেহারা > থিমগুলো_ থেকে Omarchy থিমটি নিজে হাতে বেছে নিতে হবে।

থিমগুলোর সঙ্গে একগুচ্ছ পটভূমির ছবি থাকে, যেগুলোর মধ্যে থেকে `Super + Ctrl + W` দিয়ে বেছে নিতে পারেন। নিজের ছবি যোগ করতে [পটভূমি](40-backgrounds.md) দেখুন।

শেষ কার্ডটি, _আরও থিম_, [themes.omarchy.org](https://themes.omarchy.org)-তে কমিউনিটির তৈরি থিমগুলো খোলে। খুঁজতে টাইপ করুন, আর যেটি বেছেছেন সেটি ইনস্টল করে তাতে স্যুইচ করতে `Enter` চাপুন। _চেহারা > থিম > আপডেট_ সেগুলোর সবচেয়ে নতুন সংস্করণ নিয়ে আসে। আপনি [নিজের থিমও তৈরি করতে পারেন](43-making-your-own-theme.md)।

### মাউস কার্সর

আপনার বর্তমান রঙে সেটগুলোর প্রিভিউ দেখতে _চেহারা > কার্সর > বেছে নিন_ খুলুন। ডিফল্ট **Kite**-এ আছে ভাঁজ করা একটি পয়েন্টার আর ঘূর্ণায়মান একটি বলয়। **Arcade** ধাপকাটা কিনারা আর একটি পিক্সেল বালিঘড়ির সঙ্গে Arcade আইকন জোড়ে। **Monolith** হলো গম্ভীরটি: লেজহীন একটি ফলা, সোজা কিনারা আর সর্বত্র কড়া কোণ, আর অপেক্ষার জন্য ব্লকের একটি বলয়। থিম বদলালে তিনটিই আপনার রঙ অনুসরণ করে। স্ট্যান্ডার্ড কার্সরে ফিরতে **Adwaita** বেছে নিন।

নিজে ইনস্টল করা কার্সর থিম, কোনো প্যাকেজ থেকে হোক বা `~/.local/share/icons`-এ রাখা হোক, একই নির্বাচকে নিজস্ব প্রিভিউসহ দেখা যাবে। সেগুলো নিজেদের রঙই ধরে রাখে।

আপনি `omarchy cursors list`, `omarchy cursors current` এবং `omarchy cursors set Kite`-ও চালাতে পারেন। _চেহারা > কার্সর > ইনস্টল_-এর অধীনে কোনো Git রিপোজিটরি থেকে একটি সেট ইনস্টল করুন, কিংবা `omarchy cursors install <git-url>` দিয়ে করুন। কোনোটি সরাতে _চেহারা > কার্সর > সরান_ ব্যবহার করুন, কিংবা `omarchy cursors remove <name>` চালান। সক্রিয় সেটটি সরালে Kite ফিরে আসে।

ডেস্কটপ পয়েন্টার সঙ্গে সঙ্গে বদলে যায়। কোনো উইন্ডোতে তখনও আগের পয়েন্টার দেখালে, অ্যাপটি বন্ধ করে লঞ্চার থেকে আবার খুলুন। Qt, Electron, XWayland এবং Flatpak অ্যাপগুলো চালু হওয়ার সময় লোড করা কার্সরটিই ধরে রাখতে পারে। আগে থেকে খোলা কোনো টার্মিনাল তার সন্তানদের কাছে আগের পছন্দটিই পৌঁছে দিতে পারে।

### অ্যাপ আইকন

অ্যাপ লঞ্চার আর ডকের আইকনগুলো আপনার থিমের রঙে আঁকা হয়, তাই থিমের সঙ্গে সঙ্গে সেগুলোও বদলায়। এগুলো আসে একটি আইকন সেট থেকে, যেটি আপনি থিম থেকে আলাদাভাবে _চেহারা > আইকন > বেছে নিন_-এর অধীনে বেছে নেন, প্রতিটি সেটের প্রিভিউ থেকে, ঠিক যেভাবে আপনি একটি থিম বেছে নেন:

- _Papercraft_ হলো ডিফল্ট: ইনস্টল করা যা কিছু আসে, সবই আঁকা হয় একই শৈলীতে। Chrome, HEY বা YouTube-এর মতো লোগো দিয়ে চেনা অ্যাপগুলো নিজেদের আকৃতি ধরে রাখে আর থিমের রঙ ধারণ করে।
- _Arcade_ একই অ্যাপগুলোকে 8-bit পিক্সেল আর্ট হিসেবে আঁকে, পুরোনো কোনো গেম কনসোল যেমন করত।
- _Original_ প্রতিটি অ্যাপকে তার নির্মাতার দেওয়া আইকন দিয়েই দেখায়।

#### আইকন সেট ইনস্টল করা ও তৈরি করা

অন্য কারও তৈরি কোনো আইকন সেট আপনি _চেহারা > আইকন > ইনস্টল_ দিয়ে ইনস্টল করতে পারেন (কিংবা `omarchy icons install <git url>` দিয়ে), আর _চেহারা > আইকন > সরান_-এর অধীনে আবার সরিয়েও দিতে পারেন। _চেহারা > আইকন > আপডেট_ আপনার ইনস্টল করা সেটগুলোর সর্বশেষ সংস্করণ নিয়ে আসে।

নিজের সেট তৈরি করতে, আপনার আইকনগুলো `~/.config/omarchy/icons/<name>/`-এ রাখুন, প্রতিটি অ্যাপের জন্য একটি করে ফাইল, যার নাম হবে অ্যাপের `.desktop` ফাইলের (তার লঞ্চার এন্ট্রির) `Icon=` লাইন অনুসারে:

- `.svg` দিয়ে শেষ হওয়া একটি ফাইল যেমন আছে তেমনই দেখানো হয়।
- `.svg.tpl` দিয়ে শেষ হওয়া একটি ফাইল থিমের রঙে আঁকা হয়: যেখানে একটি রঙ বসবে সেখানে `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` বা `{{ icon_orange }}` লিখুন।
- আপনার সেটটি নির্বাচকে দেখাতে একটি `preview.png` যোগ করুন। সেটি না থাকলে, Omarchy আপনার আইকনগুলো থেকেই একটি প্রিভিউ আঁকে।

`/usr/share/omarchy/icons/papercraft/`-এ থাকা ডিফল্ট সেটটি শুরু করার জন্য ভালো একটি জায়গা। ডিফল্ট সেটের একটিমাত্র আইকন বদলাতে, আপনার সংস্করণটি `~/.config/omarchy/icons/papercraft/`-এ রাখুন।

### বুট ও লগইন

কম্পিউটার চালু হওয়ার সময় যে স্ক্রিনটি আপনার ড্রাইভের পাসওয়ার্ড চায়, আর লগইন স্ক্রিন, তারাও থিম অনুসরণ করে। প্রতিবার থিম বদলালেই সেগুলো তার পটভূমি, লেখা, অ্যাকসেন্ট আর লাল রঙ গ্রহণ করে, আর থিমটির নিজের কোনো ছবি থাকলে Omarchy লোগোর জায়গায় সেটিই বসে, তাই আলাদা করে আনলকের কোনো নকশা বেছে নেওয়ার দরকার নেই। একটি থিমে শাটডাউন স্ক্রিনের জন্য ছবিও থাকতে পারে। Apple Silicon Mac-এ, থিম যাই হোক, ড্রাইভ পাসওয়ার্ডের স্ক্রিনটি Omarchy-র ডিফল্ট রূপই ধরে রাখে।

![তিনটি থিমে ড্রাইভ পাসওয়ার্ডের স্ক্রিন, প্রতিটিতে সেই থিমের রঙে Omarchy লোগো ও পাসওয়ার্ডের ঘর](images/themes-login.webp)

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
