# নিজের থিম তৈরি করা

একটি থিম হলো `~/.config/omarchy/themes`-এ থাকা একটি ফোল্ডার। এর প্রাণ হলো রঙের একটি ফাইল, `colors.toml`, যেটিকে Omarchy তার থিম করা প্রতিটি অ্যাপের জন্য মানানসই কনফিগে রূপান্তরিত করে। আপনার থিম যতক্ষণ সেই ফোল্ডারের ভেতরে থাকবে, ততক্ষণ এটি থিম নির্বাচনের মেনুতে অন্তর্ভুক্ত থাকবে।

এটি তৈরি করার তিনটি উপায় আছে:

- **একটি agent দিয়ে।** agents প্যানেলে _Vibe Studios > Theme_ বেছে নিন, app launcher থেকে Theme Studio খুলুন, অথবা `omarchy studio theme` চালান, এবং একটি লুক, একটি মুড, অথবা একটি জায়গার বর্ণনা দিন। আপনার agent এটি নিয়ে কাজ করার সময় Theme Studio থিমটিকে একটি desktop হিসেবে আঁকে। windows ছাড়া wallpaper দেখতে desktop-এ ক্লিক করুন, নিজে যেকোনো রঙ বা wallpaper বদলে দিন, এবং পছন্দ হলে _Apply theme_ চাপুন।
- **হাতে করে।** বিদ্যমান থিমগুলোর একটির অনুলিপি করে ভিত্তি হিসেবে নিন (`/usr/share/omarchy/themes`-এ দেখুন), তারপর মনের মতো করে বদলে নিন।
- **Aether দিয়ে।** অন্তর্ভুক্ত Aether অ্যাপ্লিকেশনটি একটি চমৎকার GUI ব্যবহার করে নতুন থিম তৈরি করতে দেয়, যেখানে রঙ নিয়ে খেলা যায় এবং ব্যাকগ্রাউন্ড খোঁজা যায়। `Super + Alt + Space`-এ apps grid থেকে এটি চালু করুন।

### `colors.toml` কী কী থিম করে

প্রধান ফাইল যেটি আপনাকে বদলাতে হবে তা হলো `colors.toml`। এটি সেই রঙের সেটটি নির্ধারণ করে যা দিয়ে নিচেরগুলোর জন্য কনফিগারেশন তৈরি করা হয়:

- পুরো Omarchy shell (top bar, menu, notifications, OSD, এবং lock screen) এবং Hyprland
- terminal (Foot/Alacritty/Ghostty/Kitty) এবং btop
- Chrome এবং অন্যান্য Chromium browser
- Neovim, Helix, VSCode, এবং Obsidian
- Qt অ্যাপ, অ্যাপের icon, input method, এবং screen-share picker
- keyboard backlight
- বেশ কিছু AI টুল (Claude, Pi, Hermes, T3 Code, Herdr)

### লাইট মোড

আপনি যদি একটি light mode থিম তৈরি করেন, তাহলে আপনার `colors.toml`-এর একেবারে উপরে `mode = "light"` সেট করুন। তাহলে এটি স্বয়ংক্রিয়ভাবে সব অ্যাপের জন্য light mode-এর সঙ্গে জুড়ে যাবে। (আপনার থিমের রুটে `light.mode` নামের একটি খালি ফাইল ফেলে রাখলেও কাজ হয়।)

### Boot এবং login screen

boot-এর সময় drive password চাওয়া screenটি, এবং login screenটি, আপনার থিমের `background`-এর উপরে তার `accent` রঙে Omarchy logo আঁকে, যেখানে password fieldটি থাকে তার `foreground`-এ এবং ভুল password-এর জন্য থাকে `red`। এগুলোর জন্য অতিরিক্ত কিছু পাঠানোর নেই, এবং কোনো থিমের `unlock.png` বা `preview-unlock.png` ব্যবহৃত হয় না। Apple Silicon Mac-এ drive password screenটি থিম যাই হোক না কেন Omarchy-র ডিফল্ট লুকই ধরে রাখে।

### Omarchy কভার করে না এমন অ্যাপ থিম করা

আপনি যদি এমন কোনো অ্যাপ ব্যবহার করেন যা উপরের তালিকায় নেই, তাহলে একটি template দিয়ে আপনি নিজেই Omarchy-কে সেটি থিম করা শেখাতে পারেন। `~/.config/omarchy/themed/`-এ একটি ফাইল রাখুন, যার নাম হবে এটি যে config তৈরি করে তার নামের সঙ্গে একটি `.tpl` extension যোগ করে, এবং `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` থেকে `{{ color15 }}` পর্যন্ত, এবং প্যালেটের বাকি অংশ placeholder হিসেবে ব্যবহার করে configটি লিখুন। প্রতিবার আপনি থিম বদলালে, ফাইলটি সেই থিমের রঙ দিয়ে আবার তৈরি করা হয়।

সেই ফোল্ডারে অনুলিপি করার জন্য সম্পূর্ণ মন্তব্যসহ একটি `alacritty.toml.tpl.sample` আছে। এতে আপনি ব্যবহার করতে পারেন এমন প্রতিটি variable তালিকাভুক্ত করা আছে, সেইসঙ্গে এমন অ্যাপের জন্য `_strip` এবং `_rgb` modifierও আছে যেগুলো তাদের রঙ `#` ছাড়া অথবা দশমিক RGB হিসেবে চায়। আপনার templateগুলো Omarchy-র নিজের template-এর চেয়ে অগ্রাধিকার পায়, তাই কোনো built-in অ্যাপ কীভাবে থিম করা হবে তা override করতেও আপনি এটি ব্যবহার করতে পারেন।

### আপনার থিম বিতরণ করা

আপনার থিম শেয়ার করতে, GitHub-এর মতো একটি পাবলিক git server-এ সেটি রাখুন। তারপর মানুষ সেই URL দিয়ে Omarchy menu (`Super + Space`)-তে _Appearance > Theme > Install_ ব্যবহার করে এটি install করতে পারবে।

repo-টির নাম দিন `omarchy-[themename]-theme`, এবং install করার পর থিমটি থিম নির্বাচনের মেনুতে ঠিক শুধু `[themename]` হিসেবে সঠিকভাবে দেখায়। সেই `[themename]`-ই থিমের directory নাম হয়ে যায়, তাই এর জন্য নিয়ম আছে:

- এটি অবশ্যই একটি অক্ষর, একটি সংখ্যা, অথবা একটি underscore দিয়ে শুরু হতে হবে।
- বাকি অংশে অক্ষর, সংখ্যা, `.`, `_`, `+`, এবং `-` থাকতে পারে।
- বড় হাতের অক্ষরগুলো আপনার জন্য ছোট হাতের করে দেওয়া হয়।
- space, quote, অথবা ইংরেজি নয় এমন অক্ষরের মতো অন্য যেকোনো কিছু install করার সময় প্রত্যাখ্যান করা হয়।

তাই `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, এবং `omarchy-c++-theme` সবই ঠিকঠাক install হয়।

pull request পাঠিয়ে আপনি আপনার থিম [অতিরিক্ত থিমের পেজে](https://omarchy.org/themes/) যোগ করাতে পারেন, [omarchy-site repo-তে](https://github.com/omacom-io/omarchy-site)।

### একটি ইনস্টল করা থিমে যা যা থাকতে পারে

কারও থিম install করলে আপনার desktop দেখতে কেমন হবে তা বদলানো উচিত, এটি কী চালায় তা কখনো নয়। তাই Omarchy দুই ধরনের থিমকে আলাদাভাবে扱ে:

- **`~/.config/omarchy/themes`-এ আপনি নিজে যে থিম লেখেন** তাতে আপনার পছন্দমতো যেকোনো কিছু থাকতে পারে। এটি আপনার machine এবং আপনার ফাইল, এবং Omarchy এর সবকিছুই প্রয়োগ করে।
- **`omarchy theme install` দিয়ে অন্য কারও repo থেকে install করা একটি থিম** রঙের সবকিছু ধরে রাখে, এবং সেই গুটিকয়েক ফাইল হারায় যেগুলো আপনার machine-এ code চালাত।

একটি ইনস্টল করা থিম থেকে যা যা বাদ দেওয়া হয়, এবং কেন:

| ফাইল | কেন এটি বাদ দেওয়া হয় |
| --- | --- |
| যেকোনো `.lua` ফাইল | একটি থিমের `hyprland.lua` হলো Lua যা আপনার compositor login-এর সময় চালায় |
| terminal configগুলো (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | একটি terminal config আপনার terminal কোন program চালু করবে তা নাম ধরে বলে দেয় |
| `vscode.json` | এটি install করার জন্য একটি VSCode extension-এর নাম বলে দেয় |

থিমে একটি `theme.toml` না থাকলে, বাকি সবকিছু ঠিক থিমের লেখক যেভাবে লিখেছিলেন সেভাবেই কাজ করে: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ব্যাকগ্রাউন্ড এবং preview সবই রাখা হয়। শুধু যা বাদ দেওয়া হয়েছিল তা-ই আপনার machine-এ `colors.toml` থেকে আবার তৈরি করা হয়। তাই আপনি যদি একটি থিম বিতরণ করেন, তাহলে সেগুলো ফাইলকে কেন্দ্র করে এটি তৈরি করবেন না। একই লুক তার বদলে একটি `theme.toml`-এ রাখুন, এবং যারা এটি install করবে তাদের সবার জন্যই সেগুলো কাজ করবে।

Omarchy দুই ধরনকে আলাদা করে বোঝে থিমের ভেতরে তার নিজের git repo আছে কি না তা দিয়ে, যেটি `omarchy theme install` clone করার সময় পেছনে রেখে যায়।

## পুরো থিমের জন্য একটি ফাইল

একটি `theme.toml`-এ সবকিছু থাকতে পারে: রঙ, terminal কতটা স্বচ্ছ হবে, windows-এর layout, gaps, corners, shadows এবং animations, bar, menu এবং panels, mouse cursor, এবং About-এ থাকা logo। তারপর শুধু ছবিগুলো এর পাশে বসে, এবং পুরোনো ফাইলগুলো উপেক্ষা করা হয়। এতে থিমের একটি light এবং একটি dark সংস্করণও থাকতে পারে:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

`omarchy theme mode light` এবং `omarchy theme mode dark` দিয়ে এগুলোর মধ্যে বদল করুন। [প্রতিটি সেটিং এখানে তালিকাভুক্ত করা হয়েছে](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)।
