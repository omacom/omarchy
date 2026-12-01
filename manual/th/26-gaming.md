# การเล่นเกม

Omarchy ไม่ได้มีไว้แค่สำหรับ _pRoDUcTiVItY_ เท่านั้น แต่มีไว้สำหรับความสนุกด้วย แล้วจะมีอะไรสนุกไปกว่าการเล่นเกมอีกล่ะ? Omarchy มาพร้อมกับตัวเลือกสำหรับการเล่นเกมครบชุด — Steam และ RetroArch สำหรับการเล่นแบบเนทีฟและเกมเรโทร, Epic Games Launcher, Battle.net, Lutris และ Heroic สำหรับร้านค้าอื่นนอกเหนือจาก Steam, Moonlight สำหรับการสตรีมจาก PC, Xbox Cloud Gaming + NVIDIA GeForce NOW สำหรับการเล่นบนคลาวด์ รวมถึง Minecraft ที่อยู่คู่กันมาตลอด

ขอบคุณผลงานอันน่าทึ่งของ Valve กับ [เลเยอร์ความเข้ากันได้ Proton](https://en.wikipedia.org/wiki/Proton_(software)) ตอนนี้จึงมีเกมสมัยใหม่ที่เล่นได้บน Linux หลายหมื่นเกม อ้อ แล้วคุณรู้ไหมว่า [Steam Deck](https://store.steampowered.com/steamdeck/) จริง ๆ แล้วรัน Arch!

โปรแกรมติดตั้งเกมทั้งหมดอยู่ใต้ _Install > Gaming_ ในเมนู Omarchy (`Super + Space`) หากเมื่อไหร่คุณอยากยกเลิกการติดตั้งอย่างใดอย่างหนึ่ง ให้ใช้ _Remove > Gaming_ โดย Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris และ Heroic มีให้เฉพาะบนเครื่อง x86 เท่านั้น

## Steam

ติดตั้ง [Steam](https://store.steampowered.com/) โดยเลือก _Install > Gaming > Steam_ จากเมนู Omarchy (`Super + Space`)

หลังจากติดตั้งแล้ว คุณจะสามารถเปิด Steam ได้ด้วย `Super + Space`

โปรดทราบว่า Steam อาจใช้เวลา 10-20 วินาทีในการเริ่มทำงาน และจะไม่แสดงสัญญาณภาพใด ๆ ให้เห็นว่ากำลังโหลดอยู่

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

ติดตั้ง [Epic Games Launcher](https://launcher.epicgames.com/) โดยเลือก _Install > Gaming > Epic Games_ จากเมนู Omarchy (`Super + Space`) นี่คือลอนเชอร์ Linux แบบเนทีฟตัวของ Epic เอง ซึ่งยังอยู่ในช่วงพรีวิว และจะตั้งค่า Proton ให้เองในครั้งแรกที่เกม Windows ต้องการใช้ เกมที่ต้องพึ่งระบบป้องกันการโกง อย่าง Fortnite ยังไม่สามารถรันบน Linux ได้

## RetroArch

ติดตั้ง [RetroArch](https://www.retroarch.com/) โดยเลือก _Install > Gaming > RetroArch_ จากเมนู Omarchy (`Super + Space`) มาพร้อมกับคอร์ libretro ครบชุด ดังนั้นเครื่องเกมคลาสสิกทุกระบบจึงครอบคลุมหมด

RetroArch ได้รับการตั้งค่าไว้ล่วงหน้าอย่างสมบูรณ์ด้วยเชเดอร์ CRT Royale ที่สวยงาม เพื่อลุคย้อนยุคที่สมบูรณ์แบบ

วิธีเริ่มต้นใช้งาน:

1. วางไฟล์ BIOS ของคุณลงใน `~/Games/bios` และ ROM ของคุณลงใน `~/Games/roms`
2. เปิด RetroArch ด้วย `Super + Space` แล้วพิมพ์ `retro`
3. สแกนไดเรกทอรี `~/Games/roms` แล้วคุณก็พร้อมเล่น

คุณยังสามารถสร้างรายการแยกให้เกมโปรดในตัวเปิดแอปได้ด้วย _Install > Gaming > RetroArch Game Launcher_ ซึ่งให้คุณเลือกคอร์และ ROM แล้วกระโดดเข้าเกมได้ทันทีจาก `Super + Space`

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

ติดตั้งแอปเว็บ Xbox Cloud Gaming โดยเลือก _Install > Gaming > Xbox Cloud Gaming_ จากเมนู Omarchy (`Super + Space`) มันเป็น “แค่” แอปเว็บสำหรับบริการนี้ แต่เริ่มทำงานได้รวดเร็วและรันได้เยี่ยมที่ 1080p

หากคุณมี Xbox Game Pass อยู่แล้ว นี่เป็นวิธีที่ดีในการเล่น Fortnite และเกมอื่น ๆ ที่คุณไม่สามารถรันแบบเนทีฟบน Linux ได้

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

ติดตั้งบริการเกมบนคลาวด์ [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) โดยเลือก _Install > Gaming > NVIDIA GeForce NOW_ จากเมนู Omarchy (`Super + Space`) อีกหนึ่งวิธีที่ดีในการเล่นเกมที่ไม่มีให้เล่นแบบเนทีฟบน Linux

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

ติดตั้ง Minecraft โดยเลือก _Install > Gaming > Minecraft_ จากเมนู Omarchy (`Super + Space`)

เช่นเดียวกับ Steam โปรดทราบว่าอาจต้องใช้เวลาสักพักหลังจากเข้าสู่ระบบหรือเริ่มทำงานกว่าหน้าจอถัดไปจะปรากฏ และคุณจะไม่ได้รับสัญญาณใด ๆ ระหว่างที่รอ

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

ติดตั้งการรองรับคอนโทรลเลอร์ Xbox ผ่าน Bluetooth โดยเลือก _Install > Gaming > Xbox Controllers_ จากเมนู Omarchy (`Super + Space`) จับคู่คอนโทรลเลอร์ผ่าน Bluetooth (`Super + Ctrl + B`) แล้วคอนโทรลเลอร์จะใช้งานได้ในทุกเกมของคุณ คุณไม่จำเป็นต้องใช้สิ่งนี้หากคุณแค่ต่อคอนโทรลเลอร์แบบมีสายด้วยสาย USB-C

## Moonlight (การสตรีมเกมจาก PC)

ติดตั้ง [ไคลเอนต์ Moonlight](https://github.com/moonlight-stream/moonlight-qt) โดยเลือก _Install > Gaming > Moonlight_ จากเมนู Omarchy (`Super + Space`) แล้วคุณจะสามารถสตรีมเกมจาก PC ที่ใช้ Windows ซึ่งรัน [Sunshine](https://app.lizardbyte.dev/Sunshine/) ได้

หากทั้งเครื่อง Omarchy ของคุณและ PC สำหรับเล่นเกมระยะไกลต่างเชื่อมต่อแบบมีสาย ประสบการณ์ที่ได้จะแยกไม่ออกจากการเล่นในเครื่องเลย ปรับความละเอียดขึ้นไปจนถึงระดับเนทีฟ ตั้งค่าการรีเฟรชเป็น 120Hz และดันบิตเรตให้สูงสุด — นี่คือวิธีที่ดีที่สุดในการเล่นเกมยิงปืนแข่งขันอย่าง Fortnite บน Linux

คุณยังสามารถเปลี่ยนเครื่อง Omarchy ให้เป็นโฮสต์ได้ด้วยการรัน `omarchy install service sunshine` ซึ่งจะติดตั้ง Sunshine และเปิดพอร์ตการสตรีมของ Moonlight สำหรับ LAN และ Tailscale ของคุณ

## Battle.net

ติดตั้ง [Battle.net](https://eu.shop.battle.net/en-us) โดยเลือก _Install > Gaming > Battle.net_ จากเมนู Omarchy (`Super + Space`) สิ่งนี้จะให้คุณเล่นเกมอย่าง Diablo, Starcraft และ World of Warcraft ในรูปแบบการติดตั้งแบบสแตนด์อโลนที่รันภายใต้ GE-Proton — โดยไม่ต้องใช้ Steam, Lutris หรือ Heroic

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (เกม Windows)

ติดตั้ง [Lutris](https://lutris.net/) โดยเลือก _Install > Gaming > Lutris_ จากเมนู Omarchy (`Super + Space`) Lutris คือวิธีเล่นเกม Windows จากร้านค้าอย่าง EA และ Ubisoft Connect ที่ไม่มีโปรแกรมติดตั้งของตัวเองตามรายการข้างต้น

การติดตั้งจะดูติดขัดเล็กน้อยและบางครั้งจะดูเหมือนไม่มีอะไรเกิดขึ้น — แค่ใจเย็น ๆ ไว้ มันกำลังทำงานอยู่เบื้องหลัง

## Heroic Launcher

ติดตั้ง [Heroic Launcher](https://heroicgameslauncher.com/) โดยเลือก _Install > Gaming > Heroic Launcher_ จากเมนู Omarchy (`Super + Space`) Heroic เป็นลอนเชอร์โอเพนซอร์สสำหรับเกมจาก GOG และ Amazon Prime Gaming และยังสามารถรันคลัง Epic Games ของคุณได้อีกด้วย

เช่นเดียวกับ Lutris มันอาจรู้สึกช้าและติดขัดระหว่างการติดตั้งเกม ให้เวลากับมันหน่อย
