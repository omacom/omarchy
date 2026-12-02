# Mac desteği

## Apple Silicon için Omarchy

Apple Silicon için Omarchy, resmi bir Omacom çözümüdür ve ilk olarak Omarchy 4.5 ile yayımlanmıştır. macOS'in yanına kurulur ve Mac'iniz başladığında ikisi arasında seçim yaparsınız.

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

M4 ve daha yeni Mac'ler henüz desteklenmiyor. M4 desteği edge kanalında test ediliyor ve sırada o var. Kurulum aracı, herhangi bir değişiklik yapmadan önce Mac'inizi kontrol eder.

M4 ve daha yenileri de dahil olmak üzere herhangi bir Apple Silicon Mac'te, Omarchy'yi bir sanal makinede [Try Omarchy](https://github.com/omacom/try-omarchy) ile çalıştırabilirsiniz.

### Gerekenler

- macOS 15 Sequoia veya daha yenisi ve bir yönetici hesabı
- Omarchy için boş disk alanı. Kurulum aracı bir boyut önerir ve değiştirmenize izin verir.
- Mac'inizin bir yedeği, güç ve bir internet bağlantısı. Kurulum birkaç gigabayt indirir.

### Kurulum

Kurulumu macOS'ten yaparsınız. Omarchy Installer'ı [Homebrew](https://brew.sh) ile kurun:

```sh
brew install omacom/mac/omarchy
```

Veya Omarchy Installer'ı [omarchy.org](https://omarchy.org/#install) adresinden indirin ve açın.

Kurulum aracı Mac'inizi kontrol eder, size planı gösterir ve macOS bölümünü küçülterek Omarchy için yer açar. macOS diskte kalır ve USB sürücü gerekmez. İlk aşama tamamlandığında, kurulumu macOS Recovery içinde bitirmeniz için size adım adım yol gösterir: kapatın, "Loading startup options" görünene kadar güç düğmesini basılı tutun, Omarchy'yi seçin ve adımları izleyin.

İlk açılışta Omarchy, diskini şifreleyen bir parola ister. Kurtarma anahtarı yoktur: parolayı unutursanız Omarchy dosyalarınız kurtarılamaz.

Daha sonra Omarchy ile macOS arasında geçiş yapmak için kapatın, ardından başlangıç seçenekleri görünene kadar güç düğmesini basılı tutun ve birini seçin.

### Omarchy Mac'ten geliyorsanız

Omarchy Mac artık Apple Silicon için Omarchy'nin bir parçası ve onu çalıştıran her Mac destekleniyor. Şu anki kurulumunuz çalışmaya devam eder ve sistem paketleri hâlâ güncellenir, ancak artık Omarchy güncellemesi almaz. Bir son tarih yoktur ve yerinde yükseltme yoktur: yedeklersiniz, eski kurulumu kaldırırsınız, sıfırdan kurarsınız ve geri yüklersiniz. 2 ile 5 arasındaki adımlar macOS'te gerçekleşir, bu yüzden yeniden başlatmadan önce bu sayfayı telefonunuzda açın.

1. **Omarchy içinden, Mac'in dışına yedekleyin.** Eski kurulumu kaldırmak onu siler ve macOS, Omarchy diskini okuyamaz. Ana klasörünüzü, SSH ve GPG anahtarları, tarayıcı profilleri ve push'lanmamış çalışmalarınız dahil olmak üzere harici bir sürücüye veya başka bir bilgisayara kopyalayın. Paket listenizi `pacman -Qqe > ~/packages.txt` ile kaydedin. macOS'i de yedekleyin, çünkü kaldırma ve kurulum işlemlerinin ikisi de onun diskini yeniden boyutlandırır.
2. **Mac'inizi macOS'te başlatın.** Kapatın, başlangıç seçenekleri görünene kadar güç düğmesini basılı tutun ve macOS'i seçin.
3. [Kurulum](#installing) bölümünde gösterildiği gibi **Omarchy Installer'ı kurun**.
4. **Eski kurulumu kaldırın.** Omarchy Installer'ı açın ve Installation > Remove Omarchy seçeneğini seçin. Neyi sileceğini gösterir ve alanı macOS'e geri verir. Kurulumunuzu tanımazsa, diski değiştirmeden durur. Bölümleri elle silmek yerine, macOS'i silebileceği için [Discord](https://discord.gg/tXFUdasqhY) üzerinden yardım isteyin.
5. **Apple Silicon için Omarchy'yi** kurulum aracıyla kurun.
6. **Dosyalarınızı geri yükleyin.** Tüm `~/.config` klasörünü yeni varsayılanların üzerine kopyalamak yerine ayarlarınızı parça parça geri getirin, çünkü eski ayarlar yenilerini geçersiz kılabilir.

### Bilmekte fayda var

- M1 ve M2 MacBook'larda, kapağı açarak veya güç düğmesine basarak uykudan uyandırın.
- Sorular veya sorunlar: [Discord](https://discord.gg/tXFUdasqhY) sunucumuzda sorun.

[Kurulum aracının README'si](https://github.com/omacom/omarchy-mac-installer#readme) yayımlama kanallarını, kurulum aracını güncellemeyi ve Omarchy'yi kaldırmayı kapsar.

## Intel Mac'ler

Basit bir testte, 2019 MacBook Pro'da yalnızca Omarchy kurarak %36 performans artışı elde edebildik.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Omarchy'yi Mac'e kurma

Omarchy şu anda kurulu **tek** işletim sistemi olmayı destekliyor. Kurulum sırasında sürücü silinecek ve MacOS artık başlatılamayacak.

Dilerseniz daha sonra Internet Recovery ile yine de geri yükleyebilirsiniz.

Bu bölüm için, [Başlangıç](02-getting-started.md) bölümünü zaten incelediğinizi ve USB sürücünüzün hazır olduğunu varsayacağız. İncelemediyseniz şimdi yapın.

#### Secure Boot'u devre dışı bırakma

Başlatılabilir USB'yi ve işletim sistemini başlatabilmek için Apple'ın Secure Boot'unu devre dışı bırakmak gerekir. Devre dışı bırakmak için şunları yapın:

1. Mac'inizi kapatın
2. Mac'inizi açın ve yükleme ekranının göründüğünü görene kadar _hemen_ Command-R tuşlarını basılı tutun
3. Kullanıcınızı seçin ve istenirse parolanızı girin
4. Kurtarma ekranına geldiğinizde, menü çubuğundan **Utilities > Startup Security Utility** seçeneğini seçin
5. Kimlik doğrulaması istendiğinde parolanızı girin
6. Secure Boot seçeneklerinden "No Security" seçeneğini seçin
7. External Boot seçeneklerinden "Allow booting from external or removable media" seçeneğini seçin

#### Kurulumu başlatma

1. USB sürücüyü takın
2. Mac'inizi yeniden başlatın ve başlatma aygıtlarının olduğu bir ekran görene kadar _hemen_ Option tuşunu basılı tutun
3. Turuncu EFI Boot aygıtını seçin
4. [Normal kurulumla](02-getting-started.md) devam edin

Kurulum aracı Mac donanımını algılar ve gerekli düzeltmeleri otomatik olarak uygular: Broadcom Wi-Fi sürücüleri ve firmware'i, Broadcom 1570'e sahip makinelerdeki FaceTime HD kamera sürücüsü (kurulum aracı çevrimdışı çalıştığı için firmware'i, Mac çevrimiçi olduğunda Apple'dan indirilir), ihtiyaç duyan MacBook modellerindeki SPI klavye sürücüsü ve aynı modeller için bir NVMe askıya alma düzeltmesi.

### Bilinen sınırlamalar

Bu zorluklar üzerinde topluluk üyeleri sürekli çalışıyor; bu nedenle bunlar sizin için sorun oluşturuyorsa [Discord](https://discord.gg/tXFUdasqhY) sunucumuzdaki #omarchy-on-other kanalına katılın ve güncel çözüm yöntemleri olup olmadığına bakın.

#### FaceTime HD Kamera

Mac hazırda bekletme durumuna geçtiğinde kamera sürücüsü yüklüyse makineyi kilitler, bu yüzden sürücü önce kaldırılır. Bir uygulama kamerayı açık tutarken kaldırılamaz, bu yüzden hazırda bekletme, uygulamanın adını belirten bir bildirimle iptal edilir: uygulamayı kapatın ve yeniden hazırda bekletin. Buna, kritik pil durumunda otomatik olarak hazırda bekletme ve askıya aldıktan sonra hazırda bekletme de dahildir; ikincisi, askıya alınmadan önce reddedilir. Sıradan askıya alma, kamera açıkken sürücünün kendisi tarafından bildirim olmadan reddedilir.

Kameranın firmware'i Apple'dan indirilir, bu yüzden kamera yalnızca Mac çevrimiçi olduktan sonra çalışır. İndirme açılışta başlar ve sorun ağdan kaynaklanıyorsa her 15 dakikada bir yeniden denenir; Apple'ın dosyası değişmişse durur ve bir Omarchy güncellemesini bekler. Kamera görünmezse, `journalctl -u facetimehd-firmware-fetcher` nedenini söyler, `sudo systemctl restart facetimehd-firmware-fetcher` yeniden dener ve indirme tamamlandığı hâlde kamera hâlâ orada değilse yeniden başlatmak sürücüyü yükler.

#### T1 çipli cihazlar

Apple T1 çipi 2016'nın sonlarında tanıtıldı ve yalnızca Touch Bar'lı birinci nesil MacBook Pro modellerinde kullanıldı.
- MacBook Pro 13 inç (2016, iki Thunderbolt 3 bağlantı noktası) – Model: A1706
- MacBook Pro 13 inç (2016, dört Thunderbolt 3 bağlantı noktası) – Model: A1708
- MacBook Pro 15 inç (2016) – Model: A1707

#### Bilinen sorunlar

- Touch Bar çalışmıyor
- Ses çalışmıyor

#### T2 çipli cihazlar

Apple T2 Security Chip 2017'de tanıtıldı. T2 çipi, 2020'den itibaren Apple silicon'a (M serisi çipler) geçişle birlikte sonlandırıldı.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13 inç (2018, dört Thunderbolt 3 bağlantı noktası) – Model: A1989
- MacBook Pro 15 inç (2018) – Model: A1990
- MacBook Air (Retina, 13 inç, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13 inç (2019, iki Thunderbolt 3 bağlantı noktası) – Model: A2159
- MacBook Pro 13 inç (2019, dört Thunderbolt 3 bağlantı noktası) – Model: A2178
- MacBook Pro 15 inç (2019) – Model: A1990
- iMac (Retina 5K, 27 inç, 2020) – Model: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13 inç (2020, iki Thunderbolt 3 bağlantı noktası) – Model: A2265
- MacBook Pro 15 inç (2020) – Model: A1990

Bu modellerde kurulum aracı, yamalı `linux-t2` çekirdeğini, T2 ses yapılandırmasını, Apple'ın Broadcom Wi-Fi/Bluetooth firmware'ini ve `t2fanrd` üzerinden fan kontrolünü otomatik olarak kurar. Touch Bar, çekirdeğin yerleşik Boot Camp tarzı desteğiyle çalışır.

#### iMac Retina 5K (2017)

2017 27 inç iMac'te T2 çipi yoktur, bu yüzden kurulum aracı onu diğer Intel Mac'ler gibi kurar.

- iMac (Retina 5K, 27 inç, 2017) – Model: A1419

#### Bilinen sorunlar

- Ekran doğal 5120×2880 çözünürlüğünde çalışmıyor: panel iki döşemeden oluşuyor ve stok sürücü yalnızca birini aydınlatıyor
- Ses çalışmıyor
- Parlaklık denetiminin etkisi yok
- Uyku makineyi kilitliyor; yalnızca gücü kapatıp açmak onu kurtarıyor

Bu model için bir topluluk yamalayıcısı ekranı, sesi ve parlaklığı düzeltir: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
