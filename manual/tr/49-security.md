# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, bir dizüstü bilgisayarı kaybetmenin güvenlik acil durumuna yol açamayacağı bir _Gerçek Dünyada_, _Gerçek İşler_ yapmak için kullanabileceğiniz bir işletim sistemi olarak tasarlanmıştır. Kutudan çıkar çıkmaz, sizin hiçbir şey kurmanıza gerek kalmadan:

- **Güncel Omarchy ISO'su sisteminizi ve dosyalarınızı şifreler.** Standart Linux disk şifrelemesi olan LUKS'u kullanır. Disk parolanız, bilgisayarınız kaybolur veya çalınırsa dosyalarınızı korur. Eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açıktır.** Bir ev ağının ihtiyaç duyduğu az şey dışında gelen tüm trafik engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızla gelir.** Omarchy'nin üzerine inşa edildiği dağıtım olan Arch, sürekli güncellenen bir dağıtımdır, bu yüzden herhangi bir güvenlik açığına yönelik düzeltme paketlenir paketlenmez kullanılabilir olur. `omarchy update` komutunu çalıştırın ve düzeltmeye sahip olun.
- **Yazılımınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımınızın geldiği yer](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebileceklerinizdir: parolalarınız, makinenin bunları ne zaman sorduğu, bir makineyi nasıl devredeceğiniz ve Secure Boot. Parmak izi ve FIDO2 ile oturum açma için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parola vardır: biri önyüklemede sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum bunları aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Güncelle > Parola_, ikisini birlikte değiştirir, böylece aynı kalırlar. Geçerli sürücü parolasını, sonra yeni parolayı sorar, sürücününkini değiştirir ve ardından oturum açma parolanızı ona uyacak şekilde ayarlar.

- Sürücü şifrelemesi olmayan bir makinede yalnızca oturum açma parolanızı değiştirir.
- Bir değişiklik yarıda kesilirse _Güncelle > Parola_ seçeneğini tekrar çalıştırın. Sürücünün kilidini şu anda açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı ona ayarlar.
- Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy drive password` komutunu çalıştırın.

## Parolasız sudo

Bazen `sudo`nun sormayı bırakmasını istersiniz, en sık da bir AI agent sizin için uzun bir sistem işini yaparken. _Kurulum > Güvenlik > Parolasız Sudo_ bunu açar ve siz kapatana kadar, yeniden başlatmalarda da açık kalır. Tüm süre boyunca üst çubuktaki diğer göstergelerin yanında kırmızı bir uyarı simgesi durur. Kapatmak için ona tıklayın veya komutu tekrar çalıştırın. Bir terminalden komut `omarchy security passwordless sudo` şeklindedir.

Komut bir yetkilendirme veya temizleme hatası bildirirse tekrar denemeden önce bunu çözün: bir hata, parolasız sudo'nun kapalı olduğu anlamına gelmez.

Bu konuda gözünüz açık olsun: açıkken, kullanıcınız olarak çalışan her şey sorulmadan root olarak her şeyi yapabilir. Bütün mesele budur ve bütün risk de budur.

## Parolasız oturum açma

Bazı makinelerin, disk parolasını yazacak kimse orada olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir agent'a devrettiğiniz bir makine. _Kurulum > Güvenlik > Parolasız Oturum Açma_, diskin kilidini açan bir anahtarı önyükleme görüntüsüne koyar, böylece makine doğrudan masaüstünüze önyüklenir. Uykudan uyanma da parolanızı sormayı bırakır. Üst çubukta kırmızı bir uyarı simgesiyle açık kalır; o simgeye tıklayana veya kapatmak için tekrar çalıştırana kadar, ki bu anahtarı diskten kaldırır.

Açıkken, şifreleme makineyi onu alan birine karşı artık korumaz: anahtar onunla birlikte seyahat eder. Yalnızca ihtiyacınız olduğu süre boyunca açın. (Bu tür makinelerin başında kimse olmadan kurulumları için bkz. [katılımsız kurulumlar](06-unattended-installs.md).)

## SSH anahtarları

2016'dan beri çoğu dizüstü bilgisayara yerleşik olan güvenlik yongası TPM'ye sahip her bilgisayarın, o yongaya bağlı kendine ait bir SSH anahtarı olabilir. Gizli hiçbir şey bilgisayarlarınız arasında asla kopyalanmaz ve bir dizüstü bilgisayarı kaybetmek, tek bir anahtarı kaldırmak anlamına gelir. Bu bilgisayarın genel anahtarını görmek için `omarchy security ssh key` komutunu çalıştırın. İlk seferde bir tane oluşturur.

Anahtar, parola ifadesi veya istem olmadan çalışır ve dosyası başka hiçbir makinede işe yaramaz, bu yüzden kopyalanıp başka yerde kullanılamaz. Bu bilgisayarda siz olarak çalışan bir program, çalışırken onu yine de kullanabilir. TPM anahtarları Ed25519 değil ECDSA'dır; GitHub ve OpenSSH bunları kabul eder.

Apple Silicon Mac gibi TPM'si olmayan bir bilgisayar, Omarchy'den anahtar almaz. Parola ifadeli kendi anahtarınızı getirin.

Anahtarı bilgisayarlarınız arasında kullanmak için SSH menüsünde Publish ve Revoke seçeneklerini göstermek üzere `gh auth login` ile oturum açın.

1. Her bilgisayarda _Kurulum > Güvenlik > SSH > Publish SSH Key to GitHub_ seçeneğini seçin veya `omarchy security ssh publish` komutunu çalıştırın. Henüz yoksa anahtarı oluşturur, kopyalar ve eklemek için GitHub sayfasını açar. Bilgisayarın adıyla başlıklandırın, böylece onları birbirinden ayırabilirsiniz. Bu ayrıca SSH üzerinden `git push` yapmanızı sağlar.
2. Oturum açmak istediğiniz bir bilgisayarda _Kurulum > Güvenlik > SSH > Allow SSH Logins_ seçeneğini seçin ve anahtarlarınızı GitHub'dan almayı seçin.
3. Bir bilgisayar eklediğinizde veya emekliye ayırdığınızda, oturum açtıklarınızda _Kurulum > Güvenlik > SSH > Sync SSH Keys from GitHub_ seçeneğini seçin (veya `omarchy security ssh sync` komutunu çalıştırın). O zamandan beri yayımlanan anahtarları ekler ve GitHub'dan sildiklerinizi kaldırır. Elle eklediğiniz anahtarlara dokunulmaz. Her hesap, GitHub hesap ID'sine sabitlenir, böylece başka biri kullanıcı adınızı ele geçirirse eşitleme, onun anahtarlarını içeri almak yerine reddeder. Kendi hesabınızı yeniden adlandırdıktan sonra yeni adı eşitleyin.

Bir bilgisayarı emekliye ayırmak veya kaybettiğiniz birinin erişimini kesmek için _Kurulum > Güvenlik > SSH > Revoke SSH Key on GitHub_ seçeneğini seçin (veya `omarchy security ssh revoke` komutunu çalıştırın). GitHub'daki anahtarlarınızın sayfasını açar ve bu bilgisayarın parmak izini gösterir, böylece doğru olanı silebilirsiniz; ardından 3. adımdaki gibi eşitleyin. GitHub hesabınızdaki son anahtarı silerseniz eşitleme, sizi dışarıda bırakmak yerine reddeder, bu yüzden `~/.ssh/authorized_keys` dosyasındaki `github:` satırını elle kaldırın.

Eşitlenmiş bir hesaptaki her anahtarın zaten yerel SSH kısıtlamaları varsa eşitleme, GitHub hesap ID'sini `~/.ssh/authorized_keys` içindeki bir `# omarchy-ssh-sync` yorumuna kaydeder. Kısıtlı anahtarlarınızı korurken eşitlemeyi durdurmak için o yorumu kaldırın.

GitHub, kendisiyle bir yıldır kullanılmayan anahtarları kaldırır. Yalnızca diğer bilgisayarlarınızda oturum açan bir bilgisayar bu şekilde düşer ve bir sonraki eşitleme erişimini kaldırır.

## SSH agent

TPM'li bir bilgisayarda Omarchy, kutudan çıkar çıkmaz bir SSH agent çalıştırır: bu bilgisayarın anahtarını tutan TPM agent. `ssh-add` ile eklediğiniz diğer anahtarlar, arkasındaki OpenSSH'nin kendi agent'ına gider, böylece tek bir agent ikisine de hizmet eder ve bir anahtarın parola ifadesini oturum başına bir kez yazarsınız.

Daha eski gcr agent'ı daha önce kurduysanız Omarchy ona dokunmamıştır. Geçiş yapmak için _Kurulum > Güvenlik > SSH > Switch SSH to TPM_ seçeneğini seçin, ardından oturumu kapatıp tekrar açın. Bu bilgisayarın anahtarını oluşturur ve `~/.ssh/config`, ssh'yi gcr'ye gönderiyorsa o satırı TPM agent'a yönlendirir ve eski dosyayı `~/.ssh/config.bak` olarak korur. gcr'nin anahtarlığınızdan kilidini açtığı bir anahtarın kilidini açmak için her oturum açıştan sonra `ssh-add path/to/private-key` komutunu çalıştırın.

SSH için 1Password kullanıyorsanız `~/.ssh/config` içindeki `IdentityAgent` satırı, ssh'yi bu bilgisayarın anahtarının yanından gönderir ve `omarchy security ssh key` bunu söyler. TPM anahtarını kullanmak için o satırı kaldırın veya ikisini de tutun: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`, TPM agent'ın 1Password anahtarlarına da nasıl erişebileceğini gösterir.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilen gelen bağlantı | Neden |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Multicast DNS (port 5353) | Yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlar. Bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP keşfi | Yönlendiricinizden adres alma dahil UFW'nin standart izinleri |
| Docker kapsayıcılarından DNS sorguları | Yalnızca Docker köprü adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalıdır**; _Kurulum > Güvenlik > SSH > Allow SSH Logins_ yoluyla açana kadar. Bu, SSH anahtarınızı yetkilendirir, parola ile oturum açmayı kapatır ve ancak ondan sonra port 22'yi açar (kaba kuvvet saldırılarına karşı hız sınırlı). Aynı menüdeki _Stop SSH Logins_ onu tekrar kapatır.
- **Docker yanlışlıkla dünyaya port açamaz.** Omarchy, kapsayıcılarınızın açığa çıkmasını engellemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımınızın geldiği yer

Varsayılan olarak Omarchy, yalnızca Arch'ın kendi core/extra/multilib depolarından (ARM makinelerde Arch Linux ARM'ınkilerden) ve kendi Omarchy Package Repository'sinden gelen paketlere güvenir. AUR'dan yazılım kurabilirsiniz, ancak temel kurulum kurmaz. Üçüncü taraf tarayıcılar gibi yalnızca birkaç isteğe bağlı kurulum AUR'dan çeker.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch yansısı) Cloudflare'in CDN'sinde, onun DDoS korumasının arkasında barındırılır, bu da onu kullanılabilir tutar. Her şey imzalıdır, bkz. [imzalama anahtarları](#signing-keys).

## Kullandığınız bir makineyi başkasına verme

Makinenizi bir başkasına devrediyorsanız yeniden kurmanız gerekmez. Omarchy menüsünde _Kaldır > Fabrika Sıfırlaması_ seçeneğini çalıştırın, onaylamak için `reset` yazın, istenirse sürücü şifreleme parolanızı girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, ana bilgisayar anahtarları ve hepsi. Geri açılan şey, ilk önyüklemedeki kurulum sihirbazıdır; yeni sahibinin kendi adını ve bir parolayı girmesine hazırdır, bu parola şifreliyse sürücünün kilidini de açar.

Önce bilinmesi gereken üç şey:

- Yükleyicinin aldığı temel [anlık görüntü](48-system-snapshots.md) geri yüklenerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulmuş makinelerde kullanılabilir.
- Fabrika sıfırlaması güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler, şifreli bir sürücüde ise orada olanı yeniden şifrelemeden parolayı değiştirir. Veriler hassassa, yeniden kurup makineyi devretmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın.
- Secure Boot'u açtıysanız sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınmış bir makine özgün önyükleyicisine geri döner, böylece bir sonraki sahibi Secure Boot'u baştan kurar.

## İmzalama Anahtarları

Her Omarchy ISO'su ve paketi imzalıdır, böylece indirdiğiniz şeyin Omarchy'nin yayımladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy depo paketleri için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` şeklindedir ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de onu içerir ve gelecekteki herhangi bir anahtar değişikliğinin makinenize ulaşma yoludur.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar; örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın önyükleyiciyi (Omarchy'yi başlatan küçük program) ve kernel'i başlatmadan önce imzalı olduklarını kontrol etmesini sağlar, böylece kurcalanmış hiçbir şey önyüklemede yüklenemez. Günlük kullanım için ona ihtiyacınız yoktur, ancak bazı oyunların vardır; örneğin [Fortnite](23-gaming.md#fortnite).

Çoğu Intel ve AMD PC'de ve TPM 2.0, ARM SMMU ve imzalı ARM64 kernel'i (`linux-omarchy-efi-signed`, örneğin desteklenen Snapdragon dizüstü bilgisayarlar) olan UEFI ARM64 makinelerde çalışır. Mac'lerde, Raspberry Pi'de, Steam Deck'te, HP ZBook Ultra G3a 16'da veya TPM 2.0 ya da UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerde kullanılamaz. ZBook'un Secure Boot ile çakışan bir uyku geçici çözümüne ihtiyacı vardır.

Kurmanın en kolay yolu, Omarchy menüsündeki (`Super + Space`) _Kurulum > Güvenlik > Secure Boot_ seçeneğidir; kurulum boyunca size rehberlik eder ve her yeniden başlatmadan sonra tekrar açılır. O menü öğesi orada değilse Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar, elle yapılan aynı şeydir. MSI kartlarda ayrıca [Secure Boot'u açma](#turn-on-secure-boot) bölümünün 4. adımındaki firmware ön ayarını kontrol edin.

Birkaç adım UEFI ayarlarınızda, eskiden BIOS denen firmware kurulum ekranında gerçekleşir. `systemctl reboot --firmware-setup` doğrudan ona yeniden başlatır.

### Başlamadan önce

Nelerden vazgeçtiğinizi bilin:

- Secure Boot açıkken hazırda bekletme çalışmaz.
- Bazı eski anlık görüntüler geri yüklenemez.

Ardından bunların her birini kontrol edin:

- **BitLocker'lı Windows mu?** UEFI ayarlarınızda herhangi bir şeyi değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- **Güncel misiniz?** `omarchy update` komutunu çalıştırın ve isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarınızda **TPM 2.0**'yi, bilgisayarınızdaki güvenlik yongasını (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve cihazların bellekte neye erişebileceğini sınırlayan **IOMMU**'yu (Intel VT-d veya AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI ayarlarınız buna izin vermelidir. Birçok Razer Blades gibi bazı dizüstü bilgisayarlar izin vermez ve henüz Secure Boot'u kullanamaz.
- **Hâlâ MBR diskli Limine'de misiniz?** Omarchy, Secure Boot için systemd-boot'a geçmeden önce EFI sistem bölümünüzü tutan disk GPT kullanmalıdır. Geçiş, MBR (`dos`) bulursa değişiklik yapmadan önce durur.
- **Hangi önyükleyici?** `omarchy boot backend` komutunu çalıştırın. `limine` diyorsa, aşağıdaki adımlar yerine menüyü kullanmak zorundasınız, çünkü önce bilgisayarınızı Secure Boot'un ihtiyaç duyduğu önyükleyici olan systemd-boot'a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Taşıma eski anlık görüntülerinizi siler ve Windows önyükleme menüsünden düşebilir, bu yüzden başlamadan önce bilgisayarınızın kendi önyükleme menüsünün Windows'u başlatabildiğinden emin olun.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmazsa hazırsınız. Bir sorun bildirirse düzeltin (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü tekrar çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız 3. adıma atlayın. Başka özel Secure Boot anahtarlarına güveniyorsanız burada durun ve o anahtarları yöneten kişiyle görüşün. Bunları temizlemek başka bir işletim sisteminin önyüklenmesini durdurabilir. Aksi takdirde `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizleyin, ardından kaydedip çıkın.

3. Omarchy'ye geri dönünce Secure Boot anahtarlarını kaydedin:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14'te, `systemctl reboot --firmware-setup` ile doğrudan UEFI ayarlarına yeniden başlatın ve Omarchy'yi önyüklemeden önce **Secure Boot** seçeneğini **Enabled** olarak ayarlayın. **Clear All Secure Boot Keys** işleminden hemen sonraki ilk önyüklemede HP firmware'i, yeni kaydedilen anahtarları bir kez silebilir (doğrudan UEFI'ye girerken bile); UEFI hâlâ **Platform Key: Not Enrolled** gösteriyorsa kaydetmeden çıkın, bir kez daha kaydedin, ardından UEFI'de **Secure Boot** seçeneğini etkinleştirin. Diğer modellerde normal şekilde yeniden başlatın.

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendi kendine açar. Sizinki açmazsa UEFI ayarlarınızda açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın.

   MSI kartlarda, UEFI ayarlarınızda **Secure Boot Preset** seçeneği varsa Secure Boot otomatik olarak açılmış olsa bile **Maximum Security** olarak ayarlandığından emin olun. Bunu, askıya aldıysanız BitLocker'ı sürdürmeden önce yapın. **Hardware/OS Compatibility** ön ayarı, imza kontrollerinde başarısız olan önyükleme bileşenlerine izin verebilir.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız Windows'a önyükleyin ve [tekrar açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seçin. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults** seçeneğini seçmeyin. Menü adları modeller arasında değişir, bu yüzden bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** seçeneğini etkinleştirin, ardından **Delete All Keys**. Custom Mode'u açık bırakın. InsydeH2O _Security_ menüsü olan modellerde (XPS 13 DX13260 gibi), **Secure Boot** seçeneğini **Enabled**, **Select Secure Mode** seçeneğini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** seçeneğini etkinleştirin ve **Delete all Keys** seçeneğini **YES** olarak ayarlayın; yeniden başlatmada gösterilen herhangi bir onay kodunu kabul edin. Bkz. [Sorun giderme](#troubleshooting). Masaüstünde grafik kartıyla sonrasında ekran başlangıçta siyah kalırsa monitörü bunun yerine anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, **Provision Factory Default Keys** seçeneğini kapatın, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (veya OmniBook'ta _Boot Options_): **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** seçeneğini açık bırakın. |

### Windows ve BitLocker

BitLocker, Windows'un disk şifrelemesidir ve önyükleme kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu yüzden Windows'u BitLocker ile de kullanıyorsanız Secure Boot'u kurarken askıya alın. (Burada askıya almak yeterlidir. Omarchy'yi Windows'un yanına kurmak farklıdır: bunun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yere kaydedin. Ardından, herhangi bir UEFI ayarını değiştirmeden önce Windows'da yönetici olarak bir terminal açın ve şunu çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı tekrar açmaya hazır olduğunuzda Windows'u bilgisayarınızın kendi önyükleme menüsünden başlatın ve bunu bir yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve **Secure Boot** seçeneğini **Disabled** olarak ayarlayın.
3. Omarchy'ye geri dönünce şunu çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız Windows'a önyükleyin ve [tekrar açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | DKMS modülleri, bilgisayarınızın kendisinin derlediği sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya Omarchy'nin imzalı sürümüyle değiştirin; örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open`. Xbox kontrol cihazları için `omarchy install gaming xbox-controllers` komutunu çalıştırın. İmzalı sürücülerin, tek kernel'iniz olarak `linux-omarchy`'ye ihtiyacı vardır ve güncellemelerden geri tutulmamalıdır. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0**'yi (Intel PTT veya AMD fTPM) açın. Bir PCR bank ayarı varsa **SHA-256** seçeneğini seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi** seçeneğini açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` komutunu çalıştırın ve yeniden başlatın. |
| Kayıt sırasında bir `immutable` anahtar hatası | Firmware'iniz yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kuruyorsanız **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullanın. |
| Kurulum sizden anahtarları temizlemenizi isteyip duruyor veya UEFI yalnızca **Audit Mode** sunuyor | Etkilenen Dell firmware'inde tüm Secure Boot anahtarlarını temizleyin ve UEFI'de **Audit Mode** seçeneğini seçin. XPS 13 DX13260 InsydeH2O firmware'inde (_Security_ sekmesi), **Secure Boot** seçeneğini **Enabled**, **Select Secure Mode** seçeneğini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** seçeneğini **Enabled** ve **Delete all Keys** seçeneğini **YES** olarak ayarlayın ve yeniden başlatmada gösterilen onay kodunu kabul edin. Firmware Audit Mode'dayken Secure Boot zorlaması kapalı kalır. Omarchy'yi önyükleyin ve _Setup > Security > Secure Boot_ seçeneğini açın. Sunulursa **Re-enroll Secure Boot keys** seçeneğini seçin, ardından **Enable Secure Boot now?** seçeneğini onaylayın ve sihirbazın yeniden başlatma talimatlarını izleyin. |
| Yeniden başlattıktan sonra `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot** seçeneğini açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç, Omarchy'nin önyükleme dosyalarını yeniden imzalamıştır. `sudo omarchy boot secure status` komutunu çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` komutunu kullanın. Hata kernel'i adlandırıyorsa `sudo pacman -S linux-omarchy` ile yeniden kurun. Yükleyiciyi adlandırıyorsa `sudo pacman -S systemd-boot-omarchy-signed` komutunu çalıştırın. Ardından `sudo omarchy boot rebuild` komutunu çalıştırın. Omarchy dosyalarında `sbctl sign` kullanmayın. |
| Fabrika sıfırlaması veya anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |
