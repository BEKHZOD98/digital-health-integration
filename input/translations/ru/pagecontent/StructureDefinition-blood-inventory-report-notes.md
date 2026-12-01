> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Quick Start {#quick-start}

Для запросов требуется JWT; см. [безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` — базовый URL FHIR-сервера.

```http
GET [base]/InventoryReport/[id]
POST [base]/InventoryReport
PUT [base]/InventoryReport/[id]
If-Match: W/"2"
```

При обновлении передавайте полученную от сервера версию в `If-Match`. InventoryReport пока не включён в [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html).

### Связанные материалы

- [Служба крови](blood-service.html#stock)
- [Группа крови и резус-фактор](ValueSet-blood-group-rh-vs.html) и [типы продуктов крови](https://dhp.uz/fhir/core/ru/ValueSet-blood-product-type-snomed-vs.html)
