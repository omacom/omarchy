# Masaüstü Uygulamaları

Bunlar, terminalde yapmak istemeyeceğiniz işler için Omarchy ile birlikte gelen grafik uygulamalardır. Çoğu Omarchy menüsünden (`Super + Space`, sonra adını yazın) başlar ve her gün kullanacaklarınızın kendine ait bir kısayol tuşu vardır. Tarayıcıların [kendi bölümü](18-browsers.md) vardır; [web uygulamaları](19-web-apps.md) ve [terminal uygulamaları](29-tuis.md) için de öyle.

## Dosyalar ve diskler

### Files

Files (Folio), grafik dosya yöneticisidir. `Super + Shift + F` onu açar ve `Super + Shift + Alt + F` onu terminalinizin bulunduğu dizinde açar; bu da bir sürü tıklamadan kurtarır. `Ctrl + L` bir yol yazmanızı sağlar ve herhangi bir dosyada `Space` tuşuna basmak, dosyayı açmadan tam boyutlu olarak önizler.

![Files, Resimler klasörünü sütunlar halinde, seçili görselin önizlemesi ve ayrıntılarıyla gösteriyor](images/guis-folio.webp)

Bir USB bellek veya SD kart takın; otomatik olarak bağlanır, yani kenar çubuğunda hemen belirir. Daha karmaşık işler için — bir sürücüyü biçimlendirmek, SMART sağlığını kontrol etmek, bölümler oluşturmak — Omarchy menüsünden (`Super + Space`) _Disks_ uygulamasını başlatın. SMART, sürücünün kendi sağlık raporudur.

Şifreli bir sürücü takıldığında parolasını sorar. Birinin kendi kendine kilidini açması için:

1. `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` ile ona bir anahtar dosyası ekleyin.
2. `lsblk -dno UUID /dev/sdX1` ile şifreli bölümün UUID'sini bulun.
3. Anahtar dosyasını yalnızca sizin okuyabileceğiniz şekilde (`chmod 600`) `~/.config/omarchy/drive-keys/<UUID>` konumuna koyun.

Bu anahtar dosyası eksikse veya reddedilirse, parola her zamanki gibi sorulur.

Çift tıklama mantıklı varsayılanları izler: resimler, videolar ve müzik Omaview'da, PDF'ler Document Viewer'da, Markdown Omawrite'ta ve düz metin, _Setup > Defaults > Editor_ altında başka bir tane seçmediğiniz sürece Plain olmak üzere düzenleyicinizde açılır.

#### Diğer bilgisayarlar, ağ paylaşımları ve telefonlar

[Tailscale](36-networking.md#tailscale) ağınızdaki makineler Files'ın kenar çubuğunda kendiliğinden görünür ve SFTP üzerinden açılır. Bu, kendi bilgisayarlarınıza ulaşmanın en kolay yoludur.

Bir Windows paylaşımı veya bir NAS için önce terminalde tek bir komut gerekir. Bunları bağlamak için gerekenler Omarchy ile birlikte gelir, ancak Files'da bunun için bir düğme yoktur:

```
gio mount smb://nas.local/photos
```

Paylaşım isterse bir kullanıcı adı ve parola sorar. Paylaşım daha sonra `/run/user/$UID/gvfs/` altında bir klasör olarak görünür; bunu Files'da `Ctrl + L` tuşlarına basıp o yolu yazarak açabilir ve `Ctrl + P` ile sabitleyebilirsiniz, böylece bir dahaki sefere tek tıkla ulaşırsınız. NFS de `nfs://server/path` ile aynı şekilde çalışır. `gio mount -u smb://nas.local/photos` bağlantıyı keser.

Bir Android telefon USB kablosu üzerinden aynı şekilde çalışır. Telefon kablonun ne için olduğunu sorduğunda telefonu _File transfer_ olarak ayarlayın, ardından adresini görmek için `gio mount -li` çalıştırın (`mtp://` ile başlar), bunu `gio mount` ile bağlayın; depolaması aynı klasörde görünür.

iPhone'lar kablo üzerinden desteklenmez. Bunun yerine aynı Wi-Fi üzerindeki herhangi bir telefonla çalışan ve hiç kablo gerektirmeyen [LocalSend](#localsend) uygulamasını kullanın.

#### Bir dosyayı farklı bir uygulamada açma

Bir dosyayı varsayılan dışında bir şeyde açmak için Files'da üzerine sağ tıklayın (veya `Alt + Enter` tuşlarına basın) ve başka bir uygulamayla açmayı seçin.

Tarayıcınız, terminaliniz ve düzenleyiciniz Omarchy menüsünde _Setup > Defaults_ altında seçilir ve her uygulama bu seçime uyar.

Başka herhangi bir dosya türü için varsayılanı terminalden değiştirirsiniz. Diyelim ki PDF'lerin Document Viewer yerine Chrome'da açılmasını istiyorsunuz:

1. Ne tür bir dosya olduğunu sorun: `xdg-mime query filetype ~/Documents/report.pdf` sorusuna `application/pdf` yanıtı verir.
2. Uygulamanın adını bulun: `ls /usr/share/applications ~/.local/share/applications`, her uygulamayı bir `.desktop` dosyası olarak listeler ve Chrome'un dosyası `google-chrome.desktop` dosyasıdır.
3. İkisini bir araya getirin: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` şu anda neyin ayarlı olduğunu gösterir.

### Disktree

Sürücü dolduğunda ve onu neyin yediğini hiç bilmiyorsanız, Omarchy menüsünden (`Super + Space`) [Disktree](https://github.com/tobi/disktree) uygulamasını başlatın. Ev dizininizin grafiksel bir ağaç haritasını gösterir. Daha büyük bloklar daha fazla yer kaplar; klavye veya fareyle dizinlerin içine girin, gitmesi gerekenleri işaretleyin ve herhangi bir şeyi kaldırmadan önce seçimlerinizi gözden geçirin. Tüm diski taramak için `disktree --disk` çalıştırın.

## Yazı ve ofis

### Plain

[Plain](https://github.com/omacom/plain), Omarchy'nin yapılandırma dosyaları için kendi son derece basit metin düzenleyicisidir ve `Ctrl + S`, `Ctrl + Z` ve `Ctrl + F` gibi alışıldık tuşları kullanır. Yeni kurulumlarda varsayılan düzenleyicidir; yani _Setup > Defaults > Editor_ altında başka bir tane seçmediğiniz sürece yapılandırma ve metin dosyalarını açan odur.

![Plain, kenar çubuğunda dosya listesiyle bir Lua yapılandırma dosyasını düzenliyor](images/guis-plain.webp)

Plain'i `Super + Shift + N` ile veya Omarchy menüsü (`Super + Space`) üzerinden _Text Editor_ olarak başlatırsınız.

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite), Omarchy'nin kendi son derece basit Markdown yazma uygulamasıdır. Kasalar yok, eklentiler yok; yalnızca siz ve kelimeler varsınız.

Omawrite'ı `Super + Shift + W` ile başlatırsınız.

### Obsidian

[Obsidian](https://obsidian.md/), depolama için basit Markdown dosyalarını kullanan, ücretsiz ve son derece genişletilebilir bir not alma uygulamasıdır.

Obsidian kişisel, ticari ve kâr amacı gütmeyen kullanım da dahil olmak üzere tüm amaçlar için ücretsizdir. Ayrıca iOS ve Android'deki mobil uygulamalarla [eşitleme için ticari bir eklenti](https://obsidian.md/sync) sunar (bkz. [fiyatlandırma](https://obsidian.md/pricing)).

Obsidian'ı `Super + Shift + O` ile başlatırsınız. Omarchy temanızı izlemesini sağlamak için uygulama içinde _Appearance > Themes_ üzerinden Omarchy temasını seçin.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/), kelime işlemci, elektronik tablo, sunumlar, çizim uygulaması ve daha fazlasını içeren eksiksiz bir ofis paketidir. Microsoft Office dosyalarıyla uyumludur, yani o Word belgelerini açabilmek için harika bir yoldur.

LibreOffice'i Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız.

### Hype

[Hype](https://github.com/omacom/hype), Omarchy'nin kendi sunum uygulamasıdır. Sunumunuz, yanında görselleri ve videoları olan tek bir Markdown dosyasıdır: her slaytı canlı bir önizlemenin altına yazın, slaytları sürükleyerek sıralayın, ardından tam ekran sunun veya PDF ve PowerPoint'e aktarın. Hatta Omarchy temanızı bile alır.

![Hype, solda slayt küçük resimleri ve önizlemenin altında slaytın Markdown içeriğiyle bir slaytı düzenliyor](images/guis-hype.webp)

Hype'ı Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız. Her kısayol tuşunu görmek için içinde `?` tuşuna basın.

### Signed

[Signed](https://github.com/omacom/signed), PDF'leri imzalamak ve doldurmak için Omarchy'nin kendi yoludur. Kaydedilmiş imzanızı, metni ve bugünün tarihini bir sayfada istediğiniz yere koyun, ardından imzalanmış bir kopyayı orijinalinin yanına kaydedin. Nasıl yapılacağı için bkz. [PDF'leri doldurma](21-filling-out-pdfs.md).

![Signed, tarihler ve bir imzayla doldurulmuş bir kira sözleşmesiyle](images/guis-signed.webp)

Signed'ı Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız veya dosya yöneticisinden onunla bir PDF açarsınız.

## Resimler, video ve müzik

### Omaview

[Omaview](https://github.com/omacom/omaview), Omarchy'nin kendi resim görüntüleyicisi ve medya oynatıcısıdır: fotoğraflarınız, videolarınız ve müziğiniz için tek bir pencere. Bir fotoğraf açın; ok tuşları klasörünün geri kalanında adım adım ilerler, `N` ve `P` bunu her şey için yapar ve `Ctrl + M` tüm klasörü bir ızgara olarak gösterir. HEIC, AVIF ve JPEG XL fotoğrafları da gösterir ve uzun olan her şeyde kaldığınız yerden devam eder.

![Omaview, bir resim klasörünü küçük resimlerden oluşan bir ızgara olarak gösteriyor](images/guis-omaview.webp)

Tam ekran için `F` tuşuna, bir resmi Omasnap'te düzenlemek veya bir videoyu Omacut'ta kırpmak için `E` tuşuna, bir resmi yazdırmak için `Ctrl + P` tuşuna ve bir dosyayı Trash'e taşımak için `Delete` tuşuna basın (`Ctrl + Z` geri getirir). Her kısayol tuşunu görmek için içinde `?` tuşuna basın.

Omaview'u Omarchy menüsü (`Super + Space`) üzerinden _Media Viewer_ olarak başlatırsınız veya dosya yöneticisinde bir resme, videoya ya da şarkıya çift tıklamanız yeterlidir.

### Omacut

[Omacut](https://github.com/omacom-io/omacut), Omarchy'nin kendi video kırpıcısıdır. Tek ihtiyacınız bir klibin başını ve sonunu kesmek olduğunda, tam teşekküllü bir video düzenleyiciyi çalıştırmaktan daha iyidir.

Omacut'ı Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız.

### Monologue

[Monologue](https://github.com/omacom/monologue), Omarchy'nin kendi web kamerası kaydedicisidir. Kameranızı ve mikrofonunuzu bir kez seçin, ardından kaydetmek için `Space` tuşuna basın; aynı çekimi duraklatmak ve devam ettirmek için tekrar basın. Başlamadan önce seviyelerinizi kontrol edebilmeniz için canlı bir mikrofon ölçeriyle her zaman kameranızın en yüksek çözünürlüğünde kaydeder.

Çekimi durdurun; yerleşik bir düzenleyicide hemen açılır. Bir klibi bölmek için çift tıklayın, her parçayı kırpmak için tutamaçları sürükleyin ve istemediğiniz kısımları kaldırın. Ardından MP4 olarak kaydedin. Orijinal kaydınız siz atana kadar saklanır, yani her zaman geri gelip farklı şekilde kesebilirsiniz.

Monologue'u Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız.

### Fantasi

[Fantasi](https://github.com/omacom/fantasi), Omarchy'nin [yerel modelleriyle](32-ai.md#local-models) kendi makinenizde resimler, video klipler ve şarkılar yapar. Bir resmi tarif edin ve belirmesini izleyin, ardından neyin değişmesi gerektiğini söyleyerek değiştirin.

![Fantasi, yanında daha önceki sonuçlarla oluşturulmuş bir görseli gösteriyor](images/guis-fantasi.webp)

Fantasi'yi Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız.

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes), seçtiğiniz türde, yerel müzik modeli tarafından kendi makinenizde yapılan sonsuz müzik çalar.

![Flowtunes, dalga biçimi ve oynatma kontrolleriyle bir lo-fi parça çalıyor](images/guis-flowtunes.webp)

Flowtunes'u Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız.

## Paylaşım ve mesajlaşma

### LocalSend

[LocalSend](https://localsend.org/), Apple'ın AirDrop'u gibi, uygulamayı çalıştıran aynı ağdaki diğer cihazlara dosya göndermenizi sağlar. Ancak platformlar arası çalışır, yani Windows, macOS, Android, iOS ve elbette Linux arasında dosya gönderip alabilirsiniz.

Paylaşım menüsünü `Super + Ctrl + S` ile veya Omarchy menüsünde _Trigger > Share_ altında açabilirsiniz. Size dört seçenek sunar:

- **Clipboard**, kopyaladığınız her şeyi bir metin dosyası olarak gönderir. Kendinize e-posta göndermeden telefonunuza bir bağlantı veya kod parçacığı aktarmak için harikadır.
- **File**, aynı anda birkaç tane seçebileceğiniz bir dosya seçici açar.
- **Folder**, tüm bir dizini gönderir.
- **Receive**, başka bir cihazın size bir şey gönderebilmesi için LocalSend'in kendisini açar.

Aynı şey terminalden `omarchy share clipboard`, `omarchy share file [path]` ve `omarchy share folder [path]` ile çalışır. Yolu atlarsanız seçiciyi alırsınız.

Dosya yöneticisinden de doğrudan gönderebilirsiniz: Files'da herhangi bir seçime sağ tıklayın ve LocalSend ile paylaşın.

Omarchy'nin güvenlik duvarı LocalSend'in bağlantı noktası dışında varsayılan olarak kapalıdır, yani bu, yeni bir kurulumda kutudan çıktığı gibi çalışır. Bkz. [güvenlik](49-security.md).

### Signal

[Signal](https://signal.org/), uçtan uca şifreli mesajlaşmanın öncüsüdür ve büyük teknoloji holdinglerinden biri üzerinden geçmemeyi tercih eden herkes için harika bir iletişim seçeneğidir.

Signal'i `Super + Shift + G` ile başlatırsınız. Temel kurulumun parçası değildir, yani buna ilk bastığınızda Omarchy size kurmayı teklif eder (Omarchy menüsünde _Install > Service_ altında da bulunur).

## Araçlar ve oyunlar

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc), yüzen bir pencerede açılan, Omarchy'nin kendi hesap makinesidir.

Omacalc'ı `Super + Shift + Q` ile başlatırsınız (veya klavyenizde varsa hesap makinesi tuşuyla).

### Aether

[Aether](https://github.com/bjarneo/aether), bir arka plan görselinden renkler çıkarıp onları eksiksiz ve uyumlu bir temaya dönüştürebilen bir tema uygulamasıdır. [Kendi temanızı yapmanın](43-making-your-own-theme.md) en kolay yoludur.

Aether'ı Omarchy menüsü (`Super + Space`) üzerinden başlatırsınız.

### Game Vibes

Omarchy menüsündeki (`Super + Space`) Game Vibes, Omarchy'nin küçük oyunlarının yaşadığı yerdir. Her biri temanızı izleyen tek bir web sayfasıdır:

![Game Vibes başlatıcısı, Cards seçili ve sağda daha fazla oyunla](images/guis-game-vibes.webp)

- **Checkmate**, bir arkadaşınıza veya yerleşik rakibe karşı 3D bir satranç oyunudur.
- **Cards**, Klondike solitaire'dir.
- **Death Wish**, sivri uçlar ve testerelerle dolu on odadan oluşan, piksel hassasiyetinde bir platform oyunudur.
- **Neon Swarm**, bir arcade nişancı oyunudur.

Game Vibes tam ekran açılır: `Super + F` onu bir pencere yapar ve `Super + W` kapatır.

| Tuş | İşlev |
| --- | --- |
| Ok tuşları ve `Return` | Bir oyun seçin |
| Bir oyunun başlık ekranından `Esc` veya duraklatılmışken `Q` | Listeye geri dönün |
| Listedeki `N` | [agent](32-ai.md) ile yeni bir oyun başlatın |
| Bir oyundaki `V` | Yanında agent sohbetiyle açın ve üzerinde canlı çalışmaya devam edin |

Agent ile yaptığınız oyunlar da burada görünür: agents panelinde _Make something cool > Game_ seçeneğini seçin ve bir tane tarif edin veya üzerinde çalışmaya devam etmek için Game Vibes'da zaten bulunan bir oyunu adlandırın. Agent onu `~/Games/vibes` içine kopyalar; orada değiştirmek sizindir ve bittiğinde açar. Bu kopyayı `omarchy games vibes copy <game>` ile kendiniz de yapabilirsiniz.

Başka birinin paylaştığı bir oyun bir tema gibi kurulur: _Install > Gaming > Game Vibes_ seçeneğini seçin ve git adresini yapıştırın veya `omarchy games vibes install <git-repo-url>` çalıştırın. _Remove > Gaming_ birini tekrar çıkarır ve _Update > Game Vibes Games_ yeni sürümleri getirir. Oyunlar Omarchy ile birlikte gelen three.js kopyasını kullanır, yani bağlantı olmadan oynanırlar.
