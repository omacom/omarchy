# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünya_'da _Gerçek İşler_ yapmak için kullanabileceğiniz, bir dizüstü bilgisayarı kaybetmenin bir güvenlik acil durumuna yol açamayacağı bir işletim sistemi olarak tasarlanmıştır. Kutudan çıkar çıkmaz, sizin hiçbir şey ayarlamanıza gerek kalmadan:

- **Güncel Omarchy ISO'su sisteminizi ve dosyalarınızı şifreler.** Standart Linux disk şifrelemesi olan LUKS kullanır. Bilgisayarınız kaybolur veya çalınırsa disk parolanız dosyalarınızı korur. Daha eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açık.** Bir ev ağının ihtiyaç duyduğu az miktardaki trafik dışında gelen tüm trafik engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızla ulaşır.** Omarchy'nin üzerine inşa edildiği dağıtım olan Arch, sürekli güncellenen bir dağıtım olduğu için herhangi bir güvenlik açığına yönelik düzeltme paketlendiği anda kullanılabilir. `omarchy update` komutunu çalıştırın ve düzeltmeye sahip olun.
- **Yazılımınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımınızın nereden geldiği](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebileceklerinizle ilgilidir: parolalarınız, makinenin bunları ne zaman soracağı, bir makineyi nasıl devredeceğiniz ve Secure Boot. Parmak izi ve FIDO2 ile oturum açma için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parola vardır: biri önyükleme sırasında sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum bunları aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Update > Password_ ikisini birlikte değiştirir, böylece aynı kalırlar. Önce geçerli sürücü parolasını, ardından yenisini sorar, sürücününkini değiştirir ve sonra oturum açma parolanızı ona uyacak şekilde ayarlar.

- Sürücü şifrelemesi olmayan bir makinede yalnızca oturum açma parolanızı değiştirir.
- Bir değişiklik yarıda kesilirse _Update > Password_ öğesini yeniden çalıştırın. Şu anda sürücünün kilidini açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı ona ayarlar.
- Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy drive password` komutunu çalıştırın.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz; bu en çok bir yapay zeka ajanı sizin için uzun bir sistem işini yaparken olur. _Setup > Security > Passwordless Sudo_ bunu açar ve siz kapatana kadar, yeniden başlatmalar arasında da açık kalır. Tüm bu süre boyunca üst çubuktaki diğer göstergelerin yanında kırmızı bir uyarı simgesi durur. Parolasız sudo'yu kapatmak için ona tıklayın veya komutu yeniden çalıştırın. Terminalden komut şudur: `omarchy security passwordless sudo`.

Komut bir yetkilendirme veya temizleme hatası bildirirse tekrar denemeden önce bunu çözün: bir hata, parolasız sudo'nun kapalı olduğu anlamına gelmez.

Bunu açık gözle değerlendirin: açıkken, kullanıcınız olarak çalışan her şey, sorulmadan root olarak her şeyi yapabilir. Bütün amacı budur ve bütün riski de budur.

## Disk kilidi

TPM 2.0 güvenlik çipine sahip bir bilgisayarda _Setup > Security > Disk Lock_, şifreli diskinizi bu bilgisayara bağlar. Başlangıçta yine aynı disk parolasını yazarsınız, ancak bu yalnızca çiple birlikte çalışır; böylece diski çıkaran veya kopyalayan biri onu yalnızca parolayla açamaz. Yeni bir kurulum, bilgisayar desteklediğinde bunu normalde kendiliğinden açar, ancak kendiniz hazırladığınız şifreli bir diskte kapalı bırakır.

Bunu açmak, diskte zaten yoksa size bir kurtarma anahtarı verir. Bunu parola yöneticinizde saklayın: çip sıfırlanır veya değiştirilirse diski açar. Kapatmak için Disk Lock öğesini yeniden seçin; diski başka bir bilgisayara taşımadan veya anakartı değiştirmeden önce bunu yapmalısınız. Terminalde `omarchy security tpm` aynı işi yapar.

## Parolasız oturum açma

Bazı makinelerin, disk parolasını yazacak kimse orada olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir ajana devrettiğiniz bir makine. _Setup > Security > Passwordless Login_, diskin kilidini açan bir anahtarı önyükleme görüntüsüne yerleştirir, böylece makine doğrudan masaüstünüze önyüklenir. Uyku modundan uyanırken de parolanızı sormayı bırakır. Siz o simgeye tıklayana veya kapatmak için yeniden çalıştırana kadar, üst çubukta kırmızı bir uyarı simgesiyle açık kalır; kapatmak anahtarı diskten kaldırır.

Açıkken şifreleme artık makineyi onu ele geçiren birine karşı korumaz: anahtar onunla birlikte gider. Yalnızca ihtiyaç duyduğunuz süre boyunca açık tutun. (Bu tür makinelerin müdahalesiz kurulumları için bkz. [katılımsız kurulumlar](06-unattended-installs.md).)

## SSH anahtarları

2016'dan beri çoğu dizüstü bilgisayara yerleşik olan güvenlik çipi TPM'ye sahip her bilgisayar, o çipe bağlı kendisine ait bir SSH anahtarına sahip olabilir. Gizli hiçbir şey bilgisayarlarınız arasında asla kopyalanmaz ve bir dizüstü bilgisayarı kaybetmek bir anahtarı kaldırmak anlamına gelir. Bu bilgisayarın ortak anahtarını görmek için `omarchy security ssh key` komutunu çalıştırın. İlk seferde bir tane oluşturur.

Anahtar, bir parola öbeği veya bir istem olmadan çalışır ve dosyası başka herhangi bir makinede işe yaramaz; bu nedenle kopyalanıp başka yerde kullanılamaz. Bu bilgisayarda sizin olarak çalışan bir program, çalıştığı sürece onu hâlâ kullanabilir. TPM anahtarları Ed25519 değil ECDSA'dır ve hem GitHub hem de OpenSSH bunu kabul eder.

Apple Silicon Mac gibi TPM'si olmayan bir bilgisayar Omarchy'den anahtar almaz. Bir parola öbeğiyle kendi anahtarınızı getirin.

Anahtarı bilgisayarlarınız arasında kullanmak için, SSH menüsünde Publish ve Revoke öğelerini göstermek üzere `gh auth login` ile oturum açın.

1. Her bilgisayarda _Setup > Security > SSH > Publish Key to GitHub_ öğesini seçin veya `omarchy security ssh publish` komutunu çalıştırın. Henüz yoksa anahtarı oluşturur, kopyalar ve eklemek için GitHub'un sayfasını açar. Bilgisayarları birbirinden ayırt edebilmek için bilgisayarın adıyla başlıklandırın. SSH üzerinden `git push` yapmanızı sağlayan da budur.
2. Oturum açmak istediğiniz bir bilgisayarda _Setup > Security > SSH > Allow Logins_ öğesini seçin ve anahtarlarınızı GitHub'dan almayı seçin.
3. Bir bilgisayar eklediğinizde veya kullanımdan kaldırdığınızda, oturum açtığınız bilgisayarlarda _Setup > Security > SSH > Sync Keys from GitHub_ öğesini seçin (veya `omarchy security ssh sync` komutunu çalıştırın). O zamandan beri yayınlanan anahtarları ekler ve GitHub'dan sildiklerinizi kaldırır. Elle eklediğiniz anahtarlara dokunulmaz. Her hesap kendi GitHub hesap ID'sine sabitlenir; böylece başka biri kullanıcı adınızı ele geçirirse senkronizasyon, onun anahtarlarını içeri almak yerine reddeder. Kendi hesabınızı yeniden adlandırdıktan sonra yeni adı senkronize edin.

Bir bilgisayarı kullanımdan kaldırmak veya kaybettiğiniz birinin erişimini kesmek için _Setup > Security > SSH > Revoke Key on GitHub_ öğesini seçin (veya `omarchy security ssh revoke` komutunu çalıştırın). GitHub'daki anahtarlarınızın sayfasını açar ve bu bilgisayarın parmak izini gösterir, böylece doğru olanı silebilir, ardından 3. adımdaki gibi senkronize edebilirsiniz. GitHub hesabınızdaki son anahtarı silerseniz senkronizasyon, sizi dışarıda bırakmak yerine reddeder; bu nedenle onun `github:` satırını `~/.ssh/authorized_keys` dosyasından elle kaldırın.

Senkronize edilmiş bir hesaptaki her anahtarın zaten yerel SSH kısıtlamaları varsa, senkronizasyon onun GitHub hesap ID'sini `~/.ssh/authorized_keys` içinde bir `# omarchy-ssh-sync` yorumuna kaydeder. Kısıtlanmış anahtarlarınızı korurken senkronizasyonu durdurmak için o yorumu kaldırın.

GitHub, kendisiyle bir yıldır kullanılmayan anahtarları kaldırır. Yalnızca diğer bilgisayarlarınızda oturum açan bir bilgisayar bu şekilde düşer ve sonraki senkronizasyon onun erişimini kaldırır.

## SSH ajanı

TPM'li bir bilgisayarda Omarchy kutudan çıkar çıkmaz bir SSH ajanı çalıştırır: bu bilgisayarın anahtarını tutan TPM ajanı. `ssh-add` ile eklediğiniz diğer anahtarlar onun arkasındaki OpenSSH'nin kendi ajanına gider, böylece tek bir ajan ikisine de hizmet verir ve bir anahtarın parola öbeğini oturum açma başına bir kez yazarsınız.

Daha önce eski gcr ajanını kurduysanız Omarchy ona dokunmadı. Geçiş yapmak için _Setup > Security > SSH > Switch to TPM_ öğesini seçin, ardından oturumu kapatıp yeniden açın. Bu bilgisayarın anahtarını oluşturur ve `~/.ssh/config` ssh'yi gcr'ye gönderiyorsa, o satırı TPM ajanına yönlendirir ve eski dosyayı `~/.ssh/config.bak` olarak saklar. gcr'nin anahtarlığınızdan kilidini açtığı bir anahtarın kilidini açmak için her oturum açıştan sonra `ssh-add path/to/private-key` komutunu çalıştırın.

SSH için 1Password kullanıyorsanız, `~/.ssh/config` içindeki `IdentityAgent` satırı ssh'yi bu bilgisayarın anahtarının yanından geçirir ve `omarchy security ssh key` bunu söyler. TPM anahtarını kullanmak için o satırı kaldırın veya ikisini de tutun: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`, TPM ajanının 1Password'ün anahtarlarına da ulaşmasına nasıl izin verileceğini gösterir.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilen gelen | Neden |
| --- | --- |
| 53317 numaralı bağlantı noktası | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Multicast DNS (5353 numaralı bağlantı noktası) | Yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlar. Ayrıca bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP keşfi | Yönlendiricinizden adres alma da dahil olmak üzere UFW'nin standart izinleri |
| Docker konteynerlerinden gelen DNS sorguları | Yalnızca Docker köprü adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın konteynerlerine verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalı**, siz onu _Setup > Security > SSH > Allow Logins_ aracılığıyla açana kadar; bu, SSH anahtarınızı yetkilendirir, parolalı oturum açmaları kapatır ve ancak ondan sonra 22 numaralı bağlantı noktasını açar (kaba kuvvete karşı hız sınırlı). Aynı menüdeki _Stop Logins_ onu yeniden kapatır.
- **Docker yanlışlıkla dünyaya bağlantı noktaları açamaz.** Omarchy, konteynerlerinizin açığa çıkmasını engellemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımınızın nereden geldiği

Varsayılan olarak Omarchy yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) paketlere ve kendi Omarchy Package Repository'sine dayanır. AUR'dan yazılım kurabilirsiniz, ancak temel kurulum bunu yapmaz. Üçüncü taraf tarayıcılar gibi yalnızca birkaç isteğe bağlı kurulum AUR'dan çeker.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch yansısı) Cloudflare'in CDN'sinde, onun DDoS korumasının arkasında barındırılır ve bu da onu kullanılabilir tutar. Her şey imzalıdır, bkz. [imzalama anahtarları](#signing-keys).

## Zaten kullandığınız bir makineyi devretme

Makinenizi başka birine devrediyorsanız onu yeniden kurmanız gerekmez. Omarchy menüsünde _Remove > Factory Reset_ öğesini çalıştırın, onaylamak için `reset` yazın, sorulursa sürücü şifreleme parolanızı girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, ana bilgisayar anahtarları ve hepsi. Geri gelen, ilk önyüklemedeki kurulum sihirbazıdır; yeni sahibinin kendi adını ve bir parolayı girmesine hazırdır, bu parola aynı zamanda şifreliyse sürücünün kilidini de açar.

Önce bilinmesi gereken üç şey:

- Kurulum programının aldığı temel [anlık görüntüyü](48-system-snapshots.md) geri yükleyerek çalışır, bu nedenle yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir.
- Fabrika ayarlarına sıfırlama güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler, şifreli bir sürücüde ise orada olanı yeniden şifrelemeden parolayı değiştirir. Veriler hassassa, yeniden kurup makineyi devretmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın.
- Secure Boot'u açtıysanız, sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınmış bir makine özgün önyükleyicisine geri döner, böylece sonraki sahibi Secure Boot'u baştan kurar.

## İmzalama Anahtarları

Her Omarchy ISO'su ve paketi imzalıdır, böylece indirdiğiniz şeyin Omarchy'nin yayınladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy depo paketleri için ortak anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` anahtarıdır ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve gelecekteki herhangi bir anahtar değişikliğinin makinenize ulaşma yoludur.

Herhangi bir ISO sürümünün imzasını URL'sine `.sig` ekleyerek bulabilirsiniz, örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Çin sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar, örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın önyükleyiciyi (Omarchy'yi başlatan küçük program) ve çekirdeği başlatmadan önce imzalı olduklarını kontrol etmesini sağlar, böylece kurcalanmış hiçbir şey önyüklemede yüklenemez. Günlük kullanım için buna ihtiyacınız yok, ancak [Fortnite](23-gaming.md#fortnite) gibi bazı oyunların var.

Çoğu Intel ve AMD PC'de ve TPM 2.0, ARM SMMU ve imzalı ARM64 çekirdeğine (`linux-omarchy-efi-signed`, desteklenen Snapdragon dizüstü bilgisayarlar gibi) sahip UEFI ARM64 makinelerde çalışır. Mac'lerde, Raspberry Pi'de, Steam Deck'te, HP ZBook Ultra G3a 16'da veya TPM 2.0 ya da UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerde kullanılamaz. ZBook, Secure Boot ile çakışan bir uyku geçici çözümüne ihtiyaç duyar.

Kurmanın en kolay yolu Omarchy menüsündeki (`Super + Space`) _Setup > Security > Secure Boot_ öğesidir; kurulum boyunca size rehberlik eder ve her yeniden başlatmadan sonra yeniden açılır. O menü öğesi orada değilse, Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar aynı işin elle yapılmasıdır. MSI anakartlarda, [Secure Boot'u açma](#turn-on-secure-boot) bölümünün 4. adımındaki üretici yazılımı ön ayarını da kontrol edin.

Birkaç adım, eskiden BIOS olarak adlandırılan üretici yazılımı kurulum ekranı olan UEFI ayarlarınızda gerçekleşir. `systemctl reboot --firmware-setup` doğrudan oraya yeniden başlatır.

### Başlamadan önce

Neyden vazgeçtiğinizi bilin:

- Secure Boot açıkken hazırda bekletme çalışmaz.
- Bazı eski anlık görüntüler geri yüklenemez.

Ardından bunların her birini kontrol edin:

- **BitLocker'lı Windows?** UEFI ayarlarınızda herhangi bir şey değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- **Güncel mi?** `omarchy update` komutunu çalıştırın ve isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarınızda bilgisayarınızdaki güvenlik çipi olan **TPM 2.0**'yi (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve cihazların bellekte neye ulaşabileceğini sınırlayan **IOMMU**'yu (Intel VT-d veya AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI ayarlarınız buna izin vermelidir. Birçok Razer Blade gibi bazı dizüstü bilgisayarlar izin vermez ve henüz Secure Boot kullanamaz.
- **Hâlâ MBR diskli Limine'de misiniz?** Omarchy, Secure Boot için systemd-boot'a geçmeden önce, EFI sistem bölümünüzü tutan diskin GPT kullanması gerekir. Geçiş, MBR (`dos`) bulursa değişiklik yapmadan durur.
- **Hangi önyükleyici?** `omarchy boot backend` komutunu çalıştırın. `limine` diyorsa, aşağıdaki adımlar yerine menüyü kullanmanız gerekir, çünkü önce bilgisayarınızı Secure Boot'un ihtiyaç duyduğu önyükleyici olan systemd-boot'a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Taşıma eski anlık görüntülerinizi siler ve Windows önyükleme menüsünden düşebilir, bu nedenle başlamadan önce bilgisayarınızın kendi önyükleme menüsünün Windows'u başlatabildiğinden emin olun.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmazsa hazırsınız. Bir sorun bildirirse düzeltin (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü yeniden çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız 3. adıma atlayın. Diğer özel Secure Boot anahtarlarına güveniyorsanız burada durun ve o anahtarları yöneten kişiyle görüşün. Bunları temizlemek başka bir işletim sisteminin önyüklenmesini durdurabilir. Aksi takdirde, `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizleyin, ardından kaydedip çıkın.

3. Omarchy'ye geri dönünce Secure Boot anahtarlarını kaydettirin:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14'te, `systemctl reboot --firmware-setup` ile doğrudan UEFI ayarlarına yeniden başlatın ve Omarchy'yi önyüklemeden önce **Secure Boot** öğesini **Enabled** olarak ayarlayın. **Clear All Secure Boot Keys** işleminden hemen sonraki ilk önyüklemede, HP üretici yazılımı yeni kaydedilen anahtarları bir kez silebilir (doğrudan UEFI'ye girerken bile); UEFI hâlâ **Platform Key: Not Enrolled** gösteriyorsa, kaydetmeden çıkın, bir kez daha kaydettirin, ardından UEFI'de **Secure Boot** öğesini etkinleştirin. Diğer modellerde normal şekilde yeniden başlatın.

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendiliğinden açar. Sizinki açmazsa, UEFI ayarlarınızda açın. ASUS anakartlarda ayrıca **OS Type** öğesini **Windows UEFI Mode** olarak ayarlayın.

   MSI anakartlarda, UEFI ayarlarınızda bir **Secure Boot Preset** seçeneği varsa, Secure Boot otomatik olarak açılsa bile **Maximum Security** olarak ayarlandığından emin olun. BitLocker'ı askıya aldıysanız, devam ettirmeden önce bunu yapın. **Hardware/OS Compatibility** ön ayarı, imza kontrollerinde başarısız olan önyükleme bileşenlerine izin verebilir.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız, Windows'a önyükleyin ve [yeniden açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seçin. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults** öğelerini seçmeyin. Menü adları modeller arasında değişir, bu nedenle bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** öğesini etkinleştirin, ardından **Delete All Keys**. Custom Mode'u açık bırakın. InsydeH2O _Security_ menüsüne sahip modellerde (XPS 13 DX13260 gibi), **Secure Boot** öğesini **Enabled**, **Select Secure Mode** öğesini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** öğesini etkinleştirin ve **Delete all Keys** öğesini **YES** olarak ayarlayın; yeniden başlatmada gösterilen onay kodunu kabul edin. Bkz. [Sorun giderme](#troubleshooting). Ekran kartı olan bir masaüstünde sonrasında ekran başlangıçta siyah kalırsa, monitörü bunun yerine anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** öğesini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** öğesini **Custom** olarak ayarlayın, **Provision Factory Default Keys** öğesini kapatın, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** öğesini **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** öğesini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (veya OmniBook'ta _Boot Options_): **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** öğesini açık bırakın. |

### Windows ve BitLocker

BitLocker, Windows'un disk şifrelemesidir ve önyükleme kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu nedenle Windows'u BitLocker ile de kullanıyorsanız, Secure Boot'u kurarken onu askıya alın. (Burada askıya almak yeterlidir. Omarchy'yi Windows'un yanına kurmak farklıdır: bunun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yere kaydedin. Ardından, herhangi bir UEFI ayarını değiştirmeden önce, Windows'ta yönetici olarak bir terminal açın ve şunu çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı yeniden açmaya hazır olduğunuzda, Windows'u bilgisayarınızın kendi önyükleme menüsünden başlatın ve bunu yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız, önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve **Secure Boot** öğesini **Disabled** olarak ayarlayın.
3. Omarchy'ye geri dönünce şunu çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız, Windows'a önyükleyin ve [yeniden açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | DKMS modülleri bilgisayarınızın kendisinin derlediği sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki kalan klasörünü kaldırın veya onu Omarchy'nin imzalı sürümüyle değiştirin, örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open`. Xbox kontrol cihazları için `omarchy install gaming xbox-controllers` komutunu çalıştırın. İmzalı sürücüler, `linux-omarchy`'nin tek çekirdeğiniz olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0** (Intel PTT veya AMD fTPM) öğesini açın. Bir PCR bank ayarı varsa **SHA-256** öğesini seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi** öğesini açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` komutunu çalıştırın ve yeniden başlatın. |
| Kayıt sırasında bir `immutable` anahtar hatası | Üretici yazılımınız yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kuruyorsanız, **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullanın. |
| Kurulum anahtarları temizlemenizi istemeye devam ediyor veya UEFI yalnızca **Audit Mode** sunuyor | Etkilenen Dell üretici yazılımında, tüm Secure Boot anahtarlarını temizleyin ve UEFI'de **Audit Mode** öğesini seçin. XPS 13 DX13260 InsydeH2O üretici yazılımında (_Security_ sekmesi), **Secure Boot** öğesini **Enabled**, **Select Secure Mode** öğesini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** öğesini **Enabled** ve **Delete all Keys** öğesini **YES** olarak ayarlayın ve yeniden başlatmada gösterilen onay kodunu kabul edin. Üretici yazılımı Audit Mode'dayken Secure Boot zorlaması kapalı kalır. Omarchy'yi önyükleyin ve _Setup > Security > Secure Boot_ öğesini açın. Sunulursa **Re-enroll Secure Boot keys** öğesini seçin, ardından **Enable Secure Boot now?** öğesini onaylayın ve sihirbazın yeniden başlatma talimatlarını izleyin. |
| Yeniden başlatma sonrasında `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot** öğesini açın. ASUS anakartlarda ayrıca **OS Type** öğesini **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç Omarchy'nin önyükleme dosyalarını yeniden imzaladı. `sudo omarchy boot secure status` komutunu çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` kullanın. Hata çekirdeği adlandırıyorsa, onu `sudo pacman -S linux-omarchy` ile yeniden kurun. Yükleyiciyi adlandırıyorsa `sudo pacman -S systemd-boot-omarchy-signed` komutunu çalıştırın. Ardından `sudo omarchy boot rebuild` komutunu çalıştırın. Omarchy'nin dosyalarında `sbctl sign` kullanmayın. |
| Fabrika ayarlarına sıfırlama veya anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |
