# ฮาร์ดแวร์ที่รองรับและเครื่องเสมือน

บน PC ที่มีโปรเซสเซอร์ Intel หรือ AMD คุณจะติดตั้ง Omarchy ด้วย x86 ISO ตามที่อธิบายไว้ใน [การติดตั้ง Omarchy](02-getting-started.md) บทนี้ครอบคลุมเรื่องอื่น ๆ ทั้งหมด: เครื่อง ARM และ Mac ที่ Omarchy รองรับ วิธีลองใช้ในเครื่องเสมือน และโปรเจกต์จากชุมชนที่ต่อยอดมันไปอีก

## เครื่องที่รองรับ

| เครื่อง | วิธีติดตั้ง | หมายเหตุ |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, และ MacBook Neo) | จาก macOS คู่กับ macOS | ดู [Omarchy สำหรับ Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | แทนที่ macOS ดู [Intel Macs](05-mac-support.md#intel-macs) |
| แล็ปท็อป NVIDIA RTX Spark | ARM ISO | ดู [ด้านล่าง](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | ดู [ด้านล่าง](#nvidia-dgx-spark) |
| แล็ปท็อป Snapdragon | Snapdragon ISO | ดู [ด้านล่าง](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth และจอแสดงผลสูงสุด 1440p |

### แล็ปท็อป NVIDIA RTX Spark

ASUS ProArt P14 และ Dell XPS 16 Creator Edition ได้รับการรองรับอย่างเต็มรูปแบบ ติดตั้งด้วย ARM ISO ตามที่ระบุใน [การติดตั้ง Omarchy](02-getting-started.md)

อัปเดตเฟิร์มแวร์ของแล็ปท็อปก่อน: บนเฟิร์มแวร์รุ่นก่อนวางจำหน่าย NVIDIA GPU จะเริ่มทำงานไม่ได้ และเดสก์ท็อปจะถูกวาดโดยโปรเซสเซอร์แทน

### NVIDIA DGX Spark

DGX Spark รันเดสก์ท็อป Omarchy ได้เต็มรูปแบบ ดังนั้นมันจึงเป็นคอมพิวเตอร์สำหรับใช้ทุกวันของคุณได้ด้วย รวมถึงเป็นกล่องสำหรับ [โมเดลที่รันในเครื่อง](32-ai.md#local-models) ติดตั้งด้วย ARM ISO การระงับการทำงานและการจำศีลถูกปิดไว้บนเครื่องนี้ ดู [พลังงาน การพักเครื่อง และการจำศีล](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)

### แล็ปท็อป Snapdragon

ติดตั้งด้วย Snapdragon ISO Omarchy จะติดตั้งเฟิร์มแวร์เสียง แบตเตอรี่ และกราฟิกสำหรับรุ่นของคุณให้ ดังนั้นมันจึงใช้งานได้แม้บนเครื่องที่ไม่เคยมี Windows มาก่อนเลย

ตัวเลือกเรือธงคือ **ASUS Zenbook A14** และ **Zenbook A16** โดยมี **Lenovo Yoga Slim 7x** ตามมาติด ๆ รุ่นที่ตรวจสอบแล้วทั้งหมด:

| เจเนอเรชัน | รุ่น |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) และ Zenbook A16; HP OmniBook Ultra 14 และ OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 และ Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" และ 15") และ Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, และ S 16, และ ProArt PZ13; Dell XPS 13 9345 (รวมถึง Googlebook) และ Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, และ OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x, และ IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" และ 15"), Surface Pro 11, และ Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" และ 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

ดูข้อมูลเพิ่มเติมได้ที่ [Are We ARM Yet?](https://arewearmyet.com/)

### Raspberry Pi 4

Raspberry Pi 4 Model B รัน Omarchy จาก ARM ISO ได้ โดยมี Bluetooth และจอแสดงผลสูงสุด 1440p

## เครื่องเสมือน

เครื่องเสมือน (VM) ให้คุณลองใช้ Omarchy ภายในระบบปฏิบัติการที่คุณใช้อยู่ได้ โดยไม่ต้องติดตั้งอะไรลงในดิสก์ของคุณ

| ที่ไหน | วิธี |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) รัน Omarchy ในเครื่องเสมือนบน Apple Silicon Mac เครื่องใดก็ได้ที่ใช้ macOS 15 หรือใหม่กว่า โดยไม่ต้องแบ่งพาร์ติชันหรือติดตั้งอะไรคู่กับ macOS เลย |
| VirtualBox | [คุณก็รัน Omarchy ในนั้นได้เหมือนกัน](https://github.com/omacom/omarchy/discussions/176) แต่ประสิทธิภาพอาจจะไม่ค่อยดีนัก |
| VMware Workstation บน Windows 11 | [Omarchy ก็เคยถูกติดตั้งในนั้นมาแล้วเช่นกัน](https://github.com/omacom/omarchy/discussions/572) |

คุณยังลองใช้ Omarchy บน PC จริงได้โดยไม่ต้องติดตั้งด้วย: กด `Space` บนหน้าจอต้อนรับของตัวติดตั้ง ตามที่อธิบายไว้ใน [การติดตั้ง Omarchy](02-getting-started.md)

## โปรเจกต์จากชุมชน

โปรเจกต์เหล่านี้สร้างโดยสมาชิกในชุมชน ไม่ใช่โดย Omarchy เอง

### Steam Deck

Steam Deck รันบน Arch ซึ่งหมายความว่าคุณสามารถรัน Omarchy บน Steam Deck ของคุณได้ Altynbek Orumbayev มี [สคริปต์การติดตั้งแบบครบถ้วนและคำอธิบายวิธีทำ](https://github.com/aorumbayev/deckarchy) เจ๋งแค่ไหนล่ะนั่น!

### NixOS

จริง ๆ แล้ว Omarchy คือ Arch + Hyprland แต่ Henry Sipp ได้ [พอร์ตแก่นของการติดตั้งนี้ไปยัง NixOS](https://github.com/henrysipp/omarchy-nix) ดังนั้นถ้าคุณโดน nix-pilled เข้าแล้ว นี่คือจุดเริ่มต้นที่ดี มันอาจจะตามการเปลี่ยนแปลงล่าสุดของ Omarchy ทันหรือไม่ก็ได้ แต่อย่างไรก็ตามมันก็ยังค่อนข้างเจ๋งอยู่ดี!

## อย่างอื่นอีก!

หากคุณกำลังพยายามทำให้ Omarchy รันบนการกำหนดค่าที่ไม่ได้ครอบคลุมไว้ที่นี่ เข้าร่วมช่อง #omarchy-on-other บน [Discord ของชุมชน](https://discord.gg/tXFUdasqhY)
