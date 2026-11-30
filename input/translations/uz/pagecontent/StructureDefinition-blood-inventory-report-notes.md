> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Quick Start {#quick-start}

So'rovlar uchun JWT talab qilinadi; [xavfsizlik va autentifikatsiya](https://dhp.uz/fhir/core/uz/api-access.html#security) bo'limiga qarang. `[base]` — FHIR serverining asosiy URL manzili.

```http
GET [base]/InventoryReport/[id]
POST [base]/InventoryReport
PUT [base]/InventoryReport/[id]
If-Match: W/"2"
```

Yangilashda serverdan olingan versiyani `If-Match` da yuboring. InventoryReport hali [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html) ga kiritilmagan.

### Tegishli materiallar

- [Qon xizmati](blood-service.html#stock)
- [Qon guruhi va rezus](ValueSet-blood-group-rh-vs.html), [mahsulot turi](ValueSet-blood-inventory-product-type-vs.html), [birliklar](ValueSet-blood-inventory-unit-vs.html)
