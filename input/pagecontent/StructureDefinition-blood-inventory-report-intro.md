Blood InventoryReport describes blood stock snapshots and disposal at a storage location, based on [UZ Core InventoryReport](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-inventoryreport.html). See [Blood Service](blood-service.html#stock) for the stock workflow.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Blood InventoryReport Must Have

Each report has a status, count type, reported date and at least one inventory listing with a location and item status. Each item has a blood group and Rh category, quantity and product concept or inventory item reference. A difference requires an operation type and reason; a snapshot has neither.

#### Each Blood InventoryReport Must Support

- the reporter and reporting period;
- the inventory listing's location, status and counting time;
- each item's category, quantity and product concept or reference;
- notes and the operation type and reason for differences.

### Building the JSON, step by step

A snapshot identifies the product type in `item.concept`; a disposal difference identifies the individual inventory item in `item.reference`. Use separate listings for bags and litres and do not add their quantities together. Do not send zero-quantity lines.

The UZ Core parent does not permit a direct PractitionerRole reference in `reporter`. Use the [reporter role extension](StructureDefinition-blood-inventory-reporter-role.html) on `reporter` for the role, optionally alongside a direct reference to the same practitioner. An InventoryItem can identify a kind or an instance of stock: a disposal reference must identify the specific item being disposed of.

The complete reference instances are the [snapshot](InventoryReport-example-blood-inventory-snapshot.html) and [disposal](InventoryReport-example-blood-inventory-disposal.html) examples.

#### The smallest snapshot

The base resource requires `status`, `countType` and `reportedDateTime`, UZ Core requires an inventory listing with a `location`, this profile requires `itemStatus`, and every resource names its profile in `meta.profile`:

```json
{
  "resourceType": "InventoryReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/blood-inventory-report"] },
  "status": "active",
  "countType": "snapshot",
  "reportedDateTime": "2026-11-29T18:00:00+05:00",
  "inventoryListing": [ {
    "location": { "reference": "Location/[id]" },
    "itemStatus": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-inventory-status-cs",
      "code": "available"
    } ] },
    "item": [ {
      "quantity": { "value": 42, "unit": "Bag", "system": "http://snomed.info/sct", "code": "732982009" },
      "item": { "concept": { "coding": [ { "system": "http://snomed.info/sct", "code": "431069006" } ] } }
    } ]
  } ]
}
```

#### A snapshot with blood group, reporter role and litres

Add the blood group and Rh factor in `item.category`, the reporter's role in the extension on `reporter`, and a second listing for the same stock in litres:

```json
{
  "resourceType": "InventoryReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/blood-inventory-report"] },
  "status": "active",
  "countType": "snapshot",
  "reportedDateTime": "2026-11-29T18:00:00+05:00",
  "reporter": { "extension": [ {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/blood-inventory-reporter-role",
    "valueReference": { "reference": "PractitionerRole/[id]" }
  } ] },
  "inventoryListing": [ {
    "location": { "reference": "Location/[id]" },
    "itemStatus": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-inventory-status-cs",
      "code": "available"
    } ] },
    "item": [ {
      "category": { "coding": [ { "system": "http://snomed.info/sct", "code": "278149003" } ] },
      "quantity": { "value": 42, "unit": "Bag", "system": "http://snomed.info/sct", "code": "732982009" },
      "item": { "concept": { "coding": [ { "system": "http://snomed.info/sct", "code": "431069006" } ] } }
    } ]
  }, {
    "location": { "reference": "Location/[id]" },
    "itemStatus": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-inventory-status-cs",
      "code": "available"
    } ] },
    "item": [ {
      "category": { "coding": [ { "system": "http://snomed.info/sct", "code": "278149003" } ] },
      "quantity": { "value": 18.9, "unit": "L", "system": "http://unitsofmeasure.org", "code": "L" },
      "item": { "concept": { "coding": [ { "system": "http://snomed.info/sct", "code": "431069006" } ] } }
    } ]
  } ]
}
```

#### A disposal

A difference adds the operation type and its reason, sets `itemStatus` to `discarded`, and references the disposed InventoryItem instead of a product concept:

```json
{
  "resourceType": "InventoryReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/blood-inventory-report"] },
  "status": "active",
  "countType": "difference",
  "operationType": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventory-operation-type-cs",
    "code": "invop-0001-00002"
  } ] },
  "operationTypeReason": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventory-operation-reason-cs",
    "code": "invrs-0001-00012"
  } ] },
  "reportedDateTime": "2026-11-29T15:20:00+05:00",
  "inventoryListing": [ {
    "location": { "reference": "Location/[id]" },
    "itemStatus": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-inventory-status-cs",
      "code": "discarded"
    } ] },
    "item": [ {
      "category": { "coding": [ { "system": "http://snomed.info/sct", "code": "278149003" } ] },
      "quantity": { "value": 1, "unit": "Bag", "system": "http://snomed.info/sct", "code": "732982009" },
      "item": { "reference": { "reference": "InventoryItem/[id]" } }
    } ]
  } ]
}
```

See [Quick Start](#quick-start).
