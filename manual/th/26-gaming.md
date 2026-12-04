# การเล่นเกม

Omarchy ไม่ได้มีไว้แค่สำหรับ _pRoDUcTiVItY_ เท่านั้น แต่มีไว้เพื่อความสนุกด้วย และจะมีอะไรสนุกไปกว่าการเล่นเกมอีก? Omarchy มาพร้อมกับชุดตัวเลือกสำหรับการเล่นเกมครบทั้งชุด — Steam และ RetroArch สำหรับการเล่นแบบเนทีฟและแบบเรโทร, Epic Games Launcher, Battle.net, Lutris และ Heroic สำหรับร้านค้าอื่นที่ไม่ใช่ Steam, Moonlight สำหรับการสตรีมจาก PC, Xbox Cloud Gaming + NVIDIA GeForce NOW สำหรับการเล่นบนคลาวด์, แถมด้วย Minecraft ที่ได้รับความนิยมตลอดกาล

ขอบคุณผลงานอันน่าทึ่งของ Valve ใน [เลเยอร์ความเข้ากันได้ Proton](https://en.wikipedia.org/wiki/Proton_(software)) ทำให้ตอนนี้มีเกมสมัยใหม่หลายหมื่นเกมที่เล่นได้บน Linux อ้อ แล้วรู้หรือเปล่าว่าจริง ๆ แล้ว [Steam Deck](https://store.steampowered.com/steamdeck/) รัน Arch!

ตัวติดตั้งสำหรับเกมทั้งหมดอยู่ภายใต้ _Install > Gaming_ ในเมนู Omarchy (`Super + Space`) หากเมื่อใดที่คุณต้องการยกเลิกการติดตั้งรายการใด ให้ใช้ _Remove > Gaming_ Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris และ Heroic มีให้เฉพาะบนเครื่อง x86 เท่านั้น

ขณะที่เกมกำลังอยู่ในโฟกัส เคอร์เซอร์เมาส์จะไม่เกะกะ: มันจะซ่อนไปหลังจากอยู่นิ่ง ๆ สักสองสามวินาที และจะกลับมาเมื่อคุณขยับเมาส์ สะดวกดีเมื่อคุณเล่นด้วยคอนโทรลเลอร์

## Steam

ติดตั้ง [Steam](https://store.steampowered.com/) โดยเลือก _Install > Gaming > Steam_ จากเมนู Omarchy (`Super + Space`)

หลังจากติดตั้งแล้ว คุณจะเปิด Steam ได้ด้วย `Super + Space`

โปรดทราบว่า Steam อาจใช้เวลา 10-20 วินาทีในการเริ่มทำงาน และจะไม่แสดงสัญญาณภาพใด ๆ เลยว่ากำลังโหลดอยู่

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

ติดตั้ง [Epic Games Launcher](https://launcher.epicgames.com/) โดยเลือก _Install > Gaming > Epic Games_ จากเมนู Omarchy (`Super + Space`) นี่คือตัวเปิดเกม Linux แบบเนทีฟของ Epic เอง ซึ่งยังอยู่ในช่วงพรีวิว และมันจะตั้งค่า Proton ให้เองในครั้งแรกที่เกม Windows ต้องการใช้ เกมที่ต้องพึ่งระบบป้องกันการโกง เช่น Fortnite ยังไม่สามารถเล่นบน Linux ได้ในขณะนี้

## RetroArch

ติดตั้ง [RetroArch](https://www.retroarch.com/) โดยเลือก _Install > Gaming > RetroArch_ จากเมนู Omarchy (`Super + Space`) มันมาพร้อมกับชุด libretro cores เต็มชุด จึงครอบคลุมระบบคลาสสิกทั้งหมด

RetroArch ได้รับการกำหนดค่าล่วงหน้าไว้ครบถ้วนด้วย shader CRT Royale อันสวยงาม เพื่อให้ได้ลุคเรโทรที่สมบูรณ์แบบ เมนูของมันเป็นภาพพระอาทิตย์ตกแบบพิกเซลอาร์ตเหนือตารางนีออน วาดด้วยสีของธีมปัจจุบันของคุณ พร้อมภาพหน้ากล่องข้างเกมแต่ละเกมเมื่อคุณสแกน ROMs ของคุณแล้ว เปลี่ยนธีม แล้วเมนูจะปรับตามในครั้งต่อไปที่คุณเริ่ม RetroArch

วิธีเริ่มต้นใช้งาน:

1. วางไฟล์ BIOS ของคุณลงใน `~/Games/bios` และ ROMs ของคุณลงใน `~/Games/roms`
2. เปิด RetroArch ด้วย `Super + Space` แล้วพิมพ์ `retro`
3. สแกนไดเรกทอรี `~/Games/roms` แล้วคุณก็พร้อมเล่น

คุณยังสามารถให้เกมโปรดมีรายการของตัวเองในตัวเปิดแอปได้ด้วย _Install > Gaming > RetroArch Game Launcher_ ซึ่งช่วยให้คุณเลือก core และ ROM แล้วกระโดดเข้าเกมได้ตรงจาก `Super + Space`

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

ติดตั้งเว็บแอป Xbox Cloud Gaming โดยเลือก _Install > Gaming > Xbox Cloud Gaming_ จากเมนู Omarchy (`Super + Space`) มันเป็น "แค่" เว็บแอปสำหรับบริการนี้ แต่เริ่มทำงานได้เร็วและทำงานได้ยอดเยี่ยมที่ 1080p

หากคุณมี Xbox Game Pass อยู่แล้ว นี่เป็นวิธีที่เยี่ยมในการเล่น Fortnite และเกมอื่น ๆ ที่คุณไม่สามารถรันแบบเนทีฟบน Linux ได้

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

ติดตั้งบริการเกมบนคลาวด์ [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) โดยเลือก _Install > Gaming > NVIDIA GeForce NOW_ จากเมนู Omarchy (`Super + Space`) เป็นอีกหนึ่งวิธีที่ยอดเยี่ยมในการเล่นเกมที่ไม่มีให้เล่นแบบเนทีฟบน Linux

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

ติดตั้ง Minecraft โดยเลือก _Install > Gaming > Minecraft_ จากเมนู Omarchy (`Super + Space`)

เช่นเดียวกับ Steam โปรดทราบว่าอาจต้องใช้เวลาสักพักหลังจากลงชื่อเข้าใช้หรือเริ่มทำงานกว่าหน้าจอถัดไปจะปรากฏ และคุณจะไม่ได้รับสัญญาณใด ๆ เลยระหว่างรอ

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

ติดตั้งการรองรับคอนโทรลเลอร์ Xbox แบบ Bluetooth โดยเลือก _Install > Gaming > Xbox Controllers_ จากเมนู Omarchy (`Super + Space`) จับคู่คอนโทรลเลอร์ผ่าน Bluetooth (`Super + Ctrl + B`) แล้วมันจะใช้งานได้ในทุกเกมของคุณ คุณไม่จำเป็นต้องทำเช่นนี้หากคุณแค่เสียบคอนโทรลเลอร์ด้วยสาย USB-C

## Moonlight (การสตรีมเกมจาก PC)

ติดตั้ง [ไคลเอ็นต์ Moonlight](https://github.com/moonlight-stream/moonlight-qt) โดยเลือก _Install > Gaming > Moonlight_ จากเมนู Omarchy (`Super + Space`) แล้วคุณจะสามารถสตรีมเกมจาก Windows PC ที่รัน [Sunshine](https://app.lizardbyte.dev/Sunshine/) ได้

หากทั้งเครื่อง Omarchy ของคุณและ PC สำหรับเล่นเกมระยะไกลเสียบสายไว้ทั้งคู่ ประสบการณ์ที่ได้จะแยกไม่ออกจากการเล่นในเครื่องเลย ปรับความละเอียดขึ้นไปจนถึงระดับเนทีฟ ตั้งค่ารีเฟรชเป็น 120Hz และดัน bitrate ให้สูงสุด — นี่เป็นวิธีที่ดีที่สุดในการเล่นเกมยิงแข่งขันอย่าง Fortnite บน Linux

คุณยังสามารถเปลี่ยนเครื่อง Omarchy ให้เป็นโฮสต์ได้โดยรัน `omarchy install service sunshine` ซึ่งจะติดตั้ง Sunshine และเปิดพอร์ตสำหรับการสตรีมของ Moonlight ให้กับ LAN และ Tailscale ของคุณ

## Battle.net

ติดตั้ง [Battle.net](https://eu.shop.battle.net/en-us) โดยเลือก _Install > Gaming > Battle.net_ จากเมนู Omarchy (`Super + Space`) นี่จะให้เกมอย่าง Diablo, Starcraft และ World of Warcraft แก่คุณในรูปแบบการติดตั้งแบบสแตนด์อโลนที่รันภายใต้ GE-Proton — ไม่ต้องใช้ Steam, Lutris หรือ Heroic

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (เกม Windows)

ติดตั้ง [Lutris](https://lutris.net/) โดยเลือก _Install > Gaming > Lutris_ จากเมนู Omarchy (`Super + Space`) Lutris เป็นวิธีเล่นเกม Windows จากร้านค้าอย่าง EA และ Ubisoft Connect ที่ไม่มีตัวติดตั้งของตัวเองดังที่กล่าวไว้ข้างต้น

การติดตั้งค่อนข้างตะกุกตะกักและในบางครั้งดูเหมือนไม่มีอะไรเกิดขึ้นเลย — อดทนไว้ มันกำลังทำงานอยู่เบื้องหลัง

## Heroic Launcher

ติดตั้ง [Heroic Launcher](https://heroicgameslauncher.com/) โดยเลือก _Install > Gaming > Heroic Launcher_ จากเมนู Omarchy (`Super + Space`) Heroic เป็นตัวเปิดเกมโอเพนซอร์สสำหรับเกมจาก GOG และ Amazon Prime Gaming และมันสามารถรันคลัง Epic Games ของคุณได้ด้วย

เช่นเดียวกับ Lutris มันอาจรู้สึกช้าและตะกุกตะกักขณะติดตั้งเกม ให้เวลามันหน่อย
