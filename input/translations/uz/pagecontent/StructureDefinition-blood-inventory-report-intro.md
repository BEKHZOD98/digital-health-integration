> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Blood InventoryReport [UZ Core InventoryReport](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-inventoryreport.html) asosida saqlash joylaridagi qon zaxirasi va utilizatsiyani tavsiflaydi. [Qon xizmati](blood-service.html#stock) sahifasiga qarang.

### Majburiy va qo'llab-quvvatlanadigan elementlar

Majburiy elementlar bo'lishi, Must Support elementlari ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi kerak. Aniq cheklovlar profilda berilgan.

#### Har bir Blood InventoryReport quyidagilarga ega bo'lishi kerak

Holat, hisob turi, hisobot vaqti va joy hamda holat ko'rsatilgan kamida bitta ro'yxat. Har bir satrda qon guruhi va rezus, miqdor va mahsulot turi yoki inventar obyektiga havola bo'ladi. Difference uchun operatsiya turi va sababi majburiy, snapshot uchun ular kiritilmaydi.

#### Har bir Blood InventoryReport quyidagilarni qo'llab-quvvatlashi kerak

Hisobot beruvchi, davr, joy, holat, hisob vaqti, qon guruhi, miqdor, mahsulot, izoh va operatsiya ma'lumotlari.

### JSON yaratish

Snapshot uchun mahsulot turini `item.concept` da, utilizatsiya difference uchun aniq InventoryItem havolasini `item.reference` da bering. Paket va litrlar alohida ro'yxatlarda beriladi va qo'shilmaydi. [Zaxira](InventoryReport-example-blood-inventory-snapshot.html) va [utilizatsiya](InventoryReport-example-blood-inventory-disposal.html) misollariga qarang. Nol miqdorli satrlar yuborilmaydi.

UZ Core asosiy profili `reporter` da PractitionerRole ga bevosita havola qilishga ruxsat bermaydi. Rolni `reporter` dagi [kengaytmada](StructureDefinition-blood-inventory-reporter-role.html), zarur bo'lsa shu Practitioner ga bevosita havola bilan birga ko'rsating. Utilizatsiya havolasi aniq inventar birligini ko'rsatishi kerak.

[Quick Start](#quick-start) bo'limiga qarang.
