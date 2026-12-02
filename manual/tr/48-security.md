# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünya_'da _Gerçek İşler_ yapmak için kullanabileceğiniz bir işletim sistemi olacak şekilde tasarlandı. Dizüstü bilgisayarınızı kaybetmenin bir güvenlik acil durumuna yol açamayacağı bir sistem. İşte yaptıklarımız:

1. *Tam disk şifrelemesi her zaman açıktır*: Bu, verilerinizin fiziksel korumasını sağlamanın en önemli adımıdır. Bilgisayarınız kaybolur veya çalınırsa veriler, standart LUKS (Linux Unified Key Setup) kullanılarak tamamen şifrelenir.
2. *Güvenlik duvarı varsayılan olarak etkindir*: Gelen tüm trafik varsayılan olarak engellenir; birkaç istisna vardır: [LocalSend](https://localsend.org/) için 53317 numaralı bağlantı noktası; Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilen, Docker köprü adresindeki (172.17.0.1) bilgisayarın kendi çözümleyicisine yapılan DNS sorguları; ve ağınızdaki yazıcıların ve diğer cihazların birbirini bulmasını sağlayan ve ayrıca bilgisayarınızın adını orada duyuran çok noktaya yayın DNS'i (5353 numaralı bağlantı noktası). Bunların üzerine, güvenlik duvarı UFW'nin ping, yönlendiricinizden adres alma (DHCP) ve UPnP keşfi için standart izinlerini korur. SSH bile siz _Kurulum > Güvenlik > SSHD_ üzerinden açana kadar kapalıdır; bu işlem SSH anahtarınızı yetkilendirir, parola ile oturum açmayı kapatır ve ancak ondan sonra 22 numaralı bağlantı noktasını açar (kaba kuvvet saldırılarına karşı hız sınırlamalıdır). Kapsayıcılarınızın yanlışlıkla dünyaya açılmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanarak Docker erişimini bile kilitliyoruz.
3. *Arch her zaman en son güncellemelere sahiptir*: Omarchy'nin üzerine inşa edildiği temel dağıtım olan Arch, sürekli güncellenen bir dağıtımdır. Bu, herhangi bir pakette keşfedilen ve yamalanan herhangi bir güvenlik açığının `omarchy-update` kullanılarak kurulum için hızla kullanılabilir hale gelmesi anlamına gelir. Bu sayede her şeyin her zaman en son, en güvenli sürümlerini çalıştırırsınız.
4. *Omarchy kendi paketlerinin ve yansısının bakımını yapar*: Omarchy varsayılan olarak yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) paketlere ve kendi Omarchy Package Repository'sine dayanır. Yazılımı doğrudan AUR'dan kurabilirsiniz, ancak temel kurulum bunu yapmaz — yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'dan çeker.
5. *Cloudflare bizi DDoS'tan korur*: Omarchy dağıtım altyapısı — ISO'lar, Omarchy paketleri, Arch yansısı — Cloudflare'ın güçlü DDoS kalkanının arkasında korunur ve onların CDN'inde barındırılır. Bu, olağanüstü kullanılabilirlik sağlar.

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parolanız vardır: açılışta sürücünün kilidini açan ve oturum açmak ve `sudo` için kullandığınız. Kurulum bunları aynı yapar. Omarchy menüsündeki _Güncelle > Parola_ ikisini birden değiştirir, böylece aynı kalırlar: geçerli sürücü parolasını, ardından yeni parolayı sorar, sürücününkini değiştirir ve sonra oturum açma parolanızı ona uyacak şekilde ayarlar. Sürücü şifrelemesi olmadan yalnızca oturum açma parolanızı değiştirir. Bir değişiklik yarıda kesilirse _Güncelle > Parola_'yı yeniden çalıştırın: sürücünün kilidini şu anda açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı ona ayarlar. Başka bir şifreli sürücünün parolasını değiştirmek için terminalde `omarchy-drive-password` komutunu çalıştırın.

## Zaten kullandığınız bir makineyi devretme

Makinenizi bir başkasına devrediyorsanız yeniden kurmanız gerekmez. Omarchy menüsünde _Kaldır > Fabrika Ayarlarına Sıfırla_'yı çalıştırın, onaylamak için `reset` yazın, istenirse sürücü şifreleme parolanızı girin ve yeniden başlatın. Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler — ağ bağlantıları, ana bilgisayar anahtarları ve hepsi. Geri gelen şey, ilk açılıştaki kurulum sihirbazıdır; yeni sahibinin kendi adını ve bir parolayı girmesi için hazırdır, bu parola sürücü şifreliyse onun da kilidini açar.

Kurulumcunun aldığı temel anlık görüntüyü geri yükleyerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir. Ve şifreleme olmadan kurulan bir sürücüde, daha eski kurulumcuların izin verdiği gibi, sıfırlama güvenli bir silme değil silme işlemidir, bu yüzden veriler hassassa bunun yerine temiz bir kurulum yapın.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz, en sık da bir AI ajanı sizin için uzun bir sistem çalışması yaparken. _Kurulum > Güvenlik > Parolasız Sudo_ erişime ne kadar süre izin verileceğini sorar: **15 dakika**, **1 Saat**, **1 Gün** veya **Kalıcı olarak**. Erişim etkinken diğer menü çubuğu göstergelerinin yanında kırmızı bir uyarı simgesi görünür. Kapatmak için ona tıklayın veya komutu yeniden çalıştırın. Ayrıca `omarchy-sudo-passwordless 30` ile kendi dakika sayınızı (1 ile 1440 arasında) verebilir veya `omarchy-sudo-passwordless permanent` kullanabilirsiniz.

Süreli erişimin süresi, son tarihi geçen bir askıya alma işleminden devam edildikten hemen sonra da dahil olmak üzere otomatik olarak dolar. Bilgisayarı yeniden başlatmak bunu erken bitirir. Kalıcı erişim yeniden başlatmalardan sonra da korunur ve siz devre dışı bırakana kadar etkin kalır.

Omarchy'nin ayarlar paketini güncellemek veya kaldırmak, sona erme desteği değişmeden önce herhangi bir geçici izni sonlandırır. Komut bir yetkilendirme veya temizleme hatası bildirirse, başka bir izin etkinleştirmeye çalışmadan önce bunu çözün; bir hata parolasız erişimin etkin olmadığı anlamına gelmez.

Bu konuda gözünüz açık olsun: açıkken, kullanıcınız olarak çalışan her şey, sorulmadan root olarak her şeyi yapabilir. Bütün mesele bu, bütün risk de bu.

## Parolasız oturum açma

Bazı makinelerin disk parolasını yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir ajana devrettiğiniz bir makine. _Kurulum > Güvenlik > Parolasız Oturum Açma_, diskin kilidini açan bir anahtarı açılış görüntüsüne koyar, böylece makine **Sonraki açılış**, **Sonraki 3 açılış** veya **Her zaman** için doğrudan masaüstünüze açılır. Uykudan uyanmak da parolanızı sormayı bırakır. Kapatmak için yeniden çalıştırın; bu, anahtarı diskten kaldırır.

Açıkken, şifreleme makineyi onu alan birine karşı artık korumaz: anahtar onunla birlikte seyahat eder. Yalnızca ihtiyacınız olduğu sürece açın.

## Secure Boot

Omarchy, Omarchy imzalı açılış yükleyicileri ve çekirdeklerle x86_64 üzerinde isteğe bağlı UEFI Secure Boot sunar. Makinenizde çekirdek imzalama anahtarları oluşturmaz, saklamaz veya döndürmezsiniz: Omarchy açılış yükleyiciyi ve çekirdeği merkezi olarak imzalar ve `omarchy-boot-secure`, Microsoft'un anahtarlarının yanına Omarchy'nin genel Root CA'sını kaydeder.

Secure Boot'u etkinleştirmeden önce makinenizin şu gereksinimleri karşıladığını doğrulayın:

- **x86_64 UEFI donanım yazılımı** ile UEFI ayarlarında etkinleştirilmiş **TPM 2.0** ve **donanım IOMMU**'su (Intel VT-d veya AMD-Vi). BIOS/legacy açılış, Intel ve T2 Mac'ler, Steam Deck, HP ZBook Ultra G3a 16 ve ARM (`aarch64`) bugün desteklenmemektedir.
- **`systemd-boot` etkin:** `omarchy-boot-backend` ile kontrol edin. Makineniz Limine kullanıyorsa, önce tamamlanması için iki başarılı açılış gerektiren _Güncelle > Secure Bootloader_ (`omarchy-update-secure-bootloader`) ile geçiş yapın ve `omarchy-boot-switch status` ile `Switch: active` olduğunu doğrulayın. Geçiş yapmak Limine anlık görüntülerini kaldırır ve diğer OS girdilerini açılış menüsünden düşürebilir.
- **Etkin DKMS modülü yok:** çekirdek kilitlenmesi altında, yerel olarak derlenmiş imzasız DKMS modülleri yüklenemez. Tüm `*-dkms` paketlerini ve `/var/lib/dkms` altındaki artık ağaçları kaldırın veya önceden derlenmiş Omarchy sürücü paketlerine (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`) geçin.
- **UEFI Setup Mode (veya mevcut `sbctl` anahtarları):** donanım yazılımınız, `omarchy-boot-secure`'ün Omarchy'nin Root CA'sını kaydedebilmesi için Secure Boot anahtarlarını Setup Mode'a temizlemenize izin vermelidir. Donanım yazılımı Secure Boot anahtar yönetimini gizleyen dizüstü bilgisayarlar (birçok Razer Blade modeli gibi), Omarchy Microsoft imzalı bir shim gönderene kadar özel CA'ları kaydedemez.
- **Hazırda bekletme ödünleşimi:** çekirdek kilitlenmesi, doğrulanmamış hazırda bekletme görüntülerinin sürdürülmesini engeller, bu yüzden Secure Boot etkinken hazırda bekletme kullanılamaz.

### Secure Boot'u Etkinleştirme

1. `omarchy update` komutunu çalıştırın ve yeni bir çekirdek kurulduysa yeniden başlatın.

2. Kurulum aracını kurun ve UEFI ayarlarına dokunmadan önce makinenizi kontrol edin:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Windows ile **BitLocker** kullanarak çift açılış yapıyorsanız, herhangi bir Secure Boot anahtarını veya ayarını değiştirmeden (User Mode anahtar güncellemeleri de dahil) **önce** BitLocker'ı yükseltilmiş bir Windows PowerShell'de askıya alın ve 48 haneli BitLocker kurtarma anahtarınızı elinizin altında tutun:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **UEFI Setup Mode'a girin (tek seferlik BIOS adımı).** Anahtarları zaten `sbctl` ile User Mode'da yönetiyorsanız veya Omarchy'nin Root CA'sı zaten kayıtlıysa bu adımı atlayın. Saklamak istediğiniz özel anahtarları yedekleyin, `systemctl reboot --firmware-setup` ile UEFI ayarlarına yeniden başlatın ve **tüm** Secure Boot anahtarlarını temizleyin (_Restore Factory Keys_, Dell'in _Reset All Keys_'ini veya _Reset BIOS Defaults_'u seçmeyin):

   | Donanım Yazılımı / Satıcı | Setup Mode'a nereden girilir |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (_Enforce Secure Boot_'u etkin tutun). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. _Custom Mode_'u etkin bırakın ve _Reset All Keys_'ten kaçının. Ayrık GPU'lara sahip Dell XPS masaüstlerinde (XPS 8950/8960 gibi), anahtarları sildikten sonra POST boş görünürse monitörü tümleşik ekran çıkışına geçirin. |
   | **ThinkPad / Lenovo** | _Security > Secure Boot_ altında **tüm** Secure Boot anahtarlarını temizleyen modele özgü seçeneği kullanın. Yalnızca `PK`'yi temizlemek `KEK` ve `db`'yi değişmez bırakabilir. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, masaüstleri)** | _Security_ veya _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (veya _Delete all Secure Boot variables_). |

5. Omarchy'ye geri açılış yapın ve Secure Boot'u etkinleştirin:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Yeniden başlatın. Birçok kart kayıttan sonra Secure Boot'u otomatik olarak açar; sizinki kapalı bırakırsa UEFI ayarlarını açın ve **Secure Boot**'u **Enabled** olarak ayarlayın. Omarchy'ye geri açıldıktan sonra 14 kontrolün tamamının geçtiğini doğrulayın:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Windows ile çift açılış yapıyorsanız, temiz başladığını doğrulamak için Windows'u donanım yazılımı açılış menünüz üzerinden açın. BitLocker 3. adımda askıya alındıysa, yükseltilmiş bir PowerShell'de `Confirm-SecureBootUEFI`'nin `True` döndürdüğünü doğrulayın ve güncellenmiş Secure Boot veritabanına karşı yeniden mühürlenmesi için BitLocker'ı sürdürün:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Asla Omarchy'nin çekirdeği veya `systemd-boot` üzerinde `sbctl sign` çalıştırmayın — ikisi de Omarchy tarafından önceden imzalanmış olarak gelir ve `omarchy-boot-secure` yerel olarak yeniden imzalanmış kopyaları reddeder.

### Secure Boot'u Devre Dışı Bırakma

1. Windows ile BitLocker kullanarak çift açılış yapıyorsanız, UEFI Secure Boot ayarlarını değiştirmeden veya fabrika anahtarlarını geri yüklemeden önce BitLocker'ı askıya alın (`Suspend-BitLocker -MountPoint C: -RebootCount 0`).
2. UEFI donanım yazılımı ayarlarına yeniden başlatın ve **Secure Boot**'u **Disabled** olarak ayarlayın.
3. Omarchy'ye geri açılış yapın ve şunu çalıştırın:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable`, donanım yazılımı hâlâ Secure Boot'un etkin olduğunu bildirirken reddeder, böylece makinenizi yanlışlıkla açılamaz durumda bırakamazsınız. Devre dışı bırakıldıktan sonra, isteğe bağlı olarak BIOS'ta fabrika anahtarlarını geri yükleyebilir ve sonra BitLocker'ı sürdürmek için Windows'u açabilirsiniz.

### Sorun Giderme

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Listelenen `*-dkms` paketini ve `/var/lib/dkms` altındaki artık dizini kaldırın veya `linux-omarchy-nvidia-open` veya `linux-omarchy-nvidia-580xx` gibi önceden derlenmiş imzalı bir pakete geçin, ardından `sudo omarchy-boot-secure --check` komutunu yeniden çalıştırın.
- **`File is immutable: .../KEK-...` or `db-...`:** Yalnızca `PK` temizlendi. **Tüm** Secure Boot anahtarlarını temizleyen donanım yazılımı seçeneğini kullanın, yeniden başlatın ve `sudo omarchy-boot-secure enable` komutunu yeniden deneyin.
- **`Stored kernel image has an extra signature` or `Signed systemd-boot loader has an extra signature`:** Bildirilen yolun takibini `sudo sbctl remove-file <path>` ile kaldırın, `linux-omarchy` veya `systemd-boot-omarchy-signed` paketini yeniden kurun, `sudo omarchy-boot-rebuild` çalıştırın ve yeniden deneyin.
- **`Omarchy Secure Boot is enabled` during factory reset or old snapshot restore:** Önce Secure Boot'u donanım yazılımında kapatın ve `sudo omarchy-boot-secure disable` çalıştırın.

## İmzalama Anahtarları

Tüm ISO imzaları ve Omarchy repo paketi için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve olası güncellemeleri sorunsuz bir şekilde sunmak için kullanılacaktır.

Herhangi bir ISO sürümünün imzasını URL'sine `.sig` ekleyerek bulabilirsiniz, örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
