# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünya_'da _Gerçek İşler_ yapmak için kullanabileceğiniz bir işletim sistemi olmalı; bir dizüstü bilgisayarı kaybetmek bir güvenlik acil durumuna yol açmamalıdır. Kutudan çıktığı haliyle, sizin hiçbir şey kurmanıza gerek kalmadan:

- **Güncel Omarchy ISO'su sisteminizi ve dosyalarınızı şifreler.** Standart Linux disk şifrelemesi olan LUKS'u kullanır. Bilgisayarınız kaybolur veya çalınırsa disk parolanız dosyalarınızı korur. Eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açıktır.** Bir ev ağının ihtiyaç duyduğu az sayıdaki şey dışında gelen tüm trafik engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızla ulaşır.** Omarchy'nin üzerine inşa edildiği dağıtım olan Arch sürekli güncellenen bir dağıtımdır, bu yüzden herhangi bir güvenlik açığına yönelik düzeltme paketlendiği anda kullanılabilir. `omarchy update` komutunu çalıştırın, düzeltme sizde olsun.
- **Yazılımınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımınızın nereden geldiği](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebileceklerinizdir: parolalarınız, makinenin bunları ne zaman sorduğu, bir makineyi nasıl devredeceğiniz ve Secure Boot. Parmak izi ve FIDO2 ile oturum açmak için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parola vardır: biri önyükleme sırasında sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum bunları aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Update > Password_ öğesi ikisini birlikte değiştirir, böylece aynı kalırlar. Önce mevcut sürücü parolasını, sonra yeni parolayı ister, sürücünün parolasını değiştirir ve ardından oturum açma parolanızı buna uyacak şekilde ayarlar.

- Sürücü şifrelemesi olmayan bir makinede yalnızca oturum açma parolanızı değiştirir.
- Bir değişiklik yarıda kesilirse _Update > Password_ öğesini tekrar çalıştırın. Sürücünün kilidini şu anda açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı buna ayarlar.
- Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy drive password` komutunu çalıştırın.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz, en sık da bir AI ajanı sizin için uzun bir sistem işini yürütürken. _Setup > Security > Passwordless Sudo_ bunu açar ve siz kapatana kadar, yeniden başlatmalar arasında da açık kalır. Üst çubukta diğer göstergelerin yanında, çoğu temada kırmızı olan bir uyarı simgesi tüm süre boyunca durur. Parolasız sudo'yu kapatmak için ona tıklayın veya komutu tekrar çalıştırın. Terminalden komut `omarchy security passwordless sudo` şeklindedir.

Komut bir yetkilendirme veya temizleme hatası bildirirse tekrar denemeden önce bunu çözün: bir hata, parolasız sudo'nun kapalı olduğu anlamına gelmez.

Bu konuda gözünüz açık olsun: açıkken, kullanıcınız olarak çalışan her şey sorulmadan root olarak her şeyi yapabilir. Bütün mesele budur ve bütün risk de budur.

## Disk kilidi

TPM 2.0 güvenlik çipine sahip bir bilgisayarda _Setup > Security > Disk Lock_, şifreli diskinizi bu bilgisayara bağlar. Başlangıçta hâlâ aynı disk parolasını yazarsınız, ancak bu parola yalnızca çiple birlikte çalışır, bu yüzden diski çıkaran veya kopyalayan biri yalnızca parolayla açamaz. Yeni bir kurulum, bilgisayar desteklediğinde bunu normalde kendiliğinden açar, ancak kendiniz hazırladığınız şifreli bir diskte kapalı bırakır.

Açmak size bir kurtarma anahtarı verir, tabii diskte zaten yoksa. Bunu parola yöneticinizde saklayın: çip sıfırlanır veya değiştirilirse diski açar. Kapatmak için Disk Lock'u tekrar seçin; diski başka bir bilgisayara taşımadan veya anakartı değiştirmeden önce bunu yapmalısınız. Terminalde `omarchy security tpm` aynı işi yapar.

## Parolasız oturum açma

Bazı makinelerin disk parolasını yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir ajana devrettiğiniz bir makine. _Setup > Security > Passwordless Login_, diskin kilidini açan bir anahtarı önyükleme görüntüsüne yerleştirir, böylece makine doğrudan masaüstünüze önyüklenir. Uykudan uyanırken de parolanızı sormayı bırakır. Siz o simgeye tıklayana veya kapatmak için tekrar çalıştırana kadar üst çubukta bir uyarı simgesiyle açık kalır; kapatmak anahtarı diskten kaldırır.

Açıkken şifreleme, makineyi onu alan birine karşı artık korumaz: anahtar makineyle birlikte gider. Yalnızca ihtiyacınız olduğu sürece açın. (Bu tür makinelerin el değmeden kurulumları için bkz. [katılımsız kurulumlar](06-unattended-installs.md).)

## SSH anahtarları

TPM'ye, 2016'dan beri çoğu dizüstü bilgisayara yerleşik güvenlik çipine sahip her bilgisayarın, o çipe bağlı kendi SSH anahtarı olabilir. Bilgisayarlarınız arasında gizli hiçbir şey kopyalanmaz ve bir dizüstü bilgisayarı kaybetmek tek bir anahtarı kaldırmak demektir. Bu bilgisayarın genel anahtarını görmek için `omarchy security ssh key` komutunu çalıştırın. İlk seferinde bir tane oluşturur.

Anahtar, parola veya istem olmadan çalışır ve dosyası başka herhangi bir makinede işe yaramaz, bu yüzden kopyalanıp başka yerde kullanılamaz. Bu bilgisayarda sizin adınıza çalışan bir program, çalışırken anahtarı yine de kullanabilir. TPM anahtarları Ed25519 değil ECDSA'dır; GitHub ve OpenSSH ikisi de kabul eder.

Apple Silicon Mac gibi TPM'si olmayan bir bilgisayar Omarchy'den anahtar almaz. Parolayla kendi anahtarınızı getirin.

Anahtarı bilgisayarlarınız arasında kullanmak için `gh auth login` ile oturum açarak SSH menüsünde Publish ve Revoke öğelerini gösterin.

1. Her bilgisayarda _Setup > Security > SSH > Publish Key to GitHub_ öğesini seçin veya `omarchy security ssh publish` komutunu çalıştırın. Yoksa anahtarı oluşturur, kopyalar ve eklemeniz için GitHub sayfasını açar. Bilgisayarın adıyla başlıklandırın, böylece ayırt edebilirsiniz. Bu aynı zamanda SSH üzerinden `git push` yapmanızı sağlar.
2. Oturum açmak istediğiniz bir bilgisayarda _Setup > Security > SSH > Allow Logins_ öğesini seçin ve anahtarlarınızı GitHub'dan almayı seçin.
3. Bir bilgisayar eklediğinizde veya emekliye ayırdığınızda, oturum açtığınız bilgisayarlarda _Setup > Security > SSH > Sync Keys from GitHub_ öğesini seçin (veya `omarchy security ssh sync` komutunu çalıştırın). O zamandan beri yayımlanan anahtarları ekler ve GitHub'dan sildiklerinizi kaldırır. Elle eklediğiniz anahtarlara dokunulmaz. Her hesap GitHub hesap ID'sine sabitlenir, bu yüzden başka biri kullanıcı adınızı ele geçirirse sync, anahtarlarının girmesine izin vermek yerine reddeder. Kendi hesabınızı yeniden adlandırdıktan sonra yeni adı senkronize edin.

Bir bilgisayarı emekliye ayırmak veya kaybettiğiniz birinin erişimini kesmek için _Setup > Security > SSH > Revoke Key on GitHub_ öğesini seçin (veya `omarchy security ssh revoke` komutunu çalıştırın). GitHub'daki anahtarlarınızın sayfasını açar ve bu bilgisayarın parmak izini gösterir, böylece doğru olanı silebilirsiniz; sonra 3. adımdaki gibi senkronize edin. GitHub hesabınızdaki son anahtarı silerseniz sync, sizi dışarıda kilitlemek yerine reddeder, bu yüzden `~/.ssh/authorized_keys` dosyasındaki `github:` satırını elle kaldırın.

Senkronize edilmiş bir hesaptaki her anahtarın zaten yerel SSH kısıtlamaları varsa sync, GitHub hesap ID'sini `~/.ssh/authorized_keys` içinde bir `# omarchy-ssh-sync` yorumuna kaydeder. Kısıtlı anahtarlarınızı korurken senkronizasyonu durdurmak için bu yorumu kaldırın.

GitHub, kendisiyle bir yıl boyunca kullanılmayan anahtarları kaldırır. Yalnızca diğer bilgisayarlarınıza oturum açan bir bilgisayar bu şekilde düşer ve bir sonraki sync erişimini kaldırır.

## SSH ajanı

TPM'li bir bilgisayarda Omarchy kutudan çıktığı haliyle bir SSH ajanı çalıştırır: bu bilgisayarın anahtarını tutan TPM ajanı. `ssh-add` ile eklediğiniz diğer anahtarlar arkasındaki OpenSSH'in kendi ajanına gider, böylece tek bir ajan her ikisine de hizmet verir ve bir anahtarın parolasını oturum başına bir kez yazarsınız.

Daha eski gcr ajanını önceden kurduysanız Omarchy onu olduğu gibi bıraktı. Geçmek için _Setup > Security > SSH > Switch to TPM_ öğesini seçin, sonra oturumu kapatıp tekrar açın. Bu bilgisayarın anahtarını oluşturur ve `~/.ssh/config` ssh'yi gcr'ye gönderiyorsa o satırı TPM ajanına yönlendirir ve eski dosyayı `~/.ssh/config.bak` olarak saklar. gcr'nin anahtarlığınızdan kilidini açtığı bir anahtarın kilidini açmak için her oturum açmadan sonra `ssh-add path/to/private-key` komutunu çalıştırın.

SSH için 1Password kullanıyorsanız `~/.ssh/config` içindeki `IdentityAgent` satırı ssh'yi bu bilgisayarın anahtarını atlayarak gönderir ve `omarchy security ssh key` bunu söyler. TPM anahtarını kullanmak için bu satırı kaldırın veya ikisini de tutun: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`, TPM ajanının 1Password anahtarlarına da ulaşmasını nasıl sağlayacağınızı gösterir.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilen gelen | Neden |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Multicast DNS (port 5353) | Yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlar. Bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP keşfi | Yönlendiricinizden adres almak da dahil UFW'nin standart izinleri |
| Docker konteynerlerinden DNS sorguları | Yalnızca Docker köprü adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın konteynerlerine verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalıdır**; _Setup > Security > SSH > Allow Logins_ ile açana kadar. Bu, SSH anahtarınızı yetkilendirir, parola ile oturum açmayı kapatır ve ancak ondan sonra port 22'yi açar (kaba kuvvete karşı hız sınırlıdır). Aynı menüdeki _Stop Logins_ tekrar kapatır.
- **Docker yanlışlıkla dünyaya port açamaz.** Omarchy, konteynerlerinizin açıkta kalmasını engellemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımınızın geldiği yer

Varsayılan olarak Omarchy yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) paketlere ve kendi Omarchy Package Repository'sine güvenir. AUR'dan yazılım kurabilirsiniz, ancak temel kurulum kurmaz. Üçüncü taraf tarayıcılar gibi yalnızca birkaç isteğe bağlı kurulum AUR'dan çeker.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch aynası) Cloudflare'in CDN'inde, DDoS korumasının arkasında barındırılır ve bu kullanılabilir kalmasını sağlar. Her şey imzalıdır, bkz. [imzalama anahtarları](#signing-keys).

## Zaten kullandığınız bir makineyi devretmek

Makinenizi başka birine devrediyorsanız yeniden kurmanız gerekmez. Omarchy menüsünde _Remove > Factory Reset_ öğesini çalıştırın, onaylamak için `reset` yazın, istenirse sürücü şifreleme parolanızı girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, host anahtarları ve her şey. Tekrar açılan şey ilk önyüklemedeki kurulum sihirbazıdır; yeni sahibinin kendi adını ve disk şifreliyse kilidini de açacak bir parolayı girmesine hazırdır.

Önce bilinmesi gereken üç şey:

- Yükleyicinin aldığı temel [anlık görüntü](48-system-snapshots.md) geri yüklenerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir.
- Fabrika ayarlarına sıfırlama güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler, şifreli bir sürücüde içindekileri yeniden şifrelemeden parolayı değiştirir. Veriler hassassa makineyi devretmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın, sonra yeniden kurup devredin.
- Secure Boot'u açtıysanız sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınmış bir makine özgün önyükleyicisine geri döner, bu yüzden sonraki sahibi Secure Boot'u baştan kurar.

## İmzalama Anahtarları

Her Omarchy ISO'su ve paketi imzalıdır, böylece indirdiğiniz şeyin Omarchy'nin yayımladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy repo paketleri için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` şeklindedir ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve gelecekteki herhangi bir anahtar değişikliğinin makinenize ulaşma yoludur.

Herhangi bir ISO sürümünün imzasını URL'sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Çin sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar; örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın önyükleyiciyi (Omarchy'yi başlatan küçük program) ve kernel'i başlatmadan önce imzalı olduklarını kontrol etmesini sağlar, böylece kurcalanmış hiçbir şey önyükleme sırasında yüklenemez. Günlük kullanım için ihtiyacınız yoktur, ancak bazı oyunların vardır; örneğin [Fortnite](23-gaming.md#fortnite).

Çoğu Intel ve AMD PC'de ve TPM 2.0, ARM SMMU ve imzalı ARM64 kernel'i (`linux-omarchy-efi-signed`, desteklenen Snapdragon dizüstü bilgisayarlar gibi) olan UEFI ARM64 makinelerde çalışır. Mac'lerde, Raspberry Pi'de, Steam Deck'te veya TPM 2.0 ya da UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerde kullanılamaz.

Kurmanın en kolay yolu Omarchy menüsündeki (`Super + Space`) _Setup > Security > Secure Boot_ öğesidir; kurulum boyunca size rehberlik eder ve her yeniden başlatmadan sonra tekrar açılır. Bu menü öğesi yoksa Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar aynı işi elle yapmaktır. MSI kartlarda ayrıca [Secure Boot'u açma](#turn-on-secure-boot) içindeki 4. adımda firmware ön ayarını kontrol edin.

Birkaç adım UEFI ayarlarınızda, eskiden BIOS denen firmware kurulum ekranında gerçekleşir. `systemctl reboot --firmware-setup` doğrudan oraya yeniden başlatır.

### Başlamadan önce

Neden vazgeçtiğinizi bilin:

- Secure Boot açıkken hazırda bekletme çalışmaz.
- Bazı eski anlık görüntüler geri yüklenemez.

Sonra bunların her birini kontrol edin:

- **BitLocker'lı Windows mu?** UEFI ayarlarınızda herhangi bir değişiklik yapmadan önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- **Güncel mi?** `omarchy update` komutunu çalıştırın ve isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarınızda **TPM 2.0**'yi, bilgisayarınızdaki güvenlik çipini (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve **IOMMU**'yu, cihazların bellekte neye ulaşabileceğini sınırlayan özelliği (Intel VT-d veya AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI ayarlarınız buna izin vermelidir. Bazı dizüstü bilgisayarlar, birçok Razer Blade gibi, izin vermez ve henüz Secure Boot kullanamaz.
- **MBR diskli Limine'da hâlâ mısınız?** Omarchy Secure Boot için systemd-boot'a geçmeden önce EFI sistem bölümünüzü tutan disk GPT kullanmalıdır. Geçiş, MBR (`dos`) bulursa değişiklik yapmadan durur.
- **Hangi önyükleyici?** `omarchy boot backend` komutunu çalıştırın. `limine` derse aşağıdaki adımlar yerine menüyü kullanmalısınız, çünkü önce bilgisayarınızı Secure Boot'un ihtiyaç duyduğu önyükleyici olan systemd-boot'a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Taşıma eski anlık görüntülerinizi siler ve Windows önyükleme menüsünden düşebilir, bu yüzden başlamadan önce bilgisayarınızın kendi önyükleme menüsünün Windows'u başlatabildiğinden emin olun.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmazsa hazırsınız. Bir sorun bildirirse düzeltin (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü tekrar çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız 3. adıma atlayın. Başka özel Secure Boot anahtarlarına güveniyorsanız burada durun ve bu anahtarları yöneten kişiyle kontrol edin. Bunları temizlemek başka bir işletim sisteminin önyüklenmesini durdurabilir. Aksi takdirde `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizleyin, sonra kaydedip çıkın.

3. Omarchy'ye geri dönünce Secure Boot anahtarlarını kaydedin:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14'te `systemctl reboot --firmware-setup` ile doğrudan UEFI ayarlarına yeniden başlatın ve Omarchy'yi önyüklemeden önce **Secure Boot**'u **Enabled** olarak ayarlayın. **Clear All Secure Boot Keys** işleminden hemen sonraki ilk önyüklemede HP firmware'i yeni kaydedilen anahtarları bir kez silebilir (doğrudan UEFI'ye girseniz bile); UEFI hâlâ **Platform Key: Not Enrolled** gösteriyorsa kaydetmeden çıkın, bir kez daha kaydedin, sonra UEFI'de **Secure Boot**'u etkinleştirin. Diğer modellerde normal şekilde yeniden başlatın.

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendiliğinden açar. Sizinki açmazsa UEFI ayarlarınızdan açın. ASUS kartlarda ayrıca **OS Type**'ı **Windows UEFI Mode** olarak ayarlayın.

   MSI kartlarda, UEFI ayarlarınızda **Secure Boot Preset** seçeneği varsa Secure Boot otomatik açılsa bile **Maximum Security** olarak ayarlandığından emin olun. BitLocker'ı askıya aldıysanız devam ettirmeden önce bunu yapın. **Hardware/OS Compatibility** ön ayarı, imza kontrollerinde başarısız olan önyükleme bileşenlerine izin verebilir.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız Windows'a önyükleyin ve [tekrar açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seçin. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults** seçeneklerini seçmeyin. Menü adları modeller arasında değişir, bu yüzden bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**'u etkinleştirin, sonra **Delete All Keys**. Custom Mode'u açık bırakın. InsydeH2O _Security_ menüsü olan modellerde (XPS 13 DX13260 gibi) **Secure Boot**'u **Enabled**, **Select Secure Mode**'u **Audit Mode** olarak ayarlayın, sonra _Expert Key Management_ altında **Custom Mode**'u etkinleştirin ve **Delete all Keys**'i **YES** olarak ayarlayın; yeniden başlatmada gösterilen onay kodunu kabul edin. Bkz. [Sorun giderme](#troubleshooting). Masaüstünde ekran kartı varken başlangıçta ekran siyah kalırsa monitörü anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, sonra _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, **Provision Factory Default Keys**'i kapatın, sonra _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, sonra _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır cevabını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, sonra _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (veya OmniBook'ta _Boot Options_): **Clear All Secure Boot Keys**, sonra yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**'u açık bırakın. |

### Windows ve BitLocker

BitLocker Windows'un disk şifrelemesidir ve önyükleme kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu yüzden Windows'u BitLocker ile de kullanıyorsanız Secure Boot kurarken askıya alın. (Burada askıya almak yeterlidir. Omarchy'yi Windows'un yanına kurmak farklıdır: bunun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yere kaydedin. Sonra, herhangi bir UEFI ayarını değiştirmeden önce Windows'ta yönetici olarak bir terminal açın ve çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı tekrar açmaya hazır olduğunuzda Windows'u bilgisayarınızın kendi önyükleme menüsünden başlatın ve bunu bir yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve **Secure Boot**'u **Disabled** olarak ayarlayın.
3. Omarchy'ye geri dönünce çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız Windows'a önyükleyin ve [tekrar açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | DKMS modülleri bilgisayarınızın kendisinin derlediği sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya Omarchy'nin imzalı sürümüyle değiştirin; örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open`. Xbox kontrolcüleri için `omarchy install gaming xbox-controllers` komutunu çalıştırın. İmzalı sürücüler, `linux-omarchy`'nin tek kernel'iniz olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0**'yi (Intel PTT veya AMD fTPM) açın. PCR bank ayarı varsa **SHA-256** seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi** özelliğini açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` komutunu çalıştırın ve yeniden başlatın. |
| Kayıt sırasında `immutable` anahtar hatası | Firmware'iniz yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kuruyorsanız **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullanın. |
| Kurulum anahtarları temizlemenizi istemeye devam ediyor veya UEFI yalnızca **Audit Mode** sunuyor | Etkilenen Dell firmware'inde tüm Secure Boot anahtarlarını temizleyin ve UEFI'de **Audit Mode** seçin. XPS 13 DX13260 InsydeH2O firmware'inde (_Security_ sekmesi) **Secure Boot**'u **Enabled**, **Select Secure Mode**'u **Audit Mode** olarak ayarlayın, sonra _Expert Key Management_ altında **Custom Mode**'u **Enabled** ve **Delete all Keys**'i **YES** olarak ayarlayın ve yeniden başlatmada gösterilen onay kodunu kabul edin. Firmware Audit Mode'dayken Secure Boot zorlaması kapalı kalır. Omarchy'yi önyükleyin ve _Setup > Security > Secure Boot_ öğesini açın. Sunulursa **Re-enroll Secure Boot keys** öğesini seçin, sonra **Enable Secure Boot now?** sorusunu onaylayın ve sihirbazın yeniden başlatma talimatlarını izleyin. |
| Yeniden başlatmadan sonra `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot**'u açın. ASUS kartlarda ayrıca **OS Type**'ı **Windows UEFI Mode** olarak ayarlayın. |
| `extra signature` hatası | `sbctl sign` gibi başka bir araç Omarchy'nin önyükleme dosyalarını yeniden imzalamıştır. `sudo omarchy boot secure status` komutunu çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` kullanın. Hata kernel'i adlandırıyorsa `sudo pacman -S linux-omarchy` ile yeniden kurun. Yükleyiciyi adlandırıyorsa `sudo pacman -S systemd-boot-omarchy-signed` komutunu çalıştırın. Sonra `sudo omarchy boot rebuild` komutunu çalıştırın. Omarchy dosyalarında `sbctl sign` kullanmayın. |
| Fabrika ayarlarına sıfırlama veya anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |
