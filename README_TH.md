# PoraBuilder + Code on the Go — Integration Kit

สถานะ: ชุดเริ่มต้นสำหรับการต่อยอด ไม่ใช่ APK และยังไม่ใช่ source fork ที่ build ได้ทันที

## แนวทาง

ใช้ Code on the Go (CoGo) เป็นฐานของ Android IDE ที่ Build APK บน Android ได้จริง
แล้วค่อยปรับชื่อ/หน้าตา/การจัดการโปรเจกต์เป็น PoraBuilder โดยคงระบบ build ภายในของ CoGo
ไว้ แทนการเขียน JDK, Android SDK, Gradle Tooling API และ Termux runtime ใหม่ทั้งหมด

Upstream:
- Repository: https://github.com/appdevforall/CodeOnTheGo
- Branch ที่ตรวจสอบ: `stage`
- Commit ที่ตรวจสอบ: `e4530964e425c81a6fd1ec251bc4df206b9efeab`
- License ที่ GitHub ระบุ: GNU GPL-3.0
- Architecture document ระบุว่า CoGo ใช้ embedded Termux toolchain และเรียก Gradle จริงผ่าน tooling-api

## RAM 8 GB profile

ไฟล์ `profiles/ram-8gb/gradle.properties` เป็นค่าเริ่มต้นที่แนะนำสำหรับ **โปรเจกต์ Android ที่ผู้ใช้เปิด Build**
ไม่ใช่ค่า `gradle.properties` สำหรับคอมไพล์ตัวแอป CoGo เอง

ข้อควรทราบ:
- Heap 1.5 GB สำหรับ Gradle daemon
- Kotlin daemon 768 MB
- จำกัด worker = 1
- ปิด parallel build และ daemon
- เปิด build cache
- หากโปรเจกต์ใหญ่หรือใช้ KAPT/Compose compiler แล้ว OOM ให้ลดงานพื้นหลังหรือเพิ่ม heapทีละน้อย
- Gradle/AGP/Java version ต้องตรงกับโปรเจกต์ต้นทาง ไม่ควรบังคับเวอร์ชันเดียวกับทุกโปรเจกต์

## วิธีใช้ชุดนี้

1. ใช้เครื่องมือ Git ที่รองรับบน Android หรือเครื่องพัฒนาเพื่อ fork/clone upstream
2. Checkout commit ที่ระบุไว้ก่อน เพื่อให้เริ่มจาก source ที่ตรวจสอบแล้ว
3. อ่าน `LICENSE-COMPLIANCE.md` ก่อนเปลี่ยนชื่อหรือแจกจ่าย APK
4. นำ profile ใน `profiles/ram-8gb/` ไปใช้เป็น template สำหรับโปรเจกต์ใหม่ หรือเพิ่มเป็นตัวเลือกในหน้า Build Settings
5. ค่อยปรับ application label, icon, package ID และหน้าจอ PoraBuilder โดยรักษา notices และ license ของ upstream
6. ทดสอบ Build APK จริงบนอุปกรณ์ ARM64 RAM 8 GB ก่อนประกาศว่าใช้งานได้

## สิ่งที่ยังไม่ได้ทำในชุดนี้

- ยังไม่ได้คัดลอก source code CoGo ทั้ง repository (upstream มีขนาดใหญ่มาก)
- ยังไม่ได้ merge โค้ด CoGo เข้า PoraBuilder
- ยังไม่ได้เปลี่ยน package ID / icon / application label ใน source upstream
- ยังไม่ได้ compile หรือทดสอบ APK
- จึงยังไม่สามารถส่งมอบ APK ติดตั้งได้จากไฟล์นี้

นี่เป็นชุด config และแผนการ integrate ที่ตรวจสอบที่มาของ upstream ได้ ไม่ใช่การแอบอ้างว่าได้ fork/compile สำเร็จแล้ว
