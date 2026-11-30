ValueSet: BloodInventoryProductTypeVS
Id: blood-inventory-product-type-vs
Title: "Blood inventory product type"
Description: "Blood product types reported in a blood inventory snapshot."
* insert IntegrationsValueSet(blood-inventory-product-type-vs)
* ^status = #draft
* ^experimental = true
* ^extension[+].url = $valueset-supplement
* ^extension[=].valueCanonical = "https://terminology.dhp.uz/fhir/core/CodeSystem/blood-product-type-snomed-cs"
* include $sct#431069006
* include $sct#23343005
* include $sct#346447007
* include $sct#73274006
* include $sct#789265003
