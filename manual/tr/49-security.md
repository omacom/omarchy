# Güvenlik

Omarchy, güvenliği son derece ciddiye alır. Bu, _Gerçek Dünya_’da _Gerçek İş_ yapmak için kullanabileceğiniz bir işletim sistemi olacak şekilde tasarlanmıştır; burada bir dizüstü bilgisayarı kaybetmek bir güvenlik acil durumuna yol açmamalıdır. Kutudan çıkar çıkmaz, sizin hiçbir şey kurmanıza gerek kalmadan:

- **Güncel Omarchy ISO’su sisteminizi ve dosyalarınızı şifreler.** Standart Linux disk şifrelemesi olan LUKS’u kullanır. Bilgisayarınız kaybolur veya çalınırsa disk parolanız dosyalarınızı korur. Eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açıktır.** Bir ev ağının ihtiyaç duyduğu az sayıdaki istisna dışında gelen tüm trafik engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızla gelir.** Omarchy’nin üzerine inşa edildiği dağıtım olan Arch, sürekli güncellenen (rolling) bir dağıtımdır; bu yüzden herhangi bir güvenlik açığının düzeltmesi paketlenir paketlenmez kullanılabilir olur. `omarchy update` komutunu çalıştırırsınız ve düzeltmeye sahip olursunuz.
- **Yazılımınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımınızın geldiği yer](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebileceklerinizle ilgilidir: parolalarınız, makinenin bunları ne zaman sorduğu, bir makineyi nasıl devredeceğiniz ve Secure Boot. Parmak izi ve FIDO2 ile oturum açma için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarınızı değiştirme

Şifreli bir kurulumun iki parolası vardır: biri önyüklemede sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum ikisini de aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Güncelleme > Parola_, ikisini birlikte değiştirir; böylece aynı kalırlar. Önce geçerli sürücü parolasını, sonra yenisini sorar, sürücününkini değiştirir ve ardından oturum açma parolanızı buna uyacak şekilde ayarlar.

- Sürücü şifrelemesi olmayan bir makinede yalnızca oturum açma parolanızı değiştirir.
- Bir değişiklik yarıda kesilirse _Güncelleme > Parola_’yı tekrar çalıştırın. Artık sürücünün kilidini açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı ona ayarlar.
- Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy drive password` komutunu çalıştırın.

## Parolasız sudo

Bazen `sudo`’nun sormayı bırakmasını istersiniz; en sık da bir AI agent sizin için uzun bir sistem işi yaparken. _Kurulum > Güvenlik > Parolasız Sudo_ bunu açar ve siz kapatana kadar, yeniden başlatmalardan sonra da açık kalır. Bir uyarı simgesi, çoğu temada kırmızı, tüm süre boyunca üst çubuktaki diğer göstergelerin yanında durur. Parolasız sudo’yu kapatmak için ona tıklayın veya komutu tekrar çalıştırın. Terminalden karşılığı `omarchy security passwordless sudo` komutudur.

Komut bir yetkilendirme veya temizleme hatası bildirirse tekrar denemeden önce bunu çözün: bir hata, parolasız sudo’nun kapalı olduğu anlamına gelmez.

Bu konuda gözünüz açık olsun: açıkken, kullanıcınız olarak çalışan her şey sorulmadan root olarak her şeyi yapabilir. Zaten bütün mesele budur; bütün risk de budur.

## Disk kilidi

TPM 2.0 güvenlik çipi olan bir bilgisayarda _Kurulum > Güvenlik > Disk Kilidi_, şifreli diskinizi bu bilgisayara bağlar. Başlangıçta hâlâ aynı disk parolasını yazarsınız, ancak bu parola yalnızca çiple birlikte çalışır; böylece diski çıkaran veya kopyalayan biri onu yalnızca parolayla açamaz. Yeni bir kurulum, bilgisayar desteklediğinde bunu normalde kendiliğinden açar, ancak kendiniz hazırladığınız şifreli bir diskte kapalı bırakır.

Onu açmak, diskte zaten yoksa size bir kurtarma anahtarı verir. Parola yöneticinize kaydedin: çip sıfırlanır veya değiştirilirse diski o açar. Kapatmak için Disk Kilidi’ni tekrar seçin; diski başka bir bilgisayara taşımadan veya anakartı değiştirmeden önce bunu yapmalısınız. Terminalde `omarchy security tpm` aynı şeyi yapar.

## Parolasız oturum açma

Bazı makinelerin, disk parolasını yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir agent’a teslim ettiğiniz bir makine. _Kurulum > Güvenlik > Parolasız Oturum Açma_, diskin kilidini açan bir anahtarı önyükleme görüntüsüne yerleştirir; böylece makine doğrudan masaüstünüze önyüklenir. Uykudan uyanma da parolanızı sormayı bırakır. Siz o simgeye tıklayana veya kapatmak için onu tekrar çalıştırana kadar açık kalır ve üst çubukta bir uyarı simgesi gösterir; kapatmak anahtarı diskten kaldırır.

Açıkken şifreleme, makineyi onu alan birine karşı artık korumaz: anahtar onunla birlikte gider. Yalnızca ihtiyacınız olduğu sürece açık bırakın. (Bu tür makinelerin el değmeden kurulumları için bkz. [gözetimsiz kurulumlar](06-unattended-installs.md).)

## SSH anahtarları

2016’dan beri çoğu dizüstü bilgisayara yerleştirilen güvenlik çipi olan TPM’ye sahip her bilgisayarın, o çipe bağlı kendi SSH anahtarı olabilir. Bilgisayarlarınız arasında gizli hiçbir şey asla kopyalanmaz ve bir dizüstü bilgisayarı kaybetmek tek bir anahtarı kaldırmak anlamına gelir. Bu bilgisayarın ortak anahtarını görmek için `omarchy security ssh key` komutunu çalıştırın. İlk seferde bir tane oluşturur.

Anahtar, parola cümlesi veya istem olmadan çalışır ve dosyası başka herhangi bir makinede işe yaramaz; böylece kopyalanıp başka yerde kullanılamaz. Bu bilgisayarda siz olarak çalışan bir program, çalışırken onu yine de kullanabilir. TPM anahtarları Ed25519 değil ECDSA’dır; GitHub ve OpenSSH ikisi de bunu kabul eder.

Apple Silicon Mac gibi TPM’si olmayan bir bilgisayar Omarchy’den anahtar almaz. Parola cümlesiyle kendi anahtarınızı getirin.

Anahtarı bilgisayarlarınız arasında kullanmak için `gh auth login` ile oturum açarak SSH menüsünde Publish ve Revoke seçeneklerini gösterin.

1. Her bilgisayarda _Kurulum > Güvenlik > SSH > Anahtarı GitHub’da Yayımla_ seçeneğini seçin veya `omarchy security ssh publish` komutunu çalıştırın. Henüz yoksa anahtarı oluşturur, kopyalar ve eklemek için GitHub sayfasını açar. Onu bilgisayarın adıyla başlıklandırın; böylece ayırt edebilirsiniz. `git push` işlemini SSH üzerinden yapmanızı sağlayan da budur.
2. Oturum açmak istediğiniz bir bilgisayarda _Kurulum > Güvenlik > SSH > Oturum Açmalara İzin Ver_ seçeneğini seçin ve anahtarlarınızı GitHub’dan almayı seçin.
3. Bir bilgisayar eklediğinizde veya emekliye ayırdığınızda, oturum açtıklarınızda _Kurulum > Güvenlik > SSH > Anahtarları GitHub’dan Senkronize Et_ seçeneğini seçin (veya `omarchy security ssh sync` komutunu çalıştırın). O zamandan beri yayımlanan anahtarları ekler ve GitHub’dan sildiklerinizi kaldırır. El ile eklediğiniz anahtarlara dokunulmaz. Her hesap GitHub hesap ID’sine sabitlenir; böylece başka biri kullanıcı adınızı ele geçirirse senkronizasyon, onun anahtarlarını içeri almak yerine reddeder. Kendi hesabınızı yeniden adlandırdıktan sonra yeni adı senkronize edin.

Bir bilgisayarı emekliye ayırmak veya kaybettiğiniz birinin erişimini kesmek için _Kurulum > Güvenlik > SSH > Anahtarı GitHub’da İptal Et_ seçeneğini seçin (veya `omarchy security ssh revoke` komutunu çalıştırın). GitHub’daki anahtarlarınızın sayfasını açar ve bu bilgisayarın parmak izini gösterir; böylece doğru olanı silebilir, ardından 3. adımdaki gibi senkronize edebilirsiniz. GitHub hesabınızdaki son anahtarı silerseniz senkronizasyon, sizi dışarıda bırakmak yerine reddeder; bu yüzden onun `github:` satırını `~/.ssh/authorized_keys` dosyasından el ile kaldırın.

Senkronize edilmiş bir hesaptaki her anahtarın zaten yerel SSH kısıtlamaları varsa senkronizasyon, GitHub hesap ID’sini `~/.ssh/authorized_keys` içinde bir `# omarchy-ssh-sync` yorumuna kaydeder. Kısıtlı anahtarlarınızı korurken senkronizasyonu durdurmak için o yorumu kaldırın.

GitHub, kendisiyle bir yıldır kullanılmayan anahtarları kaldırır. Yalnızca diğer bilgisayarlarınıza oturum açan bir bilgisayar bu şekilde düşer ve sonraki senkronizasyon onun erişimini kaldırır.

## SSH agent

TPM’si olan bir bilgisayarda Omarchy, kutudan çıkar çıkmaz bir SSH agent çalıştırır: bu bilgisayarın anahtarını tutan TPM agent. `ssh-add` ile eklediğiniz diğer anahtarlar, arkasında OpenSSH’nin kendi agent’ına gider; böylece tek bir agent ikisine de hizmet eder ve bir anahtarın parola cümlesini oturum başına bir kez yazarsınız.

Daha önce eski gcr agent’ı kurduysanız Omarchy ona dokunmamıştır. Taşınmak için _Kurulum > Güvenlik > SSH > TPM’ye Geç_ seçeneğini seçin, ardından oturumu kapatıp tekrar açın. Bu bilgisayarın anahtarını oluşturur ve `~/.ssh/config` ssh’yi gcr’ye gönderiyorsa o satırı TPM agent’a yönlendirir ve eski dosyayı `~/.ssh/config.bak` olarak saklar. gcr’nin anahtarlığınızdan kilidini açtığı bir anahtarın kilidini açmak için her oturum açıştan sonra `ssh-add path/to/private-key` komutunu çalıştırın.

SSH için 1Password kullanıyorsanız `~/.ssh/config` içindeki `IdentityAgent` satırı ssh’yi bu bilgisayarın anahtarının ötesine gönderir ve `omarchy security ssh key` bunu söyler. TPM anahtarını kullanmak için o satırı kaldırın veya ikisini de koruyun: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`, TPM agent’ın 1Password anahtarlarına da nasıl ulaşacağını gösterir.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilenler | Neden |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Multicast DNS (port 5353) | Yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlar. Bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP keşfi | Yönlendiricinizden adres almak da dahil UFW’nin standart izinleri |
| Docker konteynerlerinden DNS sorguları | Yalnızca Docker köprü adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker’ın konteynerlerine verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalıdır**; _Kurulum > Güvenlik > SSH > Oturum Açmalara İzin Ver_ ile açana kadar. Bu, SSH anahtarınızı yetkilendirir, parolayla oturum açmayı kapatır ve ancak ondan sonra port 22’yi açar (kaba kuvvete karşı hız sınırlamalıdır). Aynı menüdeki _Oturum Açmaları Durdur_ onu tekrar kapatır.
- **Docker kazara dünyaya port açamaz.** Omarchy, konteynerlerinizin açığa çıkmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımınızın geldiği yer

Varsayılan olarak Omarchy, yalnızca Arch’ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM’nin) paketlere ve kendi Omarchy Package Repository’sine güvenir. Yerleşik tarayıcı ve düzenleyici kurulumcuları da bu depoları kullanır. _Kur > AUR_ ile AUR’dan yine de yazılım kurabilirsiniz.

Omarchy’nin dağıtım altyapısı (ISO’lar, Omarchy paketleri, Arch yansısı) Cloudflare’in CDN’sinde, onun DDoS korumasının arkasında barındırılır; bu da onu kullanılabilir tutar. Her şey imzalıdır, bkz. [imzalama anahtarları](#signing-keys).

## Zaten kullandığınız bir makineyi devretme

Makinenizi başkasına veriyorsanız onu yeniden kurmanız gerekmez. Omarchy menüsünde _Kaldır > Fabrika Sıfırlaması_ seçeneğini çalıştırın, onaylamak için `reset` yazın, istenirse sürücü şifreleme parolanızı girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, host anahtarları ve hepsi. Geri gelen, ilk önyüklemedeki kurulum sihirbazıdır; yeni sahibinin kendi adını ve bir parolayı girmesine hazırdır; bu parola, şifreliyse sürücünün kilidini de açar.

Önce bilinmesi gereken üç şey:

- Kurulumcunun aldığı temel [anlık görüntü](48-system-snapshots.md) geri yüklenerek çalışır; bu yüzden yalnızca Omarchy ISO’sundan kurulan makinelerde kullanılabilir.
- Fabrika sıfırlaması güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler, şifreli bir sürücüde ise orada olanı yeniden şifrelemeden parolayı değiştirir. Veriler hassassa makineyi yeniden kurup devretmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın.
- Secure Boot’u açtıysanız sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot’a taşınmış bir makine özgün önyükleyicisine geri döner; böylece sonraki sahibi Secure Boot’u baştan kurar.

## İmzalama Anahtarları

Her Omarchy ISO’su ve paketi imzalıdır; böylece indirdiğiniz şeyin Omarchy’nin yayımladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy depo paketleri için ortak anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` anahtarıdır ([openpgp.org’da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de onu içerir ve gelecekteki herhangi bir anahtar değişikliğinin makinenize ulaşma yoludur.

Herhangi bir ISO sürümünün imzasını, URL’sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China sürümünün ISO’ları bunun yerine `omarchy-cn` ile başlar; örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın önyükleyiciyi (Omarchy’yi başlatan küçük programı) ve kernel’ı başlatmadan önce imzalı olduklarını kontrol etmesini sağlar; böylece kurcalanmış hiçbir şey önyüklemede yüklenemez. Günlük kullanım için ona ihtiyacınız yoktur, ancak bazı oyunların vardır; örneğin [Fortnite](23-gaming.md#fortnite).

Çoğu Intel ve AMD PC’de ve TPM 2.0, ARM SMMU ve imzalı ARM64 kernel’ı (`linux-omarchy-efi-signed`, örneğin desteklenen Snapdragon dizüstü bilgisayarlar) olan UEFI ARM64 makinelerde çalışır. Mac’lerde, Raspberry Pi’da, Steam Deck’te veya TPM 2.0 ya da UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerde kullanılamaz.

Kurmanın en kolay yolu Omarchy menüsündeki (`Super + Space`) _Kurulum > Güvenlik > Secure Boot_ seçeneğidir; kurulumda size rehberlik eder ve her yeniden başlatmadan sonra tekrar açılır. O menü öğesi orada değilse Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar aynı şeyin el ile yapılmış hâlidir. MSI kartlarda ayrıca [Secure Boot’u açma](#turn-on-secure-boot) bölümünün 4. adımındaki donanım yazılımı ön ayarını kontrol edin.

Birkaç adım UEFI ayarlarınızda, eskiden BIOS denen donanım yazılımı kurulum ekranında gerçekleşir. `systemctl reboot --firmware-setup` doğrudan oraya yeniden başlatır.

### Başlamadan önce

Nelerden vazgeçtiğinizi bilin:

- Secure Boot açıkken hazırda bekletme (hibernation) çalışmaz.
- Bazı eski anlık görüntüler geri yüklenemez.

Ardından bunların her birini kontrol edin:

- **BitLocker’lı Windows mu?** UEFI ayarlarınızda herhangi bir şey değiştirmeden önce [BitLocker’ı askıya alın](#windows-and-bitlocker).
- **Güncel misiniz?** `omarchy update` komutunu çalıştırın ve isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarınızda **TPM 2.0**’yi, bilgisayarınızdaki güvenlik çipini (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve cihazların bellekte neye ulaşabileceğini sınırlayan **IOMMU**’yu (Intel VT-d veya AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI ayarlarınız buna izin vermelidir. Birçok Razer Blades gibi bazı dizüstü bilgisayarlar vermez ve henüz Secure Boot kullanamaz.
- **Hâlâ MBR diskli Limine’da mısınız?** Omarchy Secure Boot için systemd-boot’a geçmeden önce EFI sistem bölümünüzü tutan disk GPT kullanmalıdır. MBR (`dos`) bulursa geçiş, değişiklik yapmadan önce durur.
- **Hangi önyükleyici?** `omarchy boot backend` komutunu çalıştırın. `limine` derse aşağıdaki adımlar yerine menüyü kullanmanız gerekir; çünkü önce bilgisayarınızı Secure Boot’un ihtiyaç duyduğu önyükleyici olan systemd-boot’a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Taşıma eski anlık görüntülerinizi siler ve Windows önyükleme menüsünden düşebilir; bu yüzden başlamadan önce bilgisayarınızın kendi önyükleme menüsünün Windows’u başlatabildiğinden emin olun.

### Secure Boot’u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmazsa hazırsınız. Bir sorun bildirirse düzeltin (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü tekrar çalıştırın.

2. Omarchy Secure Boot’u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız 3. adıma geçin. Başka özel Secure Boot anahtarlarına güveniyorsanız burada durun ve o anahtarları yöneten kişiyle kontrol edin. Onları değiştirmek başka bir işletim sisteminin önyüklenmesini durdurabilir. Aksi hâlde `systemctl reboot --firmware-setup` ile UEFI ayarlarına yeniden başlatın ve Setup Mode’a girmek için aşağıda donanım yazılımınıza ait adımları izleyin. Son değişikliklerinizi kaydedin ve Omarchy’yi önyükleyin.

3. Omarchy’ye geri döndüğünüzde Secure Boot anahtarlarını kaydedin:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14’te `systemctl reboot --firmware-setup` ile doğrudan UEFI ayarlarına yeniden başlatın ve Omarchy’yi önyüklemeden önce **Secure Boot** seçeneğini **Enabled** olarak ayarlayın. **Clear All Secure Boot Keys** işleminden hemen sonraki ilk önyüklemede HP donanım yazılımı, yeni kaydedilen anahtarları bir kez silebilir (doğrudan UEFI’ye girerken bile); UEFI hâlâ **Platform Key: Not Enrolled** gösteriyorsa kaydetmeden çıkın, bir kez daha kaydedin, ardından UEFI’de **Secure Boot** seçeneğini etkinleştirin. Diğer modellerde normal şekilde yeniden başlatın.

4. Çoğu bilgisayar bundan sonra Secure Boot’u kendiliğinden açar. Sizinki açmazsa UEFI ayarlarınızda açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın.

   MSI kartlarda, UEFI ayarlarınızda **Secure Boot Preset** seçeneği varsa Secure Boot otomatik olarak açılmış olsa bile **Maximum Security** olarak ayarlandığından emin olun. Bunu, askıya aldıysanız BitLocker’ı sürdürmeden önce yapın. **Hardware/OS Compatibility** ön ayarı, imza kontrollerinde başarısız olan önyükleme bileşenlerine izin verebilir.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker’ı askıya aldıysanız Windows’a önyükleyin ve [tekrar açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

Setup Mode’a girmek için donanım yazılımınıza ait adımları kullanın. Diğer markalarda **tüm** Secure Boot anahtarlarını temizleyen seçeneği seçin. **Restore Factory Keys** seçeneğini yalnızca o adımlar gerektirdiğinde seçin. **Reset All Keys** ve **Reset BIOS Defaults** seçeneklerinden kaçının. Menü adları modeller arasında değişir; bu yüzden seçeneği bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** seçeneğini etkinleştirin, ardından **Delete All Keys**. Custom Mode’u açık bırakın. InsydeH2O _Security_ menüsü olan modellerde (XPS 13 DX13260 gibi), **Secure Boot** seçeneğini **Enabled**, **Select Secure Mode** seçeneğini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** seçeneğini etkinleştirin ve **Delete all Keys** seçeneğini **YES** olarak ayarlayın; yeniden başlatmada gösterilen onay kodunu kabul edin. Bkz. [Sorun giderme](#troubleshooting). Daha sonra ekran kartı olan bir masaüstünde başlangıçta ekran siyah kalırsa monitörü bunun yerine anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, **Provision Factory Default Keys** seçeneğini kapatın, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır yanıtını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** seçeneğini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (veya OmniBook’ta _Boot Options_): **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > PK Options_: yalnızca **Platform Key (PK)** anahtarını silin. PK’yi silerken **Enforce Secure Boot** seçeneğini olduğu gibi bırakın. Etkilenen donanım yazılımında Secure Boot durumunu Linux’tan gizleyebilen **Erase all Secure Boot Settings** seçeneğinden kaçının. Anahtarları zaten sildiyseniz **Enforce Secure Boot** seçeneğini kapatın, **Restore Secure Boot to Factory Settings** seçeneğini seçin, ardından kaydedin ve Omarchy’yi bir kez önyükleyin. PK’yi silmek için donanım yazılımına dönün ve Omarchy anahtarlarını kaydedene kadar **Enforce Secure Boot** seçeneğini kapalı bırakın. Kaydedip yeniden başlattıktan sonra Secure Boot kapalı kalırsa UEFI’de **Enforce Secure Boot** seçeneğini tekrar açın. |

### Windows ve BitLocker

BitLocker, Windows’un disk şifrelemesidir ve önyükleme kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu yüzden Windows’u BitLocker ile de kullanıyorsanız Secure Boot’u kurarken onu askıya alın. (Burada askıya almak yeterlidir. Omarchy’yi Windows’un yanına kurmak farklıdır: bunun için BitLocker’ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yere kaydedin. Ardından herhangi bir UEFI ayarını değiştirmeden önce Windows’ta yönetici olarak bir terminal açın ve şunu çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker’ı tekrar açmaya hazır olduğunuzda Windows’u bilgisayarınızın kendi önyükleme menüsünden başlatın ve bunu bir yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot’u kapatma

1. Windows’u BitLocker ile kullanıyorsanız önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarına yeniden başlatın ve **Secure Boot** seçeneğini **Disabled** olarak ayarlayın.
3. Omarchy’ye geri döndüğünüzde şunu çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker’ı askıya aldıysanız Windows’a önyükleyin ve [tekrar açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden söz ediyor | DKMS modülleri, bilgisayarınızın kendisinin derlediği sürücülerdir ve Secure Boot onları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya Omarchy’nin imzalı sürümüyle değiştirin; örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open`. Xbox kontrol cihazları için `omarchy install gaming xbox-controllers` komutunu çalıştırın. İmzalı sürücülerin, tek kernel’ınızın `linux-omarchy` olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0** (Intel PTT veya AMD fTPM) seçeneğini açın. Bir PCR bank ayarı varsa **SHA-256** seçeneğini seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi** seçeneğini açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` komutunu çalıştırın ve yeniden başlatın. |
| Kayıt sırasında bir `immutable` anahtar hatası | Mevcut bir donanım yazılımı anahtarı kaydı engelliyor olabilir. Yeni anahtarlarla kuruyorsanız Setup Mode’a girmek için [donanım yazılımınıza ait talimatları](#clearing-secure-boot-keys) izleyin. |
| Kurulum anahtarları temizlemenizi istemeye devam ediyor veya UEFI yalnızca **Audit Mode** sunuyor | Etkilenen Dell donanım yazılımında tüm Secure Boot anahtarlarını temizleyin ve UEFI’de **Audit Mode** seçeneğini seçin. XPS 13 DX13260 InsydeH2O donanım yazılımında (_Security_ sekmesi), **Secure Boot** seçeneğini **Enabled**, **Select Secure Mode** seçeneğini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** seçeneğini **Enabled** ve **Delete all Keys** seçeneğini **YES** olarak ayarlayın ve yeniden başlatmada gösterilen onay kodunu kabul edin. Donanım yazılımı Audit Mode’dayken Secure Boot zorlaması kapalı kalır. Omarchy’yi önyükleyin ve _Kurulum > Güvenlik > Secure Boot_ seçeneğini açın. Sunulursa **Re-enroll Secure Boot keys** seçeneğini seçin, ardından **Enable Secure Boot now?** seçeneğini onaylayın ve sihirbazın yeniden başlatma talimatlarını izleyin. |
| Yeniden başlatmadan sonra `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot** seçeneğini açın. ASUS kartlarda ayrıca **OS Type** seçeneğini **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç, Omarchy’nin önyükleme dosyalarını yeniden imzalamıştır. `sudo omarchy boot secure status` komutunu çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` komutunu kullanın. Hata kernel’ın adını veriyorsa `sudo pacman -S linux-omarchy` ile yeniden kurun. Yükleyicinin adını veriyorsa `sudo pacman -S systemd-boot-omarchy-signed` komutunu çalıştırın. Ardından `sudo omarchy boot rebuild` komutunu çalıştırın. Omarchy dosyalarında `sbctl sign` kullanmayın. |
| Fabrika sıfırlaması veya anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot’u kapatın](#turn-off-secure-boot). |
