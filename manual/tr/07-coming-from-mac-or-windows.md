# Mac veya Windows'tan Geliyorsanız

macOS veya Windows'ta yıllar geçirdiyseniz, parmaklarınız beyninizin öğrendiğini bile unuttuğu yüzlerce şeyi biliyor. Bu bölüm çeviri katmanıdır: o içgüdülerin Omarchy'de nereye gittiği. Özelliklerin kendileri başka yerlerde derinlemesine anlatılıyor. Bu sadece harita.

### Super her şeyin merkezinde

Cmd veya Windows tuşu etrafında oluşturduğunuz tüm kas hafızası tek bir tuşa aktarılıyor: Super. Bu, PC klavyesindeki Windows tuşudur ve Omarchy'deki neredeyse her kısayolun dayanağıdır.

Spotlight veya Raycast veya Başlat menüsü refleksiniz `Super + Space` olur. Bu, uygulamaları başlatan, ayarları değiştiren, yazılım kuran, ekranı yakalayan ve hemen hemen her şeyi yapan Omarchy menüsünü açar. Filtrelemek için yazmaya başlayın. `Super + Alt + Space`, Launchpad'in yaptığı gibi her uygulamayı tek bir ızgarada gösterir. Bkz. [pencereler ve çalışma alanları](08-navigation.md).

### Masaüstü simgeleri yok ve dock yoldan çekiliyor

Masaüstünde düzenlenecek simgeler yok. Bir dock var ama bir çalışma alanında pencere olduğunda, işaretçiyi ekranın onun bulunduğu kenarına (taşımadığınız sürece alt kenara) itene kadar gizlenir. Bkz. [dock](08-navigation.md#the-dock).

Uygulamalar bir kısayoldan veya menüden başlar: terminal için `Super + Return`, tarayıcı için `Super + Shift + Return` ve atanmış her şeyin listesi için `Super + K`.

Kalıcı tek arayüz öğesi, daha önce menü çubuğu, sistem tepsisi ve Notification Center'ın sizin için yaptıklarını karşılayan [üst çubuk](09-the-top-bar.md)tur. Üzerindeki neredeyse her araç sol, sağ ve orta tıklamada bir şey yapar.

### Pencereler kendiliğinden yerleşir

En büyük zihniyet değişimi şudur: pencereleri sürükleyip dolaştırmaz veya ekran yarılarına yaslamazsınız. Bir pencere açarsınız ve tüm ekranı kaplar. İkincisini açarsınız ve ekranı paylaşırlar. Bir pencereyi asla diğerinin altından çıkarmak zorunda kalmazsınız çünkü pencereler üst üste binmez.

Gerçekten yüzen bir pencereye ihtiyacınız olduğunda, `Super + T` etkin pencereyi döşemenin dışına çıkarır (ve geri alır). Ama önce döşemeye gerçek bir şans verin. Tüm işin kalbi odur. [Pencereler ve çalışma alanları](08-navigation.md) size yol gösterir.

Çalışma alanları tanıdık gelecektir: macOS Spaces veya Windows sanal masaüstleridir, tek farkı onları gerçekten kullanacak olmanızdır çünkü `Super + 1/2/3/4` doğrudan birine atlar ve `Super + Shift + 1/2/3/4` etkin pencereyi oraya gönderir. Animasyon gecikmesi yok, sadece anında atlamalar vardır. Bu, daha önce buna alışmış olsanız bile birden fazla monitöre bile ihtiyaç duymayabileceğiniz anlamına gelir.

### Kopyala ve yapıştır sorunsuz çalışır

Mac'te her yerde Cmd + C vardı. Windows'ta, programınızı öldürdüğü terminal hariç, her yerde Ctrl + C vardı. Omarchy size `Super + C`, `Super + X` ve `Super + V` verir ve bunlar terminal dahil her yerde çalışır. Kabuk için öğrenilecek ayrı bir refleks yoktur.

Windows'tan gelenler: Win + V pano geçmişiniz `Super + Ctrl + V` üzerinde yaşar ve metnin yanı sıra görüntüleri de tutar. Bkz. [pano](11-unified-clipboard-history.md).

### Çeviri tablosu

| Elinizi uzattığınız şey | Omarchy'de |
| ------------- | ---------- |
| Spotlight / Raycast / Başlat menüsü | `Super + Space`, Omarchy menüsü |
| AirDrop | `Super + Ctrl + S` üzerinden LocalSend. Bkz. [masaüstü uygulamaları](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` veya `Print Screen`. Bkz. [ekran görüntüleri ve kayıt](14-screenshots-recording.md) |
| Bir aramada ekran paylaşma | Aramadan başlatın, sonra bir ekran, pencere veya bölge seçin. Bkz. [ekran paylaşımı](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printers & Scanners | Uygulamalar ızgarasında (`Super + Alt + Space`) _Print Settings_. Bkz. [yazıcıyı nasıl eklerim?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | `Super + Shift + Alt + ,` üzerinde bildirim geçmişi |
| Time Machine (sistem için) | Her güncellemede otomatik [sistem anlık görüntüleri](48-system-snapshots.md) |
| App Store / bir kurulum dosyası indirme | Menüde _Install_ veya `omarchy pkg add`. Bkz. [diğer paketler](17-other-packages.md) |
| System Settings / Control Panel | Düz yapılandırma dosyalarını düzenleyen, menüdeki _Setup_. Bkz. [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | `Super + Shift + F` üzerinde Files. Bkz. [masaüstü uygulamaları](20-guis.md#files) |
| Safari / Edge | `Super + Shift + Return` üzerinde Google Chrome; _Setup > Defaults > Browser_ altından başka birini seçin. Bkz. [tarayıcılar](18-browsers.md) |
| Preview / Photos | Resimler, video ve müzik için Omaview, PDF'ler için Document Viewer. Bkz. [masaüstü uygulamaları](20-guis.md#omaview) |
| TextEdit / Notepad | `Super + Shift + N` üzerinde Plain; _Setup > Defaults > Editor_ altından başka birini seçin |

### Bazı şeyler gerçekten farklıdır

Birçok ayar, tıklayarak gezdiğiniz panellerde değil, düzenlediğiniz metin dosyalarında yaşar. Bu, her ince ayarın görülebildiğini, bir sonraki makinenize kopyalanabildiğini ve sürüm kontrolüne konulabildiğini fark edene kadar ilkel gelir. _Setup_ menüsü sizi doğrudan doğru dosyaya bırakır ve işiniz bittiğinde yeniden başlatılması gereken ne varsa yeniden başlatır.

Güncellemeler tek bir komutla gelir: Omarchy'nin kendisini ve sistemdeki her paketi güncelleyen, önce bir anlık görüntü alan _Update > Omarchy_. Rastgele zamanlarda sizi dürten uygulama başına güncelleyiciler yoktur. Bkz. [güncellemeler](47-updates.md).

Yazılım, indirilen kurulum dosyalarından değil, bir paket yöneticisinden gelir. Bkz. [diğer paketler](17-other-packages.md).

Ve bir pencereyi kapattığınızda uygulama gerçekten kapanır. Programın penceresiz çalışmaya devam ettiği bir macOS arafı yoktur. `Super + W` (veya geldiğiniz parmak hafızası buysa `Super + Q`) gitti demektir.

### Mac donanımında

Omarchy, Intel Mac'lerde ve Omarchy for Apple Silicon ile M1, M2 ve M3 Mac'lerde iyi çalışır. Bkz. [Mac desteği](05-mac-support.md). Ve klavye size nazik davranır: Omarchy hiçbir şeyi yeniden eşlemez ve Linux, Command tuşunu Super olarak kabul eder, böylece Super tam Cmd'nin her zaman olduğu yerde durur. Başparmağınız taşınmayı fark etmez.

### İki hafta verin

İçgüdüler düşündüğünüzden daha hızlı aktarılır. [kısayollar](10-hotkeys.md) bölümüne bir kez göz atın ve bir atamada takıldığınızda `Super + K` tuşuna basın. Hepsini size gösterir. Gerçekten ezberlemeniz gereken tek kısayol budur.
