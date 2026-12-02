ValueSet: OrdersServiceRequestReferralPurposeVS
Id: orders-service-request-referral-purpose-vs
Title: "ServiceRequest referral purposes"
Description: "ServiceRequest referral purpose codes used in Uzbekistan healthcare workflow."
* insert IntegrationsValueSet(orders-service-request-referral-purpose-vs)
* ^experimental = true
* include codes from system orders-service-request-referral-purpose-cs
* include $sct#11429006 "Consultation"
* ^extension[+].url = $valueset-supplement
* ^extension[=].valueCanonical = "https://terminology.dhp.uz/fhir/core/CodeSystem/sr-sct-category-cs"
* ^status = #draft
