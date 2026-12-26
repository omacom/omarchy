# การเล่นเกม

Omarchy ไม่ได้มีไว้เพื่อ _pRoDUcTiVItY_ เท่านั้น แต่ยังเอาไว้สนุกด้วย แล้วจะมีอะไรสนุกไปกว่าการเล่นเกมอีกล่ะ? ต้องขอบคุณผลงานอันน่าทึ่งของ Valve กับ [เลเยอร์ความเข้ากันได้ Proton](https://en.wikipedia.org/wiki/Proton_(software)) ซึ่งทำให้เกม Windows รันบน Linux ได้ ตอนนี้จึงมีเกมสมัยใหม่ที่เล่นได้หลายหมื่นเกมที่นี่ อ้อ แล้วรู้ไหมว่า [Steam Deck](https://store.steampowered.com/steamdeck/) จริงๆ แล้วรัน Arch อยู่!

ตัวติดตั้งสำหรับเกมทุกตัวอยู่ภายใต้ _Install > Gaming_ ในเมนู Omarchy (`Super + Space`) และ _Remove > Gaming_ จะยกเลิกการติดตั้งตัวใดตัวหนึ่งได้ เมื่อติดตั้งแล้ว คุณเริ่มใช้งานแต่ละตัวได้โดยพิมพ์ชื่อของมันที่นั่น เหมือนกับแอปอื่นๆ

| ตัวติดตั้ง | ใช้สำหรับอะไร | เครื่อง |
| --- | --- | --- |
| [Steam](#steam) | คลังเกม Steam ของคุณ โดยเกม Windows รันผ่าน Proton | ทุกเครื่อง |
| [Epic Games](#epic-games) | Epic Games Launcher รวมถึง Fortnite | x86 เท่านั้น |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 เท่านั้น |
| [Lutris](#lutris-windows-games) | เกม Windows จากร้านค้าอย่าง EA และ Ubisoft Connect | x86 เท่านั้น |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming และคลัง Epic ของคุณ | x86 เท่านั้น |
| [RetroArch](#retroarch) | การจำลองระบบคลาสสิกต่างๆ | ทุกเครื่อง |
| [Minecraft](#minecraft) | Minecraft | x86 เท่านั้น |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | การสตรีมผ่านคลาวด์จาก Microsoft | ทุกเครื่อง |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | การสตรีมผ่านคลาวด์จาก NVIDIA | x86 เท่านั้น |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | การสตรีมจาก PC สำหรับเล่นเกมของคุณเอง | ทุกเครื่อง |
| [Xbox Controllers](#xbox-controllers) | ตัวแก้ไขสำหรับจอยควบคุมไร้สายที่จับคู่ไม่ได้ | ทุกเครื่อง |

ขณะที่เกมกำลังเป็นหน้าต่างที่โฟกัส เคอร์เซอร์เมาส์จะหลบไปให้พ้นทาง: มันจะซ่อนหลังจากนิ่งอยู่สองสามวินาที และกลับมาเมื่อคุณขยับเมาส์ สะดวกดีเมื่อคุณเล่นด้วยจอยควบคุม

## Steam

ติดตั้ง [Steam](https://store.steampowered.com/) ด้วย _Install > Gaming > Steam_

โปรดทราบว่า Steam อาจใช้เวลา 10-20 วินาทีในการเริ่มทำงาน และจะไม่แสดงสัญญาณภาพใดๆ ว่ากำลังโหลดอยู่

![ร้าน Steam ที่กำลังรันบน Omarchy](images/gaming-steam.webp)

## Epic Games

ติดตั้ง [Epic Games Launcher](https://launcher.epicgames.com/) ด้วย _Install > Gaming > Epic Games_

### Fortnite

Fortnite รันบน Omarchy ได้ในเวอร์ชัน Linux beta ของ Epic บน PC ที่ใช้ Intel และ AMD ที่ตั้งค่า Secure Boot ไว้แล้ว:

1. ตั้งค่า [Secure Boot](49-security.md#secure-boot)
2. ติดตั้ง Epic Games Launcher ลงชื่อเข้าใช้ และติดตั้ง Fortnite
3. เริ่ม Fortnite และทำตามข้อความแจ้งของ Easy Anti-Cheat ที่ปรากฏ

ทัวร์นาเมนต์ยังใช้ไม่ได้ในเวอร์ชัน Linux beta ดู [คำถามที่พบบ่อยเกี่ยวกับ Linux beta ของ Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)

## Battle.net

ติดตั้ง [Battle.net](https://eu.shop.battle.net/en-us) ด้วย _Install > Gaming > Battle.net_ คุณจะได้เกมอย่าง Diablo, Starcraft และ World of Warcraft ในรูปแบบการติดตั้งแบบสแตนด์อโลนที่รันภายใต้ GE-Proton (เวอร์ชันของ Proton ที่สร้างโดยชุมชน) จึงไม่จำเป็นต้องใช้ Steam, Lutris หรือ Heroic

![StarCraft ที่กำลังรันผ่าน Battle.net](images/gaming-starcraft.webp)

## Lutris (เกม Windows)

ติดตั้ง [Lutris](https://lutris.net/) ด้วย _Install > Gaming > Lutris_ Lutris คือวิธีเล่นเกม Windows จากร้านค้าอย่าง EA และ Ubisoft Connect ที่ไม่มีตัวติดตั้งเฉพาะของตัวเองที่นี่

การติดตั้งจะดูติดขัดเล็กน้อย และบางช่วงจะดูเหมือนไม่มีอะไรเกิดขึ้นเลย แค่ใจเย็นๆ ไว้ มันกำลังทำงานอยู่ในพื้นหลัง

## Heroic Launcher

ติดตั้ง [Heroic Launcher](https://heroicgameslauncher.com/) ด้วย _Install > Gaming > Heroic Launcher_ Heroic เป็นตัวเปิดเกมแบบโอเพนซอร์สสำหรับเกมจาก GOG และ Amazon Prime Gaming และยังรันคลัง Epic Games ของคุณได้ด้วย

เช่นเดียวกับ Lutris มันอาจรู้สึกช้าและติดขัดขณะติดตั้งเกม ให้เวลามันหน่อย

## RetroArch

ติดตั้ง [RetroArch](https://www.retroarch.com/) ด้วย _Install > Gaming > RetroArch_ มันมาพร้อมกับชุด libretro cores ครบทั้งหมด (ตัวโปรแกรมจำลองเอง) จึงครอบคลุมระบบคลาสสิกทั้งหมด

RetroArch ได้รับการกำหนดค่าล่วงหน้าอย่างสมบูรณ์ด้วยเชดเดอร์ CRT Royale ที่สวยงาม เพื่อลุคย้อนยุคที่สมบูรณ์แบบ เมนูของมันเป็นภาพพระอาทิตย์ตกแบบ pixel-art เหนือตารางนีออน วาดด้วยสีของธีมปัจจุบันของคุณ พร้อมภาพปกกล่องอยู่ข้างแต่ละเกมเมื่อคุณสแกน ROMs ของคุณแล้ว สลับธีม แล้วเมนูจะตามไปในครั้งถัดไปที่คุณเริ่ม RetroArch

วิธีเริ่มต้น:

1. วางไฟล์ BIOS ของคุณลงใน `~/Games/bios` และ ROMs ของคุณลงใน `~/Games/roms`
2. เปิด RetroArch โดยกด `Super + Space` แล้วพิมพ์ `retro`
3. สแกนไดเรกทอรี `~/Games/roms` แล้วคุณก็พร้อมเล่น

คุณยังทำให้เกมโปรดมีรายการของตัวเองในเมนู Omarchy ได้ด้วย _Install > Gaming > RetroArch Game Launcher_ ซึ่งให้คุณเลือก core และ ROM และกระโดดเข้าสู่เกมได้โดยตรงจาก `Super + Space`

![เกมอาร์เคดที่กำลังรันใน RetroArch พร้อมฟิลเตอร์ CRT](images/gaming-retroarch.webp)

## Minecraft

ติดตั้ง Minecraft ด้วย _Install > Gaming > Minecraft_

เช่นเดียวกับ Steam มันอาจใช้เวลาสักพักหลังจากลงชื่อเข้าใช้หรือเริ่มทำงานกว่าหน้าจอถัดไปจะปรากฏ และคุณจะไม่ได้รับสัญญาณตอบรับใดๆ ขณะที่กำลังรออยู่

![ตัวเปิดเกม Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

ติดตั้งเว็บแอป Xbox Cloud Gaming ด้วย _Install > Gaming > Xbox Cloud Gaming_ มันเป็น "แค่" เว็บแอปสำหรับบริการนี้ แต่เริ่มทำงานได้เร็วและรันได้ยอดเยี่ยมที่ 1080p

ในพื้นที่ที่ให้บริการนี้ Fortnite จะสตรีมได้ฟรีด้วยบัญชี Microsoft และแผน Game Pass ที่มีการเล่นผ่านคลาวด์จะเปิดแคตตาล็อกที่เหลือให้ใช้งาน

![คลังเกม Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

ติดตั้งบริการเกมผ่านคลาวด์ [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ด้วย _Install > Gaming > NVIDIA GeForce NOW_ อีกหนึ่งวิธียอดเยี่ยมในการเล่นเกมที่ไม่มีให้เล่นแบบเนทีฟบน Linux

![คลังเกม NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (การสตรีมเกมจาก PC)

ติดตั้ง [ไคลเอ็นต์ Moonlight](https://github.com/moonlight-stream/moonlight-qt) ด้วย _Install > Gaming > Moonlight_ แล้วคุณจะสามารถสตรีมเกมจาก PC ที่ใช้ Windows ซึ่งกำลังรัน [Sunshine](https://app.lizardbyte.dev/Sunshine/) ได้

ถ้าทั้งสองเครื่องเชื่อมต่อแบบมีสาย สตรีมจะให้ความรู้สึกเหมือนเล่นอยู่ในเครื่อง ตั้งค่าความละเอียดเนทีฟ, 120Hz และบิตเรตสูงสุด แล้วคุณจะเล่นเกมที่มีเฉพาะบน Windows อย่าง Valorant หรือ Call of Duty จากเดสก์ท็อป Omarchy ของคุณได้

คุณยังเปลี่ยนเครื่อง Omarchy ให้เป็นโฮสต์ได้ด้วยการรัน `omarchy install service sunshine` ซึ่งจะติดตั้ง Sunshine และเปิดพอร์ตสำหรับการสตรีม Moonlight สำหรับ LAN และ Tailscale ของคุณ

## แล็ปท็อปที่มี GPU สองตัว

แล็ปท็อปสำหรับเล่นเกมบางรุ่น อย่าง ASUS ROG Zephyrus G14 มีทั้ง GPU แบบรวมที่ประหยัดพลังงาน และ GPU แบบแยกอีกตัวสำหรับเกม บนเครื่องเหล่านั้น เมนู Omarchy จะมีสวิตช์อยู่ภายใต้ _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ จะใช้เฉพาะ GPU แบบรวม และปิด GPU แบบแยกไว้ อันนี้แหละสำหรับการประหยัดแบตเตอรี่
- _Switch to dGPU_ จะกลับไปสู่โหมดไฮบริด ซึ่ง GPU แบบแยกพร้อมใช้งานสำหรับเกม

จะแสดงเฉพาะตัวที่คุณไม่ได้อยู่ในตอนนั้นเท่านั้น การเลือกมันจะขอให้คุณยืนยัน จากนั้นจะรีบูต เพราะการเปลี่ยนแปลงจะมีผลเมื่อเริ่มระบบใหม่เท่านั้น ในครั้งแรก มันจะติดตั้งเครื่องมือ `supergfxctl` ที่ทำหน้าที่สลับให้ด้วย

จากเทอร์มินัล `omarchy device gpu hybrid` จะทำสิ่งเดียวกัน บนเครื่องที่มี GPU ตัวเดียว รายการนี้จะไม่มีอยู่ในเมนูเลย

## Xbox Controllers

จอยควบคุม Xbox ใช้งานได้เลย เสียบด้วยสาย USB หรือจับคู่ผ่าน Bluetooth (`Super + Ctrl + B`)

ถ้าจอยควบคุมไร้สายยังคงกะพริบหลังจากจับคู่ ให้รัน _Install > Gaming > Xbox Controllers_ ถ้ามีรายการนั้นอยู่ จากนั้นลบจอยควบคุมออกจากการจดจำแล้วจับคู่ใหม่อีกครั้ง อุปกรณ์ Bluetooth อื่นๆ อาจต้องจับคู่ใหม่อีกครั้งด้วยเช่นกัน

ถ้าคุณติดตั้งเคอร์เนลอื่น หรือระงับการอัปเดตเคอร์เนลของ Omarchy ไว้ _Install > Gaming > Xbox Controllers_ จะเพิ่มการรองรับ Bluetooth ที่ทำงานได้เฉพาะเมื่อปิด [Secure Boot](49-security.md#secure-boot) เท่านั้น หากต้องการสลับไปใช้ไดรเวอร์ที่มีลายเซ็น ให้กลับไปใช้เฉพาะเคอร์เนลของ Omarchy ปล่อยให้มันอัปเดต จากนั้นรัน `omarchy install gaming xbox-controllers`
