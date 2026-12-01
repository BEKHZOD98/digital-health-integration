### Quick Start {#quick-start}

Requests require a JWT access token; see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the FHIR server base URL.

**Read or create a report**

```http
GET [base]/InventoryReport/[id]
POST [base]/InventoryReport
PUT [base]/InventoryReport/[id]
If-Match: W/"2"
```

Use the version received from the server in `If-Match` when updating. InventoryReport is not yet listed in the [CapabilityStatement](CapabilityStatement-DHPCapabilityStatement.html).

### Related

- [Blood Service](blood-service.html#stock)
- [Blood group and Rh factor](ValueSet-blood-group-rh-vs.html) and [blood product types](https://dhp.uz/fhir/core/en/ValueSet-blood-product-type-snomed-vs.html)
