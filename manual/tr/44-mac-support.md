# Mac desteği

## Apple Silicon için Omarchy

Apple Silicon için Omarchy, resmi bir Omacom çözümüdür ve ilk olarak Omarchy 4.5 ile yayınlanmıştır. macOS'in yanına kurulur ve Mac'iniz başlatıldığında ikisi arasında seçim yaparsınız.

Omarchy Mac hakkında bir bildirim mi aldınız? [Omarchy Mac'ten geliyorsanız](#coming-from-omarchy-mac) bölümüne gidin.

Şu Mac'lerde çalışır:

| Mac | Çipler |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 ve daha yeni Mac'ler henüz desteklenmiyor. M4 desteği edge kanalında test ediliyor ve sırada o geliyor. Yükleyici, herhangi bir değişiklik yapmadan önce Mac'inizi kontrol eder.

M4 ve daha yenileri dahil herhangi bir Apple Silicon Mac'te, Omarchy'yi [Try Omarchy](https://github.com/omacom/try-omarchy) ile bir sanal makinede çalıştırabilirsiniz.

### Gerekenler

- macOS 15 Sequoia veya sonrası ve bir yönetici hesabı
- Omarchy için boş disk alanı. Yükleyici bir boyut önerir ve değiştirmenize izin verir.
- Mac'inizin bir yedeği, güç bağlantısı ve bir internet bağlantısı. Kurulum birkaç gigabayt indirir.

### Kurulum

Kurulumu macOS'ten yaparsınız. Omarchy Installer'ı [Homebrew](https://brew.sh) ile kurun:

```sh
brew install omacom/mac/omarchy
```

Veya Omarchy Installer'ı [omarchy.org](https://omarchy.org/#install) adresinden indirin ve açın.

Yükleyici Mac'inizi kontrol eder, size planı gösterir ve macOS bölümünü küçülterek Omarchy için yer açar. macOS diskte kalır ve USB sürücü gerekmez. İlk aşama tamamlandığında, kurulumu macOS Recovery içinde bitirmeniz için size yol gösterir: kapatın, "Loading startup options" görünene kadar güç düğmesini basılı tutun, Omarchy'yi seçin ve adımları izleyin.

İlk açılışta Omarchy, diskini şifreleyen bir parola ister. Kurtarma anahtarı yoktur: parolayı unutursanız Omarchy dosyalarınız kurtarılamaz.

Daha sonra Omarchy ile macOS arasında geçiş yapmak için kapatın, ardından başlangıç seçenekleri görünene kadar güç düğmesini basılı tutun ve birini seçin.

### Omarchy Mac'ten geliyorsanız

Omarchy Mac artık Apple Silicon için Omarchy'nin bir parçasıdır ve onu çalıştıran her Mac desteklenmektedir. Mevcut kurulumunuz çalışmaya devam eder ve sistem paketleri hâlâ güncellenir, ancak artık Omarchy güncellemeleri almaz. Bir son tarih yoktur ve yerinde yükseltme yoktur: yedeklersiniz, eski kurulumu kaldırırsınız, sıfırdan kurarsınız ve geri yüklersiniz. 2 ile 5 arasındaki adımlar macOS'te gerçekleşir, bu yüzden yeniden başlatmadan önce bu sayfayı telefonunuzda açın.

1. **Omarchy'den, Mac'in dışına yedekleyin.** Eski kurulumu kaldırmak onu siler ve macOS, Omarchy diskini okuyamaz. Ana klasörünüzü harici bir sürücüye veya başka bir bilgisayara kopyalayın; SSH ve GPG anahtarları, tarayıcı profilleri ve gönderilmemiş çalışmalar dahil. Paket listenizi `pacman -Qqe > ~/packages.txt` ile kaydedin. macOS'i de yedekleyin, çünkü kaldırma ve kurulum işlemlerinin ikisi de onun diskini yeniden boyutlandırır.
2. **Mac'inizi macOS'te başlatın.** Kapatın, başlangıç seçenekleri görünene kadar güç düğmesini basılı tutun ve macOS'i seçin.
3. **Omarchy Installer'ı kurun**; [Kurulum](#installing) bölümünde gösterildiği gibi.
4. **Eski kurulumu kaldırın.** Omarchy Installer'ı açın ve Installation > Remove Omarchy seçeneğini seçin. Neyi sileceğini gösterir ve alanı macOS'e geri verir. Kurulumunuzu tanımazsa, diskte değişiklik yapmadan durur. Bölümleri elle silmek yerine [Discord](https://discord.gg/tXFUdasqhY) üzerinden yardım isteyin; elle silmek macOS'i silebilir.
5. **Apple Silicon için Omarchy'yi** yükleyiciyle kurun.
6. **Dosyalarınızı geri yükleyin.** Tüm `~/.config` klasörünü yeni varsayılanların üzerine kopyalamak yerine ayarlarınızı parça parça geri getirin, çünkü eski ayarlar yenilerini geçersiz kılabilir.

### Bilmekte fayda var

- M1 ve M2 MacBook'larda, kapağı açarak veya güç düğmesine basarak uykudan uyandırın.
- Apple Silicon için Omarchy, diğer her Omarchy makinesi gibi bir stable kanalına sahiptir. Omarchy menüsünde _Update > Channel_ altından geçiş yapın.
- Sorular veya sorunlar: [Discord](https://discord.gg/tXFUdasqhY) üzerinden bize sorun.

[Yükleyicinin README](https://github.com/omacom/omarchy-mac-installer#readme) dosyası yayın kanallarını, yükleyiciyi güncellemeyi ve Omarchy'yi kaldırmayı kapsar.

## Intel Mac'ler

Basit bir testte, 2019 MacBook Pro'da yalnızca Omarchy kurarak %36 performans kazancı elde edebildik.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Mac'e Omarchy Kurulumu

Omarchy şu anda kurulu **tek** işletim sistemi olmayı destekliyor. Kurulum sırasında sürücü silinecek ve MacOS artık önyüklenemeyecek.

İsterseniz daha sonra Internet Recovery aracılığıyla yine de geri yükleyebilirsiniz.

Bu bölüm için, [Başlarken](02-getting-started.md) bölümünü zaten incelediğinizi ve USB sürücünüzün hazır olduğunu varsayacağız. İncelemediyseniz hemen şimdi yapın.

#### Secure Boot'u Devre Dışı Bırakma

Önyüklenebilir USB'yi ve işletim sistemini önyükleyebilmek için Apple'ın Secure Boot'unu devre dışı bırakmak gerekir. Devre dışı bırakmak için şunları yapın:

1. Mac'inizi kapatın
2. Açın ve yükleme ekranı görünene kadar _hemen_ Command-R'yi basılı tutun
3. Kullanıcınızı seçin ve istenirse parolanızı girin
4. Kurtarma ekranına geldiğinizde, menü çubuğundan **Utilities > Startup Security Utility** seçeneğini seçin
5. Kimlik doğrulaması istendiğinde parolanızı girin
6. Secure Boot seçeneklerinden "No Security" seçeneğini seçin
7. External Boot seçeneklerinden "Allow booting from external or removable media" seçeneğini seçin

#### Kurulumu Başlatma

1. USB sürücüyü takın
2. Mac'inizi yeniden başlatın ve önyükleme aygıtlarının olduğu bir ekran görene kadar _hemen_ Option'ı basılı tutun
3. Turuncu EFI Boot aygıtını seçin
4. [Normal şekilde kurulum](02-getting-started.md) ile devam edin

Yükleyici Mac donanımını algılar ve gereken düzeltmeleri otomatik olarak uygular: Broadcom Wi-Fi sürücüleri ve ürün yazılımı, Broadcom 1570 bulunan makinelerde FaceTime HD kamera sürücüsü (yükleyici çevrimdışı çalıştığı için ürün yazılımı, Mac çevrimiçi olduktan sonra Apple'dan indirilir), ihtiyaç duyan MacBook modellerindeki SPI klavye sürücüsü ve aynı modeller için bir NVMe askıya alma düzeltmesi.

### Bilinen Sınırlamalar

Topluluk üyeleri bu zorluklara sürekli çözüm arıyor; bu yüzden bunlar sizin için sorun oluyorsa, [Discord](https://discord.gg/tXFUdasqhY) üzerindeki #omarchy-on-other kanalına katılın ve bunları çözmek için güncel yöntemler olup olmadığına bakın.

#### FaceTime HD Kamera

Kamera sürücüsü, Mac hazırda bekletmeye geçtiğinde sürücü yüklüyse makineyi kilitler, bu yüzden önce kaldırılır. Bir uygulama kamerayı açık tutarken kaldırılamaz, bu yüzden hazırda bekletme, uygulamanın adını belirten bir bildirimle iptal edilir: uygulamayı kapatın ve tekrar hazırda bekletmeyi deneyin. Buna kritik pil seviyesinde otomatik olarak hazırda bekletme de dahildir ve suspend-then-hibernate, askıya almadan önce reddedilir. Normal askıya alma, kamera açıkken sürücünün kendisi tarafından bildirim olmadan reddedilir.

Kameranın ürün yazılımı Apple'dan indirilir, bu yüzden kamera yalnızca Mac çevrimiçi olduktan sonra çalışır. İndirme açılışta başlar ve sorun ağ olduğu sürece her 15 dakikada bir yeniden denenir; Apple'ın dosyası değişmişse durur ve bir Omarchy güncellemesini bekler. Kamera görünmezse `journalctl -u facetimehd-firmware-fetcher` nedenini söyler, `sudo systemctl restart facetimehd-firmware-fetcher` yeniden dener ve indirme bitmiş ama kamera hâlâ orada değilse yeniden başlatmak sürücüyü yükler.

#### T1 Çipli Aygıtlar

Apple T1 çipi 2016'nın sonlarında tanıtıldı ve yalnızca Touch Bar'lı birinci nesil MacBook Pro modellerinde kullanıldı.
- MacBook Pro 13 inç (2016, iki Thunderbolt 3 bağlantı noktası) – Model: A1706
- MacBook Pro 13 inç (2016, dört Thunderbolt 3 bağlantı noktası) – Model: A1708
- MacBook Pro 15 inç (2016) – Model: A1707

#### Bilinen Sorunlar

- Touch Bar çalışmıyor
- Ses çalışmıyor

#### T2 Çipli Aygıtlar

Apple T2 Security Chip 2017'de tanıtıldı. T2 çipi, 2020'den itibaren Apple silicon'a (M serisi çiplere) geçişle birlikte sonlandırıldı.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13 inç (2018, dört Thunderbolt 3 bağlantı noktası) – Model: A1989
- MacBook Pro 15 inç (2018) – Model: A1990
- MacBook Air (Retina, 13 inç, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13 inç (2019, iki Thunderbolt 3 bağlantı noktası) – Model: A2159
- MacBook Pro 13 inç (2019, dört Thunderbolt 3 bağlantı noktası) – Model: A2178
- MacBook Pro 15 inç (2019) – Model: A1990
- iMac (Retina 5K, 27 inç, 2020) – Model: A2115 (iMac20,1 ve iMac20,2)
- MacBook Pro 13 inç (2020, iki Thunderbolt 3 bağlantı noktası) – Model: A2265
- MacBook Pro 15 inç (2020) – Model: A1990

Bu modellerde yükleyici, yamalı `linux-t2` çekirdeğini, T2 ses yapılandırmasını, Apple'ın Broadcom Wi-Fi/Bluetooth ürün yazılımını ve `t2fanrd` aracılığıyla fan kontrolünü otomatik olarak kurar. Touch Bar, çekirdeğin yerleşik Boot Camp tarzı desteğiyle çalışır.

#### iMac Retina 5K (2017)

2017 27 inç iMac'te T2 çipi yoktur, bu yüzden yükleyici onu diğer Intel Mac'ler gibi kurar.

- iMac (Retina 5K, 27 inç, 2017) – Model: A1419

#### Bilinen Sorunlar

- Ekran kendi yerel 5120×2880 çözünürlüğünde çalışmıyor: panel iki karodan oluşuyor ve standart sürücü yalnızca birini aydınlatıyor
- Ses çalışmıyor
- Parlaklık kontrolünün hiçbir etkisi yok
- Uyku makineyi kilitliyor; yalnızca gücü kapatıp açmak onu kurtarıyor

Bu model için bir topluluk yaması ekranı, sesi ve parlaklığı düzeltiyor: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
