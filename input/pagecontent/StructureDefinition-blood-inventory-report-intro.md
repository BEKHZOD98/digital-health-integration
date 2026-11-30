Blood InventoryReport describes blood stock snapshots and disposal at a storage location, based on [UZ Core InventoryReport](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-inventoryreport.html). See [Blood Service](blood-service.html#stock) for the stock workflow.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)). The formal profile gives the exact constraints.

#### Each Blood InventoryReport Must Have

Each report has a status, count type, reported date and at least one inventory listing with a location and item status. Each item has a blood group and Rh category, quantity and product concept or inventory item reference. A difference requires an operation type and reason; a snapshot has neither.

#### Each Blood InventoryReport Must Support

- the reporter and reporting period;
- the inventory listing's location, status and counting time;
- each item's category, quantity and product concept or reference;
- notes and the operation type and reason for differences.

### Building the JSON, step by step

A snapshot identifies the product type in `item.concept`; a disposal difference identifies the individual inventory item in `item.reference`. Use separate listings for bags and litres and do not add their quantities together. The [snapshot](InventoryReport-example-blood-inventory-snapshot.html) and [disposal](InventoryReport-example-blood-inventory-disposal.html) examples show both units. Do not send zero-quantity lines.

The UZ Core parent does not permit a direct PractitionerRole reference in `reporter`. Use the [reporter role extension](StructureDefinition-blood-inventory-reporter-role.html) on `reporter` for the role, optionally alongside a direct reference to the same practitioner. An InventoryItem can identify a kind or an instance of stock: a disposal reference must identify the specific item being disposed of.

See [Quick Start](#quick-start).
