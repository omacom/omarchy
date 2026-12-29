# เครื่องมือสำหรับนักพัฒนา

## โปรแกรมแก้ไขทางเลือก

Omarchy มาพร้อมกับ Plain เป็นโปรแกรมแก้ไขเริ่มต้นสำหรับการติดตั้งใหม่ และติดตั้ง [Neovim](https://neovim.io/) มาให้ล่วงหน้า แต่ถ้าคุณอยากได้อะไรที่เป็นกระแสหลักและคุ้นเคยกว่านี้สักหน่อย คุณสามารถเปิด Omarchy Menu (`Super + Space`) และดูตัวเลือกต่าง ๆ ได้ที่ _Install > Editor_ เรามี VSCode, Grok Build (เดิมคือ Cursor), Zed, Sublime Text, Helix, Vim และ Emacs อยู่ในรายการนั้น ถ้าคุณไม่เจอสิ่งที่กำลังมองหา ลองดูที่ _Install > Package_ และดูว่ามันอยู่ในแพ็กเกจของ Arch หรือเปล่า (และถ้าไม่มี ลองใช้ _Install > AUR_ เพื่อตรวจดูใน AUR)

โปรแกรมแก้ไข `vi` ดั้งเดิมก็มีมาให้พร้อมใช้งานเช่นกัน รัน `vi filename` เพื่อแก้ไขไฟล์ใน terminal

การจับคู่ธีมมีให้สำหรับ `VSCode`, `Grok Build`, `VSCodium` และ `Helix`

คุณสามารถตั้งค่าโปรแกรมแก้ไขเริ่มต้นทั่วทั้งระบบได้ที่ `Setup > Defaults > Editor`

## สภาพแวดล้อม

Omarchy รองรับการตั้งค่าสภาพแวดล้อมการพัฒนามากมายผ่านส่วน _Install > Development_ ของ Omarchy Menu (`Super + Space`) แน่นอนว่าคุณจะเจอ _Ruby on Rails_ แต่ยังมี runtime หลักทั้งสามตัวสำหรับ JavaScript (Node.js, Bun, Deno) รวมถึงเฟรมเวิร์ก PHP ยอดนิยมอย่าง Laravel และ Symfony ด้วย อ้อ แล้วยังมี Go, Rust, Python, Java, Elixir (พร้อม Phoenix), .NET, OCaml, Zig, Clojure และ Scala อีกด้วย เป็นตัวเลือกที่หลากหลายมากจริง ๆ!

สภาพแวดล้อมเหล่านี้ส่วนใหญ่จัดการโดย [Mise](https://mise.jdx.dev/) ซึ่งเป็นเครื่องมือที่ให้คุณติดตั้งและรันภาษาโปรแกรมหลายเวอร์ชันบนเครื่องเดียวกันได้ มันเหมือน rbenv หรือ rvm สำหรับ Ruby หรือ virtualenv สำหรับ Python แต่มันใช้ได้กับสภาพแวดล้อมหลายแบบ

ตัวอย่างเช่น หากต้องการติดตั้ง Ruby คุณจะรัน `mise use -g ruby` ซึ่งจะทั้งติดตั้ง Ruby และตั้งให้เป็นค่าเริ่มต้นระดับ global หรือถ้าโปรเจกต์ของคุณมีไฟล์ .ruby-version คุณก็แค่รัน `mise i` ที่โฟลเดอร์รากของโปรเจกต์นั้นได้เลย

## เครื่องมือ CLI ที่ติดตั้งมาให้ล่วงหน้า

`uv`, Node.js และ `playwright-cli` (เพื่อให้ agent ขับเคลื่อนเบราว์เซอร์ โดยใช้ Chrome ที่ติดตั้งไว้) ได้รับการติดตั้งมาในรูปแบบแพ็กเกจ และ `omarchy update` จะคอยอัปเดตพวกมันให้ทันสมัยไปพร้อมกับส่วนอื่น ๆ ของระบบ [Hunk](https://github.com/modem-dev/hunk) และ CLI ของ GitHub, Basecamp, Cloudflare และ HEY อยู่ห่างไปแค่การเลือกครั้งเดียวที่ _Install > CLI_ และ [coding agent](17-ai.md) อยู่ที่ _Install > AI > CLI_

mise จัดการเฉพาะ runtime ที่คุณตั้งค่าจาก _Install > Development_ เท่านั้น Omarchy ไม่ได้ติดตั้งอะไรผ่านมันด้วยตัวเอง รัน `omarchy update` เพื่ออัปเดตพวกมันไปพร้อมกับส่วนอื่น ๆ ของ Omarchy ส่วน alias `mup` จะอัปเดตเฉพาะเครื่องมือที่ mise จัดการเท่านั้น หากต้องการเพิ่มเครื่องมืออื่นในการกำหนดค่าของคุณเอง ให้ใช้ `mise use -g <tool>`

## Docker

[Docker](https://www.docker.com/) แทบไม่ต้องแนะนำกันแล้ว มันให้คุณรัน container ที่แยกออกจากกันได้ และ Omarchy ได้ติดตั้งทุกอย่างที่จำเป็นสำหรับการรันมันได้ดี รวมถึง Docker เองและ [Docker Compose](https://docs.docker.com/compose/)

ตามค่าเริ่มต้น ผู้ใช้ของคุณจะ *ไม่* อยู่ในกลุ่ม `docker` กลุ่มนั้นมีผลเท่ากับ root ที่ไม่ต้องใช้รหัสผ่าน อะไรก็ตามที่อยู่ในกลุ่มนั้นสามารถสั่ง `docker run -v /:/host` และยึดครองเครื่องได้เลย ดังนั้นสคริปต์หรือ dependency ตัวร้ายเพียงตัวเดียวที่รันในนามของคุณจึงอาจห่างจาก root แค่คำสั่งเดียวเท่านั้น เพราะฉะนั้นใน command line คุณจะรัน Docker ด้วย `sudo` (`sudo docker ps`, `sudo docker compose up`) และเครื่องมือแบบกราฟิกที่สื่อสารกับ daemon อย่าง Windows VM จะขอการอนุญาตเมื่อจำเป็นต้องใช้ หากคุณต้องการความสะดวกของการตั้งค่าแบบไม่ต้องอยู่ในกลุ่มกลับคืนมาและเข้าใจข้อแลกเปลี่ยนนี้แล้ว ให้เปิดใช้งานได้จาก **Setup > Security > Sudoless Docker** (หรือรัน `omarchy-setup-security-sudoless-docker`) ซึ่งจะเพิ่มคุณเข้าไปในกลุ่ม `docker` หลังจากแสดงคำเตือน จากนั้น `docker` แบบธรรมดาและ alias `d` จะทำงานได้โดยไม่ต้องใช้ `sudo` อีกครั้ง

คุณสามารถตั้งค่าฐานข้อมูลทั่วไปสำหรับการพัฒนาในเครื่องด้วย Docker ได้โดยใช้ _Install > Development > Docker DB_ ในเมนู Omarchy

## GitHub CLI

[GitHub CLI](https://cli.github.com/) คือ `gh` สำหรับทำงานกับ repository, issue และ pull request จาก terminal _Setup > Git_ จะติดตั้งมันเมื่อคุณเลือกที่จะเข้าสู่ระบบ GitHub ที่นั่น โดยจะเปิดหน้า token ใหม่ของ GitHub พร้อมชื่อคอมพิวเตอร์ของคุณและ scope ที่ถูกต้องกรอกไว้ให้แล้ว คุณจึงแค่สร้าง token และวางกลับเข้าไปเท่านั้น หรือจะติดตั้งมันแยกต่างหากจาก _Install > CLI > GitHub_ ก็ได้ จากนั้น `gh repo clone org/repo` จะโคลน repository รัน `gh --help` เพื่อสำรวจคำสั่งต่าง ๆ ของมัน

[Lazygit](https://github.com/jesseduffield/lazygit) ได้รับการติดตั้งมาล่วงหน้าสำหรับทำงานกับ Git เอง
