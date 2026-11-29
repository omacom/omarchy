# নেভিগেশন

Omarchy-তে সবকিছুই কিবোর্ড দিয়ে হয় — _সবকিছুই!_ সিস্টেম প্রথম চালু হলে, শুধু মাউস দিয়ে তুমি আক্ষরিক অর্থেই কিছুই করতে পারবে না। কিন্তু তুমি `Super + Space` চাপলেই Omarchy Menu দেখা যাবে, আর এখান থেকে তুমি প্রায় সবকিছুই করতে পারবে।

কিন্তু Omarchy menu বেশিরভাগ সময় সিস্টেম চালানোর প্রধান উপায় হওয়ার জন্যই তৈরি নয়। আমরা এর চেয়েও দ্রুত হতে পারি! সবচেয়ে গুরুত্বপূর্ণ অ্যাপ্লিকেশনগুলো সরাসরি আলাদা আলাদা হটকির সঙ্গে বাঁধা আছে। তুমি `Super + Return` দিয়ে terminal চালু করো আর `Super + Shift + Return` দিয়ে একটা browser চালু করো। একটার পর একটা করে দেখো, তাহলেই কার্যক্ষেত্রে Hyprland-এর tiling-এর জাদু দেখতে পাবে:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

এরপর তুমি `Super + J` চাপলে সেগুলো পাশাপাশির বদলে একটার ওপর আরেকটা করে সাজিয়ে রাখতে পারবে:

 ![navigation-stacked](images/navigation-stacked.webp)

সেগুলোকে আবার পাশাপাশি অবস্থানে ফিরিয়ে নিতে আবার `Super + J` চাপো। তারপর browser-এ থাকা অবস্থায় `Super + Shift + Arrow Right` চেষ্টা করে window দুটো অদলবদল করে দেখো।

এবার Activity monitor চালু করতে `Super + Shift + T` চেষ্টা করো। সেটা একটা floating window হিসেবে আসবে, যাতে ধরে টানার জন্য একটা titlebar আর minimize, maximize ও close করার বোতাম থাকবে। প্রতিটি floating window-ই, যেখানেই থাকুক, একটা করে পায়। তুমি `Super + T` ব্যবহার করে সেটাকে tile করতে পারো (আর সেটা আবার চাপলে আবার floating হয়ে যাবে)। এবার file manager খুলতে `Super + Shift + F` চাপো। তোমার কাছে দারুণ একটা চারদিকের সাজানো ব্যবস্থা থাকবে:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

তুমি যে window-টা সক্রিয় করতে চাও, সেগুলোর মধ্যে `Super + Arrow` দিয়ে নেভিগেট করো। এতে focus বদলে যাবে আর cursor নতুন অ্যাপ্লিকেশনটার কেন্দ্রে চলে যাবে। screen-এর ধারে পৌঁছালে, সেটা ওই দিকের monitor-এ চলে যায়।

তুমি `Super + Shift + 2` চাপলে, বর্তমানে focused অ্যাপ্লিকেশনটা দ্বিতীয় workspace-এ চলে যাবে। `Super + Shift + 1` সেটাকে ফিরিয়ে আনে। (আর `Super + Shift + Alt + 2` বর্তমানে focused অ্যাপ্লিকেশনটাকে দ্বিতীয় workspace-এ সরিয়ে দেবে, কিন্তু সেখানে switch করবে না)।

একাধিক monitor থাকলে, প্রতিটি monitor-এর নিজস্ব 1 থেকে 10 পর্যন্ত workspace থাকে। `Super + 2` তুমি যে monitor-এ আছো তার দ্বিতীয় workspace-এ যায়, আর প্রতিটি monitor-এর উপরের bar-এ তার নিজস্ব workspaceগুলো আর সেটা যেটা দেখাচ্ছে সেটা দেখায়। `Super + Tab` তুমি যে monitor-এ আছো তার workspaceগুলোর মধ্যে ঘুরে যায়। `Super + Shift + Ctrl + Arrows` তুমি যে window-তে আছো সেটাকে ওই দিকের monitor-এ, সেটা যে workspace দেখাচ্ছে সেখানে সরিয়ে দেয়, আর `Super + Shift + Alt + Arrows` তুমি যে workspace-এ আছো সেটাকে ওই দিকের monitor-এ সরিয়ে দেয়, যেখানে সেটা ফাঁকা থাকলে একই নম্বর নেয়। কোনো monitor unplug করলে সেটা তার workspaceগুলো ধরে রাখে: সেগুলো অন্য একটা screen-এর সঙ্গে যোগ দেয়, সেটাতে আগে থেকেই যেগুলো আছে তার পরের নম্বর পেয়ে, আর monitor ফিরে এলে পুরনো নম্বরের অধীনেই ফিরে যায়।

তুমি `Super` ধরে রেখে মাউস দিয়ে কোনো window-তে click করলে, সেটা কোথায় বসে আছে তা আবার সাজাতে পারবে। তুমি `Super` ধরে রেখে মাউসের ডান বোতাম ব্যবহার করলে, window-টাকে自由ভাবে resize করতে পারবে।

তুমি `Super + W` অথবা `Super + Q` দিয়ে একটা window বন্ধ করো (আর `Ctrl + Alt + Delete` দিয়ে সব window বন্ধ করো)।

তুমি `Super + F` দিয়ে full screen-ও যেতে পারো, অথবা `Super + Alt + F` দিয়ে শুধু full-width-এ (উপরের bar ধরে রেখে), অথবা `Super + Ctrl + F` দিয়ে একটা window-র মধ্যেই full-screen-এ যেতে পারো (YouTube-এর জন্য দারুণ!)।

### Dwindle বনাম scrolling layout

Omarchy-র default layout-এর নাম dwindle। একটা মাত্র workspace-এ তুমি যত window খোলো, সেগুলোকে প্রয়োজনে ছোট করে হলেও, সবসময় সবগুলোকে দৃশ্যমান রাখে।

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

কিন্তু তুমি একটা workspace-কে scrolling layout-এও বদলে নিতে পারো, যেখানে windowগুলো display-র দৃশ্যমান ধারের বাইরে পাশাপাশি সারিবদ্ধ থাকে। অথবা তুমি সেটাকে floating করতে পারো, যেখানে windowগুলো自由ভাবে overlap করে আর তুমি নিজেই সেগুলো বসাও।

`Super + L` চাপলে একটা মাত্র workspace floating হয়, আবার চাপলে scrolling হয়, আর তৃতীয়বার চাপলে dwindle-এ ফিরে যায়। `Super + Alt + L` উল্টো দিক দিয়ে সেগুলোর মধ্যে দিয়ে যায়। যে window এমনিতেই float করে — যেটাকে তুমি `Super + T` দিয়ে বের করে এনেছো, অথবা এমন একটা অ্যাপ যা সবসময় floating হয়ে খোলে — workspace tiling-এ ফিরে গেলেও সেটা floating-ই থাকে। উপরের bar তুমি যে workspace-এ আছো সেটাকে তার layout দিয়ে চিহ্নিত করে: dwindle-র জন্য একটা বর্গক্ষেত্র, floating-এর জন্য একটা ত্রিভুজ, আর scrolling-এর জন্য একটা বৃত্ত। ওই চিহ্নটাতে click করলেও layout ঘুরে যায়, আর যেসব laptop-এ display key আছে সেটা দিয়েও তাই হয়।

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

পছন্দটা প্রতি workspace অনুযায়ী, আর সেটা থেকে যায়। তাই তুমি browsing-এর জন্য workspace 1-কে dwindle-এ আর code-এর জন্য workspace 2-কে scrolling-এ রাখতে পারো, আর restart-এর পরেও সেগুলো সেভাবেই ফিরে আসবে।

তুমি যদি scrolling layout-কে default হিসেবে ব্যবহার করতে চাও, তাহলে `~/.config/hypr/looknfeel.lua`-তে সেটা সেট করতে পারো:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Floating workspaceগুলো

একটা floating workspace ঐতিহ্যবাহী desktop-এর মতো কাজ করে: windowগুলো overlap করে, আর তুমি নিজেই সেগুলো সরাও আর size করো। প্রতিটি window তোমার theme-এর রঙে একটা titlebar পায়, যাতে minimize, maximize আর close করার বোতাম থাকে। `Super + M` focused window-টাকেও minimize করে। একটা minimized window dock-এ অপেক্ষা করে; সেটাকে ফিরিয়ে আনতে তার অ্যাপে click করো। কোনো window সামনে আনতে সেটাতে click করো। যেকোনো ধার বা কোণ থেকে সেটাকে resize করো। উপরের bar দৃশ্যমান রেখে window-টা maximize করতে titlebar-এ double-click করো, আর পুরনো size ফিরে পেতে আবার double-click করো। Chrome এবং অন্যান্য Chromium-ভিত্তিক browser, Disks আর Document Viewer titlebar বাদ দিয়ে বদলে তাদের নিজস্ব header ব্যবহার করে; `Super + Alt + F` সেগুলোকে maximize করে, আর `Super + M` সেগুলোকে minimize করে।

প্রতিটি workspace-এ একটা dock থাকে, যেখানে থাকে তোমার পিন করা অ্যাপগুলো, চলমান সবকিছু, আর apps বোতামের পেছনে প্রতিটি অ্যাপের একটা grid, যেটা `Super + Alt + Space` এবং Omarchy menu-র _Apps_ দিয়েও খোলা যায়। grid-এ কোনো অ্যাপে right-click করো, অথবা `Delete` চাপো, সেটা uninstall করতে। কোনো অ্যাপে click করলে সেটা খুলবে, অথবা তার window সামনে আসবে; আবার click করলে তার windowগুলোর মধ্যে একে একে ঘুরে যাবে। Files শুধু তুমি যে workspace-এ আছো সেখান থেকেই একটা window ফিরিয়ে আনে, নইলে নতুন একটা খোলে, আর Terminal এবং Agent সবসময় আরেকটা চালু করে, যদিও minimized window থাকলে সেটাই আগে ফিরে আসে। Middle-click করলে নতুন window খোলে। dock বরাবর কোনো icon টেনে সরাও; চলমান কোনো অ্যাপকে টেনে অন্যগুলোর মধ্যে আনলে সেটা ওখানেই থেকে যায়। কোনো অ্যাপকে dock-এ রাখতে, সেখান থেকে বের করে দিতে, অথবা quit করতে right-click করো। workspace খালি থাকলে dock বাইরেই থাকে, আর workspace-এ একটা window এলেই সেটা লুকিয়ে যায় যতক্ষণ না pointer তার ধারে পৌঁছায়। একটা fullscreen window সেটাকে পুরোপুরি লুকিয়ে দেয়। apps বোতামটাকে screen-এর অন্য কোনো ধারের দিকে টেনে dock-টাকে সেখানে সরাও। ধার বেছে নিতে _Position_, _Appearance > Workspace Layout_ যেভাবে default layout সেট করে সেভাবে তা সেট করতে _Layout_, আর dock সবসময় চালু রাখতে, প্রথম অ্যাপ দিয়েই সেটাকে লুকিয়ে ফেলতে, অথবা সবসময় লুকিয়ে রাখতে _Visibility_-র জন্য এটাতে right-click করো। `omarchy dock visibility always` terminal থেকে সেটা সেট করে দেয়। অবস্থানটা _Appearance > Dock > Dock Position_-এর অধীনেও আছে, আর `omarchy dock position left` terminal থেকে সেটা সেট করে দেয়। dock-এ রাখা অ্যাপগুলো চলমান না থাকলে ফিকে দেখায়। dock-কে floating workspaceগুলোতেই সীমাবদ্ধ রাখতে, _Appearance > Dock > Dock Only on Floating_ অথবা `omarchy dock tiling off` ব্যবহার করো।

নতুন workspaceগুলো, আর যেগুলোকে তুমি `Super + L` দিয়ে নিজস্ব layout দাওনি, সেগুলো default layout ব্যবহার করে। default বদলালে window নেই এমন প্রতিটি workspace সেটাতেই reset হয়ে যায়, আর যেটাতে window আছে সেটা তার বর্তমান layout-ই ধরে রাখে। dock-এ minimized একটা window এখনও যে workspace ছেড়ে এসেছে সেখানকার window হিসেবেই গণনা হয়। _Appearance > Workspace Layout_-এর অধীনে এটা বেছে নাও: Tiling, Floating, অথবা Scrolling। `omarchy hyprland workspace layout default scrolling` terminal থেকে সেটা সেট করে দেয়।

### Windowগুলো group করা

`Super + G` ব্যবহার করে windowগুলোকে group করা যায়। একবার তুমি একটা group-এ ঢুকলে, সেটা সক্রিয় থাকা অবস্থায় তুমি যত window চালু করবে, প্রতিটিই group-টার অন্তর্ভুক্ত হবে। তুমি `Super + Ctrl + Arrow Left/Right` ব্যবহার করে এই grouped windowগুলোর মধ্যে যাতায়াত করতে পারো, অথবা ক্রমানুসারে সরাসরি grouped windowগুলোতে যেতে `Super + Alt + 1/2/3/4` ব্যবহার করতে পারো।

তুমি `Super + Alt + G` দিয়ে একটা window-কে grouping থেকে বের করে নিতে পারো, অথবা আবার `Super + G` চেপে পুরো group-টাই ভেঙে দিতে পারো। অবশেষে, তুমি `Super + Alt + Arrows` দিয়ে group-এর বাইরের windowগুলোকে তার ভেতরে সরিয়ে নিতে পারো।

### Windowগুলো pop করা

তুমি `Super + O` দিয়ে একটা window-কে তার workspace বরাদ্দ থেকে pop করে বের করে নিতে পারো। তাতে সেটা একটা floating window হিসেবে পিন হয়ে যাবে, যেটা তুমি যে workspace-এই যাও না কেন তোমার সঙ্গে সঙ্গে যাবে। video player আর ওই জাতীয় জিনিসের জন্য দারুণ।

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad workspace

একটা বিশেষ full-size scratchpad workspace আছে, যেটা তুমি বর্তমানে যে workspace-এ আছো তার ওপরে overlay হয়ে থাকে। তুমি `Super + S` ব্যবহার করে সেখানে যা আছে তাতে access করো, আর `Super + Alt + S` ব্যবহার করে সেখানে window রাখো।

বর্তমান workspace না ছেড়েই দ্রুত যেসব control বা terminal-এর সঙ্গে interact করতে চাও, সেগুলোর জন্য এটা ভালো কাজ করে।

### Quake console

অবশেষে, একটা half-height Quake console আছে, যেটা তুমি বর্তমানে যে workspace-এ আছো তার ওপর দিয়ে নিচে নেমে আসে। `Super + the key above Tab` দিয়ে সেটা toggle করো (US layoutগুলোতে grave), আর `Super + Shift + the key above Tab` ব্যবহার করে সেখানে একটা window রাখো।

প্রথমবার খুললে, সেটা তোমার default agent চালু করে, অথবা তুমি এখনও একটা বেছে না নিয়ে থাকলে তোমাকে একটা বেছে নিতে বলে। console-এ একটিমাত্র window থাকলে, সেটা screen জুড়ে বিস্তৃত না হয়ে একটা কেন্দ্রীভূত panel হিসেবে নিচে নেমে আসে। সেখানে দ্বিতীয় একটা অ্যাপ রাখলেই সেটা আবার full width-এ ফিরে যায়, যাতে দুটো পাশাপাশি বসার জায়গা পায়।

scratchpad বা console, যেকোনো একটা থেকে একটা window সরাতে, সেটাকে সরাসরি অন্য কোনো workspace-এ পাঠিয়ে দাও, যেমন `Super + Shift + 1` দিয়ে।

### অভ্যস্ত হতে কিছুটা সময় লাগে!

এভাবে তোমার desktop নেভিগেট করতে অভ্যস্ত হতে একটু সময় লাগে, কিন্তু একবার হয়ে গেলে, ঐতিহ্যবাহী মাউস-চালিত desktop অভিজ্ঞতায় ফিরে যাওয়া কঠিন হয়ে যাবে!
