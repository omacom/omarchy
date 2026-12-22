# การเล่นเกม

Omarchy ไม่ได้มีไว้แค่สำหรับ _pRoDUcTiVItY_ เท่านั้น แต่ยังมีไว้เพื่อความสนุกด้วย และจะมีอะไรสนุกไปกว่าการเล่นเกมอีก? ต้องขอบคุณผลงานอันน่าทึ่งของ Valve กับ [เลเยอร์ความเข้ากันได้ Proton](https://en.wikipedia.org/wiki/Proton_(software)) ซึ่งทำให้เกม Windows รันบน Linux ได้ ตอนนี้จึงมีเกมสมัยใหม่ที่เล่นได้หลายหมื่นเกมที่นี่ อ้อ แล้วรู้ไหมว่า [Steam Deck](https://store.steampowered.com/steamdeck/) จริง ๆ แล้วรัน Arch!

ตัวติดตั้งสำหรับเกมทุกตัวอยู่ภายใต้ _Install > Gaming_ ในเมนู Omarchy (`Super + Space`) และ _Remove > Gaming_ จะยกเลิกการติดตั้งใด ๆ เหล่านั้น เมื่อติดตั้งแล้ว คุณเริ่มใช้งานแต่ละตัวได้ด้วยการพิมพ์ชื่อของมันที่นั่น เหมือนกับแอปอื่น ๆ

| ตัวติดตั้ง | ใช้สำหรับอะไร | เครื่อง |
| --- | --- | --- |
| [Steam](#steam) | คลัง Steam ของคุณ โดยเกม Windows รันผ่าน Proton | ทั้งหมด |
| [Epic Games](#epic-games) | Epic Games Launcher รวมถึง Fortnite | x86 เท่านั้น |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 เท่านั้น |
| [Lutris](#lutris-windows-games) | เกม Windows จากร้านค้าอย่าง EA และ Ubisoft Connect | x86 เท่านั้น |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming และคลัง Epic ของคุณ | x86 เท่านั้น |
| [RetroArch](#retroarch) | การจำลองระบบคลาสสิก | ทั้งหมด |
| [Minecraft](#minecraft) | Minecraft | x86 เท่านั้น |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | การสตรีมบนคลาวด์จาก Microsoft | ทั้งหมด |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | การสตรีมบนคลาวด์จาก NVIDIA | x86 เท่านั้น |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | การสตรีมจาก PC สำหรับเล่นเกมของคุณเอง | ทั้งหมด |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope และ GameMode | ทั้งหมด |
| [Xbox Controllers](#xbox-controllers) | วิธีแก้ไขคอนโทรลเลอร์ไร้สายที่ไม่ยอมจับคู่ | ทั้งหมด |

ขณะที่เกมกำลังถูกโฟกัส เคอร์เซอร์เมาส์จะหลีกทางให้: มันจะซ่อนหลังจากอยู่นิ่งสองสามวินาที และกลับมาเมื่อคุณขยับเมาส์ สะดวกดีเวลาคุณเล่นด้วยคอนโทรลเลอร์

## Steam

ติดตั้ง [Steam](https://store.steampowered.com/) ด้วย _Install > Gaming > Steam_

โปรดทราบว่า Steam อาจใช้เวลา 10-20 วินาทีในการเริ่มทำงาน และมันจะไม่แสดงสัญญาณภาพใด ๆ ให้รู้ว่ากำลังโหลดอยู่

![ร้านค้า Steam กำลังรันบน Omarchy](images/gaming-steam.webp)

## Epic Games

ติดตั้ง [Epic Games Launcher](https://launcher.epicgames.com/) ด้วย _Install > Gaming > Epic Games_

### Fortnite

Fortnite รันบน Omarchy ในรุ่นเบต้าสำหรับ Linux ของ Epic บน PC Intel และ AMD ที่ตั้งค่า Secure Boot ไว้:

1. ตั้งค่า [Secure Boot](49-security.md#secure-boot)
2. ติดตั้ง Epic Games Launcher ลงชื่อเข้าใช้ และติดตั้ง Fortnite
3. เริ่ม Fortnite และทำตามข้อความแจ้งของ Easy Anti-Cheat ที่ปรากฏ

ทัวร์นาเมนต์ยังใช้ไม่ได้ในรุ่นเบต้าสำหรับ Linux ดู [คำถามที่พบบ่อยเกี่ยวกับรุ่นเบต้าสำหรับ Linux ของ Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)

## Battle.net

ติดตั้ง [Battle.net](https://eu.shop.battle.net/en-us) ด้วย _Install > Gaming > Battle.net_ นี่จะให้เกมอย่าง Diablo, Starcraft และ World of Warcraft แก่คุณในรูปแบบการติดตั้งแบบสแตนด์อโลนที่รันภายใต้ GE-Proton (Proton รุ่นที่ชุมชนสร้างขึ้น) จึงไม่จำเป็นต้องใช้ Steam, Lutris หรือ Heroic

![StarCraft กำลังรันผ่าน Battle.net](images/gaming-starcraft.webp)

## Lutris (เกม Windows)

ติดตั้ง [Lutris](https://lutris.net/) ด้วย _Install > Gaming > Lutris_ Lutris คือวิธีเล่นเกม Windows จากร้านค้าอย่าง EA และ Ubisoft Connect ที่ไม่มีตัวติดตั้งของตัวเองที่นี่

การติดตั้งค่อนข้างกระตุกไปหน่อย และบางครั้งดูเหมือนไม่มีอะไรเกิดขึ้นเลย ใจเย็น ๆ ไว้ มันกำลังทำงานอยู่เบื้องหลัง

## Heroic Launcher

ติดตั้ง [Heroic Launcher](https://heroicgameslauncher.com/) ด้วย _Install > Gaming > Heroic Launcher_ Heroic เป็นตัวเปิดเกมแบบโอเพนซอร์สสำหรับเกมจาก GOG และ Amazon Prime Gaming และมันยังรันคลัง Epic Games ของคุณได้ด้วย

เช่นเดียวกับ Lutris มันอาจรู้สึกช้าและกระตุกขณะติดตั้งเกม ให้เวลามันหน่อย

## RetroArch

ติดตั้ง [RetroArch](https://www.retroarch.com/) ด้วย _Install > Gaming > RetroArch_ มันมาพร้อม libretro cores ครบชุด (ตัวอีมิวเลเตอร์เอง) จึงครอบคลุมระบบคลาสสิกทั้งหมด

RetroArch ได้รับการตั้งค่าล่วงหน้าอย่างสมบูรณ์ด้วยเชดเดอร์ CRT Royale ที่สวยงาม เพื่อลุคย้อนยุคที่สมบูรณ์แบบ เมนูของมันเป็นภาพพระอาทิตย์ตกแบบพิกเซลอาร์ตเหนือตารางนีออน วาดด้วยสีของธีมปัจจุบันของคุณ พร้อมภาพปกกล่องอยู่ข้างแต่ละเกมเมื่อคุณสแกน ROMs ของคุณแล้ว สลับธีมแล้วเมนูจะตามไปในครั้งถัดไปที่คุณเริ่ม RetroArch

เริ่มต้นใช้งาน:

1. วางไฟล์ BIOS ของคุณลงใน `~/Games/bios` และ ROMs ของคุณลงใน `~/Games/roms`
2. เปิด RetroArch โดยกด `Super + Space` และพิมพ์ `retro`
3. สแกนไดเรกทอรี `~/Games/roms` แล้วคุณก็พร้อมเล่น

คุณยังให้เกมโปรดมีรายการของตัวเองในเมนู Omarchy ได้ด้วย _Install > Gaming > RetroArch Game Launcher_ ซึ่งให้คุณเลือก core และ ROM และกระโดดเข้าเกมได้โดยตรงจาก `Super + Space`

![เกมอาร์เคดกำลังรันใน RetroArch ด้วยฟิลเตอร์ CRT](images/gaming-retroarch.webp)

## Minecraft

ติดตั้ง Minecraft ด้วย _Install > Gaming > Minecraft_

เช่นเดียวกับ Steam มันอาจใช้เวลาสักพักหลังจากลงชื่อเข้าใช้หรือเริ่มทำงานกว่าหน้าจอถัดไปจะปรากฏ และคุณจะไม่ได้รับสัญญาณตอบรับใด ๆ ขณะที่รอ

![ตัวเปิดเกม Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

ติดตั้งเว็บแอป Xbox Cloud Gaming ด้วย _Install > Gaming > Xbox Cloud Gaming_ มันเป็น "แค่" เว็บแอปสำหรับบริการนี้ แต่มันเริ่มทำงานเร็วและรันได้ดีเยี่ยมที่ 1080p

ในพื้นที่ที่บริการนี้พร้อมให้บริการ Fortnite จะสตรีมได้ฟรีด้วยบัญชี Microsoft และแผน Game Pass ที่มี cloud play จะปลดล็อกแค็ตตาล็อกส่วนที่เหลือ

![คลัง Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

ติดตั้งบริการเกมบนคลาวด์ [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ด้วย _Install > Gaming > NVIDIA GeForce NOW_ อีกหนึ่งวิธีที่ยอดเยี่ยมในการเล่นเกมที่ไม่มีให้เล่นแบบเนทีฟบน Linux

![คลังเกม NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (การสตรีมเกมจาก PC)

ติดตั้ง [ไคลเอนต์ Moonlight](https://github.com/moonlight-stream/moonlight-qt) ด้วย _Install > Gaming > Moonlight_ แล้วคุณจะสตรีมเกมจาก PC Windows ที่รัน [Sunshine](https://app.lizardbyte.dev/Sunshine/) ได้

หากทั้งสองเครื่องเชื่อมต่อแบบมีสาย สตรีมจะรู้สึกเหมือนเล่นอยู่ในเครื่อง ตั้งค่าความละเอียดแบบเนทีฟ 120Hz และ bitrate สูงสุด แล้วคุณจะเล่นเกมที่มีเฉพาะบน Windows อย่าง Valorant หรือ Call of Duty จากเดสก์ท็อป Omarchy ของคุณได้

คุณยังเปลี่ยนเครื่อง Omarchy ให้เป็นโฮสต์ได้ด้วยการรัน `omarchy install service sunshine` ซึ่งจะติดตั้ง Sunshine และเปิดพอร์ตสำหรับการสตรีม Moonlight สำหรับ LAN และ Tailscale ของคุณ

## Gaming Tools

ติดตั้ง MangoHud, Gamescope และ GameMode ในครั้งเดียวด้วย _Install > Gaming > Gaming Tools_ คุณใช้พวกมันจากตัวเลือกการเปิดเกมของเกมใน Steam หรือตัวเปิดเกมอื่น:

| ตัวเลือกการเปิดเกม | ทำอะไร |
| --- | --- |
| `MANGOHUD=1 %command%` | แสดงโอเวอร์เลย์ที่มี FPS และเวลาเฟรม |
| `gamemoderun %command%` | ให้ความสำคัญกับเกมใน CPU |
| `gamescope -f -- %command%` | รันเกมแบบเต็มหน้าจอใน compositor ขนาดเล็กของมันเอง โดยแยกออกจากเดสก์ท็อป |

ออกจากระบบแล้วกลับเข้ามาใหม่หลังติดตั้ง เพื่อให้ GameMode ใช้การเพิ่มลำดับความสำคัญของมันได้

## แล็ปท็อปที่มี GPU สองตัว

แล็ปท็อปสำหรับเล่นเกมบางรุ่น อย่าง ASUS ROG Zephyrus G14 มีทั้ง GPU ในตัวที่กินไฟน้อย และ GPU แยกสำหรับเล่นเกม ในเครื่องเหล่านั้น เมนู Omarchy มีสวิตช์อยู่ภายใต้ _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ ใช้เฉพาะ GPU ในตัว และปิด GPU แยกไว้ ตัวนี้แหละสำหรับอายุแบตเตอรี่
- _Switch to dGPU_ กลับไปสู่โหมดไฮบริด ที่ GPU แยกพร้อมใช้งานสำหรับเกม

จะแสดงเฉพาะโหมดที่คุณไม่ได้ใช้งานอยู่เท่านั้น การเลือกมันจะขอให้คุณยืนยัน จากนั้นจะรีบูต เนื่องจากการเปลี่ยนแปลงจะมีผลเมื่อเริ่มระบบใหม่เท่านั้น ในครั้งแรก มันยังติดตั้งเครื่องมือ `supergfxctl` ที่ทำหน้าที่สลับให้ด้วย

จากเทอร์มินัล `omarchy device gpu hybrid` จะทำสิ่งเดียวกัน ในเครื่องที่มี GPU ตัวเดียว รายการนี้จะไม่ปรากฏในเมนูเลย

## Xbox Controllers

คอนโทรลเลอร์ Xbox ใช้งานได้ทันที เสียบตัวหนึ่งด้วยสาย USB หรือจับคู่ผ่าน Bluetooth (`Super + Ctrl + B`)

หากคอนโทรลเลอร์ไร้สายยังคงกะพริบหลังจับคู่ ให้รัน _Install > Gaming > Xbox Controllers_ หากมีอยู่ที่นั่น จากนั้นลืมคอนโทรลเลอร์แล้วจับคู่ใหม่ อุปกรณ์ Bluetooth อื่น ๆ อาจต้องจับคู่ใหม่ด้วยเช่นกัน

หากคุณติดตั้ง kernel อื่น หรือระงับ kernel ของ Omarchy ไม่ให้อัปเดต _Install > Gaming > Xbox Controllers_ จะเพิ่มการรองรับ Bluetooth ที่ใช้งานได้เฉพาะเมื่อปิด [Secure Boot](49-security.md#secure-boot) เท่านั้น หากต้องการเปลี่ยนไปใช้ไดรเวอร์ที่ลงนามแล้ว ให้กลับไปใช้แค่ kernel ของ Omarchy ปล่อยให้มันอัปเดต จากนั้นรัน `omarchy install gaming xbox-controllers`
