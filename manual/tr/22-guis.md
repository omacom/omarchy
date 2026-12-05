# GUI'ler

## Files

Files (Folio), grafik dosya yöneticisidir. `Super + Shift + F` onu açar ve `Super + Shift + Alt + F` onu terminalinizin bulunduğu dizinde açar, bu da sizi bir sürü tıklamadan kurtarır. `Ctrl + L` bir yol yazmanızı sağlar ve herhangi bir dosyada `Space` tuşuna basmak, dosyayı açmadan tam boyutta önizler.

Bir USB bellek veya bir SD kart takın, otomatik olarak bağlanır, böylece kenar çubuğunda hemen görünür. Daha kapsamlı işler — bir sürücüyü biçimlendirmek, SMART sağlığını kontrol etmek, bölümler oluşturmak — için uygulama başlatıcıdan (`Super + Space`) _Disks_ uygulamasını başlatın.

Şifreli bir sürücü takıldığında parolasını sorar. Bir sürücünün kendi kendine kilidinin açılmasını sağlamak için `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` komutuyla ona bir anahtar dosyası ekleyin ve bu anahtar dosyasını `~/.config/omarchy/drive-keys/<UUID>` konumuna, şifreli bölüm için `lsblk -dno UUID /dev/sdX1` komutunun yazdırdığı UUID ile adlandırarak ve yalnızca sizin tarafınızdan okunabilir (`chmod 600`) olacak şekilde yerleştirin. Bu anahtar dosyası eksikse veya kabul edilmezse, her zamanki gibi parola sorulur.

Çift tıklama mantıklı varsayılanları izler: resimler, videolar ve müzik Omaview'de, PDF'ler Document Viewer'da, Markdown Omawrite'da ve düz metin düzenleyicinizde açılır; _Setup > Defaults > Editor_ altında başka bir tane seçmediğiniz sürece bu Plain'dir.

## Disktree

Sürücü dolduğunda ve neyin yer kapladığını hiç bilmiyorsanız, uygulama başlatıcıdan (`Super + Space`) [Disktree](https://github.com/tobi/disktree) uygulamasını başlatın. Ev dizininizin grafiksel bir ağaç haritasını gösterir. Daha büyük bloklar daha fazla yer kaplar; klavye veya fareyle dizinlerin içine girin, gitmesi gerekenleri işaretleyin ve herhangi bir şeyi kaldırmadan önce seçimlerinizi gözden geçirin. Tüm diski taramak için `disktree --disk` komutunu çalıştırın.

## Obsidian

[Obsidian](https://obsidian.md/), depolama için basit Markdown dosyalarını kullanan, ücretsiz ve son derece genişletilebilir bir not alma uygulamasıdır.

Obsidian; kişisel, ticari ve kâr amacı gütmeyen kullanım dahil olmak üzere tüm amaçlar için ücretsizdir.

Obsidian ayrıca iOS ve Android mobil uygulamalarıyla senkronizasyon için [ticari bir eklenti](https://obsidian.md/sync) sunar. (https://obsidian.md/pricing).

Obsidian'ı `Super + Shift + O` ile başlatırsınız. Tema senkronizasyonunu kullanmak için ayarlar altında `Omarchy` temasını seçmelisiniz.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite), Omarchy'nin kendi son derece basit Markdown yazma uygulamasıdır. Kasalar yok, eklentiler yok, sadece siz ve kelimeler varsınız.

Omawrite'ı `Super + Shift + W` ile başlatırsınız.

## Plain

[Plain](https://github.com/omacom/plain), `Ctrl + S`, `Ctrl + Z` ve `Ctrl + F` gibi alışıldık tuşlara sahip, yapılandırma dosyaları için Omarchy'nin kendi son derece basit metin düzenleyicisidir. Yeni kurulumlarda varsayılan düzenleyicidir, bu nedenle _Setup > Defaults > Editor_ altında başka bir tane seçmediğiniz sürece yapılandırma ve metin dosyalarını açan uygulama budur.

Plain'i `Super + Shift + N` ile veya uygulama başlatıcı (`Super + Space`) aracılığıyla _Text Editor_ olarak başlatırsınız.

## Fantasi

[Fantasi](https://github.com/omacom/fantasi), Omarchy'nin [yerel modelleriyle](17-ai.md#local-models) kendi makinenizde resimler, video klipler ve şarkılar yapar. Bir resmi tarif edin ve ortaya çıkışını izleyin, ardından neyin değişmesi gerektiğini söyleyerek onu değiştirin.

Fantasi'yi uygulama başlatıcı (`Super + Space`) aracılığıyla başlatırsınız.

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes), seçtiğiniz türde, yerel müzik modeli tarafından kendi makinenizde yapılan sonsuz müziği çalar.

Flowtunes'u uygulama başlatıcı (`Super + Space`) aracılığıyla başlatırsınız.

## Pinta

[Pinta](https://www.pinta-project.com/), kırpma, yeniden boyutlandırma ve diğer temel işlemler için harika olan temel bir resim düzenleme aracıdır. Sadece bir Photoshop alternatifi beklemeyin. Ama yine de Magic Wand ve katmanlara sahip!

Pinta'yı uygulama başlatıcı (`Super + Space`) aracılığıyla başlatırsınız.

## Aether

[Aether](https://github.com/bjarneo/aether), bir arka plan resminden renkler çıkarabilen ve onları eksiksiz, uyumlu bir temaya dönüştürebilen bir tema uygulamasıdır. Bu, [kendi temanızı yapmanın](43-making-your-own-theme.md) en kolay yoludur.

Aether'i uygulama başlatıcı (`Super + Space`) aracılığıyla başlatırsınız.

## LocalSend

[LocalSend](https://localsend.org/), Apple'ın AirDrop'u gibi, uygulamayı çalıştıran aynı ağdaki diğer cihazlara dosya göndermenizi sağlar. Ancak platformlar arası çalışır, böylece Windows, macOS, Android, iOS ve tabii ki Linux arasında dosya gönderip alabilirsiniz.

Paylaşım menüsünü `Super + Ctrl + S` ile veya Omarchy menüsünde _Trigger > Share_ altında açabilirsiniz. Size dört seçenek sunar:

- **Clipboard** kopyaladığınız her şeyi bir metin dosyası olarak gönderir. Kendinize e-posta göndermeden telefonunuza bir bağlantı veya kod parçacığı ulaştırmak için harikadır.
- **File** aynı anda birkaç tane seçebileceğiniz bir dosya seçici açar.
- **Folder** tüm bir dizini gönderir.
- **Receive** başka bir cihazın size bir şey gönderebilmesi için LocalSend'in kendisini açar.

Aynı şey terminalden `omarchy share clipboard`, `omarchy share file [path]` ve `omarchy share folder [path]` komutlarıyla da çalışır. Yolu atlarsanız seçiciyi alırsınız.

Dosya yöneticisinden de doğrudan gönderebilirsiniz: Files içinde herhangi bir seçime sağ tıklayın ve LocalSend ile paylaşın.

Omarchy'nin güvenlik duvarı, LocalSend'in portu dışında varsayılan olarak kapalıdır, bu nedenle bu, yeni bir kurulumda kutudan çıktığı gibi çalışır. Bkz. [güvenlik](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/), kelime işlemci, hesap tablosu, sunumlar, çizim uygulaması ve daha fazlasını içeren eksiksiz bir ofis paketidir. Microsoft Office dosyalarıyla uyumludur, bu nedenle bu, o Word belgelerini açabilmek için harika bir yoldur.

LibreOffice'i uygulama başlatıcı (`Super + Space`) aracılığıyla başlatırsınız.

## Hype

[Hype](https://github.com/omacom/hype), Omarchy'nin kendi son derece basit sunum uygulamasıdır. Sunumunuz, resimleri ve videoları yanında olan tek bir Markdown dosyasıdır: her slaytı canlı bir önizlemenin altına yazın, slaytları sıraya sürükleyin, ardından tam ekranda sunun veya PDF ve PowerPoint'e aktarın. Hatta Omarchy temanızı da alır.

Hype'ı uygulama başlatıcı (`Super + Space`) aracılığıyla başlatırsınız. Her kısayolu görmek için içinde `?` tuşuna basın.

## Signed

[Signed](https://github.com/omacom/signed), PDF'leri imzalamak ve doldurmak için Omarchy'nin kendi son derece basit yoludur. Kaydedilmiş imzanızı, metni ve bugünün tarihini bir sayfada istediğiniz yere koyun, ardından orijinalin yanına imzalı bir kopya kaydedin. Nasıl yapılacağı için bkz. [PDF'leri doldurma](27-filling-out-pdfs.md).

Signed'ı uygulama başlatıcı (`Super + Space`) aracılığıyla başlatırsınız veya dosya yöneticisinden onunla bir PDF açarsınız.

## Game Vibes

Game Vibes, uygulama başlatıcıda (`Super + Space`), Omarchy'nin küçük oyunlarının yaşadığı yerdir: Checkmate, bir arkadaşınıza veya yerleşik rakibe karşı 3D bir satranç oyunu; Cards, Klondike solitaire; Death Wish, dikenler ve testerelerle dolu on odadan oluşan piksel hassasiyetinde bir platform oyunu; ve Neon Swarm, bir arcade shooter. Her biri temanızı izleyen tek bir web sayfasıdır. Ok tuşları ve `Enter` ile birini seçin ve bir oyunun başlık ekranından `Esc` ile veya duraklatıldığında `Q` ile listeye geri dönün. Tam ekranda açılır: `Super + F` onu bir pencere yapar ve `Super + W` kapatır. Listede yeni bir oyunu ajanınızla başlatmak için `N` tuşuna veya bir oyunda, yanında ajan sohbeti açık olarak açmak ve üzerinde canlı çalışmaya devam etmek için `V` tuşuna basın.

Ajanla yaptığınız oyunlar da burada görünür: ajanlar panelinde _Make something cool → Game_ seçeneğini seçin ve birini tarif edin veya üzerinde çalışmaya devam etmek için Game Vibes içinde zaten bulunan bir oyunu adlandırın. Ajan onu `~/Games/vibes` içine kopyalar, burada değiştirmeniz için sizindir ve bittiğinde açar. Bu kopyayı `omarchy games vibes copy <game>` komutuyla kendiniz de yapabilirsiniz. Başka birinin paylaştığı bir oyun, bir tema gibi kurulur: _Install > Gaming > Game Vibes_ seçeneğini seçin ve git adresini yapıştırın veya `omarchy games vibes install <git-repo-url>` komutunu çalıştırın. _Remove > Gaming_ birini tekrar kaldırır ve _Update > Game Vibes Games_ yeni sürümleri getirir. Oyunlar Omarchy ile gelen three.js kopyasını kullanır, bu nedenle bağlantı olmadan oynanırlar.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc), kayan bir pencerede açılan, Omarchy'nin kendi son derece basit hesap makinesidir.

Omacalc'ı `Super + Shift + Q` ile başlatırsınız (veya klavyenizde varsa hesap makinesi tuşuyla).

## Signal

[Signal](https://signal.org/), E2E şifreli mesajlaşmanın öncüsüdür ve büyük teknoloji holdinglerinden biri aracılığıyla gitmeyi tercih etmeyen herkes için harika bir iletişim seçeneğidir.

Signal'i `Super + Shift + G` ile başlatırsınız. Temel kurulumun bir parçası değildir, bu nedenle bu tuşlara ilk bastığınızda Omarchy size onu kurmayı teklif edecektir (ayrıca Omarchy menüsünde _Install > Service_ altında da bulunur).

## Omaview

[Omaview](https://github.com/omacom/omaview), Omarchy'nin kendi son derece basit resim görüntüleyicisi ve medya oynatıcısıdır: fotoğraflarınız, videolarınız ve müziğiniz için tek bir pencere. Bir fotoğraf açın, ok tuşları klasörünün geri kalanı arasında adım adım gezinir, `N` ve `P` bunu herhangi bir şey için yapar ve `Ctrl + M` tüm klasörü bir ızgara olarak gösterir. HEIC, AVIF ve JPEG XL fotoğraflarını da gösterir ve uzun herhangi bir şeyde kaldığınız yerden devam eder.

Tam ekran için `F` tuşuna, bir resmi Omasnap'te düzenlemek veya bir videoyu Omacut'ta kırpmak için `E` tuşuna, bir resmi yazdırmak için `Ctrl + P` tuşuna ve bir dosyayı Trash'e taşımak için `Delete` tuşuna basın (`Ctrl + Z` onu geri getirir). Her kısayolu görmek için içinde `?` tuşuna basın.

Omaview'i uygulama başlatıcı (`Super + Space`) aracılığıyla _Media Viewer_ olarak başlatırsınız veya dosya yöneticisinde bir resme, videoya veya şarkıya çift tıklamanız yeterlidir.

## Omacut

[Omacut](https://github.com/omacom-io/omacut), Omarchy'nin kendi son derece basit video kırpıcısıdır. Tek ihtiyacınız bir klibin başını ve sonunu kesmek olduğunda, tam bir video düzenleyiciyi çalıştırmaktan iyidir.

Omacut'ı uygulama başlatıcı (`Super + Space`) aracılığıyla başlatırsınız.

## Monologue

[Monologue](https://github.com/omacom/monologue), Omarchy'nin kendi son derece basit webcam kaydedicisidir. Kameranızı ve mikrofonunuzu bir kez seçin, ardından kaydetmek için `Space` tuşuna basın ve aynı çekimi duraklatıp devam ettirmek için tekrar basın. Her zaman kameranızın en yüksek çözünürlüğünde kaydeder ve başlamadan önce seviyelerinizi kontrol edebilmeniz için canlı bir mikrofon ölçere sahiptir.

Çekimi durdurun, hemen yerleşik bir düzenleyicide açılır. Bir klibi bölmek için çift tıklayın, her parçayı kırpmak için tutamaçları sürükleyin ve istemediğiniz kısımları kaldırın. Ardından MP4 olarak kaydedin. Orijinal kaydınız siz onu atana kadar saklanır, böylece her zaman geri gelip farklı şekilde kesebilirsiniz.

Monologue'u uygulama başlatıcı (`Super + Space`) aracılığıyla başlatırsınız.
