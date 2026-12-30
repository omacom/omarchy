# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünya_'da _Gerçek İşler_ yapmak için kullanabileceğiniz bir işletim sistemi olarak tasarlandı; bir dizüstü bilgisayarı kaybetmek bir güvenlik acil durumuna yol açamaz. Kutudan çıkar çıkmaz, sizin hiçbir şey ayarlamanıza gerek kalmadan:

- **Güncel Omarchy ISO'su sisteminizi ve dosyalarınızı şifreler.** Standart Linux disk şifrelemesi olan LUKS'u kullanır. Bilgisayarınız kaybolur ya da çalınırsa disk parolanız dosyalarınızı korur. Eski kurulumlar şifrelemesiz kurulmuş olabilir.
- **Güvenlik duvarı açıktır.** Ev ağının ihtiyaç duyduğu az şey dışında gelen tüm trafik engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızlı gelir.** Omarchy'nin üzerine inşa edildiği dağıtım olan Arch, yuvarlanan bir dağıtımdır, bu yüzden herhangi bir güvenlik açığına yönelik düzeltme paketlendiği anda kullanılabilir olur. `omarchy update` komutunu çalıştırın, düzeltme sizde olsun.
- **Yazılımınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımınızın geldiği yer](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebileceklerinizle ilgili: parolalarınız, makinenin bunları ne zaman istediği, bir makineyi nasıl devredeceğiniz ve Secure Boot. Parmak izi ve FIDO2 ile giriş için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parola vardır: biri açılışta sürücünün kilidini açar, diğeri giriş ve `sudo` içindir. Kurulum ikisini aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Güncelle > Parola_ ikisini birlikte değiştirir, böylece aynı kalırlar. Önce geçerli sürücü parolasını, ardından yenisini sorar, sürücününkini değiştirir ve sonra eşleşmesi için giriş parolanızı ayarlar.

- Sürücü şifrelemesi olmayan bir makinede yalnızca giriş parolanızı değiştirir.
- Bir değişiklik yarıda kesilirse _Güncelle > Parola_ öğesini yeniden çalıştırın. Sürücünün kilidini şu anda açan parolayı sorar, değişikliği tamamlar ve giriş parolanızı ona ayarlar.
- Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy drive password` komutunu çalıştırın.

## Parolasız sudo

Bazen `sudo` komutunun sormayı bırakmasını istersiniz, en sık da bir AI aracısı sizin için uzun süreli bir sistem işini yaparken. _Kurulum > Güvenlik > Parolasız Sudo_ bunu açar ve siz kapatana kadar, yeniden başlatmaların ardından da açık kalır. Üst çubuktaki diğer göstergelerin yanında, çoğu temada kırmızı olan bir uyarı simgesi tüm süre boyunca durur. Parolasız sudo'yu kapatmak için ona tıklayın ya da komutu tekrar çalıştırın. Bir terminalden komut şudur: `omarchy security passwordless sudo`.

Komut bir yetkilendirme ya da temizleme hatası bildirirse tekrar denemeden önce bunu çözün: bir hata, parolasız sudo'nun kapalı olduğu anlamına gelmez.

Bu konuda net olun: bu açıkken, kullanıcınız olarak çalışan her şey sorulmadan root olarak her şeyi yapabilir. Bütün mesele budur ve bütün risk de budur.

## Disk kilidi

TPM 2.0 güvenlik çipi olan bir bilgisayarda, _Kurulum > Güvenlik > Disk Kilidi_ şifreli diskinizi bu bilgisayara bağlar. Başlangıçta yine aynı disk parolasını yazarsınız, ancak bu yalnızca çiple birlikte çalışır, bu yüzden diski çıkaran ya da kopyalayan biri yalnızca parolayla açamaz. Yeni bir kurulum, bilgisayar desteklediğinde normalde bunu kendiliğinden açar, ancak kendiniz hazırladığınız şifreli bir diskte kapalı bırakır.

Bunu açmak size bir kurtarma anahtarı verir, diskte zaten yoksa. Bunu parola yöneticinize kaydedin: çip sıfırlanır ya da değiştirilirse diski açar. Kapatmak için Disk Kilidi'ni tekrar seçin; diski başka bir bilgisayara taşımadan ya da anakartı değiştirmeden önce bunu yapmalısınız. Bir terminalde `omarchy security tpm` aynı işi yapar.

## Parolasız giriş

Bazı makinelerin disk parolasını yazacak kimse orada olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu ya da bir aracıya teslim ettiğiniz bir makine. _Kurulum > Güvenlik > Parolasız Giriş_, diskin kilidini açan bir anahtarı açılış görüntüsüne koyar, böylece makine doğrudan masaüstünüze açılır. Uykudan uyanmak da parolanızı sormayı bırakır. Üst çubukta bir uyarı simgesiyle açık kalır; o simgeye tıklayana ya da kapatmak için tekrar çalıştırana kadar, ki bu anahtarı diskten kaldırır.

Bu açıkken, şifreleme makineyi onu alan birine karşı artık korumaz: anahtar onunla birlikte gider. Yalnızca ihtiyacınız olduğu süre boyunca açık tutun. (Bu tür makinelerin başında kimse olmadan kurulumu için bkz. [katılımsız kurulumlar](06-unattended-installs.md).)

## SSH anahtarları

2016'dan bu yana çoğu dizüstü bilgisayara yerleşik güvenlik çipi olan TPM'ye sahip her bilgisayarın, o çipe bağlı kendisine ait bir SSH anahtarı olabilir. Hiçbir gizli bilgi bilgisayarlarınız arasında asla kopyalanmaz ve bir dizüstü bilgisayarı kaybetmek tek bir anahtarı kaldırmak anlamına gelir. Bu bilgisayarın ortak anahtarını görmek için `omarchy security ssh key` komutunu çalıştırın. İlk seferinde bir tane oluşturur.

Anahtar, parolasız ya da istemsiz çalışır ve dosyası başka hiçbir makinede işe yaramaz, bu yüzden kopyalanıp başka yerde kullanılamaz. Bu bilgisayarda sizin adınıza çalışan bir program, çalışırken yine de kullanabilir. TPM anahtarları Ed25519 değil ECDSA'dır; GitHub ve OpenSSH ikisi de kabul eder.

Apple Silicon Mac gibi TPM'si olmayan bir bilgisayar Omarchy'den anahtar almaz. Kendi anahtarınızı, bir parolayla getirin.

Anahtarı bilgisayarlarınız arasında kullanmak için SSH menüsünde Yayınla ve İptal Et seçeneklerini göstermek üzere `gh auth login` ile giriş yapın.

1. Her bilgisayarda _Kurulum > Güvenlik > SSH > Anahtarı GitHub'da Yayınla_ öğesini seçin ya da `omarchy security ssh publish` komutunu çalıştırın. Henüz yoksa anahtarı oluşturur, kopyalar ve eklemek için GitHub sayfasını açar. Bilgisayarın adıyla başlıklandırın, böylece ayırt edebilirsiniz. `git push` işlemini SSH üzerinden yapmanızı sağlayan da budur.
2. Giriş yapmak istediğiniz bir bilgisayarda _Kurulum > Güvenlik > SSH > Girişlere İzin Ver_ öğesini seçin ve anahtarlarınızı GitHub'dan almayı seçin.
3. Bir bilgisayar eklediğinizde ya da kullanımdan kaldırdığınızda, giriş yaptıklarınızda _Kurulum > Güvenlik > SSH > Anahtarları GitHub'dan Senkronize Et_ öğesini seçin (ya da `omarchy security ssh sync` komutunu çalıştırın). O zamandan beri yayınlanan anahtarları ekler ve GitHub'dan sildiklerinizi kaldırır. Elle eklediğiniz anahtarlara dokunulmaz. Her hesap GitHub hesap ID'sine sabitlenir, bu yüzden biri kullanıcı adınızı ele geçirirse senkronizasyon, anahtarlarının girmesine izin vermek yerine reddeder. Kendi hesabınızı yeniden adlandırdıktan sonra yeni adı senkronize edin.

Bir bilgisayarı kullanımdan kaldırmak ya da kaybettiğiniz birinin erişimini kesmek için _Kurulum > Güvenlik > SSH > Anahtarı GitHub'da İptal Et_ öğesini seçin (ya da `omarchy security ssh revoke` komutunu çalıştırın). GitHub'daki anahtarlarınızın sayfasını açar ve bu bilgisayarın parmak izini gösterir, böylece doğru olanı silebilirsiniz; ardından 3. adımdaki gibi senkronize edin. GitHub hesabınızdaki son anahtarı silerseniz senkronizasyon, sizi dışarıda bırakmak yerine reddeder, bu yüzden `~/.ssh/authorized_keys` dosyasındaki `github:` satırını elle kaldırın.

Senkronize edilen bir hesaptaki her anahtarın zaten yerel SSH kısıtlamaları varsa, senkronizasyon GitHub hesap ID'sini `~/.ssh/authorized_keys` içinde bir `# omarchy-ssh-sync` yorumuna kaydeder. Kısıtlı anahtarlarınızı korurken senkronizasyonu durdurmak için o yorumu kaldırın.

GitHub, bir yıl boyunca kendisiyle kullanılmamış anahtarları kaldırır. Yalnızca diğer bilgisayarlarınıza giriş yapan bir bilgisayar bu yolla düşer ve bir sonraki senkronizasyon erişimini kaldırır.

## SSH aracısı

TPM'si olan bir bilgisayarda Omarchy kutudan çıkar çıkmaz bir SSH aracısı çalıştırır: bu bilgisayarın anahtarını tutan TPM aracısı. `ssh-add` ile eklediğiniz diğer anahtarlar arkasındaki OpenSSH'in kendi aracısına gider, böylece tek bir aracı ikisine de hizmet verir ve bir anahtarın parolasını giriş başına bir kez yazarsınız.

Daha önce eski gcr aracısını kurduysanız Omarchy ona dokunmadı. Geçmek için _Kurulum > Güvenlik > SSH > TPM'ye Geç_ öğesini seçin, ardından çıkış yapıp yeniden giriş yapın. Bu bilgisayarın anahtarını oluşturur ve `~/.ssh/config` ssh'i gcr'ye gönderiyorsa, o satırı TPM aracısına yönlendirir ve eski dosyayı `~/.ssh/config.bak` olarak saklar. gcr'nin anahtarlığınızdan kilidini açtığı bir anahtarın kilidini açmak için her girişten sonra `ssh-add path/to/private-key` komutunu çalıştırın.

SSH için 1Password kullanıyorsanız, `~/.ssh/config` içindeki `IdentityAgent` satırı ssh'i bu bilgisayarın anahtarının ötesine gönderir ve `omarchy security ssh key` bunu söyler. TPM anahtarını kullanmak için o satırı kaldırın ya da ikisini de tutun: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`, TPM aracısının 1Password anahtarlarına da ulaşmasına nasıl izin verileceğini gösterir.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| Gelen izin verilen | Neden |
| --- | --- |
| 53317 numaralı port | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Multicast DNS (5353 numaralı port) | Yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlar. Bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP keşfi | Yönlendiricinizden adres alma dahil, UFW'nin standart izinleri |
| Docker kapsayıcılarından DNS sorguları | Yalnızca Docker köprü adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalıdır**; _Kurulum > Güvenlik > SSH > Girişlere İzin Ver_ yoluyla açana kadar. Bu, SSH anahtarınızı yetkilendirir, parolayla girişleri kapatır ve ancak ondan sonra 22 numaralı portu açar (kaba kuvvete karşı hız sınırlamalı). Aynı menüdeki _Girişleri Durdur_ onu tekrar kapatır.
- **Docker yanlışlıkla dünyaya port açamaz.** Omarchy, kapsayıcılarınızın açığa çıkmasını engellemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımınızın geldiği yer

Varsayılan olarak Omarchy yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) ve kendi Omarchy Package Repository'sindeki paketlere güvenir. AUR'dan yazılım kurabilirsiniz, ancak temel kurulum bunu yapmaz. Yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'dan çeker.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch yansısı) Cloudflare'in CDN'sinde, DDoS koruması arkasında barındırılır, bu da onu kullanılabilir tutar. Her şey imzalıdır, bkz. [imzalama anahtarları](#signing-keys).

## Kullandığınız bir makineyi devretme

Makinenizi bir başkasına veriyorsanız yeniden kurmanız gerekmez. Omarchy menüsünde _Kaldır > Fabrika Ayarlarına Sıfırla_ öğesini çalıştırın, onaylamak için `reset` yazın, istenirse sürücü şifreleme parolanızı girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan bu yana yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, ana bilgisayar anahtarları ve hepsi. Geri gelen, ilk açılıştaki kurulum sihirbazıdır; yeni sahibinin kendi adını ve sürücü şifreliyse kilidini de açan bir parolayı girmesine hazırdır.

Önce bilinmesi gereken üç şey:

- Yükleyicinin aldığı temel [anlık görüntü](48-system-snapshots.md) geri yüklenerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir.
- Fabrika ayarlarına sıfırlama güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler, şifreli bir sürücüde ise orada olanı yeniden şifrelemeden parolayı değiştirir. Veriler hassassa, yeniden kurup makineyi devretmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın.
- Secure Boot'u açtıysanız, sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınan bir makine özgün önyükleyicisine geri döner, böylece bir sonraki sahibi Secure Boot'u baştan kurar.

## İmzalama anahtarları

Her Omarchy ISO'su ve paketi imzalıdır, böylece indirdiğiniz şeyin Omarchy'nin yayınladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy depo paketleri için ortak anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` şeklindedir ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve gelecekteki herhangi bir anahtar değişikliğinin makinenize ulaşma yoludur.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ya da `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Çin sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar, örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın önyükleyiciyi (Omarchy'yi başlatan küçük program) ve çekirdeği başlatmadan önce imzalı olduklarını kontrol etmesini sağlar, böylece kurcalanmış hiçbir şey açılışta yüklenemez. Günlük kullanım için buna ihtiyacınız yoktur, ancak bazı oyunların vardır, örneğin [Fortnite](23-gaming.md#fortnite).

Çoğu Intel ve AMD PC'de ve TPM 2.0, ARM SMMU ve imzalı ARM64 çekirdeğine (`linux-omarchy-efi-signed`, desteklenen Snapdragon dizüstü bilgisayarları gibi) sahip UEFI ARM64 makinelerde çalışır. Mac'lerde, Raspberry Pi'de, Steam Deck'te ya da TPM 2.0 veya UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerde kullanılamaz.

Kurmanın en kolay yolu Omarchy menüsündeki (`Super + Space`) _Kurulum > Güvenlik > Secure Boot_ öğesidir; kurulumda size rehberlik eder ve her yeniden başlatmanın ardından yeniden açılır. O menü öğesi orada yoksa Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar elle yapılan aynı şeydir. MSI kartlarda, [Secure Boot'u açma](#turn-on-secure-boot) bölümünün 4. adımındaki üretici yazılımı ön ayarını da kontrol edin.

Birkaç adım UEFI ayarlarınızda, eskiden BIOS denilen üretici yazılımı kurulum ekranında gerçekleşir. `systemctl reboot --firmware-setup` doğrudan ona yeniden başlatır.

### Başlamadan önce

Nelerden vazgeçtiğinizi bilin:

- Secure Boot açıkken hazırda bekletme çalışmaz.
- Bazı eski anlık görüntüler geri yüklenemez.

Ardından bunların her birini kontrol edin:

- **BitLocker'lı Windows mu?** UEFI ayarlarınızda herhangi bir şeyi değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- **Güncel misiniz?** `omarchy update` komutunu çalıştırın ve isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarınızda, bilgisayarınızdaki güvenlik çipi olan **TPM 2.0**'yi (genellikle Intel PTT ya da AMD fTPM denir) ve cihazların bellekte neye ulaşabileceğini sınırlayan **IOMMU**'yu (Intel VT-d ya da AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI ayarlarınız buna izin vermelidir. Birçok Razer Blade gibi bazı dizüstü bilgisayarlar izin vermez ve şimdilik Secure Boot'u kullanamaz.
- **Hâlâ MBR diskli Limine'de misiniz?** Omarchy, Secure Boot için systemd-boot'a geçmeden önce, EFI sistem bölümünüzü tutan diskin GPT kullanması gerekir. Anahtar, MBR (`dos`) bulursa değişiklik yapmadan durur.
- **Hangi önyükleyici?** `omarchy boot backend` komutunu çalıştırın. `limine` derse, aşağıdaki adımlar yerine menüyü kullanmanız gerekir, çünkü önce bilgisayarınızı Secure Boot'un ihtiyaç duyduğu önyükleyici olan systemd-boot'a taşır. Bu iki yeniden başlatma sürer ve geri alınamaz. Taşıma eski anlık görüntülerinizi siler ve Windows açılış menüsünden düşebilir, bu yüzden başlamadan önce bilgisayarınızın kendi açılış menüsünün Windows'u başlatabildiğinden emin olun.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmazsa hazırsınız. Bir sorun bildirirse düzeltin (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü tekrar çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız ya da anahtarlarınızı `sbctl` ile yönetiyorsanız 3. adıma atlayın. Başka özel Secure Boot anahtarlarına güveniyorsanız burada durun ve o anahtarları yöneten kişiyle kontrol edin. Bunları değiştirmek başka bir işletim sisteminin açılmasını engelleyebilir. Aksi takdirde, `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve Setup Mode'a girmek için aşağıda üretici yazılımınıza yönelik adımları izleyin. Son değişikliklerinizi kaydedin ve Omarchy'yi başlatın.

3. Omarchy'ye geri döndüğünüzde Secure Boot anahtarlarını kaydedin:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14'te, `systemctl reboot --firmware-setup` ile doğrudan UEFI ayarlarına yeniden başlatın ve Omarchy'yi başlatmadan önce **Secure Boot** seçeneğini **Enabled** olarak ayarlayın. **Clear All Secure Boot Keys** işleminin hemen ardından ilk açılışta, HP üretici yazılımı yeni kaydedilen anahtarları bir kez silebilir (doğrudan UEFI'ye girerken bile); UEFI hâlâ **Platform Key: Not Enrolled** gösteriyorsa kaydetmeden çıkın, bir kez daha kaydedin, ardından UEFI'de **Secure Boot** seçeneğini etkinleştirin. Diğer modellerde normal şekilde yeniden başlatın.

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendiliğinden açar. Sizinki açmazsa, UEFI ayarlarınızda açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın.

   MSI kartlarda, UEFI ayarlarınızda **Secure Boot Preset** seçeneği varsa, Secure Boot otomatik olarak açılmış olsa bile **Maximum Security** olarak ayarlandığından emin olun. BitLocker'ı askıya aldıysanız, devam ettirmeden önce bunu yapın. **Hardware/OS Compatibility** ön ayarı, imza kontrollerinde başarısız olan açılış bileşenlerine izin verebilir.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız Windows'a girin ve [tekrar açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

Setup Mode'a girmek için üretici yazılımınıza yönelik adımları kullanın. Diğer markalarda, **tüm** Secure Boot anahtarlarını temizleyen seçeneği seçin. **Restore Factory Keys** seçeneğini yalnızca o adımlar istediğinde seçin. **Reset All Keys** ve **Reset BIOS Defaults** seçeneklerinden kaçının. Menü adları modeller arasında değişir, bu yüzden seçeneği bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** seçeneğini etkinleştirin, ardından **Delete All Keys**. Custom Mode'u açık bırakın. InsydeH2O _Security_ menüsü olan modellerde (XPS 13 DX13260 gibi), **Secure Boot** seçeneğini **Enabled**, **Select Secure Mode** seçeneğini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** seçeneğini etkinleştirin ve **Delete all Keys** seçeneğini **YES** olarak ayarlayın; yeniden başlatmada gösterilen onay kodunu kabul edin. Bkz. [Sorun giderme](#troubleshooting). Daha sonra ekran kartı olan bir masaüstünde başlangıçta ekran siyah kalırsa, monitörü bunun yerine anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, **Provision Factory Default Keys** seçeneğini kapatın, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ya da OmniBook'ta _Boot Options_): **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > PK Options_: yalnızca **Platform Key (PK)** öğesini silin. PK'yi silerken **Enforce Secure Boot** seçeneğini olduğu gibi bırakın. Etkilenen üretici yazılımında Secure Boot durumunu Linux'tan gizleyebilecek **Erase all Secure Boot Settings** seçeneğinden kaçının. Anahtarları zaten sildiyseniz **Enforce Secure Boot** seçeneğini kapatın, **Restore Secure Boot to Factory Settings** seçeneğini seçin, ardından kaydedip Omarchy'yi bir kez başlatın. PK'yi silmek için üretici yazılımına geri dönün ve Omarchy anahtarlarını kaydedene kadar **Enforce Secure Boot** seçeneğini kapalı bırakın. Kaydedip yeniden başlattıktan sonra, Secure Boot kapalı kalırsa UEFI'de **Enforce Secure Boot** seçeneğini tekrar açın. |

### Windows ve BitLocker

BitLocker, Windows'un disk şifrelemesidir ve açılış kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu yüzden Windows'u BitLocker ile de kullanıyorsanız, Secure Boot'u kurarken askıya alın. (Burada askıya almak yeterlidir. Omarchy'yi Windows'un yanına kurmak farklıdır: bunun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce 48 basamaklı kurtarma anahtarınızı bu bilgisayardan başka bir yere kaydedin. Ardından, herhangi bir UEFI ayarını değiştirmeden önce, Windows'ta yönetici olarak bir terminal açın ve çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı tekrar açmaya hazır olduğunuzda, Windows'u bilgisayarınızın kendi açılış menüsünden başlatın ve bunu yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve **Secure Boot** seçeneğini **Disabled** olarak ayarlayın.
3. Omarchy'ye geri döndüğünüzde çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız Windows'a girin ve [tekrar açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden söz ediyor | DKMS modülleri bilgisayarınızın kendisinin derlediği sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın ya da Omarchy'nin imzalı sürümüyle değiştirin; örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open`. Xbox kontrol cihazları için `omarchy install gaming xbox-controllers` komutunu çalıştırın. İmzalı sürücüler, tek çekirdeğinizin `linux-omarchy` olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0** (Intel PTT ya da AMD fTPM) seçeneğini açın. PCR bankası ayarı varsa **SHA-256** seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** ya da **AMD-Vi** seçeneğini açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` komutunu çalıştırın ve yeniden başlatın. |
| Kayıt sırasında bir `immutable` anahtar hatası | Mevcut bir üretici yazılımı anahtarı kaydı engelliyor olabilir. Yeni anahtarlarla kuruyorsanız, Setup Mode'a girmek için [üretici yazılımınıza yönelik talimatları](#clearing-secure-boot-keys) izleyin. |
| Kurulum anahtarları temizlemenizi istemeye devam ediyor ya da UEFI yalnızca **Audit Mode** sunuyor | Etkilenen Dell üretici yazılımında tüm Secure Boot anahtarlarını temizleyin ve UEFI'de **Audit Mode** seçin. XPS 13 DX13260 InsydeH2O üretici yazılımında (_Security_ sekmesi), **Secure Boot** seçeneğini **Enabled**, **Select Secure Mode** seçeneğini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** seçeneğini **Enabled** ve **Delete all Keys** seçeneğini **YES** olarak ayarlayın ve yeniden başlatmada gösterilen onay kodunu kabul edin. Üretici yazılımı Audit Mode'dayken Secure Boot zorlaması kapalı kalır. Omarchy'yi başlatın ve _Kurulum > Güvenlik > Secure Boot_ öğesini açın. Sunulursa **Secure Boot anahtarlarını yeniden kaydet** seçeneğini seçin, ardından **Secure Boot şimdi etkinleştirilsin mi?** sorusunu onaylayın ve sihirbazın yeniden başlatma talimatlarını izleyin. |
| Yeniden başlatmanın ardından `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot** seçeneğini açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç, Omarchy'nin açılış dosyalarını yeniden imzaladı. `sudo omarchy boot secure status` komutunu çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` kullanın. Hata çekirdeği adlandırırsa, `sudo pacman -S linux-omarchy` ile yeniden kurun. Yükleyiciyi adlandırırsa `sudo pacman -S systemd-boot-omarchy-signed` komutunu çalıştırın. Ardından `sudo omarchy boot rebuild` komutunu çalıştırın. Omarchy'nin dosyalarında `sbctl sign` kullanmayın. |
| Fabrika ayarlarına sıfırlama ya da anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |
