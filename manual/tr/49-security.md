# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek İş_ yapmak için _Gerçek Dünya_'da kullanabileceğiniz, bir dizüstü bilgisayarı kaybetmenin güvenlik acil durumuna dönüşemeyeceği bir işletim sistemi olarak tasarlandı. Kutudan çıktığı haliyle, sizin kurmanız gereken hiçbir şey olmadan:

- **Güncel Omarchy ISO'su sisteminizi ve dosyalarınızı şifreler.** Standart Linux disk şifrelemesi olan LUKS'u kullanır. Bilgisayarınız kaybolur veya çalınırsa disk parolanız dosyalarınızı korur. Eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açık.** Bir ev ağının ihtiyaç duyduğu az şey dışında gelen tüm trafik engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızla ulaşır.** Omarchy'nin üzerine inşa edildiği dağıtım olan Arch, sürekli güncellenen bir dağıtımdır, bu yüzden herhangi bir güvenlik açığına yönelik bir düzeltme paketlenir paketlenmez kullanılabilir olur. `omarchy update` çalıştırın ve düzeltmeye sahip olun.
- **Yazılımınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımınızın nereden geldiği](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebileceklerinizle ilgili: parolalarınız, makinenin bunları ne zaman soracağı, bir makineyi nasıl devredeceğiniz ve Secure Boot. Parmak izi ve FIDO2 ile oturum açma için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parola vardır: biri açılışta sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum ikisini aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Güncelle > Parola_ ikisini birlikte değiştirir, böylece aynı kalırlar. Önce geçerli sürücü parolasını, sonra yenisini sorar, sürücününkini değiştirir ve ardından oturum açma parolanızı ona uyacak şekilde ayarlar.

- Sürücü şifrelemesi olmayan bir makinede yalnızca oturum açma parolanızı değiştirir.
- Bir değişiklik yarıda kesilirse _Güncelle > Parola_ öğesini tekrar çalıştırın. O anda sürücünün kilidini açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı ona ayarlar.
- Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy drive password` çalıştırın.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz; en sık olarak da bir yapay zekâ aracısı sizin için uzun bir sistem işini yaparken. _Kurulum > Güvenlik > Parolasız Sudo_, erişime ne kadar süre izin verileceğini sorar: **15 dakika**, **1 Saat**, **1 Gün** veya **Kalıcı Olarak**. Erişim etkinken üst çubuktaki diğer göstergelerin yanında kırmızı bir uyarı simgesi görünür. Erişimi kapatmak için ona tıklayın veya komutu tekrar çalıştırın. `omarchy sudo passwordless 30` ile kendi dakika sayınızı da (1 ile 1440 arasında) verebilir ya da `omarchy sudo passwordless permanent` kullanabilirsiniz.

Süreli erişimin süresi otomatik olarak dolar; buna, son tarihi aşan bir askıya alma durumundan devam edildikten hemen sonrası da dahildir. Bilgisayarı yeniden başlatmak erişimi erken bitirir. Kalıcı erişim yeniden başlatmalardan sonra da sürer ve siz devre dışı bırakana kadar etkin kalır.

Bir Omarchy güncellemesi süreli erişimi erken bitirebilir. Komut bir yetkilendirme veya temizleme hatası bildirirse tekrar denemeden önce bunu çözün: bir hata, parolasız erişimin kapalı olduğu anlamına gelmez.

Bu konuda gözünüz açık olsun: açıkken, kullanıcınız olarak çalışan her şey, sorulmadan root olarak her şeyi yapabilir. Bütün mesele de bu, bütün risk de bu.

## Parolasız oturum açma

Bazı makinelerin, disk parolasını yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir aracıya teslim ettiğiniz bir makine. _Kurulum > Güvenlik > Parolasız Oturum Açma_, diskin kilidini açan bir anahtarı önyükleme görüntüsüne yerleştirir, böylece makine **Sonraki açılış**, **Sonraki 3 açılış** veya **Her Zaman** için doğrudan masaüstünüze açılır. Uykudan uyandığında da parolanızı sormayı bırakır. Kapatmak için tekrar çalıştırın; bu, anahtarı diskten kaldırır.

Açıkken, şifreleme makineyi onu alan birine karşı artık korumaz: anahtar makineyle birlikte gider. Yalnızca ihtiyacınız olduğu sürece açık bırakın. (Bu tür makinelerin el değmeden kurulumları için bkz. [gözetimsiz kurulumlar](06-unattended-installs.md).)

## SSH aracısı

SSH anahtarınızın bir parolası varsa, her `ssh` veya `git push` yaptığınızda size sorulur. Bir SSH aracısı kilidi açılmış anahtarı sizin için tutar, böylece parolayı bir kez yazarsınız. Omarchy kutudan çıktığı haliyle bir aracı çalıştırmaz, ama açmak tek adımdır:

1. Omarchy menüsünde _Kurulum > Güvenlik > SSH Aracısı_ öğesini seçin.
2. Oturumu kapatıp tekrar açın, böylece her uygulama bundan haberdar olur.

Parolası olan bir anahtarı ilk kullandığınızda, bir iletişim kutusu parolayı sorar ve tekrar sorulmaması için anahtarlığınızda hatırlama seçeneği sunar.

Kapatmak için _Kaldır > Hizmetler > SSH Aracısı_ öğesini seçin ve oturumu kapatıp tekrar açın.

SSH anahtarlarınız için 1Password kullanıyorsanız buna ihtiyacınız yok. 1Password'ün kendi aracısı vardır.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilen gelen bağlantı | Neden |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) ile dosya paylaşımı |
| Multicast DNS (port 5353) | Yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlar. Bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP keşfi | Yönlendiricinizden adres alma da dahil olmak üzere UFW'nin standart izinleri |
| Docker kapsayıcılarından gelen DNS sorguları | Yalnızca Docker köprü adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalıdır**; _Kurulum > Güvenlik > SSHD_ üzerinden açana kadar. Bu, SSH anahtarınızı yetkilendirir, parola ile oturum açmayı kapatır ve ancak ondan sonra port 22'yi açar (kaba kuvvete karşı hız sınırlamalı).
- **Docker portları dünyaya yanlışlıkla açamaz.** Omarchy, kapsayıcılarınızın dışarıya açılmasını engellemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımınızın nereden geldiği

Varsayılan olarak Omarchy yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerinde Arch Linux ARM'ın) paketlere ve kendi Omarchy Package Repository'sine güvenir. AUR'dan yazılım kurabilirsiniz, ama temel kurulum bunu yapmaz. Üçüncü taraf tarayıcılar gibi yalnızca birkaç isteğe bağlı kurulum AUR'dan çeker.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch yansısı) Cloudflare'in CDN'inde, onun DDoS koruması arkasında barındırılır, bu da onu kullanılabilir tutar. Her şey imzalıdır, bkz. [imzalama anahtarları](#signing-keys).

## Zaten kullandığınız bir makineyi devretme

Makinenizi bir başkasına veriyorsanız yeniden kurmanız gerekmez. Omarchy menüsünde _Kaldır > Fabrika Sıfırlaması_ öğesini çalıştırın, onaylamak için `reset` yazın, istenirse sürücü şifreleme parolanızı girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, host anahtarları ve her şey. Geri açılan şey, ilk açılıştaki kurulum sihirbazıdır; yeni sahibinin kendi adını ve sürücü şifreliyse onun da kilidini açan bir parolayı girmesi için hazırdır.

Önce bilinmesi gereken üç şey:

- Kurulum programının aldığı temel [anlık görüntü](48-system-snapshots.md) geri yüklenerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir.
- Fabrika sıfırlaması güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler, şifreli bir sürücüde ise orada olanı yeniden şifrelemeden parolayı değiştirir. Veriler hassassa, yeniden kurup makineyi devretmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın.
- Secure Boot'u açtıysanız, sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınmış bir makine özgün önyükleyicisine geri döner, bu yüzden sonraki sahibi Secure Boot'u baştan kurar.

## İmzalama Anahtarları

Her Omarchy ISO'su ve paketi imzalıdır, böylece indirdiğiniz şeyin Omarchy'nin yayımladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy depo paketleri için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` şeklindedir ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve gelecekteki herhangi bir anahtar değişikliğinin makinenize ulaşma yoludur.

Herhangi bir ISO sürümünün imzasını URL'sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Çin sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar; örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın önyükleyiciyi (Omarchy'yi başlatan küçük program) ve çekirdeği başlatmadan önce imzalı olduklarını kontrol etmesini sağlar, böylece kurcalanmış hiçbir şey açılışta yüklenemez. Günlük kullanım için buna ihtiyacınız yok, ama [Fortnite](23-gaming.md#fortnite) gibi bazı oyunlar bunu gerektirir.

Çoğu Intel ve AMD PC'de çalışır. ARM makinelerde (RTX Spark dizüstü bilgisayarlar, DGX Spark, Snapdragon dizüstü bilgisayarlar, Raspberry Pi), Mac'lerde, Steam Deck'te veya HP ZBook Ultra G3a 16'da kullanılamaz. ZBook'un Secure Boot ile çakışan bir uyku geçici çözümüne ihtiyacı vardır.

Kurmanın en kolay yolu Omarchy menüsündeki (`Super + Space`) _Kurulum > Güvenlik > Secure Boot_ öğesidir; bu, aşağıdaki her şeyde size yol gösterir ve her yeniden başlatmadan sonra tekrar açılır. O menü öğesi orada değilse, Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar aynı şeyin elle yapılışıdır.

Birkaç adım UEFI ayarlarınızda, eskiden BIOS denen donanım yazılımı kurulum ekranında gerçekleşir. `systemctl reboot --firmware-setup` doğrudan ona yeniden başlatır.

### Başlamadan önce

Nelerden vazgeçtiğinizi bilin:

- Secure Boot açıkken hazırda bekletme çalışmaz.
- Bazı eski anlık görüntüler geri yüklenemez.

Ardından bunlardan her birini kontrol edin:

- **BitLocker'lı Windows mu?** UEFI ayarlarınızda herhangi bir şey değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- **Güncel mi?** `omarchy update` çalıştırın ve isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarınızda, bilgisayarınızdaki güvenlik çipi olan **TPM 2.0**'yi (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve cihazların bellekte neye erişebileceğini sınırlayan **IOMMU**'yu (Intel VT-d veya AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI ayarlarınız buna izin vermelidir. Birçok Razer Blade gibi bazı dizüstü bilgisayarlar izin vermez ve şimdilik Secure Boot'u kullanamaz.
- **Hangi önyükleyici?** `omarchy boot backend` çalıştırın. `limine` diyorsa, aşağıdaki adımlar yerine menüyü kullanmanız gerekir, çünkü önce bilgisayarınızı Secure Boot'un ihtiyaç duyduğu önyükleyici olan systemd-boot'a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Taşıma eski anlık görüntülerinizi siler ve Windows önyükleme menüsünden düşebilir, bu yüzden başlamadan önce bilgisayarınızın kendi önyükleme menüsünün Windows'u başlatabildiğinden emin olun.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmıyorsa hazırsınız. Bir sorun bildirirse düzeltin (bkz. [Sorun Giderme](#troubleshooting)) ve kontrolü tekrar çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız 3. adıma geçin. Başka özel Secure Boot anahtarlarına güveniyorsanız burada durun ve o anahtarları yöneten kişiyle kontrol edin. Onları temizlemek başka bir işletim sisteminin açılmasını engelleyebilir. Aksi takdirde, `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizleyin, sonra kaydedip çıkın.

3. Omarchy'ye geri dönünce Secure Boot'u açın ve yeniden başlatın:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendiliğinden açar. Sizinki açmazsa UEFI ayarlarınızda açın. ASUS kartlarda ayrıca **OS Type** ayarını **Windows UEFI Mode** olarak ayarlayın.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız Windows'a önyükleme yapın ve [tekrar açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seçin. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults** seçeneklerini seçmeyin. Menü adları modeller arasında değişir, bu yüzden bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** seçeneğini etkinleştirin, sonra **Delete All Keys**. Custom Mode'u açık bırakın. Masaüstünde ekran kartı varsa sonrasında başlangıçta ekran siyah kalırsa monitörü bunun yerine anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ayarını **Custom** olarak ayarlayın, sonra _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ayarını **Custom** olarak ayarlayın, **Provision Factory Default Keys** seçeneğini kapatın, sonra _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ayarını **Custom** olarak ayarlayın, sonra _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ayarını **Custom** olarak ayarlayın, sonra _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, sonra yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** seçeneğini açık bırakın. |

### Windows ve BitLocker

BitLocker, Windows'un disk şifrelemesidir ve önyükleme kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu yüzden Windows'u BitLocker ile de kullanıyorsanız Secure Boot'u kurarken askıya alın. (Burada askıya almak yeterlidir. Omarchy'yi Windows'un yanına kurmak farklıdır: bunun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yere kaydedin. Ardından, herhangi bir UEFI ayarını değiştirmeden önce Windows'ta yönetici olarak bir terminal açın ve çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı tekrar açmaya hazır olduğunuzda Windows'u bilgisayarınızın kendi önyükleme menüsünden başlatın ve bunu bir yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve **Secure Boot** ayarını **Disabled** olarak ayarlayın.
3. Omarchy'ye geri dönünce şunu çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız Windows'a önyükleme yapın ve [tekrar açın](#windows-and-bitlocker).

### Sorun Giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | DKMS modülleri bilgisayarınızın kendisinin derlediği sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya Omarchy'nin imzalı sürümüyle değiştirin; örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open`. Xbox kontrol cihazları için `omarchy install gaming xbox-controllers` çalıştırın. İmzalı sürücüler, `linux-omarchy`'nin tek çekirdeğiniz olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0**'yi (Intel PTT veya AMD fTPM) açın. Bir PCR bankası ayarı varsa **SHA-256** seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi** açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` çalıştırın ve yeniden başlatın. |
| Kaydetme sırasında bir `immutable` anahtar hatası | Donanım yazılımınız yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kuruyorsanız **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullanın. |
| Yeniden başlatmadan sonra `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot**'u açın. ASUS kartlarda ayrıca **OS Type** ayarını **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç Omarchy'nin önyükleme dosyalarını yeniden imzaladı. `sudo omarchy boot secure status` çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` kullanın. Hata çekirdeği adlandırıyorsa `sudo pacman -S linux-omarchy` ile yeniden kurun. Hata yükleyiciyi adlandırıyorsa `sudo pacman -S systemd-boot-omarchy-signed` çalıştırın. Ardından `sudo omarchy boot rebuild` çalıştırın. Omarchy'nin dosyalarında `sbctl sign` kullanmayın. |
| Fabrika sıfırlaması veya anlık görüntü geri yüklemesi çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |
